-- Use Cargo's artifact paths so workspace builds and custom target directories work.
local function executables(output, tests)
    local targets = {}
    for line in output:gmatch("[^\n]+") do
        local ok, msg = pcall(vim.json.decode, line)
        if ok and type(msg) == "table" and msg.reason == "compiler-artifact" and type(msg.executable) == "string" then
            if (tests and msg.profile.test) or (not tests and msg.target.kind[1] == "bin") then
                table.insert(targets, msg.executable)
            end
        end
    end
    return targets
end

local function build(config, launch)
    if not config.cargo then
        return launch(config)
    end
    if not config.cwd then
        return vim.notify("Rust debugging needs a Cargo.toml above the current file", vim.log.levels.WARN)
    end
    if vim.fn.executable("cargo") == 0 then
        return vim.notify("Rust debugging needs cargo on PATH", vim.log.levels.ERROR)
    end
    if vim.fn.executable("codelldb") == 0 then
        return vim.notify("CodeLLDB is missing. Run :MasonInstall codelldb", vim.log.levels.ERROR)
    end

    local tests = config.cargo == "test"
    config.cargo = nil
    local cmd = tests and { "cargo", "test", "--no-run" } or { "cargo", "build" }
    table.insert(cmd, "--message-format=json-render-diagnostics")
    vim.notify("Building " .. config.name .. "…")
    local function on_build(result)
        if result.code ~= 0 then
            return vim.notify(result.stderr, vim.log.levels.ERROR)
        end

        local function start(path)
            if path then
                config.program = path
                launch(config)
            end
        end
        local targets = executables(result.stdout, tests)
        if #targets == 0 then
            local hint = tests and "No test executables found" or "No binary found. Use Space dt to debug tests"
            vim.notify(hint, vim.log.levels.WARN)
        elseif #targets == 1 then
            start(targets[1])
        else
            vim.ui.select(targets, { prompt = "Debug target", format_item = vim.fs.basename }, start)
        end
    end
    vim.system(cmd, { cwd = config.cwd, text = true }, vim.schedule_wrap(on_build))
end

local function list_breakpoints()
    require("dap").list_breakpoints()
    if vim.fn.getqflist({ size = 0 }).size == 0 then
        return vim.notify("No breakpoints set")
    end
    require("trouble").open({ mode = "qflist", focus = true, auto_close = true })
end

-- Keep an existing breakpoint list current without replacing other quickfix results.
local function update_breakpoints(action)
    return function()
        local dap = require("dap")
        dap[action]()
        if vim.fn.getqflist({ title = 0 }).title == "DAP Breakpoints" then
            dap.list_breakpoints()
            if package.loaded.trouble then
                require("trouble").refresh("qflist")
            end
        end
    end
end

local toggle_breakpoint = update_breakpoints("toggle_breakpoint")

local function start_debugging()
    local dap = require("dap")
    if dap.session() then
        return vim.notify("Debug session already active")
    end
    dap.continue()
end

local function resume_debugging()
    local dap = require("dap")
    local session = dap.session()
    if not session then
        return vim.notify("No debug session. Press Shift-F9 to start")
    end
    if session.stopped_thread_id then
        dap.continue()
    end
end

local function rust_config(mode)
    return {
        name = mode == "test" and "Rust tests" or "Rust binary",
        type = "codelldb",
        request = "launch",
        sourceLanguages = { "rust" },
        cargo = mode,
        cwd = function()
            return vim.fs.root(0, "Cargo.toml")
        end,
    }
end

return {
    "mfussenegger/nvim-dap",
    cmd = { "DapContinue", "DapToggleBreakpoint", "DapNew" },
    keys = {
        { "<leader>db", toggle_breakpoint, ft = "rust", desc = "Toggle breakpoint" },
        { "<C-F8>", toggle_breakpoint, ft = "rust", desc = "Toggle breakpoint" },
        { "<F32>", toggle_breakpoint, ft = "rust", desc = "Toggle breakpoint" },
        { "<leader>dl", list_breakpoints, ft = "rust", desc = "List breakpoints in Trouble" },
        { "<C-S-F8>", list_breakpoints, ft = "rust", desc = "List breakpoints in Trouble" },
        { "<F44>", list_breakpoints, ft = "rust", desc = "List breakpoints in Trouble" },
        { "<leader>dB", update_breakpoints("clear_breakpoints"), ft = "rust", desc = "Clear all breakpoints" },
        { "<leader>dc", "<cmd>DapContinue<cr>", ft = "rust", desc = "Debug or continue" },
        { "<S-F9>", start_debugging, ft = "rust", desc = "Start debugging" },
        { "<F21>", start_debugging, ft = "rust", desc = "Start debugging" },
        { "<F9>", resume_debugging, ft = "rust", desc = "Resume debugging" },
        { "<F8>", "<cmd>DapStepOver<cr>", ft = "rust", desc = "Step over" },
        { "<F7>", "<cmd>DapStepInto<cr>", ft = "rust", desc = "Step into" },
        { "<F20>", "<cmd>DapStepOut<cr>", ft = "rust", desc = "Step out" },
        { "<S-F8>", "<cmd>DapStepOut<cr>", ft = "rust", desc = "Step out" },
        { "<leader>dx", "<cmd>DapTerminate<cr>", ft = "rust", desc = "Stop debugging" },
        { "<leader>dr", "<cmd>DapToggleRepl<cr>", ft = "rust", desc = "Toggle debug console" },
        {
            "<leader>dh",
            function()
                require("dap.ui.widgets").hover()
            end,
            ft = "rust",
            desc = "Inspect value",
        },
        {
            "<leader>dt",
            function()
                require("dap").run(rust_config("test"))
            end,
            ft = "rust",
            desc = "Debug Rust tests",
        },
    },
    config = function()
        local dap = require("dap")
        vim.fn.sign_define("DapBreakpoint", { text = "●", texthl = "DiagnosticError" })
        dap.adapters.codelldb = { type = "executable", command = "codelldb", enrich_config = build }
        dap.configurations.rust = { rust_config("build") }
    end,
}
