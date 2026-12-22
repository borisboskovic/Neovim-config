return {
    "nvim-tree/nvim-tree.lua",
    lazy = false,
    dependencies = { "nvim-tree/nvim-web-devicons" },
    keys = {
        { "<leader>pv", "<cmd>NvimTreeFindFileToggle<cr>", desc = "Toggle file tree at current file" },
        { "<M-1>", "<cmd>NvimTreeFindFileToggle<cr>", desc = "Toggle file tree at current file" },
    },
    init = function()
        vim.g.loaded_netrw = 1
        vim.g.loaded_netrwPlugin = 1
    end,
    opts = {
        on_attach = function(buf)
            require("nvim-tree.api").map.on_attach.default(buf)
            vim.keymap.set("n", "<Esc>", "<C-w>p", { buffer = buf, desc = "Previous window", silent = true })
            vim.keymap.del("n", "<C-e>", { buffer = buf })
        end,
        disable_netrw = true,
        view = { number = true, relativenumber = true, width = 40 },
        renderer = {
            root_folder_label = false,
            highlight_git = true,
            indent_markers = { enable = true },
            icons = {
                glyphs = {
                    default = "󰈚",
                    folder = { empty = "", empty_open = "" },
                },
            },
        },
        filters = { git_ignored = false },
        actions = {
            file_popup = { open_win_config = { border = "single" } },
        },
    },
    config = function(_, opts)
        require("nvim-tree").setup(opts)
        local highlights = {
            NvimTreeFolderIcon = "#61aeee",
            NvimTreeIndentMarker = "#2c3037",
            NvimTreeFolderArrowClosed = "#61aeee",
            NvimTreeFolderArrowOpen = "#61aeee",
        }
        for group, fg in pairs(highlights) do
            vim.api.nvim_set_hl(0, group, { fg = fg })
        end
    end,
}
