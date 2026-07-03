local M = {}

--- Get extension configuration
--- @param opts haddad.Config
--- @param t haddad.Palette
function M.get(opts, t)
    opts = opts or {}
    local highlights = {
        DapUINormal = { fg = t.white, bg = t.black },
        DapUIVariable = { fg = t.white, bg = t.black },
        DapUIScope = { fg = t.white },
        DapUIType = { fg = t.purple },
        DapUIValue = { fg = t.white, bg = t.black },
        DapUIModifiedValue = { fg = t.blue },
        DapUIDecoration = { fg = t.white },
        DapUIThread = { fg = t.white },
        DapUIStoppedThread = { fg = t.blue },
        DapUIFrameName = { fg = t.white, bg = t.black },
        DapUISource = { fg = t.cyan },
        DapUILineNumber = { fg = t.orange },
        DapUIFloatNormal = { fg = t.white, bg = t.black },
        DapUIFloatBorder = { fg = t.grey },
        DapUIWatchesEmpty = { fg = t.cyan },
        DapUIWatchesValue = { fg = t.green },
        DapUIWatchesError = { fg = t.red },
        DapUIBreakpointsPath = { fg = t.blue },
        DapUIBreakpointsInfo = { fg = t.magenta },
        DapUIBreakpointsCurrentLine = { fg = t.pink },
        DapUIBreakpointsLine = { fg = t.blue },
        DapUIBreakpointsDisabledLine = { fg = t.grey, italic = opts.italic_comments },
        DapUICurrentFrameName = { fg = t.grey },
        DapUIStepOver = { fg = t.cyan },
        DapUIStepInto = { fg = t.cyan },
        DapUIStepBack = { fg = t.cyan },
        DapUIStepOut = { fg = t.cyan },
        DapUIStop = { fg = t.red },
        DapUIPlayPause = { fg = t.green },
        DapUIRestart = { fg = t.orange },
        DapUIUnavailable = { fg = t.grey, italic = opts.italic_comments },
        DapUIWinSelect = { fg = t.pink },
        DapUIEndofBuffer = { fg = t.black },
    }
    return highlights
end

return M
