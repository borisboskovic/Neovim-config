-- https://github.com/nvim-treesitter/nvim-treesitter/blob/main/doc/nvim-treesitter.txt
-- https://github.com/nvim-treesitter/nvim-treesitter/blob/main/SUPPORTED_LANGUAGES.md

local preinstalled_languages = {
    "bash",
    "c_sharp",
    "dockerfile",
    "gitcommit",
    "gitignore",
    "javascript",
    "json",
    "lua",
    "markdown",
    "rust",
    "toml",
    "typescript",
}

local excluded_languages = {
    "NvimTree",
    "lazy",
    "lazy_backdrop",
    "mason",
    "mason_backdrop",
    "directory",
    "startuptime",
}

-- Check if the language is in excluded list
function should_install(language)
    for _, v in pairs(excluded_languages) do
        if v == language then
            return false
        end
    end

    return true
end

return {
    specs = {
        "nvim-treesitter/nvim-treesitter",
        lazy = false,
        build = {
            function()
                local result = vim.system(
                    { "cargo", "install", "--locked", "--no-default-features", "tree-sitter-cli" },
                    { text = true }
                ):wait()
                if result.code ~= 0 then
                    error("Cargo could not install tree-sitter-cli:\n" .. result.stderr)
                end
            end,
            ":TSUpdate",
        },
        dependencies = {
            "nvim-treesitter/nvim-treesitter-textobjects",
        },
    },
    setup = function()
        local treesitter = require("nvim-treesitter")

        treesitter.setup({
            install_dir = vim.fs.joinpath(vim.fn.stdpath("data"), "site"),
        })

        treesitter.install(preinstalled_languages)

        -- AutoInstall support for newly detected languages
        vim.api.nvim_create_autocmd("FileType", {
            callback = function(args)
                local file_type = vim.bo[args.buf].filetype
                local language = vim.treesitter.language.get_lang(file_type) or file_type

                if not should_install(language) then
                    return
                end

                treesitter.install({ language })

                -- Start treesitter / enable highlighting
                pcall(vim.treesitter.start, args.buf, language)

                -- folds, provided by Neovim
                vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
                vim.wo.foldmethod = "expr"
                vim.wo.foldlevel = 99
                vim.opt.foldlevelstart = 99
                -- indentation, provided by nvim-treesitter
                vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
            end,
        })
    end,
}
