return {
    specs = {
        "stevearc/conform.nvim",
        opts = {},
    },
    setup = function()
        vim.keymap.set("n", "<leader>ff", function()
            require("conform").format()
        end)

        require("conform").setup({
            formatters_by_ft = {
                lua = { "stylua" },
                rust = { "rustfmt", lsp_format = "fallback" },
                javascript = { "prettierd", "prettier", stop_after_first = true },
                javascriptreact = { "prettierd", "prettier", stop_after_first = true },
                typescript = { "prettierd", "prettier", stop_after_first = true },
                typescriptreact = { "prettierd", "prettier", stop_after_first = true },
                html = { "prettierd" },
                json = { "prettierd" },
                jsonc = { "prettierd" },
                yaml = { "prettierd" },
                css = { "prettierd" },
                markdown = { "prettierd" },
                cs = { "csharpier" },
            },
            default_format_opts = {
                lsp_format = "fallback",
            },
        })
    end,
}
