# Neovim config

[LazyVim](https://www.lazyvim.org/) with the Dayfox theme and support for Markdown, JSON, LaTeX, and Typst. TeX Live and the Typst CLI are optional.

## Set up a new Mac

1. Install Apple's Command Line Tools if they aren't already installed. This provides the compiler needed by Tree-sitter. Wait for the installer to finish.

   ```sh
   xcode-select --install
   ```

2. Install [Homebrew](https://brew.sh/) and follow its shell setup instructions. Then install the editor and its tools. This config uses Neovim 0.12 or newer.

   ```sh
   brew install neovim git ripgrep fd tree-sitter-cli node
   ```

   A [Nerd Font](https://www.nerdfonts.com/) is optional. If icons appear as boxes, install one and select it in your terminal settings.

3. Clone the config and start Neovim. This saves an existing config alongside the new one with a timestamp.

   ```sh
   config_dir="${XDG_CONFIG_HOME:-$HOME/.config}/nvim"
   mkdir -p "$(dirname "$config_dir")"
   if [ -e "$config_dir" ] || [ -L "$config_dir" ]; then
     mv "$config_dir" "$config_dir.backup-$(date +%Y%m%d-%H%M%S)"
   fi
   git clone https://github.com/ChengZhang-98/nvim-config.git "$config_dir" && nvim
   ```

   On first launch, let LazyVim finish downloading plugins and tools. GitHub sign-in is optional for cloning this public repo. If setup reports missing tools, run `:checkhealth` in Neovim.

## LaTeX (optional)

Neovim starts and edits `.tex` files without TeX Live. VimTeX may warn that `latexmk` is missing; PDF compilation is disabled until it's installed.

To compile PDFs locally, install MacTeX without the extra GUI apps:

```sh
brew install --cask mactex-no-gui
```

Open a new terminal and run `command -v latexmk`. If it prints nothing, add `/Library/TeX/texbin` to your shell's `PATH`. In a `.tex` file, use `\ll` to start or stop compilation and `\lv` to open the PDF. The config uses the default macOS PDF viewer, or [Skim](https://skim-app.sourceforge.io/) for SyncTeX if Skim is installed in `/Applications` (`brew install --cask skim`).

## Typst (optional)

Typst works without anything else installed. On first launch, Mason installs [tinymist](https://github.com/Myriad-Dreamin/tinymist), which bundles a Typst compiler and handles completion, diagnostics, formatting, and PDF export. In a `.typ` file, use `\ll` to toggle a live preview in the browser, and `\lv` to export the PDF and open it (in Skim, if it's installed). The first preview downloads a small helper, websocat. See the [Typst cheatsheet](cheatsheets/06-typst.md) for all the keys.

To compile from a shell, also install the Typst CLI with `brew install typst`.

## Keep both Macs in sync

Run `git pull --ff-only` in the config directory before editing. Commit and push your changes from the Mac where you made them. If a pull changes [`lazy-lock.json`](lazy-lock.json), run `:Lazy restore` in Neovim and restart it to use the recorded plugin versions. When you intentionally update plugins with `:Lazy update`, commit the updated lockfile too.
