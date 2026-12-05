return {
  -- Install nightfox (provides the dayfox theme)
  { "EdenEast/nightfox.nvim" },

  -- Configure LazyVim to use dayfox as the active colorscheme
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "dayfox",
    },
  },
}
