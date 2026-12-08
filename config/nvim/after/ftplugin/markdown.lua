-- ┌───────────────────────────────────────────┐
-- │ LOAD & CONFIGURE - obsidian.nvim          │
-- └───────────────────────────────────────────┘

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
-- │ CONFIGURE - markview.nvim                 │
-- └───────────────────────────────────────────┘

require("markview").setup({
  preview = { enable = false },
})

if not vim.g.have_nerd_font then
  local presets = require("markview.presets")
  require("markview").setup(presets.no_nerd_fonts)
end

-- ┌───────────────────────────────────────────┐
-- │ KEYMAPPINGS                               │
-- └───────────────────────────────────────────┘

vim.keymap.set("n", "<leader>b", "<cmd>Markview splitToggle<CR>", {
  buffer = true,
  desc = "Toggle Markdown preview",
})
