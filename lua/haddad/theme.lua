---@type haddad.Palette
local palette = require("haddad.palette")

local M = {}

function M.load_variant(variant, opts)
	local active = variant or "default"
	local path = "haddad.variants." .. active .. "."
	local highlights = {}
	-- Load base theme
	highlights = require(path .. "base").get(opts, palette)

	-- Load enabled extensions
	local extensions = opts.extensions or {}
	for extension, enabled in pairs(extensions) do
		if enabled then
			local ok, ext = pcall(require, path .. extension)
			if ok then
				highlights = vim.tbl_deep_extend("force", highlights, ext.get(opts, palette))
			end
		end
	end
	return highlights
end

---@param variant? string
function M.setup(variant)
	local config = require("haddad.config")
	local opts = config.options

	local active = variant or opts.variant

	local theme = {}

	-- Override colors with user defined colors
	local color_overrides = opts.colors or {}

	-- Merge variant-specific overrides if they exist
	if color_overrides[active] then
		palette = vim.tbl_deep_extend("force", palette, color_overrides[active])
	end

	-- Apply general overrides that work across variants
	local general_overrides = vim.tbl_deep_extend("keep", {}, color_overrides)
	general_overrides.dark = nil
	general_overrides.light = nil
	general_overrides.auto = nil
	palette = vim.tbl_deep_extend("force", palette, general_overrides)

	if opts.hide_fillchars then
		vim.opt.fillchars:append({
			horiz = " ",
			horizup = " ",
			horizdown = " ",
			vert = " ",
			vertleft = " ",
			vertright = " ",
			verthoriz = " ",
			eob = " ",
		})
	end

	if opts.terminal_colors then
		vim.g.terminal_color_0 = palette.black
		vim.g.terminal_color_8 = palette.dark_grey

		vim.g.terminal_color_7 = palette.white
		vim.g.terminal_color_15 = palette.grey

		vim.g.terminal_color_1 = palette.red
		vim.g.terminal_color_9 = palette.red

		vim.g.terminal_color_2 = palette.green
		vim.g.terminal_color_10 = palette.green

		vim.g.terminal_color_3 = palette.yellow
		vim.g.terminal_color_11 = palette.yellow

		vim.g.terminal_color_4 = palette.blue
		vim.g.terminal_color_12 = palette.blue

		vim.g.terminal_color_5 = palette.purple
		vim.g.terminal_color_13 = palette.purple

		vim.g.terminal_color_6 = palette.cyan
		vim.g.terminal_color_14 = palette.cyan
	end

	-- Load active variant
	theme.highlights = M.load_variant("default", opts) or {}
	if active then
		theme.highlights = vim.tbl_extend("force", theme.highlights, M.load_variant(active, opts) or {})
	end

	-- Parse user defined overrides and apply them
	local overrides = opts.overrides or opts.highlights
	if type(overrides) == "function" then
		overrides = overrides(palette)
	end
	theme.highlights = vim.tbl_extend("force", theme.highlights, overrides or {})

	if opts.transparent then
		theme.highlights.Normal = { fg = palette.white, bg = "NONE" }
		theme.highlights.NormalNC = { fg = palette.white, bg = "NONE" }
		theme.highlights.NormalFloat = { fg = palette.white, bg = "NONE" }
	end

	return theme
end

return M
