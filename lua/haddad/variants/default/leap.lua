local M = {}

--- Get extension configuration
--- @param opts haddad.Config
--- @param t haddad.Palette
function M.get(opts, t)
    opts = opts or {}
    local highlights = {
        LeapMatch = { fg = t.white, bg = t.magenta },
        LeapLabelPrimary = { fg = t.blue, bg = t.black, bold = true },
        LeapLabelSecondary = { fg = t.green, bg = t.black },
        LeapBackdrop = { fg = t.grey },
    }

    return highlights
end
return M
