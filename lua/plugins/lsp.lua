return {
    specs = {
        "neovim/nvim-lspconfig",
        event = "User FilePost",
        dependencies = {
            { "williamboman/mason.nvim", config = true },
            "williamboman/mason-lspconfig.nvim",
            -- Used to install non LSP packages
            "WhoIsSethDaniel/mason-tool-installer",
            "nvim-telescope/telescope.nvim",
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
                "prettier",
                "prettierd",
                "csharpier",
            },
        })

        -- Set LSP key mappings
        vim.api.nvim_create_autocmd("LspAttach", {
            callback = function(args)
                local map = function(keys, func, desc)
                    vim.keymap.set("n", keys, func, { buffer = args.buf, desc = desc })
                end

                map("<leader>gd", vim.lsp.buf.definition, "[G]o to [D]efinition")
                map("<leader>ca", vim.lsp.buf.code_action, "[C]ode [A]ctions")
                map("<leader>rn", vim.lsp.buf.rename, "[R]ename")
                map("K", vim.lsp.buf.hover, "Hover Documentation")

                -- Keybindings using telescope
                local telescope = require("telescope.builtin")
                map("<leader>gr", telescope.lsp_references, "[G]oto [R]eferences")
                map("<leader>ds", telescope.lsp_document_symbols, "[D]ocument [S]ymbols")

                -- Alternatives (Not using telescope)
                -- map("<leader>gr", vim.lsp.buf.references, "[G]o to [R]eferences")
            end,
        })
    end,
}
