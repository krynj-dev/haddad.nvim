local M = {}

--- Get extension configuration
--- @param opts haddad.Config
--- @param t haddad.Palette
function M.get(opts, t)
    opts = opts or {}
    local highlights = {
        IblIndent = { fg = t.dark_grey },
        IblScope = { fg = t.grey },
    }

    return highlights
end
return M
