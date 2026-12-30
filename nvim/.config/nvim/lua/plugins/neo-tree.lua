local gh = require('config.pack').gh

vim.pack.add {
  {
    src = gh 'nvim-neo-tree/neo-tree.nvim',
    version = vim.version.range '3',
  },
}

require('neo-tree').setup {
  default_component_configs = {
    git_status = {
      symbols = {
        untracked = 'U',
        modified = 'M',
        added = 'A',
        deleted = 'D',
        renamed = 'R',
        ignored = 'I',
        conflict = '!',
        unstaged = '',
        staged = 'S',
      },
    },
  },
  filesystem = {
    filtered_items = {
      hide_dotfiles = false,
    },
  },
}

vim.keymap.set('n', '<leader>b', '<cmd>Neotree toggle<CR>', { desc = 'Toggle Neo-tree' })
