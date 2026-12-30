local gh = require('config.pack').gh
-- [[ Installing and Configuring Plugins ]]
--
-- To install a plugin simply call `vim.pack.add` with its git url.
-- This will download the default branch of the plugin, which will usually be `main` or `master`
-- You can also have more advanced specs, which we will talk about later.
--
-- For most plugins its not enough to install them, you also need to call their `.setup()` to start them.
--
-- For example, lets say we want to install `guess-indent.nvim` - a plugin for
-- automatically detecting and setting the indentation.
--
-- We first install it from https://github.com/NMAC427/guess-indent.nvim
-- and then call its `setup()` function to start it with default settings.
vim.pack.add { gh 'NMAC427/guess-indent.nvim' }
require('guess-indent').setup {}

-- Here is a more advanced configuration example that passes options to `gitsigns.nvim`
--
-- See `:help gitsigns` to understand what each configuration key does.
-- Adds git related signs to the gutter, as well as utilities for managing changes
vim.pack.add { gh 'lewis6991/gitsigns.nvim' }
local gitsigns = require 'gitsigns'
gitsigns.setup {
  signs = {
    add = { text = '+' }, ---@diagnostic disable-line: missing-fields
    change = { text = '~' }, ---@diagnostic disable-line: missing-fields
    delete = { text = '_' }, ---@diagnostic disable-line: missing-fields
    topdelete = { text = '‾' }, ---@diagnostic disable-line: missing-fields
    changedelete = { text = '~' }, ---@diagnostic disable-line: missing-fields
  },
  -- gitsigns.nvim's recommended keymaps:
  on_attach = function(bufnr)
    -- Navigation
    vim.keymap.set('n', ']c', function()
      if vim.wo.diff then
        vim.cmd.normal { ']c', bang = true }
      else
        gitsigns.nav_hunk 'next'
      end
    end, { desc = 'Jump to next git [c]hange', buf = bufnr })

    vim.keymap.set('n', '[c', function()
      if vim.wo.diff then
        vim.cmd.normal { '[c', bang = true }
      else
        gitsigns.nav_hunk 'prev'
      end
    end, { desc = 'Jump to previous git [c]hange', buf = bufnr })

    -- Visual mode actions
    vim.keymap.set('v', '<leader>hs', function() gitsigns.stage_hunk { vim.fn.line '.', vim.fn.line 'v' } end, { desc = 'git [s]tage hunk', buf = bufnr })
    vim.keymap.set('v', '<leader>hr', function() gitsigns.reset_hunk { vim.fn.line '.', vim.fn.line 'v' } end, { desc = 'git [r]eset hunk', buf = bufnr })
    -- Normal mode actions
    vim.keymap.set('n', '<leader>hs', gitsigns.stage_hunk, { desc = 'git [s]tage hunk', buf = bufnr })
    vim.keymap.set('n', '<leader>hr', gitsigns.reset_hunk, { desc = 'git [r]eset hunk', buf = bufnr })
    vim.keymap.set('n', '<leader>hS', gitsigns.stage_buffer, { desc = 'git [S]tage buffer', buf = bufnr })
    vim.keymap.set('n', '<leader>hR', gitsigns.reset_buffer, { desc = 'git [R]eset buffer', buf = bufnr })
    vim.keymap.set('n', '<leader>hp', gitsigns.preview_hunk, { desc = 'git [p]review hunk', buf = bufnr })
    vim.keymap.set('n', '<leader>hi', gitsigns.preview_hunk_inline, { desc = 'git preview hunk [i]nline', buf = bufnr })
    vim.keymap.set('n', '<leader>hb', function() gitsigns.blame_line { full = true } end, { desc = 'git [b]lame line', buf = bufnr })
    vim.keymap.set('n', '<leader>hd', gitsigns.diffthis, { desc = 'git [d]iff against index', buf = bufnr })
    vim.keymap.set('n', '<leader>hD', function() gitsigns.diffthis '~' end, { desc = 'git [D]iff against last commit', buf = bufnr })
    vim.keymap.set('n', '<leader>hQ', function() gitsigns.setqflist 'all' end, { desc = 'git hunk [Q]uickfix list (all files in repo)', buf = bufnr })
    vim.keymap.set('n', '<leader>hq', gitsigns.setqflist, { desc = 'git hunk [q]uickfix list (all changes in this file)', buf = bufnr })
    -- Toggles
    vim.keymap.set('n', '<leader>tb', gitsigns.toggle_current_line_blame, { desc = '[T]oggle git show [b]lame line', buf = bufnr })
    vim.keymap.set('n', '<leader>tw', gitsigns.toggle_word_diff, { desc = '[T]oggle git intra-line [w]ord diff', buf = bufnr })
    -- Text object
    vim.keymap.set({ 'o', 'x' }, 'ih', gitsigns.select_hunk, { desc = 'text object [i]nside [h]unk', buf = bufnr })
  end,
}

