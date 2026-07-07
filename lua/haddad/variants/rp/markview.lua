local M = {}

--- Get extension configuration
--- @param opts haddad.Config
--- @param t haddad.Palette
function M.get(opts, t)
    opts = opts or {}
    local highlights = {
        MarkviewHeading1 = { fg = t.orange, bg = t.dark_grey, bold = true },
        MarkviewHeading2 = { fg = t.cyan, bg = t.dark_grey, bold = true },
        MarkviewHeading3 = { fg = t.blue, bg = t.dark_grey, bold = true },
        MarkviewHeading4 = { fg = t.purple, bg = t.dark_grey, bold = true },
        MarkviewHeading5 = { fg = t.magenta, bg = t.dark_grey, bold = true },
        MarkviewHeading6 = { fg = t.green, bg = t.dark_grey, bold = true },

        MarkviewHeading1Sign = { fg = t.orange },
        MarkviewHeading2Sign = { fg = t.cyan },
        MarkviewHeading3Sign = { fg = t.blue },
        MarkviewHeading4Sign = { fg = t.purple },
        MarkviewHeading5Sign = { fg = t.magenta },
        MarkviewHeading6Sign = { fg = t.green },

        MarkviewBlockQuoteDefault = { link = "Comment" },
        MarkviewBlockQuoteOk = { fg = t.green },
        MarkviewBlockQuoteWarn = { fg = t.yellow },
        MarkviewBlockQuoteError = { fg = t.red },
        MarkviewBlockQuoteNote = { fg = t.blue },
        MarkviewBlockQuoteSpecial = { fg = t.cyan },

        MarkviewCode = { bg = t.dark_grey },
        MarkviewInlineCode = { fg = t.pink, bg = t.dark_grey },

        MarkviewTableBorder = { fg = t.grey },
        MarkviewTableAlignLeft = { fg = t.green },
        MarkviewTableAlignCenter = { fg = t.blue },
        MarkviewTableAlignRight = { fg = t.purple },
    }

    for i = 1, 10 do
        highlights["MarkviewGradient" .. i] = { fg = t.dark_grey }
    end

    return highlights
end
return M
