local M = {}

--- Get extension configuration
--- @param opts haddad.Config
--- @param t haddad.Palette
function M.get(opts, t)
	opts = opts or {}
	local highlights = {
		-- Base UI (colours match nvim config)
		Normal = { fg = t.white, bg = t.black },
		NormalNC = { fg = t.white, bg = t.black },
		NormalFloat = { fg = t.white, bg = t.black },
		FloatTitle = { fg = t.cyan, bg = t.black },
		FloatBorder = { fg = t.white },

		CursorLine = { bg = t.grey },
		CursorColumn = { bg = t.grey },
		ColorColumn = { bg = t.grey },
		LineNr = { fg = t.white },
		CursorLineNr = { fg = t.white, bold = true },

		Visual = { bg = t.pink, fg = t.white },
		VisualNOS = { bg = t.pink, fg = t.white },
		Search = { bg = t.yellow, fg = t.black },
		CurSearch = { bg = t.cyan, fg = t.black },
		IncSearch = { bg = t.white, fg = t.black },
		Substitute = { fg = t.red, bg = t.grey },

		VertSplit = { fg = t.white },
		WinSeparator = { fg = t.purple },

		Pmenu = { fg = t.white, bg = t.black },
		PmenuSel = { fg = t.black, bg = t.white },
		PmenuSbar = { fg = t.black, bg = t.grey },
		PmenuThumb = { fg = t.black, bg = t.grey },
		PmenuMatch = { fg = t.cyan, bg = t.grey },
		PmenuMatchSel = { fg = t.cyan, bg = t.grey },

		WinBar = { bg = t.dark_grey, fg = t.black },
		WinBarNC = { bg = t.dark_grey, fg = t.black },

		-- Syntax (colours match nvim config)
		Comment = { fg = t.light_grey, italic = true },
		Constant = { fg = t.pink },
		String = { fg = t.orange },
		Character = { fg = t.orange },
		Number = { fg = t.orange },
		Boolean = { fg = t.turquoise, bold = true },
		Identifier = { fg = t.white },
		Function = { fg = t.pink, bold = true },
		Statement = { fg = t.cyan },
		Operator = { fg = t.light_grey },
		Keyword = { fg = t.lightblue, bold = true },
		Label = { fg = t.lightblue },
		PreProc = { fg = t.cyan },
		Type = { fg = t.pink, bold = true },
		Special = { fg = t.cyan },
		Delimiter = { fg = t.white },
		Directory = { fg = t.pink },

		-- Git diff (colours match nvim config)
		DiffAdd = { bg = t.green, fg = t.black },
		DiffChange = { bg = t.lightblue, fg = t.white },
		DiffDelete = { bg = t.red, fg = t.black },
		DiffText = { bg = t.white, fg = t.black },
		Added = { fg = t.green },
		Removed = { fg = t.red },

		-- Diagnostics (colours match nvim config)
		DiagnosticError = { fg = t.red, bold = true },
		DiagnosticWarn = { fg = t.yellow, bold = true },
		DiagnosticInfo = { fg = t.cyan },
		DiagnosticHint = { fg = t.cyan },
		-- DiagnosticUnnecessary = { sp = t.grey, strikethrough = true },
		DiagnosticDeprecated = { sp = t.yellow, strikethrough = true },

		DiagnosticVirtualTextError = { fg = t.red },
		DiagnosticVirtualTextWarn = { fg = t.yellow },
		DiagnosticVirtualTextInfo = { fg = t.cyan },
		DiagnosticVirtualTextHint = { fg = t.cyan },

		DiagnosticUnderlineError = { sp = t.red, underline = true },
		DiagnosticUnderlineWarn = { sp = t.yellow, undercurl = true },
		DiagnosticUnderlineInfo = { sp = t.cyan, underline = true },
		DiagnosticUnderlineHint = { sp = t.cyan, undercurl = true },

		-- Analogues (no direct nvim-config counterpart)
		Conceal = { fg = t.grey },
		Cursor = { fg = t.black, bg = t.white },
		ICursor = { fg = t.black, bg = t.white },
		CursorIM = { fg = t.black, bg = t.white },
		EndOfBuffer = { fg = t.grey },
		ErrorMsg = { fg = t.red },
		Folded = { fg = t.grey, bg = t.black },
		FoldColumn = { fg = t.grey, bg = t.black },
		SignColumn = { fg = t.grey, bg = t.black },
		SignColumnSB = { fg = t.grey, bg = t.black },
		MatchParen = { fg = t.pink, bg = t.grey },
		ModeMsg = { fg = t.white },
		MsgArea = { fg = t.white },
		MoreMsg = { fg = t.blue },
		NonText = { fg = t.grey },
		Question = { fg = t.yellow },
		QuickFixLine = { bg = t.grey },
		SpecialKey = { fg = t.grey },
		SpellBad = { sp = t.red, undercurl = true },
		SpellCap = { sp = t.yellow, undercurl = true },
		SpellLocal = { sp = t.blue, undercurl = true },
		SpellRare = { sp = t.purple, undercurl = true },
		StatusLine = { fg = t.white, bg = t.black },
		StatusLineNC = { fg = t.grey, bg = t.black },
		TabLine = { fg = t.grey, bg = t.black },
		TabLineFill = { fg = t.grey, bg = t.black },
		TabLineSel = { fg = t.white, bg = t.grey },
		Title = { fg = t.white },
		WarningMsg = { fg = t.orange },
		Whitespace = { fg = t.grey },
		WildMenu = { fg = t.black, bg = t.blue },

		Debug = { fg = t.orange },
		Underlined = { underline = true },
		Bold = { bold = true },
		Italic = { italic = true },
		Error = { fg = t.red },
		Todo = { fg = t.purple, bold = true },

		qfLineNr = { fg = t.grey },
		qfFileName = { fg = t.blue },

		htmlH1 = { fg = t.orange, bold = true },
		htmlH2 = { fg = t.orange, bold = true },

		mkdCodeDelimiter = { fg = t.grey },
		mkdCodeStart = { fg = t.blue },
		mkdCodeEnd = { fg = t.blue },
		markdownHeadingDelimiter = { fg = t.grey },
		markdownCode = { fg = t.cyan },
		markdownCodeBlock = { fg = t.cyan },
		markdownH1 = { fg = t.orange, bold = true },
		markdownH2 = { fg = t.cyan, bold = true },
		markdownH3 = { fg = t.blue, bold = true },
		markdownH4 = { fg = t.purple, bold = true },
		markdownH5 = { fg = t.magenta, bold = true },
		markdownH6 = { fg = t.green, bold = true },
		markdownLinkText = { fg = t.blue, underline = true },

		LspReferenceText = { bg = t.grey },
		LspReferenceRead = { bg = t.grey },
		LspReferenceWrite = { bg = t.grey },

		LspSignatureActiveParameter = { fg = t.orange },
		LspCodeLens = { fg = t.grey },
		LspInlayHint = { fg = t.grey },
		LspInfoBorder = { fg = t.black },
	}

	return highlights
end
return M
