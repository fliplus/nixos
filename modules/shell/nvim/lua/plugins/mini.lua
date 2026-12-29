return {
  'mini.nvim',
  lazy = false,
  after = function()
    require('mini.pairs').setup()
    require('mini.ai').setup()
    require('mini.surround').setup()
    require('mini.indentscope').setup({
      symbol = '│',
      draw = {
        animation = require('mini.indentscope').gen_animation.none(),
      },
    })
  end,
}
