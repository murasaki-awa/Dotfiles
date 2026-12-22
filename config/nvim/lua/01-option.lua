-- ┌──────────────────────────┐
-- │ 01 OPTIONS               │
-- └──────────────────────────┘

--  `:help vim.o`
--  `:help option-list`
--  `:help lua-guide-options`

-- Print the line number in front of each line
vim.o.number = true

-- Show relative line number in front of each line
vim.o.relativenumber = true

-- Enable use of mouse clicks
--  Can be useful for resizing splits, etc.
vim.o.mouse = "a"

-- Don't show the mode, since it's already in the status line
vim.o.showmode = false

-- Sync clipboard between OS and Neovim.
--  Schedule the setting after `UiEnter` event because
--   it can increase startup-time.
--  Remove this option if you want your OS clipboard to remain independent.
--  See `:help 'clipboard'`
vim.schedule(function() vim.o.clipboard = "unnamedplus" end)

-- Wrapped line repeats indent
vim.o.breakindent = true

-- Save undo information in a file
--  Useful for saving undo history of a file at
--   present and restoring it at future sessions.
--  See `:help undofile`
vim.o.undofile = true

-- Ignore case in search patterns
vim.o.ignorecase = true

-- No ignore case when pattern has uppercase or \C
vim.o.smartcase = true

-- Displays signs in front of the line number column
--   useful for showing breakpoints, git changes, etc.
vim.o.signcolumn = "yes"

-- After this many milliseconds write swap file to disk
vim.o.updatetime = 250

-- Time in milliseconds to wait for a mapped sequence to complete
--  For example, if <c-f> is pressed and 'timeout' is set,
--   nvim will wait 'timeoutlen' milliseconds for any key
--   that can follow <c-f> in a mapping.
vim.o.timeoutlen = 300

-- Configure how new splits should be opened
vim.o.splitright = true
vim.o.splitbelow = true

-- Show tabs as ">", trailing spaces as "-", and
--  non-breakable space characters as "+"
vim.o.list = true

-- Change the default chars of list option
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- Preview substitutions live, as you type!
vim.o.inccommand = "split"

-- Show which line your cursor is on
vim.o.cursorline = true

-- Minimal number of screen lines to keep above and below the cursor
vim.o.scrolloff = 10

-- Ask what to do about unsaved/read-only files
--  See `:help 'confirm'`
vim.o.confirm = true

-- Draw columnline at 80
vim.o.colorcolumn = "80"

-- ---------------------
-- GLOBAL TAB BEHAVIOR
-- ---------------------

-- No. of spaces to use for (auto)indent step
vim.o.shiftwidth = 4

-- No. of columns between two tab stops
vim.o.tabstop = 4

-- Use spaces when <Tab> is inserted
vim.o.expandtab = true

-- Enable 24-bit RBG color in the TUI for nvim-colorizer
vim.o.termguicolors = true