-- Useful plugin to show you pending keybinds.
vim.pack.add { gh 'folke/which-key.nvim' }
require('which-key').setup {
  -- Delay between pressing a key and opening which-key (milliseconds)
  delay = 0,
  icons = { mappings = vim.g.have_nerd_font },
  -- Document existing key chains
  spec = {
    { '<leader>s', group = '[S]earch', mode = { 'n', 'v' } },
    { '<leader>t', group = '[T]oggle' },
    { '<leader>h', group = 'Git [H]unk', mode = { 'n', 'v' } }, -- Enable gitsigns recommended keymaps first
    { 'gr', group = 'LSP Actions', mode = { 'n' } },
  },
}

-- [[ Colorscheme ]]
-- You can easily change to a different colorscheme.
-- Change the name of the colorscheme plugin below, and then
-- change the command under that to load whatever the name of that colorscheme is.
--
-- If you want to see what colorschemes are already installed, you can use `:Telescope colorscheme`.
vim.pack.add {
  gh 'folke/tokyonight.nvim',
  { src = 'https://github.com/catppuccin/nvim', name = 'catppuccin' },
  gh 'ellisonleao/gruvbox.nvim',
  gh 'rebelot/kanagawa.nvim',
  { src = 'https://github.com/rose-pine/neovim', name = 'rose-pine' },
  gh 'EdenEast/nightfox.nvim',
  gh 'projekt0n/github-nvim-theme',
  gh 'nyoom-engineering/oxocarbon.nvim',
  gh 'datsfilipe/vesper.nvim',
  gh 'scottmckendry/cyberdream.nvim',
  gh 'navarasu/onedark.nvim',
  gh 'Mofiqul/dracula.nvim',
  gh 'loctvl842/monokai-pro.nvim',
  gh 'bluz71/vim-nightfly-colors',
  gh 'Shatur/neovim-ayu',
  gh 'marko-cerovac/material.nvim',
  gh 'bluz71/vim-moonfly-colors',
  gh 'savq/melange-nvim',
  gh 'sainnhe/gruvbox-material',
  gh 'sainnhe/edge',
  gh 'tiagovla/tokyodark.nvim',
  gh 'olivercederborg/poimandres.nvim',
  gh 'craftzdog/solarized-osaka.nvim',
  gh 'rmehri01/onenord.nvim',
  gh 'AstroNvim/astrotheme',
}

-- require('catppuccin').setup {
--   custom_highlights = function(colors)
--     return {
--       Normal = { bg = '#0d0c0b' }, -- Main background
--     }
--   end,
-- }
-- vim.cmd.colorscheme 'catppuccin-nvim'

