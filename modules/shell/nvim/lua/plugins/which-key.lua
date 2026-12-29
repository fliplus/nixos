return {
  'which-key.nvim',
  lazy = false,
  after = function()
    require('which-key').setup()
  end,
}
