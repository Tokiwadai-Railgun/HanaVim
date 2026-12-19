  -- require('catppuccin').setup({
  --   flavour = "mocha",
  --   background = {
  --     dark = "mocha",
  --     light = "frappe"
  --   },
  --   transparent_background = true
  -- })

  -- require('rose-pine').setup({
  --   extend_background_behind_borders = true,
  --   enable = {
  --     terminal = true,
  --     italics = true,
  --     underline = true
  --   },
  --   styles = {
  --     transparency = true,
  --   }
  -- })
  -- Set lualine as statusline
-- See `:help lualine.txt`

require('lualine').setup ({
  options = {
    icons_enabled = true,
    theme = 'auto',
    component_separators = '|',
    section_separators = '',
  },
  sections = {
    lualine_z = {"nvim_treesitter#statusline"}
  }
})

-- setup indent-blankline
require("ibl").setup()


-- setup autoclose
require('autoclose').setup()

-- Line numbering to show on the left
vim.wo.number = true
vim.wo.relativenumber = true

require('mini.cursorword').setup()
require('mini.indentscope').setup({
  symbol= "│",
  try_as_border= false
})

require('autoclose').setup({
  options = {
    disable_when_touch = true,
    pair_spaces = true
  }
});


require("todo-comments").setup({
});

require('pretty-ts-errors').setup({
      auto_open = false
})

-- Formatter
require("conform").setup({})

-- Mermaid : équivalent de `ft = "markdown"`, setup au premier fichier markdown
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("ascii_mermaid_lazy", { clear = true }),
  pattern = "markdown",
  once = true,
  callback = function()
    require("ascii-mermaid").setup({})
  end,
})

-- OCaml
require("ocaml").setup()

-- Maths
require("render-markdown").setup({
  latex = {
    enabled = true,
    converter = { "utftex" }, -- use utftex exclusively, or { "utftex", "latex2text" } for fallback
    highlight = "RenderMarkdownMath",
    position = "center",
  },
})

-- Trouble
require("trouble").setup({})
