return {
  'nvim-lspconfig',
  lazy = false,
  after = function()
    vim.diagnostic.config({
      virtual_text = true,
      severity_sort = true,
    })

    vim.api.nvim_create_autocmd('LspAttach', {
      callback = function(event)
        vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { buffer = event.buf, desc = 'Go to definition' })
        vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, { buffer = event.buf, desc = 'Go to declaration' })
        vim.keymap.set(
          'n',
          'gr',
          vim.lsp.buf.references,
          { buffer = event.buf, desc = 'Find references', nowait = true }
        )
        vim.keymap.set('n', 'gI', vim.lsp.buf.implementation, { buffer = event.buf, desc = 'Go to implementation' })
        vim.keymap.set('n', 'gy', vim.lsp.buf.type_definition, { buffer = event.buf, desc = 'Go to type definition' })
        vim.keymap.set('n', '<leader>cr', vim.lsp.buf.rename, { buffer = event.buf, desc = 'Rename symbol' })
        vim.keymap.set(
          { 'n', 'x' },
          '<leader>ca',
          vim.lsp.buf.code_action,
          { buffer = event.buf, desc = 'Code action' }
        )
        vim.keymap.set('n', '<leader>cS', '<cmd>Telescope lsp_document_symbols<cr>', {
          buffer = event.buf,
          desc = 'Find document symbols',
        })
      end,
    })
  end,
}
