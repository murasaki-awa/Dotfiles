-- ┌──────────────────────────┐
-- │ 03 HELPERS               │
-- └──────────────────────────┘

-- Concatenate github.com and repo
---@param repo string
---@return string
function GH(repo) return "https://github.com/" .. repo end

-- Select colorscheme based on terminal's color
--  Requires updating IBL as well or else scope
--   indent highlight malfunctions.
function SelectColorscheme()
  if vim.o.background == "light" then
    vim.cmd.colorscheme("dawnfox")
  else
    vim.cmd.colorscheme("carbonfox")
  end
end
