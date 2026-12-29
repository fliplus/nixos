return {
  'blink.cmp',
  lazy = false,
  after = function()
    require('blink.cmp').setup({
      keymap = { preset = 'enter' },
    })
  end,
}
