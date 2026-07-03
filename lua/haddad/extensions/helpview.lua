local M = {}

--- Get extension configuration
--- @param opts haddad.Config
--- @param t haddad.Palette
function M.get(opts, t)
    opts = opts or {}
    local highlights = {
        HelpviewTitle = { fg = t.orange, bg = t.dark_grey, bold = true },
        HelpviewHeading1 = { fg = t.cyan, bg = t.dark_grey, bold = true },
        HelpviewHeading2 = { fg = t.blue, bg = t.dark_grey, bold = true },
        HelpviewHeading3 = { fg = t.purple, bg = t.dark_grey, bold = true },
        HelpviewHeading4 = { fg = t.magenta, bg = t.dark_grey, bold = true },

        HelpviewCode = { bg = t.dark_grey },
        HelpviewInlineCode = { link = "HelpviewCode" },
        HelpviewCodeLanguage = { fg = t.grey, bg = t.dark_grey, italic = true },

        HelpviewTaglink = { fg = t.blue },
        HelpviewOptionlink = { fg = t.cyan },
        HelpviewMentionlink = { fg = t.cyan, underline = true },
    }

    for i = 1, 10 do
        highlights["HelpviewGradient" .. i] = { fg = t.dark_grey }
    end

    return highlights
end
return M
