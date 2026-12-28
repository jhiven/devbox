vim.pack.add { 'https://github.com/rmagatti/auto-session' }
require('auto-session').setup {
  suppressed_dirs = { '~/', '~/Downloads', '/' },
  auto_restore_enabled = true,
  auto_save_enabled = true,
  -- log_level = 'debug',

  -- Prevent Neo-tree from breaking session restoration
  pre_save_cmds = { 'Neotree close' },
  post_restore_cmds = { 'Neotree filesystem show' },

  session_lens = {
    picker = nil,
    mappings = {
      delete_session = { 'i', '<C-d>' },
      alternate_session = { 'i', '<C-s>' },
      copy_session = { 'i', '<C-y>' },
    },
    picker_opts = {},
    load_on_setup = true,
  },
}
