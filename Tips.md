# Keyboard shortcuts

`Space` is the leader key. Use Normal mode unless noted. Either shortcut on a row runs the same action.

## Files, search and editing

| Shortcut | Alternative | Action |
| --- | --- | --- |
| `Space pv` | `Alt-1` | Toggle the file tree and locate the current file |
| `Esc` | — | Return to the previous window |
| `Space pf` | `Ctrl-Shift-N` | Find project files |
| `Space ps` | `Ctrl-Shift-F` | Search for literal text with ripgrep. Type `Server {` without escaping the brace |
| `Space Space` | — | List open buffers |
| `Space ?` | `Ctrl-e` | Find recent files under the current working directory (`:pwd`) |
| `Space tq` | — | Toggle and focus the project TODO list in Trouble |
| `Space ff` | `Ctrl-Alt-L` | Format the current buffer, falling back to the language server |
| `Ctrl+/` | `gcc` | Toggle a comment on the current line in Normal mode |
| `Ctrl+/` | `gc` | Toggle comments on every line touched by a Visual selection |
| `Space u` | — | Toggle the undo tree and focus it when it opens |
| `Ctrl-F12` | — | Toggle and focus the document symbols panel in Trouble |

Telescope starts in Insert mode for file and text searches. Other pickers start in Normal mode. Press `i` to type a filter.

## Spelling

| Keys | Action |
| --- | --- |
| `Zl` | Pick a correction for the word under the cursor |
| `ZL` | Pick a correction for all matching occurrences in the current buffer |

In Telescope, use `j` and `k` to move, `i` to filter, and `Enter` to apply the correction. Press `Esc` in Normal mode to cancel.

## Diagnostics

| Keys | Action |
| --- | --- |
| `F2` | Jump to the next diagnostic and show its details |
| `Shift-F2` | Jump to the previous diagnostic and show its details |

## Language server (LSP)

These Normal-mode keys are available once a language server attaches to the buffer.

| Shortcut | Alternative | Action |
| --- | --- | --- |
| `Space gd` | — | Go to the definition |
| `Space gr` | `Alt-F7` | Find references in Telescope |
| `Space ds` | — | Search the current document’s symbols with Telescope |
| `K` | `Ctrl-q` | Show documentation for the symbol under the cursor |
| `Space ca` | `Alt-Enter` | Show available code actions |
| `Space rn` | `Shift-F6` | Rename the symbol |

## Rust debugging

Save your changes before starting. In a Rust file, set a breakpoint with `Space db` and press `Shift-F9` to start. Cargo builds the package containing the file. If it produces several executables, choose one to debug. When execution pauses, press `F9` to resume.

| Shortcut | Alternative | Action |
| --- | --- | --- |
| `Space db` | `Ctrl-F8` | Toggle a breakpoint on the current line |
| `Space dl` | `Ctrl-Shift-F8` | List breakpoints across files in Trouble |
| `Space dB` | — | Clear all breakpoints across files (uppercase `B`) |
| `Shift-F9` | `Space dc` | Start debugging a binary when no session is active |
| `F9` | `Space dc` | Resume a paused session |
| `Space dt` | — | Build and debug a Cargo test executable |
| `F8` | — | Step over |
| `F7` | — | Step into |
| `Shift-F8` | `F20` | Step out |
| `Space dh` | — | Inspect the value under the cursor while paused |
| `Space dr` | — | Toggle the debug console (REPL) |
| `Space dx` | — | Stop debugging |

In Trouble, use `j` and `k` to select a breakpoint. Press `Enter` to jump, `o` to jump and close the panel, or `q` to close it. The list also becomes the current quickfix list, so `]q` and `[q` move between breakpoints.

These bindings work in Rust buffers. Cargo must be on `PATH`. Mason installs CodeLLDB automatically. If it’s missing, run `:MasonInstall codelldb`.

## Git

These keys work in buffers where Gitsigns is active.

