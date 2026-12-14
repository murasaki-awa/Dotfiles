-- ┌──────────────────────────────────────────┐
-- │ FIDGET - UI FOR NVIM NOTIFICATIONS       │
-- └──────────────────────────────────────────┘

vim.pack.add({ GH("j-hui/fidget.nvim") })
require("fidget").setup({})

-- ┌──────────────────────────────────────────┐
-- │ LSP - MASON AND LSPCONFIG                │
-- └──────────────────────────────────────────┘

-- ---------------
-- Autocommands
-- ---------------

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("kickstart-lsp-attach", { clear = true }),
  callback = function(event)
    local map = function(keys, func, desc, mode)
      mode = mode or "n"
      vim.keymap.set(
        mode,
        keys,
        func,
        { buffer = event.buf, desc = "LSP: " .. desc }
      )
    end

    -- Rename the variable under your cursor.
    --  Most Language Servers support renaming across files, etc.
    map("grn", vim.lsp.buf.rename, "[R]e[n]ame")

    -- Execute a code action, usually your cursor needs to be on top
    --  of an error or a suggestion from your LSP for this to activate.
    map("gra", vim.lsp.buf.code_action, "[G]oto Code [A]ction", { "n", "x" })

    -- WARN: This is not Goto Definition, this is Goto Declaration.
    --  For example, in C this would take you to the header.
    map("grD", vim.lsp.buf.declaration, "[G]oto [D]eclaration")

    local client = vim.lsp.get_client_by_id(event.data.client_id)
    if
      client
      and client:supports_method("textDocument/documentHighlight", event.buf)
    then
      local highlight_augroup = vim.api.nvim_create_augroup(
        "kickstart-lsp-highlight",
        { clear = false }
      )
      vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
        buffer = event.buf,
        group = highlight_augroup,
        callback = vim.lsp.buf.document_highlight,
      })

      vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
        buffer = event.buf,
        group = highlight_augroup,
        callback = vim.lsp.buf.clear_references,
      })

      vim.api.nvim_create_autocmd("LspDetach", {
        group = vim.api.nvim_create_augroup(
          "kickstart-lsp-detach",
          { clear = true }
        ),
        callback = function(event2)
          vim.lsp.buf.clear_references()
          vim.api.nvim_clear_autocmds({
            group = "kickstart-lsp-highlight",
            buffer = event2.buf,
          })
        end,
      })
    end

    if
      client and client:supports_method("textDocument/inlayHint", event.buf)
    then
      map(
        "<leader>th",
        function()
          vim.lsp.inlay_hint.enable(
            not vim.lsp.inlay_hint.is_enabled({ bufnr = event.buf })
          )
        end,
        "[T]oggle Inlay [H]ints"
      )
    end
  end,
})

local builtin = require("telescope.builtin")
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("telescope-lsp-attach", { clear = true }),
  callback = function(event)
    local buf = event.buf

    -- Find references for the word under your cursor.
    vim.keymap.set(
      "n",
      "grr",
      builtin.lsp_references,
      { buffer = buf, desc = "[G]oto [R]eferences" }
    )

    -- Jump to the implementation of the word under your cursor.
    -- Useful when your language has ways of declaring types without an actual implementation.
    vim.keymap.set(
      "n",
      "gri",
      builtin.lsp_implementations,
      { buffer = buf, desc = "[G]oto [I]mplementation" }
    )

    -- Jump to the definition of the word under your cursor.
    -- This is where a variable was first declared, or where a function is defined, etc.
    -- To jump back, press <C-t>.
    vim.keymap.set(
      "n",
      "grd",
      builtin.lsp_definitions,
      { buffer = buf, desc = "[G]oto [D]efinition" }
    )

    -- Fuzzy find all the symbols in your current document.
    -- Symbols are things like variables, functions, types, etc.
    vim.keymap.set(
      "n",
      "gO",
      builtin.lsp_document_symbols,
      { buffer = buf, desc = "Open Document Symbols" }
    )

    -- Fuzzy find all the symbols in your current workspace.
    -- Similar to document symbols, except searches over your entire project.
    vim.keymap.set(
      "n",
      "gW",
      builtin.lsp_dynamic_workspace_symbols,
      { buffer = buf, desc = "Open Workspace Symbols" }
    )

    -- Jump to the type of the word under your cursor.
    -- Useful when you're not sure what type a variable is and you want to see
    -- the definition of its *type*, not where it was *defined*.
    vim.keymap.set(
      "n",
      "grt",
      builtin.lsp_type_definitions,
      { buffer = buf, desc = "[G]oto [T]ype Definition" }
    )
  end,
})

-- ---------------
-- Variables
-- ---------------

--  See `:help lsp-config` for information about keys and how to configure
---@type table<string, vim.lsp.Config>
local servers = {
  ansiblels = {},
  bashls = require("lsp.bashls"),
  clangd = require("lsp.clangd"),
  docker_language_server = {},
  jinja_lsp = {},
  just = {},
  lua_ls = require("lsp.luals"),
  markdown_oxide = require("lsp.marksman"),
  neocmake = {},
  stylua = {}, -- Used to format Lua code (both formatter and lsp)
  terraformls = {},
  texlab = {},
}

-- ---------------
-- Install LSP Packs
-- ---------------

vim.pack.add({
  GH("neovim/nvim-lspconfig"),
  GH("mason-org/mason.nvim"),
  GH("mason-org/mason-lspconfig.nvim"),
  GH("WhoIsSethDaniel/mason-tool-installer.nvim"),
})

-- Automatically install LSPs and related tools to stdpath for Neovim
require("mason").setup({})

-- Translates between nvim-lspconfig server names and mason.nvim package names (e.g. lua_ls <-> lua-language-server)
require("mason-lspconfig").setup({
  automatic_enable = false, -- Change this to true if you want to automatically enable servers that are installed manually (e.g. via :Mason / :MasonInstall)
})

local ensure_installed = vim.tbl_keys(servers or {})
vim.list_extend(ensure_installed, {
  -- linters
  "ansible-lint",
  "clang-tidy",
  "djlint",
  "hadolint",
  "markdownlint",
  "tflint",
  "yamllint",

  -- formatters
  "clang-format",
  "gersemi",
  "latexindent",
  "prettier",
  "shfmt",
  "terraform",
})

require("mason-tool-installer").setup({ ensure_installed = ensure_installed })

for name, server in pairs(servers) do
  vim.lsp.config(name, server)
  vim.lsp.enable(name)
end
