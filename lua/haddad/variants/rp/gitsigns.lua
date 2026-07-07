local M = {}

--- Get extension configuration
--- @param opts haddad.Config
--- @param t haddad.Palette
function M.get(opts, t)
    opts = opts or {}
    local highlights = {
        -- Sign column indicators (match nvim config)
        GitSignsAdd              = { fg = t.green },
        GitSignsChange           = { fg = t.lightblue },
        GitSignsDelete           = { fg = t.red },
        GitSignsCurrentLineBlame = { fg = t.lime },

        -- Line-level diff (link to base diff groups)
        GitSignsAddLn    = { link = "DiffAdd" },
        GitSignsChangeLn = { link = "DiffChange" },
        GitSignsDeleteLn = { link = "DiffDelete" },

        -- Inline word-level diff (subtle dark background)
        GitSignsAddInline    = { bg = t.dark_grey },
        GitSignsChangeInline = { bg = t.dark_grey },
        GitSignsDeleteInline = { bg = t.dark_grey },
    }

    return highlights
end
return M
