-- ┌───────────────────────────────────────────┐
-- │ CONFORM - FORMATTER                       │
-- └───────────────────────────────────────────┘

vim.pack.add({ GH("stevearc/conform.nvim") })
require("conform").setup({
  notify_on_error = false,
  format_on_save = function(bufnr)
    -- You can specify filetypes to autoformat on save here:
    local enabled_filetypes = {
      cpp = true,
      css = true,
      html = true,
      json = true,
      kitty = true,
      lua = true,
      markdown = true,
      python = true,
      sh = true,
      terraform = true,
      typescript = true,
      yaml = true,
      zsh = true,
    }
    if enabled_filetypes[vim.bo[bufnr].filetype] then
      return { timeout_ms = 2500 }
    else
      return nil
    end
  end,
  default_format_opts = {
    lsp_format = "fallback", -- Use external formatters if configured below, otherwise use LSP formatting. Set to `false` to disable LSP formatting entirely.
  },
  -- You can also specify external formatters in here.
  formatters_by_ft = {
    angular = { "prettier" },
    css = { "prettier" },
    html = { "prettier" },
    json = { "prettier" },
    less = { "prettier" },
    markdown = { "prettier" },
    scss = { "prettier" },
    typescript = { "prettier" },
    yaml = { "prettier" },

    ["terrfaform-vars"] = { "terraform_fmt" },
    cpp = { "clang_format" },
    lua = { "stylua" },
    sh = { "shfmt" },
    zsh = { "shfmt" },
    terraform = { "terraform_fmt" },
  },
})

vim.keymap.set(
  { "n", "v" },
  "<leader>f",
  function() require("conform").format({ async = true }) end,
  { desc = "[F]ormat buffer" }
)
