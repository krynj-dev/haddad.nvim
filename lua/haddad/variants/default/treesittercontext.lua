local M = {}

--- Get extension configuration
--- @param opts haddad.Config
--- @param t haddad.Palette
function M.get(opts, t)
    opts = opts or {}
    local highlights = {
        TreeSitterContext = { bg = t.dark_grey },
        TreeSitterContextLineNumber = { fg = t.grey },
    }
    return highlights
end
return M
