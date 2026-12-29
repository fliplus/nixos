return {
  'neo-tree.nvim',
  lazy = false,
  keys = {
    { '<leader>e', '<cmd>Neotree filesystem toggle right<cr>', desc = 'Toggle file tree' },
    { '<leader>gs', '<cmd>Neotree git_status toggle right<cr>', desc = 'Toggle Git status' },
    { '<leader>cs', '<cmd>Neotree document_symbols toggle right<cr>', desc = 'Toggle symbol outline' },
  },
  after = function()
    require('neo-tree').setup({
      sources = { 'filesystem', 'git_status', 'document_symbols' },
      window = {
        position = 'right',
        width = 32,
        mappings = {
          ['<Tab>'] = 'toggle_node',
          ['<S-Tab>'] = 'select',
          ['z'] = 'expand_all_nodes',
          ['Z'] = 'close_all_nodes',
        },
      },
    })
  end,
}
