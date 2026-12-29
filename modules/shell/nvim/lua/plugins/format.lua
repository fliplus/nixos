return {
  'conform.nvim',
  lazy = false,
  after = function()
    require('conform').setup({
      format_on_save = {
        timeout_ms = 500,
        lsp_format = 'fallback',
      },
    })
  end,
}
