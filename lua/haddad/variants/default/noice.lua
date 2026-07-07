local M = {}

--- Get extension configuration
--- @param opts haddad.Config
--- @param t haddad.Palette
function M.get(opts, t)
    opts = opts or {}
    local highlights = {
        NoiceFormatProgressDone = { fg = t.dark_grey, bg = t.cyan },
        NoiceFormatProgressTodo = { fg = t.grey, bg = t.grey },
        NoiceLspProgressClient = { fg = t.blue },
        NoiceLspProgressSpinner = { fg = t.orange },
        NoiceLspProgressTitle = { fg = t.cyan },
    }

    return highlights
end
return M
