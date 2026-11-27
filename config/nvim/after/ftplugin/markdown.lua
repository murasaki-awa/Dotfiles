-- ┌───────────────────────────────────────────┐
-- │ LOAD PACK - beside.nvim                   │
-- └───────────────────────────────────────────┘

vim.cmd.packadd("beside.nvim")

-- ┌───────────────────────────────────────────┐
-- │ CONFIGURE - beside.nvim                   │
-- └───────────────────────────────────────────┘

require("beside").setup({
  -- Preview width: fraction of the screen, or a column count when 2 or more
  width = 0.48,

  -- Milliseconds after the last change before re-rendering
  delay = 100,

  -- Renderers to try first, per filetype. Any other renderer declaring the
  -- filetype follows, by name; the first one installed renders.
  prefer = {
    markdown = { "glow", "pandoc" },
    rmd = { "glow", "pandoc" },
    quarto = { "glow", "pandoc" },
  },

  -- Renderers by name; the builtins are leaf, glow, pandoc and carve
  renderers = require("beside.renderers"),
})

vim.b.beside_config = { prefer = { rst = { "glow" } }, width = 0.48 }

-- ┌───────────────────────────────────────────┐
-- │ KEYMAPPINGS                               │
-- └───────────────────────────────────────────┘

vim.keymap.set("n", "<leader>b", "<cmd>Beside<CR>", {
  buffer = true,
  desc = "Toggle Markdown preview",
})
