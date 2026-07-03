local M = {}

--- Get extension configuration
--- @param opts haddad.Config
--- @param t haddad.Palette
function M.get(opts, t)
    opts = opts or {}

    local highlights = {
        FzfLuaNormal = { bg = t.dark_grey },
        FzfLuaPreviewNormal = { bg = t.dark_grey },
        FzfLuaBorder = { fg = t.dark_grey, bg = t.dark_grey },
        FzfLuaTitle = { bg = t.blue, fg = t.dark_grey },

        FzfLuaFzfMatch = { fg = t.cyan },
        FzfLuaFzfQuery = { fg = t.blue },
        FzfLuaFzfPrompt = { fg = t.white },
        FzfLuaFzfGutter = { bg = t.dark_grey },
        FzfLuaFzfPointer = { fg = t.pink },
        FzfLuaFzfHeader = { fg = t.purple },
        FzfLuaFzfInfo = { fg = t.cyan },
    }

    if not opts.borderless_pickers then
        highlights.FzfLuaNormal.bg = t.black
        highlights.FzfLuaPreviewNormal.bg = t.black
        highlights.FzfLuaBorder = { link = "FloatBorder" }
        highlights.FzfLuaTitle = { link = "FloatTitle" }
    end

    return highlights
end

return M
