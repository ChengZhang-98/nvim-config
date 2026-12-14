# Terminal inside Neovim

[All cheatsheets](README.md) · [Explorer](03-explorer.md) · [Files and layouts](02-files-and-layouts.md)

LazyVim uses **Snacks Terminal**. It opens an interactive shell inside Neovim.

## Open, focus, and hide

| Key | Where | Action |
| --- | --- | --- |
| `Ctrl /` | Editing buffer, Normal mode | Open/focus the project-root terminal |
| `Ctrl /` | Terminal input mode | Hide the terminal |
| `Space f t` | Normal mode | Toggle terminal at the project root |
| `Space f T` | Normal mode | Toggle terminal at Neovim's working directory |
| `Ctrl t` | Explorer file list | Open terminal at the selected directory or file's parent |

Some terminal applications do not transmit `Ctrl /` distinctly. Use `Space f t` from Normal mode if it does not work. LazyVim also maps the equivalent `Ctrl _` keycode.

Hiding a terminal keeps its shell and running commands alive. Reopen it to continue the same session. Typing `exit` ends the shell; a successful exit normally closes its terminal window.

## Input mode vs. Normal mode

| Key | Action |
| --- | --- |
| Type commands, then Enter | Run shell commands in terminal input mode |
| Double-tap Esc within about 200 ms | Leave terminal input mode and enter Normal mode |
| `Ctrl \` then `Ctrl n` | Built-in Neovim alternative for entering Normal mode |
| `i` in Normal mode | Resume terminal input |
| `q` in Normal mode | Hide the terminal |
| `Ctrl c` in terminal input mode | Interrupt the foreground shell command |

In terminal Normal mode, use `j` / `k`, `gg` / `G`, and `Ctrl u` / `Ctrl d` to browse output. Use `v` or `V` to select, then `y` to copy; `"+y` copies to the system clipboard.

## Switch back to the editor

For a terminal in a split, `Ctrl h` / `Ctrl j` / `Ctrl k` / `Ctrl l` move between panes even while typing in the shell. For a terminal below the editor, use **`Ctrl k`** to return to the editor above it.

For a floating terminal, these keys pass through to the shell. Use **`Ctrl /`** to hide the terminal, or double-tap Esc and press `q`.

## Built-in terminal commands

These also work without Snacks Terminal:

```vim
:terminal
```

This opens a terminal buffer in the current window. To open one in a split:

```vim
:split | terminal
:vsplit | terminal
```

For built-in terminal input mode, `Ctrl \` then `Ctrl n` is the standard way to return to Normal mode. The double-Esc and `q` conveniences above belong to Snacks terminals.
