vim.g.mapleader = ' '

vim.keymap.set('n', '<C-u>', '<C-u>zz', { desc = 'Scroll up and center cursor' })
vim.keymap.set('n', '<C-d>', '<C-d>zz', { desc = 'Scroll down and center cursor' })

vim.keymap.set('x', '<M-j>', ":m '>+1<CR>gv", { desc = 'Move selection down' })
vim.keymap.set('x', '<M-k>', ":m '<-2<CR>gv", { desc = 'Move selection up' })

vim.keymap.set({ 'n', 'x' }, '<leader>y', '"+y', { desc = 'Copy to system clipboard' })
vim.keymap.set({ 'n', 'x' }, '<leader>p', '"+p', { desc = 'Paste from system clipboard' })

vim.keymap.set('n', '<leader>rc', '<cmd>restart<cr>', { desc = 'Reload Neovim config' })

vim.keymap.set('v', '<', '<gv')
vim.keymap.set('v', '>', '>gv')

vim.keymap.set('v', 'p', '"_dP')
