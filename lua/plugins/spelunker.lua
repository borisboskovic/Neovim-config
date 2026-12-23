-- The purpose of this function is to use Telescope picker instead of the default one
local function correct(all)
    if vim.fn["spelunker#toggle#is_enabled"]() == 0 or not vim.bo.modifiable then
        return
    end
    if vim.bo.readonly and vim.g.enable_spelunker_vim_on_readonly == 0 then
        return
    end

    local word = vim.fn["spelunker#words#search_target_word"]()
    if word == "" then
        return vim.notify("No word under the cursor")
    end
    local suggestions = vim.fn.spellsuggest(word, vim.g.spelunker_max_suggest_words)
    local choices = vim.fn["spelunker#words#format_spell_suggest_list"](suggestions, word)[2]
    if #choices == 0 then
        return vim.notify("No spelling suggestions for " .. word)
    end

    local buf, pos = vim.api.nvim_get_current_buf(), vim.api.nvim_win_get_cursor(0)
    local tick = vim.api.nvim_buf_get_changedtick(buf)
    local actions = require("telescope.actions")
    local opts = require("telescope.themes").get_dropdown({ previewer = false, initial_mode = "normal" })
    local picker = require("telescope.pickers").new(opts, {
        prompt_title = (all and "Correct all: " or "Correct: ") .. word,
        finder = require("telescope.finders").new_table({ results = choices }),
        sorter = require("telescope.config").values.generic_sorter(opts),
        attach_mappings = function(prompt)
            actions.select_default:replace(function()
                local entry = require("telescope.actions.state").get_selected_entry()
                if not entry then
                    return
                end
                actions.close(prompt)
                if vim.api.nvim_get_current_buf() ~= buf or vim.api.nvim_buf_get_changedtick(buf) ~= tick then
                    return vim.notify("Buffer changed. Try the correction again.", vim.log.levels.WARN)
                end
                vim.api.nvim_win_set_cursor(0, pos)
                vim.fn["spelunker#words#replace_word"](word, entry.value, all and 1 or 0)
            end)
            return true
        end,
    })
    picker:find()
end

return {
    "kamykn/spelunker.vim",
    init = function()
        -- Check visible words on CursorHold instead of scanning the file on every save.
        vim.g.spelunker_check_type = 2
    end,
    config = function()
        vim.keymap.set("n", "Zl", function()
            correct(false)
        end, { desc = "Choose spelling correction" })
        vim.keymap.set("n", "ZL", function()
            correct(true)
        end, { desc = "Choose spelling correction for the whole buffer" })
    end,
}
