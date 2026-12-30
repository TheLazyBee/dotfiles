local gh = require('config.pack').gh

vim.pack.add {
  {
    src = gh 'nvim-neo-tree/neo-tree.nvim',
    version = vim.version.range '3',
  },
}

require('neo-tree').setup {
  filesystem = {
    filtered_items = {
      hide_dotfiles = false,
    },
  },
}

vim.keymap.set('n', '<leader>b', '<cmd>Neotree toggle<CR>', { desc = 'Toggle Neo-tree' })
