# Keyboard shortcuts

The leader key is Space.

| Keys | Action |
| --- | --- |
| `Space pv` / `Esc` | Toggle the file tree / return to the previous window |
| `Space pf` / `Space ps` | Find project files / search text with ripgrep |
| `Space Space` / `Space ?` | Open buffers / recent files |
| `Space ff` | Format the current buffer |
| `Space u` | Toggle and focus the undo tree |
| `Space tq` then `]q` / `[q` | List project TODOs, then jump between results |
| `]h` / `[h` | Next / previous Git hunk |
| `Space df` / `Space hs` | Preview / stage or unstage a hunk |
| `]m` / `[m` | Next / previous function |
| `if` / `af` and `ia` / `aa` | Inner / outer function and parameter text objects. Try `cif`, `yaf` and `cia` |
| `Ctrl-Space` / `Ctrl-y` / `Ctrl-e` | Request, confirm or dismiss completion. Enter inserts a newline |
| `Tab` / `Shift-Tab` | Cycle suggestions or jump through snippet fields |
| `Space gd` / `Space gr` / `Space ds` | Definition / references / document symbols |
| `Space ca` / `Space rn` / `K` | Code actions / rename / hover |
| `F2` / `Shift-F2` | Next / previous diagnostic |

Run `:lua print(vim.fn.keytrans(vim.fn.getcharstr()))` and press a key to see its mapping code. For example, Shift-F2 may appear as `<F14>`.

## Linux and WSL

- Install `rg` for live grep and project TODOs. Tree-sitter parser builds need `tree-sitter`, a C compiler, `curl` and `tar`.
- WSL uses `win32yank.exe` on PATH. Use `"+y` and `"+p` to access the system clipboard. Other Linux environments use Neovim’s provider detection.
- See [Performance checks](PERFORMANCE.md) for startup and editing measurements.
