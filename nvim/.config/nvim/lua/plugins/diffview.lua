local gh = require('config.pack').gh

vim.pack.add {
  gh 'nvim-lua/plenary.nvim',
  gh 'sindrets/diffview.nvim',
}

require('diffview').setup {
  hooks = {
    diff_buf_read = function()
      vim.opt_local.wrap = false
      vim.opt_local.list = false
    end,
  },
}

vim.keymap.set('n', '<leader>gr', function()
  local rev = vim.fn.input 'Compare against (e.g. HEAD~3): '
  if rev ~= '' then vim.cmd('DiffviewOpen ' .. rev) end
end, { desc = 'Diffview: compare against revision' })

vim.keymap.set('n', '<leader>gd', '<cmd>DiffviewOpen<CR>', { desc = 'Diffview: uncommitted changes' })
vim.keymap.set('n', '<leader>gh', '<cmd>DiffviewFileHistory %<CR>', { desc = 'Diffview: current file history' })
vim.keymap.set('n', '<leader>gq', '<cmd>DiffviewClose<CR>', { desc = 'Diffview: close' })
vim.keymap.set('n', '<leader>gt', '<cmd>DiffviewToggleFiles<CR>', { desc = 'Diffview: toggle panel' })
vim.keymap.set('n', '<leader>gc', '<cmd>DiffviewOpen HEAD^!<CR>', { desc = 'Diffview: last commit' })
vim.keymap.set('n', '<leader>gm', '<cmd>DiffviewOpen main...HEAD<CR>', { desc = 'Diffview: branch vs main' })
vim.keymap.set('n', '<leader>gH', '<cmd>DiffviewFileHistory<CR>', { desc = 'Diffview: repo history' })
