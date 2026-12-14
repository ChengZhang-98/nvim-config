# Files, buffers, windows, and tabs

[All cheatsheets](README.md) · [Explorer](03-explorer.md)

Use these shortcuts in **Normal mode**. `Space` is the leader; `H` / `L` mean Shift+h / Shift+l.

## What each term means

| Term | Meaning | What you see |
| --- | --- | --- |
| Buffer | File contents in memory, including unsaved edits; it can also hold a terminal or other content | File labels across the top |
| Window | A pane displaying a buffer | The editor panes and splits |
| Tab page | A layout containing one or more windows | Numbers such as `1` and `2` at the far right |

Buffers are shared across tabs. Displaying a file in two windows shows the same edits in both.

```text
Tab 1: writing layout
  Left window  -> main.tex buffer
  Right window -> introduction.tex buffer

Tab 2: reference layout
  One window   -> README.md buffer
```

`Space Tab ]` cycles through **tab pages**. If you have two tab pages and four file labels, it cycles through two layouts. Use **`L`** to cycle through the four file buffers.

## Open or create a file

| Key or command | Action |
| --- | --- |
| `Space Space` | Find a file at the project root |
| `Space f F` | Find a file at the current working directory |
| `Space f r` | Pick a recent file |
| `Space e` then Enter on a file | Open it from Explorer |
| `:e path/to/file.md` | Open an existing file or start a buffer for a new filename |
| `Space f n` or `:enew` | Create an empty, unnamed buffer |
| `:w notes.md` | Save the unnamed buffer as a file |

Example: press `Space f n`, press `i`, type your notes, press `Esc`, then run `:w notes.md`. Relative paths are resolved against Neovim's working directory, shown by `:pwd`.

Creating an unnamed buffer does not create a file on disk until you save. [Explorer's `a`](03-explorer.md) creates a file or directory on disk.

## Switch and close buffers

| Key or command | Action |
| --- | --- |
| `L` or `]b` | Next buffer in the top bar |
| `H` or `[b` | Previous buffer in the top bar |
| `Space ,` | Search/pick an open buffer |
| `Space b j` | Pick a buffer by its displayed letter |
| `Space b b` | Switch to the alternate buffer; repeat to switch back |
| `Space b d` | Close the current buffer while preserving the layout |
| `Space b p` | Pin/unpin the current buffer in the top bar |
| `:ls` | List buffers and their numbers |
| `:buffer 3` | Switch to buffer number 3 |

Closing a buffer leaves its saved file on disk. Unsaved edits may prompt you to save.

## Split and navigate windows

| Key or command | Action |
| --- | --- |
| `Space -` | Split below |
| `Space` then `Shift \` (the pipe key) | Split to the right |
| `:split path/to/file.md` | Open a file in a split below |
| `:vsplit path/to/file.md` | Open a file in a split to the right |
| `Ctrl h` / `Ctrl j` / `Ctrl k` / `Ctrl l` | Move left / down / up / right between windows |
| `Ctrl` + arrow keys | Resize windows |
| `Space w d` | Close the current window |
| `Space w m` | Toggle zoom of the current window |

A split initially displays the current buffer. Open another file in the new pane if you want two different files side by side.

## Tab layouts

| Key or command | Action |
| --- | --- |
| `Space Tab Tab` | Create a new tab page |
| `Space Tab ]` / `Space Tab [` | Next / previous tab page |
| `Space Tab f` / `Space Tab l` | First / last tab page |
| `Space Tab d` | Close the current tab page |
| `:tabedit path/to/file.md` | Open a file in a new tab page |
| `:tabs` | List tab pages and their windows |

## Project root vs. working directory

The **project root** is the directory LazyVim detects for the current project, often its Git root. The **working directory** is Neovim's current directory, shown by `:pwd` and changed with `:cd /absolute/path`.

Lowercase shortcuts usually use the project root (`Space e`, `Space f t`); the corresponding uppercase variants use the working directory (`Space E`, `Space f T`).
