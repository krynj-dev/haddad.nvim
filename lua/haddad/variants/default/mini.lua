local M = {}

--- Get extension configuration
--- @param opts haddad.Config
--- @param t haddad.Palette
function M.get(opts, t)
    opts = opts or {}
    local highlights = {
        MiniAnimateCursor = { reverse = true, nocombine = true },
        MiniAnimateNormalFloat = { link = "NormalFloat" },

        MiniClueBorder = { link = "FloatBorder" },
        MiniClueDescGroup = { link = "DiagnosticFloatingWarn" },
        MiniClueDescSingle = { link = "NormalFloat" },
        MiniClueNextKey = { fg = t.green },
        MiniClueNextKeyWithPostkeys = { link = "DiagnosticFloatingError" },
        MiniClueSeparator = { link = "DiagnosticFloatingInfo" },
        MiniClueTitle = { link = "FloatTitle" },

        MiniCompletionActiveParameter = { underline = true },

        MiniCursorword = { underline = true },
        MiniCursorwordCurrent = { underline = true },

        MiniDepsChangeAdded = { fg = t.green },
        MiniDepsChangeRemoved = { fg = t.red },
        MiniDepsHint = { link = "DiagnosticHint" },
        MiniDepsInfo = { link = "DiagnosticInfo" },
        MiniDepsMsgBreaking = { link = "DiagnosticWarn" },
        MiniDepsPlaceholder = { link = "Comment" },
        MiniDepsTitle = { link = "Title" },
        MiniDepsTitleError = { link = "ErrorMsg" },
        MiniDepsTitleSame = { link = "Boolean" },
        MiniDepsTitleUpdate = { link = "String" },

        MiniDiffOverAdd = { bg = t.dark_grey },
        MiniDiffOverChange = { bg = t.dark_grey },
        MiniDiffOverContext = { bg = t.dark_grey },
        MiniDiffOverDelete = { bg = t.dark_grey },
        MiniDiffSignAdd = { fg = t.green },
        MiniDiffSignChange = { fg = t.orange },
        MiniDiffSignDelete = { fg = t.red },

        MiniFilesBorder = { fg = t.grey },
        MiniFilesBorderModified = { fg = t.pink },
        MiniFilesCursorLine = { link = "CursorLine" },
        MiniFilesDirectory = { fg = t.blue },
        MiniFilesFile = { fg = t.white },
        MiniFilesNormal = { link = "NormalFloat" },
        MiniFilesTitle = { fg = t.cyan },
        MiniFilesTitleFocused = { fg = t.cyan },

        MiniHipatternsFixme = { fg = t.black, bg = t.red, bold = true },
        MiniHipatternsHack = { fg = t.black, bg = t.yellow, bold = true },
        MiniHipatternsNote = { fg = t.black, bg = t.blue, bold = true },
        MiniHipatternsTodo = { fg = t.black, bg = t.cyan, bold = true },

        MiniIconsAzure = { fg = t.cyan },
        MiniIconsBlue = { fg = t.blue },
        MiniIconsCyan = { fg = t.cyan },
        MiniIconsGreen = { fg = t.green },
        MiniIconsGrey = { fg = t.white },
        MiniIconsOrange = { fg = t.orange },
        MiniIconsPurple = { fg = t.purple },
        MiniIconsRed = { fg = t.red },
        MiniIconsYellow = { fg = t.yellow },

        MiniIndentscopeSymbol = { fg = t.grey },
        MiniIndentscopeSymbolOff = { fg = t.yellow },

        MiniJump = { link = "SpellRare" },

        MiniJump2dDim = { fg = t.grey },
        MiniJump2dSpot = { fg = t.orange, bold = true, nocombine = true },
        MiniJump2dSpotAhead = { fg = t.cyan, bg = t.black, nocombine = true },
        MiniJump2dSpotUnique = { fg = t.yellow, bold = true, nocombine = true },

        MiniMapNormal = { link = "NormalFloat" },
        MiniMapSymbolCount = { link = "Special" },
        MiniMapSymbolLine = { fg = t.cyan },
        MiniMapSymbolView = { fg = t.blue },

        MiniNotifyBorder = { link = "FloatBorder" },
        MiniNotifyNormal = { link = "NormalFloat" },
        MiniNotifyTitle = { link = "FloatTitle" },

        MiniOperatorsExchangeFrom = { link = "IncSearch" },

        MiniPickBorder = { link = "FloatBorder" },
        MiniPickBorderBusy = { link = "DiagnosticFloatingWarn" },
        MiniPickBorderText = { link = "FloatTitle" },
        MiniPickIconDirectory = { link = "Directory" },
        MiniPickIconFile = { link = "MiniPickNormal" },
        MiniPickHeader = { link = "DiagnosticFloatingHint" },
        MiniPickMatchCurrent = { link = "CursorLine" },
        MiniPickMatchMarked = { bg = t.grey },
        MiniPickMatchRanges = { fg = t.orange },
        MiniPickNormal = { link = "NormalFloat" },
        MiniPickPreviewLine = { link = "CursorLine" },
        MiniPickPreviewRegion = { link = "IncSearch" },
        MiniPickPrompt = { link = "DiagnosticFloatingInfo" },

        MiniStarterCurrent = { nocombine = true },
        MiniStarterFooter = { link = "Comment" },
        MiniStarterHeader = { fg = t.cyan },
        MiniStarterInactive = { link = "Comment" },
        MiniStarterItem = { link = "Normal" },
        MiniStarterItemBullet = { link = "Delimiter" },
        MiniStarterItemPrefix = { link = "WarningMsg" },
        MiniStarterSection = { fg = t.blue },
        MiniStarterQuery = { link = "MoreMsg" },

        MiniStatuslineDevinfo = { link = "StatusLine" },
        MiniStatuslineFileinfo = { link = "MiniStatuslineDevinfo" },
        MiniStatuslineFilename = { link = "StatusLineNC" },
        MiniStatuslineInactive = { link = "StatusLineNC" },
        MiniStatuslineModeCommand = { fg = t.black, bg = t.yellow, bold = true },
        MiniStatuslineModeInsert = { fg = t.black, bg = t.green, bold = true },
        MiniStatuslineModeNormal = { fg = t.black, bg = t.blue, bold = true },
        MiniStatuslineModeOther = { fg = t.black, bg = t.cyan, bold = true },
        MiniStatuslineModeReplace = { fg = t.black, bg = t.red, bold = true },
        MiniStatuslineModeVisual = { fg = t.black, bg = t.magenta, bold = true },

        MiniSurround = { link = "IncSearch" },

        MiniTablineCurrent = { fg = t.white, bg = t.grey, bold = true },
        MiniTablineFill = { link = "TabLineFill" },
        MiniTablineHidden = { fg = t.grey, bg = t.black },
        MiniTablineModifiedCurrent = { fg = t.grey, bg = t.white, bold = true },
        MiniTablineModifiedHidden = { fg = t.black, bg = t.grey },
        MiniTablineModifiedVisible = { fg = t.grey, bg = t.white },
        MiniTablineTabpagesection = { link = "Search" },
        MiniTablineVisible = { fg = t.white, bg = t.grey },

        MiniTestEmphasis = { bold = true },
        MiniTestFail = { fg = t.red, bold = true },
        MiniTestPass = { fg = t.green, bold = true },

        MiniTrailspace = { bg = t.red },
    }

    return highlights
end
return M