| Keys | Action |
| --- | --- |
| `]h` | Jump to the next hunk |
| `[h` | Jump to the previous hunk |
| `Space df` | Preview the current hunk |
| `Space hs` | Stage or unstage the current hunk |

## Expand and shrink selection

Use Neovim’s built-in selection keys. From Normal mode, type `van` (`v` to enter Visual mode, then `an` to expand). If you already have a selection, start with `an`.

| Shortcut | Mode | Action |
| --- | --- | --- |
| `van` | Normal | Start a syntax-aware selection at the cursor |
| `an` | Visual | Expand to the enclosing syntax node |
| `in` | Visual | Shrink to the previously selected child, or the first child |
| `]n` / `[n` | Visual | Move the selection to the next / previous node |
| `]N` / `[N` | Visual | Extend the selection to include the next / previous node |
| `Esc` | Visual | Leave Visual mode |

With the cursor inside `value` in `inner(value + 1)`, type `van` to select `value`. Repeat `an` to select `value + 1`, then `(value + 1)`, then `inner(value + 1)`. Use `in` to step back or `2in` to shrink two levels.

These keys use Tree-sitter. Without a parser, `an` and `in` fall back to a language server that supports selection ranges.

## Tree-sitter motions and text objects

These keys require a parser and text object queries for the current language.
Use motions in Normal, Visual or operator-pending mode. Use text objects in Visual mode or after an operator such as `c`, `d` or `y`.

| Keys | Action |
| --- | --- |
| `]m` | Jump to the start of the next function |
| `[m` | Jump to the start of the previous function |
| `if` | Select the function body |
| `af` | Select the whole function |
| `ia` | Select an argument or parameter without its separator |
| `aa` | Select an argument or parameter including its separator when supported |

Use `cif` to change a function body or `yaf` to copy the whole function. Inside a call, use `cia` to change an argument or `daa` to delete it.

## Completion and snippets

Suggestions appear automatically after two characters. Words from the current buffer appear after four. A language server can also trigger suggestions immediately after a character such as `.`.

Nothing is preselected. Use `Tab` to select a suggestion, `Ctrl-y` to confirm or `Ctrl-e` to dismiss. `Enter` inserts a newline. The keys below work in Insert mode. `Tab` and `Shift-Tab` also work in Select mode.

| Keys | Action |
| --- | --- |
| `Ctrl-Space` | Request suggestions immediately, even before the automatic threshold |
| `Ctrl-d` | Scroll completion documentation up four lines |
| `Ctrl-f` | Scroll completion documentation down four lines |
| `Tab` | Select the next suggestion, otherwise expand a snippet or jump to its next field |
| `Shift-Tab` | Select the previous suggestion, otherwise jump to the previous snippet field |

Both Tab keys keep their usual behavior when no completion or snippet action applies.

## Related Neovim and plugin defaults

| Keys | Mode | Action |
| --- | --- | --- |
| `]q` / `[q` | Normal | Jump to the next / previous quickfix result. Run `:TodoQuickFix` to populate the list with TODOs |
| `Ctrl-n` / `Ctrl-p` | Insert | Request completion or insert the next / previous suggestion |
| `Down` / `Up` | Insert | Highlight the next / previous suggestion without inserting it |
| `Ctrl-y` | Insert | Confirm the selected suggestion |
| `Ctrl-e` | Insert | Cancel completion |
| `Enter` | Insert | Insert a newline |
| `Alt-e` | Insert | After typing an opening bracket or quote, choose where to close it |

## Terminal and setup tips

- The config maps `Shift-F2` to `<F14>`, `Shift-F6` to `<F18>`, `Ctrl-F12` to `<F36>` and `Alt-F7` to `<F55>`. It also accepts `<F21>` for `Shift-F9`, `<F32>` for `Ctrl-F8` and `<F44>` for `Ctrl-Shift-F8`.
- Run `:lua print(vim.fn.keytrans(vim.fn.getcharstr()))` and press a shortcut to check what your terminal sends.
- Install `rg` for live grep and project TODOs. Tree-sitter parser builds need `tree-sitter`, a C compiler, `curl` and `tar`.
