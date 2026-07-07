local M = {}

--- Get extension configuration
--- @param opts haddad.Config
--- @param t haddad.Palette
function M.get(opts, t)
    opts = opts or {}
    local highlights = {
        -- Core groups (match nvim config)
        TelescopeNormal    = { bg = t.black },
        TelescopeBorder    = { fg = t.white,  bg = t.black },
        TelescopeSelection = { bg = t.white,  fg = t.black },

        -- Additional groups
        TelescopePromptTitle   = { fg = t.blue },
        TelescopeResultsTitle  = { fg = t.cyan },
        TelescopePromptPrefix  = { fg = t.pink },
        TelescopePreviewTitle  = { fg = t.magenta },
        TelescopePromptCounter = { fg = t.pink },
        TelescopeMatching      = { fg = t.cyan },

        -- Links
        TelescopeSelectionCaret      = { link = "TelescopeSelection" },
        TelescopeMultiSelection      = { link = "Type" },
        TelescopeMultiIcon           = { link = "Identifier" },
        TelescopePreviewNormal       = { link = "TelescopeNormal" },
        TelescopePromptNormal        = { link = "TelescopeNormal" },
        TelescopeResultsNormal       = { link = "TelescopeNormal" },
        TelescopePromptBorder        = { link = "TelescopeBorder" },
        TelescopeResultsBorder       = { link = "TelescopeBorder" },
        TelescopePreviewBorder       = { link = "TelescopeBorder" },
        TelescopeTitle               = { link = "TelescopeBorder" },
        TelescopePreviewLine         = { link = "Visual" },
        TelescopePreviewMatch        = { link = "Search" },
        TelescopePreviewPipe         = { link = "Constant" },
        TelescopePreviewCharDev      = { link = "Constant" },
        TelescopePreviewDirectory    = { link = "Directory" },
        TelescopePreviewBlock        = { link = "Constant" },
        TelescopePreviewLink         = { link = "Special" },
        TelescopePreviewSocket       = { link = "Statement" },
        TelescopePreviewRead         = { link = "Constant" },
        TelescopePreviewWrite        = { link = "Statement" },
        TelescopePreviewExecute      = { link = "String" },
        TelescopePreviewHyphen       = { link = "NonText" },
        TelescopePreviewSticky       = { link = "Keyword" },
        TelescopePreviewSize         = { link = "String" },
        TelescopePreviewUser         = { link = "Constant" },
        TelescopePreviewGroup        = { link = "Constant" },
        TelescopePreviewDate         = { link = "Directory" },
        TelescopePreviewMessage      = { link = "TelescopePreviewNormal" },
        TelescopePreviewMessageFillchar = { link = "TelescopePreviewMessage" },
        TelescopeResultsClass        = { link = "Function" },
        TelescopeResultsConstant     = { link = "Constant" },
        TelescopeResultsField        = { link = "Function" },
        TelescopeResultsFunction     = { link = "Function" },
        TelescopeResultsMethod       = { link = "Method" },
        TelescopeResultsOperator     = { link = "Operator" },
        TelescopeResultsStruct       = { link = "Struct" },
        TelescopeResultsVariable     = { link = "SpecialChar" },
        TelescopeResultsLineNr       = { link = "LineNr" },
        TelescopeResultsIdentifier   = { link = "Identifier" },
        TelescopeResultsNumber       = { link = "Number" },
        TelescopeResultsComment      = { link = "Comment" },
        TelescopeResultsSpecialComment = { link = "SpecialComment" },
        TelescopeResultsDiffChange   = { link = "DiffChange" },
        TelescopeResultsDiffAdd      = { link = "DiffAdd" },
        TelescopeResultsDiffDelete   = { link = "DiffDelete" },
        TelescopeResultsDiffUntracked = { link = "NonText" },
    }

    if opts.borderless_pickers then
        highlights.TelescopeBorder        = { fg = t.dark_grey, bg = t.dark_grey }
        highlights.TelescopeNormal        = { bg = t.dark_grey }
        highlights.TelescopePreviewBorder = { fg = t.dark_grey, bg = t.dark_grey }
        highlights.TelescopePreviewNormal = { bg = t.dark_grey }
        highlights.TelescopePreviewTitle  = { fg = t.dark_grey, bg = t.green, bold = true }
        highlights.TelescopeResultsBorder = { fg = t.dark_grey, bg = t.dark_grey }
        highlights.TelescopeResultsNormal = { bg = t.dark_grey }
        highlights.TelescopePromptPrefix  = { fg = t.blue,      bg = t.dark_grey }
        highlights.TelescopePromptCounter = { fg = t.cyan,      bg = t.dark_grey }
        highlights.TelescopePromptTitle   = { fg = t.dark_grey, bg = t.blue,  bold = true }
        highlights.TelescopeResultsTitle  = { fg = t.blue,      bg = t.dark_grey, bold = true }
    end

    return highlights
end

return M
