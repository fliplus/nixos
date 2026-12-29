return {
  'yazi.nvim',
  cmd = 'Yazi',
  keys = {
    { '<leader>-', '<cmd>Yazi<cr>', desc = 'Open yazi at the current file' },
  },
  after = function()
    require('yazi').setup()
  end,
}
