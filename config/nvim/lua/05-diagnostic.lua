-- ┌──────────────────────────┐
-- │ 05 DIAGNOSTIC            │
-- └──────────────────────────┘

-- `:h vim.diagnostic`
-- `:h vim.lsp.util.open_floating_preview.Opts`
-- `:h diagnostic-defaults`

-- Use nerd font icons if available for diagnostics
local signs = {}
if vim.g.have_nerd_font then
  signs.text = {
    [vim.diagnostic.severity.ERROR] = " ",
    [vim.diagnostic.severity.WARN] = " ",
    [vim.diagnostic.severity.INFO] = " ",
    [vim.diagnostic.severity.HINT] = " ",
  }
  signs.numhl = {
    [vim.diagnostic.severity.ERROR] = "ErrorMsg",
    [vim.diagnostic.severity.WARN] = "WarningMsg",
  }
else
  signs.text = {
    [vim.diagnostic.severity.ERROR] = "E",
    [vim.diagnostic.severity.WARN] = "W",
    [vim.diagnostic.severity.INFO] = "I",
    [vim.diagnostic.severity.HINT] = "H",
  }
  signs.numhl = {
    [vim.diagnostic.severity.ERROR] = "ErrorMsg",
    [vim.diagnostic.severity.WARN] = "WarningMsg",
  }
end

-- Configure diagnostics
vim.diagnostic.config({
  update_in_insert = false,
  severity_sort = true,
  float = { border = "none", source = "if_many" },
  underline = { severity = { min = vim.diagnostic.severity.WARN } },

  -- Text shows up at the end of the line
  virtual_text = true,
  -- Text shows up underneath the line, with virtual lines
  virtual_lines = false,

  -- Auto open the float, so you can easily read the errors
  --  when jumping with `[d` and `]d`
  jump = {
    on_jump = function(_, bufnr)
      vim.diagnostic.open_float({
        bufnr = bufnr,
        scope = "cursor",
        focus = false,
      })
    end,
  },
  signs = signs,
})
