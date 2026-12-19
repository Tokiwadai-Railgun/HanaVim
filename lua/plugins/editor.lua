-- Hooks de build : à déclarer AVANT le premier vim.pack.add()
vim.api.nvim_create_autocmd("PackChanged", {
  group = vim.api.nvim_create_augroup("pack_build_hooks", { clear = true }),
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name ~= "LuaSnip" or (kind ~= "install" and kind ~= "update") then
      return
    end
    if vim.fn.executable("make") ~= 1 then
      vim.notify("LuaSnip: make introuvable, jsregexp non compilé", vim.log.levels.WARN)
      return
    end
    local res = vim.system({ "make", "install_jsregexp" }, { cwd = ev.data.path, text = true }):wait()
    if res.code ~= 0 then
      vim.notify("LuaSnip: échec de la compilation de jsregexp\n" .. (res.stderr or ""), vim.log.levels.WARN)
    end
  end,
})

-- VimTeX : ces variables doivent être définies avant le chargement du plugin
vim.g.vimtex_view_method = "general"
vim.g.vimtex_view_general_viewer = "okular"

vim.pack.add({
  { src = "https://github.com/lewis6991/gitsigns.nvim" },
  { src = "https://github.com/nvim-treesitter/nvim-treesitter" },
  { src = "https://github.com/nvim-treesitter/nvim-treesitter-textobjects" },
  { src = "https://github.com/nvim-treesitter/nvim-treesitter-context" },
  { src = "https://github.com/onsails/lspkind.nvim" },
  { src = "https://github.com/mason-org/mason.nvim" },

  -- Autocompletion
  { src = "https://github.com/hrsh7th/cmp-nvim-lsp" },
  { src = "https://github.com/hrsh7th/cmp-path" },
  { src = "https://github.com/hrsh7th/nvim-cmp" },

  -- Snippet Engine and Snippet Expansion
  { src = "https://github.com/L3MON4D3/LuaSnip" }, -- build : voir le hook PackChanged
  { src = "https://github.com/saadparwaiz1/cmp_luasnip" },

  -- UI
  { src = "https://github.com/nvim-lualine/lualine.nvim" }, -- Fancier statusline
  { src = "https://github.com/lukas-reineke/indent-blankline.nvim" }, -- Add indentation guides even on blank lines
  { src = "https://github.com/nvim-mini/mini.cursorword" },
  { src = "https://github.com/nvim-mini/mini.indentscope", version = "stable" },
  { src = "https://github.com/nvim-mini/mini.icons" }, -- Dependency of render-markdown

  -- Colorschemes
  { src = "https://github.com/catppuccin/nvim", name = "catppuccin" },
  { src = "https://github.com/rose-pine/neovim", name = "rose-pine" },

  -- Editing
  { src = "https://github.com/tpope/vim-sleuth" }, -- Detect tabstop and shiftwidth automatically
  { src = "https://github.com/m4xshen/autoclose.nvim" },
  { src = "https://github.com/windwp/nvim-ts-autotag" },
  { src = "https://github.com/stevearc/conform.nvim" },

  -- Diagnostics / navigation
  { src = "https://github.com/folke/trouble.nvim" },
  { src = "https://github.com/nvim-lua/plenary.nvim" }, -- Dependency of todo-comments
  { src = "https://github.com/folke/todo-comments.nvim" },
  { src = "https://github.com/youyoumu/pretty-ts-errors.nvim" },

  -- Git
  { src = "https://github.com/linrongbin16/gitlinker.nvim" },

  -- Languages
  { src = "https://github.com/evanleck/vim-svelte" },
  { src = "https://github.com/mfussenegger/nvim-jdtls" }, -- Java configuration
  { src = "https://github.com/lervag/vimtex" },
  { src = "https://github.com/tarides/ocaml.nvim" }, -- OCaml configuration

  -- Markdown / Maths
  { src = "https://github.com/MeanderingProgrammer/render-markdown.nvim" },
  { src = "https://github.com/kais-radwan/ascii-mermaid" },

  -- Misc
  { src = "https://github.com/wakatime/vim-wakatime" },
})
