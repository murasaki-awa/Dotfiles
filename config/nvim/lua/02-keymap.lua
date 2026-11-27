-- ┌──────────────────────────┐
-- │ 02 GLOBAL KEYMAPS        │
-- └──────────────────────────┘

-- Clear highlights on search when pressing <Esc> in normal mode
--  See `:help hlsearch`
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- Keybinds to make split navigation easier.
--  See `:help wincmd` for a list of all window commands
vim.keymap.set(
  "n",
  "<C-h>",
  "<C-w><C-h>",
  { desc = "Move focus to the left window" }
)
vim.keymap.set(
  "n",
  "<C-l>",
  "<C-w><C-l>",
  { desc = "Move focus to the right window" }
)
vim.keymap.set(
  "n",
  "<C-j>",
  "<C-w><C-j>",
  { desc = "Move focus to the lower window" }
)
vim.keymap.set(
  "n",
  "<C-k>",
  "<C-w><C-k>",
  { desc = "Move focus to the upper window" }
)

-- Souce lua code-{block,line}
vim.keymap.set(
  "n",
  "<space>x",
  ":.lua<CR>",
  { desc = "Source a line or selection of code" }
)
vim.keymap.set(
  "v",
  "<space>x",
  ":lua<CR>",
  { desc = "Source a line or selection of code" }
)

-- Source lua file in current buffer
vim.keymap.set(
  "n",
  "<space><space>x",
  "<cmd>source %<CR>",
  { desc = "Source lua file in current buffer" }
)

-- Add buffer diagnostics to the location list
vim.keymap.set(
  "n",
  "<leader>q",
  vim.diagnostic.setloclist,
  { desc = "Open diagnostic [Q]uickfix list" }
)
