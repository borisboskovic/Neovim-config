-- Prettier daemon
-- install using mason-tool-installer (recommended)
-- or alternatively install using "npm install -g @fsouza/prettierd"
local prettierd_formatter = function()
    return {
        exe = "prettierd",
        args = { vim.api.nvim_buf_get_name(0) },
        stdin = true,
    }
end

-- ckipp01/stylua-nvim is a thin wrapper around stylua
-- install using mason-tool-installer (recommended)
-- or alternatively install using "cargo install stylua"
local lua_formatter = function()
    return require("stylua-nvim").format_file()
end

local rust_formatter = function()
    return { exe = "rustfmt" }
end

return {
    specs = {
        "mhartington/formatter.nvim",
        dependencies = { "ckipp01/stylua-nvim" },
        build = "cargo install stylua",
    },
    setup = function()
        local formatter = require("formatter")

        formatter.setup({
            filetype = {
                javascript = prettierd_formatter,
                javascriptreact = prettierd_formatter,
                typescript = prettierd_formatter,
                typescriptreact = prettierd_formatter,
                json = prettierd_formatter,
                jsonc = prettierd_formatter,
                yaml = prettierd_formatter,
                html = prettierd_formatter,

                lua = lua_formatter,

                rust = rust_formatter,

                -- Format with LSP by default
                -- TODO: Add after minimal LSP configuration is added
            },
        })

        vim.keymap.set("n", "<leader>ff", ":Format<CR>")
    end,
}
