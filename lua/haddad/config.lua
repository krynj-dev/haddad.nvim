local M = {}

---@class haddad.Highlight
---@field fg? string
---@field bg? string
---@field sp? string
---@field bold? boolean
---@field italic? boolean
---@field underline? boolean
---@field strikethrough? boolean

---@alias Colors table<haddad.Palette|string, string>
---@alias haddad.OverrideFn fun(palette: haddad.Palette): haddad.Highlight
---@alias haddad.Variant "default" | "light" | "auto" | "rp"

---@class haddad.Extensions
---@field default? boolean Set all extensions to this value by default (useful for disabling all except specific ones)

---@field alpha? boolean
---@field blinkcmp? boolean
---@field cmp? boolean
---@field dapui? boolean
---@field dashboard? boolean
---@field fzflua? boolean
---@field gitpad? boolean
---@field gitsigns? boolean
---@field grapple? boolean
---@field grugfar? boolean
---@field heirline? boolean
---@field helpview? boolean
---@field hop? boolean
---@field indentblankline? boolean
---@field kubectl? boolean
---@field lazy? boolean
---@field leap? boolean
---@field markdown? boolean
---@field markview? boolean
---@field mini? boolean
---@field neogit? boolean
---@field noice? boolean
---@field notify? boolean
---@field rainbow_delimiters? boolean
---@field snacks? boolean
---@field telescope? boolean
---@field treesitter? boolean
---@field treesittercontext? boolean
---@field trouble? boolean
---@field whichkey? boolean

---@class haddad.Config
---@field transparent? boolean
---@field variant? haddad.Variant
---@field saturation? number
---@field colors? haddad.Palette | table <haddad.Variant, haddad.Palette>
---@field highlights? table<string, haddad.Highlight>
---@field overrides? haddad.OverrideFn
---@field italic_comments? boolean
---@field hide_fillchars? boolean
---@field borderless_pickers? boolean
---@field terminal_colors? boolean
---@field cache? boolean
---@field extensions? haddad.Extensions
local default_options = {
	transparent = false,
	variant = "default",
	saturation = 1,
	---@diagnostic disable-next-line: missing-fields
	colors = {},
	highlights = {},
	italic_comments = false,
	hide_fillchars = false,
	borderless_pickers = false,
	terminal_colors = true,
	cache = false,

	extensions = {
		alpha = true,
		blinkcmp = true,
		cmp = true,
		dapui = true,
		dashboard = true,
		fzflua = true,
		gitpad = true,
		gitsigns = true,
		grapple = true,
		grugfar = true,
		heirline = true,
		helpview = true,
		hop = true,
		indentblankline = true,
		kubectl = true,
		lazy = true,
		leap = true,
		markdown = true,
		markview = true,
		mini = true,
		noice = true,
		neogit = true,
		notify = true,
		rainbow_delimiters = true,
		snacks = true,
		telescope = true,
		treesitter = true,
		treesittercontext = true,
		trouble = true,
		whichkey = true,
	},
}

---@type haddad.Config
M.options = {}

---@param options haddad.Config|nil
function M.setup(options)
	options = options or {}

	-- Handle the special 'default' option in extensions
	if options.extensions and options.extensions.default ~= nil then
		local default_value = options.extensions.default
		local user_extensions = vim.deepcopy(options.extensions)
		user_extensions.default = nil -- Remove the special 'default' key

		-- Start with all extensions set to the default value
		local extensions = {}
		for k, _ in pairs(default_options.extensions) do
			extensions[k] = default_value
		end

		-- Then apply user-specified overrides
		for k, v in pairs(user_extensions) do
			extensions[k] = v
		end

		options.extensions = extensions
	end

	M.options = vim.tbl_deep_extend("force", {}, default_options, options)
	vim.g.haddad_opts = M.options
end

M.setup()

return M
