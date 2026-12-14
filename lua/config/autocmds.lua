-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- LaTeX and Typst: soft-wrap long lines, move by visual lines, and enable spell check
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("user_tex", { clear = true }),
  pattern = { "tex", "bib", "typst" },
  callback = function(ev)
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
    vim.opt_local.breakindent = true
    vim.opt_local.spell = vim.bo[ev.buf].filetype ~= "bib"
    vim.opt_local.spelllang = { "en_us" }
    vim.opt_local.conceallevel = 0
    vim.keymap.set({ "n", "x" }, "j", "gj", { buffer = ev.buf, silent = true })
    vim.keymap.set({ "n", "x" }, "k", "gk", { buffer = ev.buf, silent = true })
  end,
})
