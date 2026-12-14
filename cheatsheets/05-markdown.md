# Markdown editing and preview

[All cheatsheets](README.md) · [Editing](01-editing.md)

Your **`lang.markdown` LazyVim extra is enabled**, and its rendering and preview plugins are installed. Open a `.md` file to use these shortcuts.

## Render inside Neovim

| Key or command | Action |
| --- | --- |
| `Space u m` | Toggle Markdown rendering |
| `:RenderMarkdown toggle` | Command alternative |

`render-markdown.nvim` decorates the editing buffer with formatted headings, tables, and code blocks. You continue editing the Markdown source. Decorations can change with the editing mode and cursor position.

This is a terminal-friendly view. For a full rendered page, images, and browser layout, use the browser preview below.

## Live browser preview

| Key or command | Action |
| --- | --- |
| `Space c p` | Toggle live browser preview |
| `:MarkdownPreview` | Start browser preview |
| `:MarkdownPreviewToggle` | Toggle browser preview |
| `:MarkdownPreviewStop` | Stop it |

`markdown-preview.nvim` opens a rendered page in your browser and updates it as you edit. Start the preview from the Markdown buffer you want to view.

## Editing and navigation

| Key or command | Action |
| --- | --- |
| `Space c f` | Format using the available Markdown formatters |
| `Space u w` | Toggle soft wrapping |
| `Space u s` | Toggle spelling |
| `gd` | Go to a link/heading definition when supported by marksman |
| `Space c d` | Show diagnostics for the current line |
| `Space x x` | Toggle the diagnostics list |
| `gf` on a local file path | Open the file under the cursor |
| `Ctrl o` | Return after jumping to a file or definition |

For this collection, place the cursor on a relative link destination, such as `03-explorer.md`, and press `gf` to open that guide.

## A short workflow

1. Open a `.md` file with `Space Space` or Explorer.
2. Use `Space u m` to toggle decoration inside Neovim.
3. Use `Space c p` when you want a browser view.
4. Edit normally and save with `Ctrl s`.

## If preview is missing

- Run `:LazyExtras` and verify `lang.markdown` is enabled. If you have just enabled it, restart Neovim and let its plugins finish installing.
- Run `:Lazy` to check `render-markdown.nvim` and `markdown-preview.nvim`.
- In `:Lazy`, select `markdown-preview.nvim` and press `gb` to rerun its build if the browser-preview dependencies are missing.
- Run `:Mason` to check `marksman` if link navigation or language diagnostics are unavailable.
- Use `:ConformInfo` to inspect the formatters available for the current buffer.
