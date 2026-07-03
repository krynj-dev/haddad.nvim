local theme = require("haddad.theme")
local config = require("haddad.config")
local util = require("haddad.util")

local M = {}

---@param variant? string
function M.load(variant)
	util.load(theme.setup(variant))
end

M.setup = config.setup
M.colorscheme = M.load

return M
