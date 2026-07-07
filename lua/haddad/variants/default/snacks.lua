local M = {}

--- Get extension configuration
--- @param opts haddad.Config
--- @param t haddad.Palette
function M.get(opts, t)
    opts = opts or {}
    local highlights = {
        SnacksNormal = { link = "NormalFloat" },
        SnacksWinBar = { link = "Title" },
        SnacksBackdrop = { fg = "NONE", bg = "NONE" },
        SnacksNormalNC = { link = "NormalFloat" },
        SnacksWinBarNC = { link = "SnacksWinBar" },

        SnacksNotifierDebug = { fg = t.white },
        SnacksNotifierBorderDebug = { fg = t.grey },
        SnacksNotifierIconDebug = { fg = t.grey },
        SnacksNotifierTitleDebug = { fg = t.grey },

        SnacksNotifierError = { link = "SnacksNotifierDebug" },
        SnacksNotifierBorderError = { link = "SnacksNotifierBorderDebug" },
        SnacksNotifierIconError = { fg = t.red },
        SnacksNotifierTitleError = { fg = t.red },

        SnacksNotifierInfo = { link = "SnacksNotifierDebug" },
        SnacksNotifierBorderInfo = { link = "SnacksNotifierBorderDebug" },
        SnacksNotifierIconInfo = { fg = t.blue },
        SnacksNotifierTitleInfo = { fg = t.blue },

        SnacksNotifierTrace = { link = "SnacksNotifierDebug" },
        SnacksNotifierBorderTrace = { link = "SnacksNotifierBorderDebug" },
        SnacksNotifierIconTrace = { fg = t.purple },
        SnacksNotifierTitleTrace = { fg = t.purple },

        SnacksNotifierWarn = { link = "SnacksNotifierDebug" },
        SnacksNotifierBorderWarn = { link = "SnacksNotifierBorderDebug" },
        SnacksNotifierIconWarn = { fg = t.yellow },
        SnacksNotifierTitleWarn = { fg = t.yellow },

        SnacksDashboardNormal = { link = "SnacksNormal" },
        SnacksDashboardDesc = { fg = t.cyan },
        SnacksDashboardFile = { fg = t.cyan },
        SnacksDashboardDir = { fg = t.grey },
        SnacksDashoardFooter = { fg = t.cyan },
        SnacksDashboardHeader = { fg = t.purple },
        SnacksDashboardIcon = { fg = t.blue },
        SnacksDashboardKey = { fg = t.orange },
        SnacksDashboardTerminal = { link = "SnacksNormal" },
        SnacksDashboardSpecial = { link = "Special" },
        SnacksDashboardTitle = { link = "Title" },

        SnacksPickerDir = { fg = t.grey },
        SnacksPickerMatch = { fg = t.cyan },
        SnacksPickerTotals = { fg = t.cyan, bold = true },
        SnacksPickerPrompt = { fg = t.blue, bold = true },
    }

    if opts.borderless_pickers then
        highlights.SnacksPickerBorder = { fg = t.dark_grey, bg = t.dark_grey }
        highlights.SnacksPickerNormal = { bg = t.dark_grey }
        highlights.SnacksPickerBox = { bg = t.dark_grey }
        highlights.SnacksPickerList = { bg = t.dark_grey }
        highlights.SnacksPickerInput = { bg = t.dark_grey }
        highlights.SnacksPickerPreview = { bg = t.dark_grey }
        highlights.SnacksPickerBoxTitle = { fg = t.black, bg = t.blue }
        highlights.SnacksPickerPreviewTitle = { fg = t.black, bg = t.green }
        highlights.SnacksPickerListTitle = { fg = t.black, bg = t.magenta }
        highlights.SnacksPickerInputTitle = { fg = t.black, bg = t.cyan }
    end

    return highlights
end

return M
