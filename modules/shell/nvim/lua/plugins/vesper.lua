return {
  'vesper-nvim',
  lazy = false,
  after = function()
    require('vesper').setup({ transparent = true })
  end,
}
