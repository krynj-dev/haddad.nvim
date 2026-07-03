local M = {}

--- Set the syntax highlighting for a group.
--- @param syntax table
function M.syntax(syntax)
	for group, colors in pairs(syntax) do
		vim.api.nvim_set_hl(0, group, colors)
	end
end

--- Load the colorscheme.
--- @param theme table
function M.load(theme)
	-- only needed to clear when not the default colorscheme
	if vim.g.colors_name then
		vim.cmd("hi clear")
	end

	vim.o.termguicolors = true
	vim.g.colors_name = "haddad"

	M.syntax(theme.highlights)
end

return M
