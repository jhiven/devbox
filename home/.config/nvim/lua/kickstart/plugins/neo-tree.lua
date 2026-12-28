-- Neo-tree is a Neovim plugin to browse the file system
-- https://github.com/nvim-neo-tree/neo-tree.nvim

vim.pack.add {
  { src = 'https://github.com/nvim-neo-tree/neo-tree.nvim', version = vim.version.range '*' },
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/MunifTanjim/nui.nvim',
}

vim.keymap.set('n', '\\', '<Cmd>Neotree reveal<CR>', { desc = 'NeoTree reveal', silent = true })
vim.keymap.set('n', '<C-b>', '<Cmd>Neotree toggle<CR>', { desc = 'Toggle Neo-tree', silent = true })

require('neo-tree').setup {
  filesystem = {
    window = {
      mappings = {
        ['<C-b>'] = 'close_window',
        -- Vim-style tree navigation
        ['l'] = 'open', -- expand a directory; opens a file
        ['h'] = 'close_node', -- collapse directory; otherwise collapse parent
      },
    },
  },
  auto_clean_after_session_restore = true,
}
