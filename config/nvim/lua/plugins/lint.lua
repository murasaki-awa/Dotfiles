-- ┌───────────────────────────────────────────┐
-- │ NVIM-LINT - LINTER                        │
-- └───────────────────────────────────────────┘

vim.pack.add({ GH("mfussenegger/nvim-lint") })

-- Make sure to install `linters` via mason
local lint = require("lint")
lint.linters_by_ft = {
  ["yaml.ansible"] = { "ansible_lint" },

  cpp = { "clangtidy" },
  dockerfile = { "hadolint" },
  j2 = { "djlint" },
  markdown = { "markdownlint" },
  terraform = { "tflint" },
  yaml = { "yamllint" },
}

-- Autocommands

-- Create autocommand which carries out the actual linting
-- on the specified events.
local lint_augroup = vim.api.nvim_create_augroup("lint", { clear = true })
vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
  group = lint_augroup,
  callback = function()
    -- Only run the linter in buffers that you can modify in order to
    -- avoid superfluous noise, notably within the handy LSP pop-ups that
    -- describe the hovered symbol using Markdown.
    if vim.bo.modifiable then lint.try_lint() end
  end,
})
