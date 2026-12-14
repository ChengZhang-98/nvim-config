# LaTeX: VimTeX, texlab, and Skim

[All cheatsheets](README.md) · [Editing](01-editing.md) · [Files and layouts](02-files-and-layouts.md)

This Mac uses LazyVim's `lang.tex` extra, **VimTeX** for compilation and PDF navigation, **texlab** for language features, and **Skim** as the PDF viewer.

VimTeX shortcuts begin with **backslash** (`\`), your local leader. `\ll` means backslash, lowercase L, lowercase L. All keys below are for **Normal mode** unless marked otherwise.

## Everyday writing workflow

From a shell:

```sh
cd /Users/cheng98/Documents/Manuscripts/code-hazard
nvim main.tex
```

1. Press `\ll` to start continuous compilation with latexmk.
2. Edit and save with `Ctrl s` or `:w`; compilation runs again and Skim updates.
3. Press `\lv` to show the PDF location corresponding to the source cursor.
4. In Skim, **Cmd + Shift + click** the PDF text to jump back to the source, with inverse search configured.
5. Press `\le` to inspect compiler errors. Use `\lo` for the full compiler output.

Your compiler configuration puts auxiliary files in `build/` and leaves the PDF beside the main `.tex` file, unless project-specific latexmk settings override this.

## Compile, view, and inspect

| Key | Action |
| --- | --- |
| `\ll` | Toggle continuous compilation |
| `\lv` | Open/show the PDF and perform forward search |
| `\lk` / `\lK` | Stop current / all compile processes |
| `\le` | Open compiler errors/warnings in quickfix |
| `\lo` | Show raw compiler output |
| `\lg` / `\lG` | Show current / all projects' compilation status |
| `\lc` | Clean auxiliary files |
| `\lC` | Full clean, including generated output such as the PDF |
| `\lt` / `\lT` | Open / toggle the table of contents; Enter jumps to an entry |
| `\li` | Inspect main file, compiler, and viewer information |
| `\lx` | Reload VimTeX |
| `\ls` | Toggle between the current file and main file |
| `\lm` | List VimTeX insert-mode shortcuts |

Full clean removes generated output; use it when you intend to rebuild. Your quickfix setup avoids opening the list for warnings alone and filters several noisy warning messages.

## Navigate LaTeX source

| Key | Action |
| --- | --- |
| `]]` / `[[` | Next / previous section start |
| `][` / `[]` | Next / previous section end |
| `]m` / `[m` | Next / previous environment start |
| `]M` / `[M` | Next / previous environment end |
| `]n` / `[n` | Next / previous math start |
| `]N` / `[N` | Next / previous math end |
| `]r` / `[r` | Next / previous Beamer frame start |
| `]/` / `[/` | Next / previous comment |
| `%` | Jump between matching delimiters or environment boundaries |
| `j` / `k` | Move by wrapped screen line in your `.tex` and `.bib` buffers |

## Select or change a LaTeX construct

Combine text objects with `d` (delete), `c` (change), `y` (copy), or `v` (select). `i` means inside; `a` includes the surrounding construct.

| Object | Meaning | Example |
| --- | --- | --- |
| `ie` / `ae` | Environment contents / whole environment | `cie` changes its contents |
| `i$` / `a$` | Math contents / whole math region | `va$` selects math including delimiters |
| `ic` / `ac` | Command contents / whole command | `vac` selects a command |
| `id` / `ad` | Delimited contents / whole delimiter pair | `vid` selects inside delimiters |
| `iP` / `aP` | Section contents / whole section | `viP` selects section contents |
| `im` / `am` | List-item contents / whole item | `vim` selects item contents |

## Change surrounding environments, commands, and math

| Key | Action |
| --- | --- |
| `cse` | Change the surrounding environment name |
| `dse` | Remove surrounding begin/end commands, keeping their contents |
| `tss` | Toggle a starred environment: `equation` ↔ `equation*` |
| `tse` | Cycle configured environment types, such as `itemize` ↔ `enumerate` |
| `csc` / `dsc` | Change / remove a surrounding command |
| `tsc` | Toggle a supported starred command |
| `cs$` / `ds$` | Change / remove surrounding math markup |
| `ts$` | Toggle inline/display math using VimTeX's configured cycle |
| `csd` / `dsd` | Change / remove surrounding delimiters |
| `tsd` | Cycle delimiter modifiers, such as plain vs. `\left` / `\right` |
| `F7` | Create a command from the word or selection |

For example, place the cursor inside an `itemize` environment, press `cse`, and enter `enumerate`. Use `tss`, rather than `tse`, to add/remove the environment's star.

### Insert-mode helpers

| Key | Action |
| --- | --- |
| `]]` | Insert a matching closing delimiter/environment |
| `` `a `` / `` `b `` / `` `p `` | Insert `\alpha` / `\beta` / `\pi` in math |
| `` `0 `` / `` `8 `` | Insert `\emptyset` / `\infty` in math |

