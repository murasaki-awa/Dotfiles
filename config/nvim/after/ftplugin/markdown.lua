-- ┌───────────────────────────────────────────┐
-- │ OPTIONS                                   │
-- └───────────────────────────────────────────┘

vim.wo.conceallevel = 0

-- ┌───────────────────────────────────────────┐
-- │ LOAD & CONFIGURE                          │
-- └───────────────────────────────────────────┘

-- -----------------------
-- obsidian.nvim
-- -----------------------

vim.cmd.packadd("obsidian.nvim")

require("obsidian").setup({
  legacy_commands = false,
  workspaces = {
    {
      name = "personal",
      path = "~/Documents/Obsidian",
    },
  },
  picker = {
    name = "telescope.nvim",
  },
})

-- ┌───────────────────────────────────────────┐
-- │ KEYMAPPINGS                               │
-- └───────────────────────────────────────────┘

-- -----------------------
-- obsidian.nvim
-- -----------------------

vim.keymap.set("n", "<leader>o", "<cmd>Obsidian<CR>", {
  buffer = true,
  desc = "[O]bsidian Options",
})

vim.keymap.set("n", "<leader>ols", "<cmd>Obsidian links<CR>", {
  buffer = true,
  desc = "List of all links in current note",
})
