---@type haddad.Palette
local palette = require("haddad.palette")

local haddad = {
	normal = {
		a = { fg = palette.white, bg = palette.purple },
		b = { fg = palette.lightblue, bg = palette.white },
		c = { fg = palette.pink, bg = palette.white },
		x = { fg = palette.black, bg = palette.white },
		y = { fg = palette.blue, bg = palette.white },
		z = { fg = palette.purple, bg = palette.purple },
	},
	insert = {
		a = { fg = palette.white, bg = palette.green },
		b = { fg = palette.lightblue, bg = palette.white },
		c = { fg = palette.pink, bg = palette.white },
		x = { fg = palette.black, bg = palette.white },
		y = { fg = palette.blue, bg = palette.white },
		z = { fg = palette.green, bg = palette.green },
	},
	visual = {
		a = { fg = palette.white, bg = palette.magenta },
		b = { fg = palette.lightblue, bg = palette.white },
		c = { fg = palette.pink, bg = palette.white },
		x = { fg = palette.black, bg = palette.white },
		y = { fg = palette.blue, bg = palette.white },
		z = { fg = palette.magenta, bg = palette.magenta },
	},
	terminal = {
		a = { fg = palette.white, bg = palette.pink },
		b = { fg = palette.lightblue, bg = palette.white },
		c = { fg = palette.pink, bg = palette.white },
		x = { fg = palette.black, bg = palette.white },
		y = { fg = palette.blue, bg = palette.white },
		z = { fg = palette.pink, bg = palette.pink },
	},
	command = {
		a = { fg = palette.white, bg = palette.pink },
		b = { fg = palette.lightblue, bg = palette.white },
		c = { fg = palette.pink, bg = palette.white },
		x = { fg = palette.black, bg = palette.white },
		y = { fg = palette.blue, bg = palette.white },
		z = { fg = palette.pink, bg = palette.pink },
	},
	replace = {
		a = { fg = palette.black, bg = palette.turquoise },
		b = { fg = palette.lightblue, bg = palette.white },
		c = { fg = palette.pink, bg = palette.white },
		x = { fg = palette.black, bg = palette.white },
		y = { fg = palette.blue, bg = palette.white },
		z = { fg = palette.turquoise, bg = palette.turquoise },
	},
	inactive = {
		a = { fg = palette.white, bg = palette.dark_grey },
		b = { fg = palette.lightblue, bg = palette.grey },
		c = { fg = palette.pink, bg = palette.grey },
		x = { fg = palette.white, bg = palette.grey },
		y = { fg = palette.lightblue, bg = palette.grey },
		z = { fg = palette.dark_grey, bg = palette.dark_grey },
	},
}

return haddad
