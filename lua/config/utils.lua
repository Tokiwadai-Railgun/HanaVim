local db = require('dashboard')
local logo = [[




.---.  .---.    ____    ,---.   .--.   ____           ,---.  ,---..-./`) ,---.    ,---.
|   |  |_ _|  .'  __ `. |    \  |  | .'  __ `.        |   /  |   |\ .-.')|    \  /    |
|   |  ( ' ) /   '  \  \|  ,  \ |  |/   '  \  \       |  |   |  .'/ `-' \|  ,  \/  ,  |
|   '-(_{;}_)|___|  /  ||  |\_ \|  ||___|  /  |       |  | _ |  |  `-'`"`|  |\_   /|  |
|      (_,_)    _.-`   ||  _( )_\  |   _.-`   |       |  _( )_  |  .---. |  _( )_/ |  |
| _ _--.   | .'   _    || (_ o _)  |.'   _    |       \ (_ o._) /  |   | | (_ o _) |  |
|( ' ) |   | |  _( )_  ||  (_,_)\  ||  _( )_  |        \ (_,_) /   |   | |  (_,_)  |  |
(_{;}_)|   | \ (_ o _) /|  |    |  |\ (_ o _) /         \     /    |   | |  |      |  |
'(_,_) '---'  '.(_,_).' '--'    '--' '.(_,_).'           `---`     '---' '--'      '--'



]]
db.setup({
  theme = 'doom',
  config = {
    header = vim.split(logo, '\n')
    , --your header
    center = {
      {
        icon = ' ',
        icon_hl = 'Title',
        desc = 'Find File           ',
        desc_hl = 'String',
        key = 'f',
        keymap = 'SPC f',
        key_hl = 'Number',
        key_format = ' %s', -- remove default surrounding `[]`
        action = ':Telescope find_files'
      },
      {
        icon = ' ',
        desc = 'Configuration',
        key = 'c',
        keymap = '',
        key_format = ' %s', -- remove default surrounding `[]`
        action = ":execute 'cd ' . stdpath('config') | :e init.lua"
      },
      {
        icon = " ",
        icon_h1 = "Title",
        desc = "Lazygit",
        desc_h1 = "String",
        key = "g",
        keymap = "SPC g",
        key_h1 = "Number",
        key_format = " %s",
        action = ":LazyGit"
      },
      {
        icon = ' ',
        icon_hl = 'Title',
        desc = 'Plugins',
        desc_hl = 'String',
        key = 'l',
        keymap = '',
        key_hl = 'Number',
        key_format = ' %s', -- remove default surrounding `[]`
        action = ':Lazy'
      },
      {
        icon = " ",
        icon_h1 = "Title",
        desc = "Restore Session",
        desc_h1 = "String",
        key = "r",
        keymap = "SPC r",
        key_h1 = "Number",
        key_format = " %s",
        action = ":SessionRestore"
      },
      {
        icon = " ",
        icon_h1 = "Colorscheme",
        desc = "Change colorscheme",
        desc_h1 = "String",
        key = "p",
        keymap = "SPC p",
        key_h1 = "Number",
        key_format = " %s",
        action = ":Telescope colorscheme"
      }
    },
    footer = {}  --your footer
  }
})

-- Setting up borders on documentation K
-- vim.lsp.handlers["textDocument/hover"] = vim.lsp.with(
--   vim.lsp.handlers.hover, {
--     border = "single" -- or "double", "rounded", "solid", "shadow"
--   }
-- )

-- File explorer
require('mini.files').setup({
  windows = {
    preview = true
  }
})


require('fidget').setup({
  notification = {
    window = {
      winblend = 0
    }
  }
})

vim.notify = require('fidget').notify

require('toggleterm').setup({
    direction = "float"
})

-- Theme setup
local nier = require('colorsheme.nier-light.init')
local default_nier_config = {
  theme = 'light',
  transparent = false,
  italics = {
    comments = false,
    keywords = true,
    functions = true,
    strings = false,
    variables = true,
  },
}

require("auto-dark-mode").setup({
  set_dark_mode = function()
    default_nier_config.theme = 'dark'
    nier.setup(default_nier_config)
    nier.colorscheme()
  end,
  set_light_mode = function() 
    default_nier_config.theme = 'light'
    nier.setup(default_nier_config)
    nier.colorscheme()
  end,
  update_interval = 3000,
  fallback = "dark",
})

-- Telescope configuration
require("telescope").load_extension("zf-native")

-- Snacks config
---@type snacks.Config
require("snacks").opts = {
  rename = { enabled = true },
}

vim.api.nvim_create_autocmd("User", {
  pattern = "MiniFilesActionRename",
  callback = function(event)
    Snacks.rename.on_rename_file(event.data.from, event.data.to)
  end
})
