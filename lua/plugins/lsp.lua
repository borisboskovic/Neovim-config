-- csharp-ls reports an opaque RPC error when global.json cannot resolve an SDK.
-- Ask dotnet to apply its own roll-forward rules before starting the server.
local function check_sdk(root, on_dir)
    local cwd = root or vim.fn.getcwd()
    local project = vim.fs.root(cwd, "global.json")
    if not project then
        return on_dir(root)
    end
    for _, client in ipairs(vim.lsp.get_clients({ name = "csharp_ls" })) do
        if client.root_dir == root then
            return on_dir(root)
        end
    end

    if vim.fn.executable("dotnet") == 0 then
        vim.notify_once("C# LSP needs dotnet on PATH", vim.log.levels.WARN)
        return
    end

    vim.system(
        { "dotnet", "--version" },
        { cwd = cwd, text = true, env = { DOTNET_CLI_UI_LANGUAGE = "en-US" } },
        vim.schedule_wrap(function(result)
            local output = (result.stderr or "") .. "\n" .. (result.stdout or "")
            local requested = output:match("Requested SDK version:%s*(%S+)")
            if result.code ~= 0 and requested and output:find("A compatible .NET SDK was not found", 1, true) then
                local installed = {}
                for version in output:gmatch("(%d+%.%d+%.%d+[%w.%-]*) %[[^\n]+%]") do
                    table.insert(installed, version)
                end
                local file = vim.fn.fnamemodify(vim.fs.joinpath(project, "global.json"), ":~:.")
                local versions = #installed > 0 and table.concat(installed, ", ") or "none detected"
                local msg = ("C# LSP off. %s requests .NET SDK %s. Found %s."):format(file, requested, versions)
                vim.notify_once(msg, vim.log.levels.WARN)
                return
            end
            on_dir(root)
        end)
    )
end

return {
    "neovim/nvim-lspconfig",
    lazy = false,
    dependencies = {
        { "mason-org/mason.nvim", opts = {} },
        "mason-org/mason-lspconfig.nvim",
        "WhoIsSethDaniel/mason-tool-installer",
        "hrsh7th/cmp-nvim-lsp",
    },
    config = function()
        vim.api.nvim_create_autocmd("LspAttach", {
            callback = function(args)
                local function map(keys, action, desc)
                    vim.keymap.set("n", keys, action, { buffer = args.buf, desc = desc })
                end

                map("<leader>gd", vim.lsp.buf.definition, "Go to definition")
                map("<leader>ca", vim.lsp.buf.code_action, "Code actions")
                map("<M-CR>", vim.lsp.buf.code_action, "Code actions")
                map("<leader>rn", vim.lsp.buf.rename, "Rename symbol")
                map("<F18>", vim.lsp.buf.rename, "Rename symbol")
                map("K", vim.lsp.buf.hover, "Hover documentation")
                map("<C-Q>", vim.lsp.buf.hover, "Hover documentation")
                map("<leader>gr", function()
                    require("telescope.builtin").lsp_references()
                end, "Find references")
                map("<F55>", function() -- Alt+F7
                    require("telescope.builtin").lsp_references()
                end, "Find references")
                map("<leader>ds", function()
                    require("telescope.builtin").lsp_document_symbols()
                end, "Find document symbols")
            end,
        })

        -- Set capabilities before Mason enables the installed servers.
        vim.lsp.config("*", { capabilities = require("cmp_nvim_lsp").default_capabilities() })
        local resolve_root = vim.lsp.config.csharp_ls.root_dir
        vim.lsp.config("csharp_ls", {
            root_dir = function(buf, on_dir)
                resolve_root(buf, function(root)
                    check_sdk(root, on_dir)
                end)
            end,
        })
        require("mason-lspconfig").setup({
            ensure_installed = { "ts_ls", "rust_analyzer", "lua_ls", "csharp_ls" },
            automatic_enable = { exclude = { "stylua" } }, -- Conform runs StyLua on demand.
        })

        require("mason-tool-installer").setup({
            ensure_installed = { "stylua", "prettier", "prettierd", "csharpier", "codelldb" },
        })
    end,
}
