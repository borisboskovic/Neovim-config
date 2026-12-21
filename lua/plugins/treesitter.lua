local languages = {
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

local function map_textobjects(buf)
    local function object(keys, capture)
        vim.keymap.set({ "x", "o" }, keys, function()
            require("nvim-treesitter-textobjects.select").select_textobject(capture, "textobjects")
        end, { buffer = buf, desc = capture })
    end

    object("if", "@function.inner")
    object("af", "@function.outer")
    object("ia", "@parameter.inner")
    object("aa", "@parameter.outer")

    vim.keymap.set({ "n", "x", "o" }, "]m", function()
        require("nvim-treesitter-textobjects.move").goto_next_start("@function.outer", "textobjects")
    end, { buffer = buf, desc = "Next function" })
    vim.keymap.set({ "n", "x", "o" }, "[m", function()
        require("nvim-treesitter-textobjects.move").goto_previous_start("@function.outer", "textobjects")
    end, { buffer = buf, desc = "Previous function" })
end

local function set_folds(buf)
    if vim.b[buf].treesitter_folds then
        for _, win in ipairs(vim.fn.win_findbuf(buf)) do
            vim.wo[win][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
            vim.wo[win][0].foldmethod = "expr"
        end
    end
end

local function start(buf, lang)
    if not pcall(vim.treesitter.start, buf, lang) then
        return false
    end

    if vim.treesitter.query.get(lang, "indents") then
        vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
    if vim.treesitter.query.get(lang, "textobjects") then
        map_textobjects(buf)
    end
    vim.b[buf].treesitter_folds = vim.treesitter.query.get(lang, "folds") ~= nil
    set_folds(buf)
    return true
end

return {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
    dependencies = { "nvim-treesitter/nvim-treesitter-textobjects" },
    config = function()
        local ts = require("nvim-treesitter")
        ts.setup({ install_dir = vim.fs.joinpath(vim.fn.stdpath("data"), "site") })

        -- Share outstanding installs so two buffers never build the same parser twice.
        local pending = {}
        local function install(langs)
            local task = ts.install(langs)
            for _, lang in ipairs(langs) do
                pending[lang] = task
            end
            task:await(vim.schedule_wrap(function(err)
                for _, lang in ipairs(langs) do
                    pending[lang] = nil
                end
                if err then
                    vim.notify(tostring(err), vim.log.levels.ERROR)
                end
            end))
        end

        local installed = ts.get_installed()
        local missing = vim.tbl_filter(function(lang)
            return not vim.list_contains(installed, lang)
        end, languages)
        if #missing > 0 then
            install(missing)
        end

        vim.api.nvim_create_autocmd("FileType", {
            callback = function(args)
                local buf, ft = args.buf, args.match
                if vim.bo[buf].buftype ~= "" then
                    return
                end
                local lang = vim.treesitter.language.get_lang(ft)
                if not lang or start(buf, lang) then
                    return
                end

                if not pending[lang] then
                    local parser = require("nvim-treesitter.parsers")[lang]
                    if not parser or parser.tier == 4 or vim.list_contains(installed, lang) then
                        return
                    end
                    install({ lang })
                end

                pending[lang]:await(vim.schedule_wrap(function(err)
                    if not err and vim.api.nvim_buf_is_loaded(buf) and vim.bo[buf].filetype == ft then
                        start(buf, lang)
                    end
                end))
            end,
        })

        vim.api.nvim_create_autocmd("BufWinEnter", {
            callback = function(args)
                set_folds(args.buf)
            end,
        })
    end,
}
