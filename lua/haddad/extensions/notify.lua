local M = {}

--- Get extension configuration
--- @param opts haddad.Config
--- @param t haddad.Palette
function M.get(opts, t)
    opts = opts or {}
    local highlights = {
        NotifyDEBUGBody = { fg = t.white },
        NotifyDEBUGBorder = { fg = t.grey },
        NotifyDEBUGIcon = { fg = t.grey },
        NotifyDEBUGTitle = { fg = t.grey },
        NotifyERRORBody = { fg = t.white },
        NotifyERRORBorder = { fg = t.grey },
        NotifyERRORIcon = { fg = t.red },
        NotifyERRORTitle = { fg = t.pink },
        NotifyINFOBody = { fg = t.white },
        NotifyINFOBorder = { fg = t.grey },
        NotifyINFOIcon = { fg = t.green },
        NotifyINFOTitle = { fg = t.cyan },
        NotifyTRACEBorder = { fg = t.grey },
        NotifyTRACEIcon = { fg = t.purple },
        NotifyTRACETitle = { fg = t.magenta },
        NotifyWARNBody = { fg = t.white },
        NotifyWARNBorder = { fg = t.grey },
        NotifyWARNIcon = { fg = t.orange },
        NotifyWARNTitle = { fg = t.yellow },
        NotifyBackground = { bg = t.black },
    }

    if opts.transparent then
        highlights.NotifyBackground = { bg = "#000000" }
    end

    return highlights
end
return M
