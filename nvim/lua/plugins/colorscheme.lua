return {
  -- 1. Configure the Catppuccin plugin to use Latte as its default flavor
  {
    "catppuccin/nvim",
    name = "catppuccin",
    opts = {
      flavour = "mocha", -- Choose from: latte, frappe, macchiato, mocha
    },
  },

  -- 2. Tell LazyVim to load Catppuccin on startup instead of Tokyonight
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "catppuccin",
    },
  },
}
