-- ┌──────────────────────────┐
-- │ 04 AUTOCOMMANDS          │
-- └──────────────────────────┘

-- See `:help autocmd for details and :help lua-guide for basics`

-- --------------------------------------------
-- 01 Highlight when yanking text
-- --------------------------------------------
-- :help vim.hl.on_yank()
-- --------------------------------------------
vim.api.nvim_create_autocmd("TextPutPost", {
  desc = "Highlight when putting (pasting) text",
  group = vim.api.nvim_create_augroup("highlighter", { clear = true }),
  callback = function() vim.hl.hl_op({ higroup = "Visual", timeout = 300 }) end,
})

vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight when yanking (copying) text",
  group = vim.api.nvim_create_augroup("highlighter", { clear = true }),
  callback = function() vim.hl.hl_op({ higroup = "Visual", timeout = 300 }) end,
})

-- --------------------------------------------
-- 02 Auto switch light/dark colorscheme
-- --------------------------------------------
-- Working Mechanism
-- 1. Terminal colorscheme changes to 'light'
-- 2. Thus, vim.o.background changes to 'light'
-- 3. The autocommand with 'OptionSet' event
--     whose pattern='background' is triggered
--     and finally, its callback executes.
-- :help events
-- --------------------------------------------

-- WARN: fix the issue with require("ibl").update() call

vim.api.nvim_create_autocmd("OptionSet", {
  pattern = "background",
  callback = function()
    SelectColorscheme()
    require("ibl").update()
  end,
})

vim.api.nvim_create_autocmd("VimEnter", {
  pattern = "*",
  callback = function()
    SelectColorscheme()
    require("ibl").update()
  end,
})

-- --------------------------------------------
-- 03 Open help in vsplit
-- --------------------------------------------
vim.api.nvim_create_autocmd("FileType", {
  pattern = "help",
  callback = function() vim.cmd.wincmd("L") end,
})
