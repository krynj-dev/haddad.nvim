local M = {}

--- Get extension configuration
--- @param opts haddad.Config
--- @param t haddad.Palette
function M.get(opts, t)
    opts = opts or {}
    local highlights = {
        HopNextKey = { fg = t.magenta, bg = t.dark_grey, bold = true },
        HopNextKey1 = { fg = t.cyan, bg = t.dark_grey, bold = true },
        HopNextKey2 = { fg = t.cyan, bg = t.dark_grey, bold = true },
        HopUnmatched = { fg = t.grey },
        HopPreview = { fg = t.white, bg = t.grey },
    }
    return highlights
end
return M
