-- Typst setup on top of LazyVim's `lang.typst` extra (enabled in lazyvim.json).
-- The extra provides: tinymist LSP (installed via Mason; bundles its own Typst
-- compiler and the typstyle formatter), the typst treesitter parser, comment
-- strings, and typst-preview.nvim (live preview in the browser).
--
-- Nothing here needs the `typst` CLI; `brew install typst` is optional.
--
-- Extra's keys:   <leader>cp  toggle live preview   <leader>cP  pin main file
-- Keys added here (Typst buffers, localleader is "\", VimTeX-like mnemonics):
--   \ll  toggle live browser preview          \ls  scroll preview to cursor
--   \lf  toggle preview following the cursor  \lc  export PDF next to the file
--   \lv  export PDF and open it (Skim)              \lm  pin current file as main file

-- Open PDFs in Skim when installed (same check as tex.lua), else the default viewer.
local has_skim = vim.fn.isdirectory("/Applications/Skim.app") == 1

local function open_pdf(pdf)
  if has_skim then
    vim.system({ "open", "-g", "-a", "Skim", pdf }) -- -g: keep focus in the terminal
  else
    vim.ui.open(pdf)
  end
end

local function tinymist_client(buf)
  return vim.lsp.get_clients({ bufnr = buf, name = "tinymist" })[1]
end

-- Ask tinymist to write <name>.pdf beside the main file, then optionally open it.
local function export_pdf(open)
  local buf = vim.api.nvim_get_current_buf()
  local client = tinymist_client(buf)
  if not client then
    vim.notify("tinymist is not attached to this buffer", vim.log.levels.WARN, { title = "Typst" })
    return
  end
  local path = vim.api.nvim_buf_get_name(buf)
  if vim.bo[buf].modified then
    vim.cmd("silent write")
  end
  client:request("workspace/executeCommand", {
    command = "tinymist.exportPdf",
    arguments = { path },
  }, function(err, result)
    if err then
      vim.notify("PDF export failed: " .. (err.message or vim.inspect(err)), vim.log.levels.ERROR, { title = "Typst" })
      return
    end
    local pdf = type(result) == "table" and result.path or vim.fn.fnamemodify(path, ":r") .. ".pdf"
    if open then
      open_pdf(pdf)
    else
      vim.notify("Exported " .. vim.fn.fnamemodify(pdf, ":~:."), vim.log.levels.INFO, { title = "Typst" })
    end
  end, buf)
end

return {
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      local tinymist = opts.servers.tinymist
      tinymist.settings = vim.tbl_extend("force", tinymist.settings or {}, {
        exportPdf = "never", -- export on demand with \lc / \lv
      })
      -- Append (a plain `keys = {...}` in opts would overwrite the extra's keys).
      tinymist.keys = tinymist.keys or {}
      vim.list_extend(tinymist.keys, {
        { "<localleader>lc", function() export_pdf(false) end, desc = "Export PDF" },
        { "<localleader>lv", function() export_pdf(true) end, desc = "Export and open PDF" },
        {
          "<localleader>lm",
          function()
            LazyVim.lsp.execute({ command = "tinymist.pinMain", arguments = { vim.api.nvim_buf_get_name(0) } })
            LazyVim.info("Tinymist: pinned " .. vim.fn.expand("%:t"))
          end,
          desc = "Pin main file",
        },
      })
    end,
  },

  {
    "chomosuke/typst-preview.nvim",
    keys = {
      { "<localleader>ll", "<cmd>TypstPreviewToggle<cr>", ft = "typst", desc = "Toggle live preview" },
      { "<localleader>ls", "<cmd>TypstPreviewSyncCursor<cr>", ft = "typst", desc = "Scroll preview to cursor" },
      { "<localleader>lf", "<cmd>TypstPreviewFollowCursorToggle<cr>", ft = "typst", desc = "Toggle follow cursor" },
    },
    opts = {
      -- Use Mason's tinymist (same binary as the LSP) instead of a separate download.
      -- websocat is still downloaded by the plugin on first use.
      dependencies_bin = { tinymist = "tinymist" },
    },
  },
}
