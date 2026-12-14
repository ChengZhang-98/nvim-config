# Explorer sidebar

[All cheatsheets](README.md) · [Files and layouts](02-files-and-layouts.md) · [Terminal](04-terminal.md)

Your sidebar is **Snacks Explorer**. The file-list shortcuts below apply while its list is focused, in **Normal mode**. Press `?` there to see all mappings.

## Open and focus

| Key | Action |
| --- | --- |
| `Space e` | Open Explorer at the project root |
| `Space E` | Open Explorer at Neovim's working directory |
| `Ctrl h` | Move left from the editor into the sidebar |
| `Ctrl l` | Move right from the sidebar into the editor |
| `q` or `Esc` in the file list | Close Explorer |

If the cursor is in the search box in Insert mode, `Esc` first returns to Normal mode. Use `/` to switch focus between the search box and the list.

## Navigate and filter

| Key | Action |
| --- | --- |
| `j` / `k` | Move down / up |
| `gg` / `G` | First / last item |
| Enter or `l` | Open a file; toggle expansion of a folder |
| `h` | Collapse the folder; on a collapsed folder, collapse and select its parent |
| Backspace | Change Explorer's root to the parent directory |
| `.` | Make the selected directory the Explorer root; on a file, use its containing directory |
| `Z` | Collapse all folders |
| `/` or `i` | Focus the search box to filter files |
| `H` | Toggle hidden files, such as `.gitignore` |
| `I` | Toggle files ignored by Git |
| `u` | Refresh the tree |

Filtering searches file paths in Explorer's root. On a search result, the first Enter reveals it in the tree; press Enter again to open it. Clear the search text to return to the unfiltered tree.

`h` changes tree expansion; **Backspace changes the root directory**. These are different operations.

## File operations

| Key | Action |
| --- | --- |
| `a` | Create a file; end the name with `/` to create a directory |
| `r` | Rename the current item |
| `c` | Copy the current item to a prompted destination; selected items copy to the current directory |
| `m` | Move marked items into the current directory; without a selection, prompt to rename |
| `d` | Delete current/marked items, with confirmation |
| Tab | Mark/unmark an item and move to the next |
| `y` | Yank current/marked file paths into a register |
| `p` | Copy files from yanked paths into the current directory |

For example, highlight the destination folder and press `a`, then type `draft.md` or `figures/`.

For moving several files: mark them with Tab, navigate to their destination folder, then press `m`. Deletion uses the system trash when an available trash command supports it; otherwise the plugin can remove files directly.

## Preview, splits, and search

| Key | Action |
| --- | --- |
| `P` | Toggle a preview inside Neovim |
| `Ctrl v` | Open the file in a vertical split |
| `Ctrl s` | Open the file in a horizontal split |
| `o` | Open using the system's default application |
| `Space /` | Search file contents in the selected directory |
| `Ctrl t` | Open a terminal in the selected directory, or the selected file's parent |
| `]g` / `[g` | Next / previous item with Git changes |
| `]d` / `[d` | Next / previous item with diagnostics |
| `?` | Toggle Explorer shortcut help |

`Ctrl s` in Explorer opens a split; in an editing buffer it saves. `Ctrl t` in Explorer opens a terminal.

## A typical sequence

1. From the editor, press `Ctrl h` to focus the sidebar.
2. Use `j` / `k` to select `sections`, then `l` to expand it.
3. Select `introduction.tex`, then Enter to open it.
4. Use `Ctrl l` to return to the editing pane if needed.

Greyed entries can indicate ignored files. Icons and symbols on the right report Git status and diagnostics.