These math shortcuts start with a **backtick**, not backslash. Use `\lm` from Normal mode to see the full list.

## Labels, citations, and language features

These features require texlab to be attached to the buffer.

| Key | Action |
| --- | --- |
| `gd` | Go to a definition, such as a referenced label or bibliography entry |
| `gr` | Find references to a label or citation |
| `K` | Show hover information when texlab provides it |
| `Space c r` | Rename a symbol/label across the project |
| `Space c a` | Show available code actions |
| `Space c f` | Format through the configured formatter, with latexindent available |
| `Space s s` | Pick document symbols, such as sections and labels |
| `]d` / `[d` | Next / previous diagnostic |
| `Space c d` | Show current-line diagnostics |
| `Space x x` | Toggle the diagnostics list |

In **Insert mode**, completion appears for commands, references, citations, and environments:

| Key | Action |
| --- | --- |
| `Ctrl n` / `Ctrl p` | Select next / previous completion |
| Enter | Accept the selected completion |
| `Ctrl y` | Select and accept a completion |
| `Ctrl e` | Cancel completion |
| Tab / Shift Tab | Move forward / backward through snippet fields |

Your setup delegates builds and PDF search to VimTeX. texlab's build-on-save and chktex checks are disabled; compiler errors are available through VimTeX's quickfix list.

## Spelling and source display

Your `.tex` buffers automatically enable US-English spell checking. `.tex` and `.bib` buffers wrap long lines without inserting newlines, and conceal is disabled so the source remains visible.

| Key | Action |
| --- | --- |
| `]s` / `[s` | Next / previous misspelled word |
| `z=` | Show suggestions |
| `zg` / `zw` | Add a word to the dictionary / mark it as wrong |
| `zug` | Undo adding a word |
| `Space u s` | Toggle spell checking |
| `Space u w` | Toggle soft wrapping |
| `gcc` | Toggle a LaTeX comment on the line |
| `gwap` | Reflow a paragraph to the current text width |

## Troubleshooting

### PDF does not update

Check `\lg` for status and `\lo` for compiler output. Use `\lk`, then `\ll`, to restart. If generated files are stale, use `\lc` and rebuild; use `\lC` when a full clean including the PDF is needed.

### A section compiles as the wrong document

Use `\li` to inspect the detected main file. When detection needs help, add this at the top of a section file, adjusting the path relative to that file:

```tex
% !TeX root = ../main.tex
```

### Skim inverse search does nothing

In **Skim → Settings → Sync**, select **Custom** and use:

```text
Command: /opt/homebrew/bin/nvim
Arguments: --headless -c "VimtexInverseSearch %line '%file'"
```

Keep the Neovim source session running. Your compiler options already include `-synctex=1`. Cmd + Shift + click the PDF text to jump back.

### Completion, diagnostics, or formatting is unavailable

Use `:LspInfo` to inspect attached language servers, `:Mason` to check texlab, and `:ConformInfo` to inspect formatters. Run `:checkhealth vimtex` for compilation/viewer issues. Formatting needs latexindent to be available.

### Relevant configuration

- `/Users/cheng98/.config/nvim/lua/plugins/tex.lua`: viewer, compiler, quickfix, and texlab settings.
- `/Users/cheng98/.config/nvim/lua/config/autocmds.lua`: wrapping, screen-line movement, spelling, and source display.
- `/Users/cheng98/.config/nvim/lazyvim.json`: enabled language extras.

For file search, buffers, splits, Explorer, and terminals, use the linked guides at the top instead of a second set of general shortcut tables here.
