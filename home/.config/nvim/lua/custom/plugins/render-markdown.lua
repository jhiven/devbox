vim.pack.add { 'https://github.com/MeanderingProgrammer/render-markdown.nvim' }

require('render-markdown').setup {
  completions = {
    lsp = { enabled = true },
  },
}

vim.keymap.set('n', '<leader>mt', '<cmd>RenderMarkdown toggle<CR>', { desc = 'Markdown: [T]oggle render' })
vim.keymap.set('n', '<leader>mp', '<cmd>RenderMarkdown preview<CR>', { desc = 'Markdown: [P]review split' })

vim.api.nvim_create_autocmd('FileType', {
  desc = 'Enable line wrapping for markdown buffers',
  pattern = 'markdown',
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
  end,
})
