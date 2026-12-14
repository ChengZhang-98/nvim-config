# Typst: tinymist and live preview

[All cheatsheets](README.md) · [Editing](01-editing.md) · [LaTeX](nvim-latex-cheatsheet.md)

This config uses LazyVim's `lang.typst` extra: **tinymist** for language features, compilation, and formatting (with typstyle), and **typst-preview.nvim** for a live preview in the browser. Tinymist bundles its own Typst compiler, so the `typst` command-line tool is optional.

Shortcuts beginning with **backslash** (`\`) mirror VimTeX, and only work in `.typ` buffers. All keys are for **Normal mode**.

## Everyday writing workflow

```sh
cd ~/Documents/some-paper
nvim main.typ
```

1. Press `\ll` to open the live preview in your browser. It updates as you type, without saving.
2. The preview follows the cursor. Click text in the preview to jump to its source.
3. Press `\lv` to export the PDF beside `main.typ` and open it in Skim. Skim reloads the PDF each time you export again, if you turn on **Preferences → Sync → Check for file changes**.
4. Errors appear inline as diagnostics. Use `]d` / `[d` to move between them and `Space x x` to list them.
5. Press `\ll` again to stop the preview.

## Preview and PDF

| Key | Action |
| --- | --- |
| `\ll` or `Space c p` | Toggle the live browser preview |
| `\ls` | Scroll the preview to the cursor |
| `\lf` | Toggle whether the preview follows the cursor |
| `\lc` | Save and export `<name>.pdf` next to the file |
| `\lv` | Export the PDF and open it in Skim, or the default PDF viewer if Skim is not installed |
| `\lm` or `Space c P` | Pin the current file as the main file of a multi-file project |

In a project with `#include`d chapters, open the main file and press `\lm` to pin it. Diagnostics and completion then use the whole document while you edit chapter files.

## Language features (tinymist)

| Key | Action |
| --- | --- |
| `K` | Show documentation for the function or symbol under the cursor |
| `gd` | Go to definition, such as a `#let` or `<label>` |
| `gr` | List references |
| `Space c r` | Rename symbol |
| `Space c f` | Format the file with typstyle, which also runs on save |
| `Space c a` | Code actions |
| `Space s s` | Search document symbols, such as headings and labels |
| `gcc` | Toggle a `//` comment |

Completion offers functions, fields, labels for `@ref`, bibliography keys, and file paths for `#image("...")` and `#include "..."`.

`.typ` buffers soft-wrap long lines, `j` / `k` move by screen line, and spell checking is on. Use `]s` / `[s` to jump between misspellings and `z=` for suggestions.

## If something is missing

- Run `:LazyExtras` and verify `lang.typst` is enabled.
- Run `:Mason` and check that `tinymist` is installed. Run `:LspInfo` in a `.typ` buffer to confirm that tinymist is attached.
- Run `:TypstPreviewUpdate` if the preview fails to start. It downloads its helper, websocat.
- To format on save without tinymist, install `typstyle` from `:Mason`.
