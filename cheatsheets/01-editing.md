# Editing

[All cheatsheets](README.md) · [Files and layouts](02-files-and-layouts.md)

Unless noted otherwise, use these keys in **Normal mode**. `Space` is the LazyVim leader; uppercase letters require Shift.

## Modes and saving

| Key or command | Action |
| --- | --- |
| `i` / `a` | Insert before / after the cursor |
| `I` / `A` | Insert at the start / end of the line |
| `o` / `O` | Start a new line below / above |
| `Esc` | Return to Normal mode |
| `v` / `V` | Select characters / whole lines |
| `Ctrl v` | Select a rectangular block |
| `Ctrl s` or `:w` | Save the current file |
| `:w notes.md` | Give an unnamed buffer a filename and save it |
| `:wq` | Save and close the current window |
| `Space q q` | Quit Neovim; unsaved edits prompt you to save |

In a terminal buffer, **double-tap Esc quickly** to return to Normal mode; see [Terminal](04-terminal.md).

## Movement

| Key | Action |
| --- | --- |
| `h` / `j` / `k` / `l` | Left / down / up / right |
| `w` / `b` / `e` | Next word start / previous word start / word end |
| `0` / `^` / `$` | Line start / first nonblank character / line end |
| `gg` / `G` | File start / file end |
| `42G` or `:42` | Go to line 42 |
| `Ctrl d` / `Ctrl u` | Scroll down / up half a screen |
| `zz` | Center the cursor line on screen |
| `Ctrl o` / `Ctrl i` | Go back / forward in the jump list |

LazyVim makes uncounted `j` / `k` follow wrapped screen lines. Your LaTeX and BibTeX configuration maps them directly to screen-line movement, including with a count.

## Change, copy, and paste

| Key | Action |
| --- | --- |
| `u` / `Ctrl r` | Undo / redo |
| `.` | Repeat the last change |
| `x` | Delete the character under the cursor |
| `dd` / `yy` | Delete / copy the line |
| `p` / `P` | Paste after / before the cursor |
| `dw` / `cw` | Delete / change through the next word start |
| `diw` / `ciw` | Delete / change the word under the cursor |
| `ci"` | Change the contents inside double quotes |
| `dap` / `gwap` | Delete / reflow a paragraph |
| `gcc` | Toggle a comment on the current line |
| `gc` after selecting text | Toggle comments on the selection |

Combine an operator with a movement or text object: `d` deletes, `c` changes, `y` copies. For example, `yip` copies the inner paragraph; `3dd` deletes three lines.

For explicit macOS clipboard access, use `"+y` on a selection and `"+p` to paste.

## Search and replace

| Key or command | Action |
| --- | --- |
| `/text` then Enter | Search forward in the current file |
| `?text` then Enter | Search backward |
| `n` / `N` | Next / previous search result |
| `*` / `#` | Search the word under the cursor forward / backward |
| `Esc` in Normal mode | Clear search highlighting |
| `Space /` | Search text throughout the project |
| `Space s w` | Search the cursor word or visual selection throughout the project |
| `:%s/old/new/gc` | Replace throughout the file, confirming each match |

Explorer uses `/` to focus its filtering box; see [Explorer](03-explorer.md).

## Spelling and formatting

| Key | Action |
| --- | --- |
| `]s` / `[s` | Next / previous misspelled word |
| `z=` | Show spelling suggestions |
| `zg` / `zw` | Add a word to the dictionary / mark it as wrong |
| `zug` | Undo adding a word |
| `Space u s` | Toggle spelling |
| `Space u w` | Toggle soft wrapping |
| `Space c f` | Format using the configured formatter |

Spelling is enabled automatically for your `.tex` buffers, using US English. Soft wrapping is enabled for `.tex` and `.bib` buffers. Formatting availability depends on the file type and installed tools.
