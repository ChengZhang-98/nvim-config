-- LaTeX setup on top of LazyVim's `lang.tex` extra (enabled in lazyvim.json).
-- The extra provides: vimtex, texlab LSP (installed via Mason), treesitter
-- parsers for bibtex, and cmp/blink completion sources.
--
-- Default vimtex keys (localleader is "\" in LazyVim):
--   \ll  start/stop continuous compile (latexmk)   \lv  forward search in PDF viewer
--   \lk  stop compile                              \lc  clean aux files
--   \le  show errors (quickfix)                     \lt  table of contents
--   \lo  show compiler output                       \li  info
-- Text objects: ie/ae (environment), i$/a$ (math), ic/ac (command), id/ad (delimiters)
-- Motions: ]] / [[ sections, ]m / [m environments; cse = change env, dse = delete env,
-- tse = toggle starred env, ts$ = toggle inline/display math.

local has_skim = vim.fn.isdirectory("/Applications/Skim.app") == 1

return {
  {
    "lervag/vimtex",
    lazy = false, -- vimtex must not be lazy-loaded (needed for inverse search)
    init = function()
      -- PDF viewer: Skim supports forward/inverse search via SyncTeX.
      -- Falls back to macOS `open` (Preview) when Skim is not installed.
      if has_skim then
        vim.g.vimtex_view_method = "skim"
        vim.g.vimtex_view_skim_sync = 1 -- move Skim to cursor position after compile
        vim.g.vimtex_view_skim_activate = 0 -- keep focus in the terminal
        vim.g.vimtex_view_skim_reading_bar = 1
      else
        vim.g.vimtex_view_method = "general"
        vim.g.vimtex_view_general_viewer = "open"
        vim.g.vimtex_view_general_options = "@pdf"
      end

      vim.g.vimtex_compiler_method = "latexmk"
      vim.g.vimtex_compiler_latexmk = {
        aux_dir = "build", -- keep the project dir clean (Overleaf-friendly)
        out_dir = "",
        callback = 1,
        continuous = 1,
        executable = "latexmk",
        options = {
          "-pdf",
          "-shell-escape",
          "-verbose",
          "-file-line-error",
          "-synctex=1",
          "-interaction=nonstopmode",
        },
      }

      -- Don't pop up quickfix for warnings only; open it (without focus) on errors.
      vim.g.vimtex_quickfix_mode = 2
      vim.g.vimtex_quickfix_open_on_warning = 0
      vim.g.vimtex_quickfix_ignore_filters = {
        "Underfull",
        "Overfull",
        "specifier changed to",
        "Token not allowed in a PDF string",
      }

      -- Mild conceal: keep source readable but don't hide too much.
      vim.g.vimtex_syntax_conceal_disable = 1

      -- texlab handles completion/diagnostics; avoid duplicate K mapping clash
      vim.g.vimtex_mappings_disable = { ["n"] = { "K" } }
    end,
  },

  -- texlab LSP: build/forward search are handled by vimtex, so keep texlab for
  -- completion, references, diagnostics (chktex) and formatting.
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        texlab = {
          settings = {
            texlab = {
              build = { onSave = false },
              chktex = { onOpenAndSave = false, onEdit = false },
              diagnosticsDelay = 300,
              latexFormatter = "latexindent",
              latexindent = { modifyLineBreaks = false },
              auxDirectory = "build",
            },
          },
        },
      },
    },
  },
}
