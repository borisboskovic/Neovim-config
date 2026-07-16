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

        -- Set LSP key mappings
        vim.api.nvim_create_autocmd("LspAttach", {
            callback = function(args)
                local map = function(keys, func, desc)
                    vim.keymap.set("n", keys, func, { buffer = args.buf, desc = desc })
                end

                map("<leader>gd", vim.lsp.buf.definition, "[G]o to [D]efinition")
                map("<leader>gr", vim.lsp.buf.references, "[G]o to [R]eferences")
                map("<leader>ca", vim.lsp.buf.code_actions, "[C]ode [A]ctions")
                map("<leader>rn", vim.lsp.buf.rename, "[R]ename")
                map("K", vim.lsp.buf.hover, "Hover Documentation")
            end,
        })
    end,
}
