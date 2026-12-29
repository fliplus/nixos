return {
  'lualine.nvim',
  lazy = false,
  after = function()
    require('lualine').setup({
      options = {
        section_separators = '',
        component_separators = '|',
      },
    })
  end,
}
