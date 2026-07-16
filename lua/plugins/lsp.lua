return {
    specs = {
        "neovim/nvim-lspconfig",
        dependencies = {
            { "williamboman/mason.nvim", config = true },
            "williamboman/mason-lspconfig.nvim",
            -- Used to install non LSP packages
            "WhoIsSethDaniel/mason-tool-installer",
        },
    },
    setup = function()
        local servers = {
            ts_ls = {},
            rust_analyzer = {},
        }

        require("mason-lspconfig").setup({
            ensure_installed = vim.tbl_keys(servers),
        })

        require("mason-tool-installer").setup({
            ensure_installed = {
                "stylua",
                "prettierd",
            },
        })

        vim.keymap.set("n", "<F2>", function()
            vim.diagnostic.jump({ count = 1, float = true })
        end)
        vim.keymap.set("n", "<F14>", function()
            vim.diagnostic.jump({ count = -1, float = true })
        end)
    end,
}
