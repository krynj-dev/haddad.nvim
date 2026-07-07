local M = {}

--- Get extension configuration
--- @param opts haddad.Config
--- @param t haddad.Palette
function M.get(opts, t)
    opts = opts or {}
    local highlights = {
        RenderMarkdownH1 = { fg = t.orange, bold = true },
        RenderMarkdownH2 = { fg = t.cyan, bold = true },
        RenderMarkdownH3 = { fg = t.blue, bold = true },
        RenderMarkdownH4 = { fg = t.purple, bold = true },
        RenderMarkdownH5 = { fg = t.magenta, bold = true },
        RenderMarkdownH6 = { fg = t.green, bold = true },

        RenderMarkdownH1Bg = { bg = t.dark_grey },
        RenderMarkdownH2Bg = { bg = t.dark_grey },
        RenderMarkdownH3Bg = { bg = t.dark_grey },
        RenderMarkdownH4Bg = { bg = t.dark_grey },
        RenderMarkdownH5Bg = { bg = t.dark_grey },
        RenderMarkdownH6Bg = { bg = t.dark_grey },

        RenderMarkdownQuote = { fg = t.grey },
        RenderMarkdownQuote1 = { fg = t.dark_grey },
        RenderMarkdownQuote2 = { fg = t.dark_grey },
        RenderMarkdownQuote3 = { fg = t.dark_grey },
        RenderMarkdownQuote4 = { fg = t.dark_grey },
        RenderMarkdownQuote5 = { fg = t.dark_grey },
        RenderMarkdownQuote6 = { fg = t.grey },

        RenderMarkdownCode = { bg = t.dark_grey },
        RenderMarkdownBullet = { fg = t.grey },
        RenderMarkdownDash = { fg = t.grey },
        RenderMarkdownLink = { link = "@markup.link.label.markdown_inline" },
        RenderMarkdownMath = { link = "@markup.math" },
        RenderMarkdownTodo = { fg = t.orange },
        RenderMarkdownTableHead = { fg = t.grey },
        RenderMarkdownTableRow = { fg = t.dark_grey },
        RenderMarkdownTableFill = { link = "Conceal" },
        RenderMarkdownSuccess = { fg = t.green },
        RenderMarkdownInfo = { fg = t.blue },
        RenderMarkdownHint = { fg = t.cyan },
        RenderMarkdownWarn = { fg = t.orange },
        RenderMarkdownError = { fg = t.red },
    }
    return highlights
end
return M