require('astrotheme').setup {
  palette = 'astrodark', -- 'astrodark' | 'astrolight' | 'astromars'
  palettes = {
    astrodark = {
      ui = {
        base = '#0D0B11',
        inactive_base = '#131316',
        float = '#19191E',
        tool = '#151518',
        current_line = '#19191E',
      },
    },
  },
  highlights = {
    astrodark = {
      modify_hl_groups = function(groups)
        local keywords = '#F54764'
        local functions = '#F4EB8A'
        local named_types = '#00FBFF'
        local primitives = '#69DDF4'
        local classes = '#9C94E8'
        local parameters = '#49C982'

        -- Replace links as well as direct highlights so the selected colors win.
        local function set_foreground(color, names)
          for _, name in ipairs(names) do
            groups[name] = { fg = color }
          end
        end

        set_foreground(keywords, {
          'Keyword', 'Statement', 'Conditional', 'Repeat', 'Label', 'Exception',
          'Include', 'Define', 'PreProc', 'PreCondit', 'StorageClass', 'Structure', 'Typedef',
          '@keyword', '@keyword.debug', '@variable.builtin',
        })
        set_foreground(functions, { 'Function', '@function.builtin', '@function.macro' })
        set_foreground(classes, { '@lsp.type.class' })
        set_foreground(parameters, { '@parameter', '@variable.parameter' })
        set_foreground('#DCC198', { '@property' })
        set_foreground('#B366FF', { 'Identifier' })

        -- TypeScript's semantic tokens mark const bindings as readonly variables.
        for _, filetype in ipairs { 'javascript', 'javascriptreact', 'typescript', 'typescriptreact' } do
          groups['@lsp.typemod.variable.readonly.' .. filetype] = '@variable'
        end
        set_foreground('#FFB7CF', { 'String', 'Character' })
        set_foreground('#D98C62', { 'Number', 'Float', 'Boolean', 'Constant' })
        set_foreground('#FFFFFF', { 'Operator', '@keyword.operator' })
        set_foreground('#FF626A', { '@tag.builtin' })
        set_foreground('#F784E6', { '@tag.component' })

        groups.Search = { fg = '#16121C', bg = '#A9D7FF', bold = true }
        groups.IncSearch = { fg = '#16121C', bg = '#FFCA64', bold = true }
        groups.CurSearch = { fg = '#16121C', bg = '#FFCA64', bold = true }

        groups.NeoTreeGitUntracked = { fg = '#87C05F' }

        groups.Comment = { fg = '#8A8793', italic = true }
        groups['@variable.import'] = { fg = '#68AFFF', italic = false, bold = false }
        groups['@function.declaration'] = { fg = functions, bold = true }
        groups['@type.class.declaration'] = { fg = classes, bold = true }
        groups.Type = { fg = named_types, italic = true }
        groups['@type.builtin'] = { fg = named_types }
        groups['@interface'] = 'Type'
        groups['@lsp.type.type'] = 'Type'
        groups['@type.builtin.typescript'] = { fg = primitives, italic = true }
        groups['@type.builtin.tsx'] = '@type.builtin.typescript'
        groups['@type.named.declaration'] = { fg = named_types, bold = true, italic = true }
        groups['@tag.attribute.jsx'] = { fg = '#5B9FFF', italic = true }
        groups['@markup.jsx.text'] = { fg = '#FFFFFF' }
        groups['@string.jsx.class'] = { fg = '#6A3911' }
      end,
    },
  },
  style = {
    transparent = false,
    italic_comments = true,
  },
}
vim.cmd.colorscheme 'astrotheme'

-- Highlight todo, notes, estage_buffertc in comments
vim.pack.add { gh 'folke/todo-comments.nvim' }
require('todo-comments').setup { signs = false }

-- [[ mini.nvim ]]
--  A collection of various small independent plugins/modules
vim.pack.add { gh 'nvim-mini/mini.nvim' }

-- If a nerd font is available, load the icons module for pretty icons in various plugins.
if vim.g.have_nerd_font then
  require('mini.icons').setup()
  -- Used for backwards compatibility with plugins that require `nvim-web-devicons` (e.g. telescope.nvim)
  MiniIcons.mock_nvim_web_devicons()
end

-- Better Around/Inside textobjects
--
-- Examples:
--  - va)  - [V]isually select [A]round [)]paren
--  - yiiq - [Y]ank [I]nside [I]+1 [Q]uote
--  - ci'  - [C]hange [I]nside [']quote
require('mini.ai').setup {
  -- NOTE: Avoid conflicts with the built-in incremental selection mappings on Neovim>=0.12 (see `:help treesitter-incremental-selection`)
  mappings = {
    around_next = 'aN',
    inside_next = 'ii',
  },
  n_lines = 500,
}

-- Add/delete/replace surroundings (brackets, quotes, etc.)
--
-- - saiw) - [S]urround [A]dd [I]nner [W]ord [)]Paren
-- - sd'   - [S]urround [D]elete [']quotes
-- - sr)'  - [S]urround [R]eplace [)] [']
require('mini.surround').setup()
require('mini.pairs').setup()

-- Simple and easy statusline.
--  You could remove this setup call if you don't like it,
--  and try some other statusline plugin
local statusline = require 'mini.statusline'
-- Set `use_icons` to true if you have a Nerd Font
statusline.setup { use_icons = vim.g.have_nerd_font }

-- You can configure sections in the statusline by overriding their
-- default behavior. For example, here we set the section for
-- cursor location to LINE:COLUMN
---@diagnostic disable-next-line: duplicate-set-field
statusline.section_location = function() return '%2l:%-2v' end

-- ... and there is more!
--  Check out: https://github.com/nvim-mini/mini.nvim

-- space + e open the the mini.files
-- require('mini.files').setup()
-- vim.keymap.set('n', '<leader>e', function()
--   local path = vim.api.nvim_buf_get_name(0)
--   require('mini.files').open(path ~= '' and path or nil)
-- end, { desc = '[E]xplorer' })
