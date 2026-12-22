local prettier = { "prettierd", "prettier", stop_after_first = true }

local function format()
    require("conform").format()
end

return {
    "stevearc/conform.nvim",
    cmd = "ConformInfo",
    keys = {
        { "<leader>ff", format, desc = "Format buffer" },
        { "<M-C-L>", format, desc = "Format buffer" },
    },
    opts = {
        formatters_by_ft = {
            lua = { "stylua" },
            rust = { "rustfmt" },
            cs = { "csharpier" },
            javascript = prettier,
            javascriptreact = prettier,
            typescript = prettier,
            typescriptreact = prettier,
            html = prettier,
            json = prettier,
            jsonc = prettier,
            yaml = prettier,
            css = prettier,
            markdown = prettier,
        },
        default_format_opts = { lsp_format = "fallback" },
    },
}
