local M = {}

--- Get extension configuration
--- @param opts haddad.Config
--- @param t haddad.Palette
function M.get(opts, t)
    opts = opts or {}
    local highlights = {
        -- Menu chrome (match nvim config)
        BlinkCmpMenu          = { fg = t.white, bg = t.black },
        BlinkCmpMenuSelection = { fg = t.white, bg = t.grey },
        BlinkCmpMenuBorder    = { fg = t.grey },

        -- Labels
        BlinkCmpLabel           = { fg = t.white },
        BlinkCmpLabelDeprecated = { fg = t.grey, strikethrough = true },
        BlinkCmpLabelMatch      = { fg = t.cyan },

        -- Docs / signature
        BlinkCmpDoc                          = { link = "NormalFloat" },
        BlinkCmpDocBorder                    = { link = "BlinkCmpMenuBorder" },
        BlinkCmpDocCursorLine                = { link = "Visual" },
        BlinkCmpSignatureHelp                = { link = "NormalFloat" },
        BlinkCmpSignatureHelpBorder          = { link = "BlinkCmpMenuBorder" },
        BlinkCmpSignatureHelpActiveParameter = { fg = t.cyan },

        -- Kinds (match nvim config)
        BlinkCmpKindText          = { fg = t.lime },
        BlinkCmpKindMethod        = { fg = t.cyan },
        BlinkCmpKindFunction      = { fg = t.lightblue, bold = true },
        BlinkCmpKindConstructor   = { fg = t.magenta },
        BlinkCmpKindField         = { fg = t.turquoise },
        BlinkCmpKindVariable      = { fg = t.white },
        BlinkCmpKindClass         = { fg = t.pink,      bold = true },
        BlinkCmpKindInterface     = { fg = t.pink },
        BlinkCmpKindModule        = { fg = t.purple },
        BlinkCmpKindProperty      = { fg = t.turquoise },
        BlinkCmpKindUnit          = { fg = t.orange },
        BlinkCmpKindValue         = { fg = t.orange },
        BlinkCmpKindEnum          = { fg = t.pink },
        BlinkCmpKindKeyword       = { fg = t.orange,    bold = true },
        BlinkCmpKindSnippet       = { fg = t.magenta },
        BlinkCmpKindColor         = { fg = t.pink },
        BlinkCmpKindFile          = { fg = t.lightblue },
        BlinkCmpKindReference     = { fg = t.cyan },
        BlinkCmpKindFolder        = { fg = t.lightblue },
        BlinkCmpKindEnumMember    = { fg = t.pink },
        BlinkCmpKindConstant      = { fg = t.pink },
        BlinkCmpKindStruct        = { fg = t.pink,      bold = true },
        BlinkCmpKindEvent         = { fg = t.magenta },
        BlinkCmpKindOperator      = { fg = t.white },
        BlinkCmpKindTypeParameter = { fg = t.pink },
        BlinkCmpKindCopilot       = { fg = t.yellow },
    }

    return highlights
end
return M
