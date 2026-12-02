-- ┌───────────────────────────────────────────┐
-- │ VIMTEX - FTP & Syntax Plugin for LaTex    │
-- └───────────────────────────────────────────┘

--[[
INFO:
    Don't lazy load via vim.cmd.packadd() as
    it will break stuff. It is already lazy loaded by
    virtue of being a filetype plugin and by using the
    autoload mechanisms.
]]
--

-- ---------------------
-- Installation
-- ---------------------

vim.pack.add({ "https://github.com/lervag/vimtex" })

-- ---------------------
-- Configurations
-- ---------------------

-- :help vimtex-compiler
vim.g.vimtex_compiler_method = "latexmk"
vim.g.vimtex_view_method = "zathura"
vim.g.vimtex_quickfix_ignore_filters = {
  [[You have requested release]],
}
