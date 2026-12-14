-- ┌───────────────────────────────────────────┐
-- │ LAZYGIT - GIT TUI                         │
-- └───────────────────────────────────────────┘

vim.pack.add({ GH("kdheepak/lazygit.nvim") })

-- ---------------
-- Keybindings
-- ---------------

vim.keymap.set(
  "n",
  "<Leader>g",
  "<cmd>LazyGit<CR>",
  { desc = "Open Lazy[G]it" }
)
