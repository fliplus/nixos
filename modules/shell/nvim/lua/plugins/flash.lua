return {
  'flash.nvim',
  lazy = false,
  keys = {
    {
      '<leader>s',
      function()
        require('flash').jump()
      end,
      mode = { 'n', 'x', 'o' },
      desc = 'Flash jump',
    },
    {
      '<leader>S',
      function()
        require('flash').treesitter()
      end,
      mode = { 'n', 'x', 'o' },
      desc = 'Flash treesitter',
    },
  },
  after = function()
    require('flash').setup()
  end,
}
