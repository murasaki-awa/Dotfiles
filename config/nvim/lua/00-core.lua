-- ┌──────────────────────────┐
-- │ 00 CORE NEOVIM SETTINGS  │
-- └──────────────────────────┘

-- Annotations for completion and signature information
--  See `https://luals.github.io/wiki/annotations`
---@class vim.g
---@field mapleader string
---@field maplocalleader string
---@field have_nerd_font boolean

-- Enable faster startup by caching compiled Lua modules
--  See `:help vim.loader`
vim.loader.enable()

-- Set <space> as the global leader key
vim.g.mapleader = " "

-- Set <space> as the local leader key
---@type string
vim.g.maplocalleader = " "

-- Set to true if a Nerd Font is being used in the terminal
--  See `https://www.nerdfonts.com/font-downloads`
---@type boolean
vim.g.have_nerd_font = true
