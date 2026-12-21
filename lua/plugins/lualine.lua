local function mode_color()
    local mode = vim.api.nvim_get_mode().mode
    if mode == "n" then
        return { bg = "#61aeee", separator = "#61aeee" }
    elseif mode == "i" then
        return { bg = "#98C379" }
    end
end

local function git_diff()
    local status = vim.b.gitsigns_status_dict
    if status then
        return { added = status.added, modified = status.changed, removed = status.removed }
    end
end

return {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
        options = {
            globalstatus = true,
            icons_enabled = true,
            theme = "auto",
            component_separators = { left = "", right = "" },
            section_separators = { left = "", right = "" },
        },
        sections = {
            lualine_a = {
                { "mode", icon = "", color = mode_color, separator = { right = "" } },
            },
            lualine_b = {
                { "branch", icon = "" },
                { "diff", source = git_diff },
            },
            lualine_c = {
                { "filetype", separator = "", icon_only = true, padding = { left = 1, right = 0 } },
                { "filename", padding = { left = 0 } },
                "diagnostics",
            },
            lualine_x = { "encoding", "fileformat", "filetype", "lsp_status" },
            lualine_z = {
                { "location", color = mode_color, separator = { left = "" } },
            },
        },
    },
}
