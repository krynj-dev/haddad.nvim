local M = {}

--- Get extension configuration
--- @param opts haddad.Config
--- @param t haddad.Palette
function M.get(opts, t)
    opts = opts or {}
    local highlights = {
        GrappleTitle = { fg = t.pink },
        GrappleFooter = { fg = t.grey },
        GrappleBorder = { fg = t.cyan },
    }

    -- Inherit borderless theme from telescope (if enabled)
    if opts.borderless_pickers then
        highlights.GrappleNormal = { bg = t.dark_grey }
        highlights.GrappleBorder = { fg = t.dark_grey, bg = t.dark_grey }
        highlights.GrappleTitle = { fg = t.dark_grey, bg = t.cyan }
    end

    return highlights
end
return M
