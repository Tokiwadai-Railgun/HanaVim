vim.pack.add({
  -- Dependencies
  { src = "https://github.com/nvim-lua/plenary.nvim" }, -- telescope, lazygit, distroupdate
  { src = "https://github.com/nvim-tree/nvim-web-devicons" }, -- dashboard
  { src = "https://github.com/natecraddock/telescope-zf-native.nvim" }, -- better performance for telescope

  -- Fuzzy Finder (files, lsp, etc)
  { src = "https://github.com/nvim-telescope/telescope.nvim", version = "master" },

  -- UI
  { src = "https://github.com/folke/which-key.nvim" },
  { src = "https://github.com/nvimdev/dashboard-nvim" },
  { src = "https://github.com/folke/snacks.nvim" }, -- Change appearance of features like rename in LSP & etc...
  { src = "https://github.com/j-hui/fidget.nvim" },
  { src = "https://github.com/f-person/auto-dark-mode.nvim" },
  { src = "https://github.com/akinsho/toggleterm.nvim" },

  -- Files / sessions
  { src = "https://github.com/nvim-mini/mini.nvim" },
  { src = "https://github.com/nvim-mini/mini.files", version = "stable" },
  { src = "https://github.com/rmagatti/auto-session" },

  -- Git
  { src = "https://github.com/kdheepak/lazygit.nvim" },
  { src = "https://github.com/esmuellert/codediff.nvim" }, -- :CodeDiff

  -- Languages
  { src = "https://github.com/weizheheng/ror.nvim" }, -- Run test un Ruby on Rails
  { src = "https://github.com/roobert/tailwindcss-colorizer-cmp.nvim" }, -- Add color square for tailwindcss

  -- Misc
  { src = "https://github.com/Zeioth/distroupdate.nvim" },

  -- stevearc/conform.nvim : déjà ajouté et configuré dans plugins.lua
})
