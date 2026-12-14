# Neovim cheatsheets

A personal reference for this Mac: Neovim + LazyVim, Dayfox theme, Snacks Explorer and terminal, Markdown preview, VimTeX + texlab + Skim, and Typst with tinymist.

Checked against the local configuration and installed plugin documentation on **23 November 2026**.

## Start here

| Guide | What it covers |
| --- | --- |
| [Editing](01-editing.md) | Modes, movement, selecting, copying, saving, search, spelling |
| [Files and layouts](02-files-and-layouts.md) | Opening files, new buffers, buffers vs. windows vs. tabs |
| [Explorer](03-explorer.md) | Sidebar navigation, filtering, file operations, previews |
| [Terminal](04-terminal.md) | Opening a shell, hiding it, scrolling, switching panes |
| [Markdown](05-markdown.md) | Rendering inside Neovim and live browser preview |
| [LaTeX](nvim-latex-cheatsheet.md) | Compilation, PDF navigation, math, environments, citations |
| [Typst](06-typst.md) | Live preview, PDF export, tinymist language features |

## How to read the keys

- Keys are for **Normal mode**, unless a section says otherwise. Press `Esc` to leave Insert mode.
- `Space f n` means press **Space**, then **f**, then **n**, in sequence.
- `Ctrl h` means hold **Control** and press **h**.
- Uppercase keys use **Shift**: `H` = `Shift h`, `T` = `Shift t`.
- `<leader>` is **Space**. `<localleader>` is **backslash** (`\`), used by VimTeX and the Typst keys.
- `\ll` means backslash, lowercase L, lowercase L. Press these keys in sequence.
- Commands beginning with `:` are typed inside Neovim and finished with **Enter**.
- Shell commands go in a terminal.

Press **Space** and pause to see LazyVim's shortcut menu. In Explorer's file list, press **`?`** for its own help.

## Everyday quick reference

| Task | Shortcut or command |
| --- | --- |
| Find a file in the project | `Space Space` |
| New empty buffer | `Space f n` or `:enew` |
| Save | `Ctrl s` or `:w` |
| Next / previous file buffer | `L` / `H` |
| Pick an open buffer | `Space ,` |
| Close current buffer | `Space b d` |
| Open Explorer at project root | `Space e` |
| Move between panes | `Ctrl h` / `Ctrl j` / `Ctrl k` / `Ctrl l` |
| Open or focus project terminal | `Ctrl /` |
| Toggle project terminal | `Space f t` |
| Search project text | `Space /` |
| Toggle Markdown rendering | `Space u m` in a Markdown buffer |
| Toggle Markdown browser preview | `Space c p` in a Markdown buffer |
| Toggle LaTeX continuous compilation | `\ll` in a LaTeX buffer |
| Toggle Typst live preview | `\ll` in a Typst buffer |

The file names across the top are **buffers**. The numbers at the far right are **tab pages**. Use `L` / `H` to cycle through files; `Space Tab ]` / `Space Tab [` switches tab layouts.

## Open this collection

From a shell:

```sh
nvim /Users/cheng98/Documents/nvim-cheatsheets/README.md
```

From an existing Neovim session:

```vim
:e /Users/cheng98/Documents/nvim-cheatsheets/README.md
```

## Check or customize your setup

| Command | Purpose |
| --- | --- |
| `:Lazy` | Manage installed plugins |
| `:LazyExtras` | Enable language support such as `lang.markdown`, `lang.tex`, or `lang.typst` |
| `:Mason` | Manage language servers and formatting tools |
| `:checkhealth` | Diagnose environment and plugin issues |
| `:echo g:colors_name` | Show the current theme; configured default is `dayfox` |
| `:pwd` | Show Neovim's current working directory |
| `:verbose nmap <leader><tab>]` | Inspect the tab-next mapping and where it was defined |

Your configuration lives at `/Users/cheng98/.config/nvim/`. Custom shortcuts belong in `/Users/cheng98/.config/nvim/lua/config/keymaps.lua`; plugin settings belong in `/Users/cheng98/.config/nvim/lua/plugins/`.
