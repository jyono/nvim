vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- <C-S-*> needs a terminal that sends Shift distinctly (kitty keyboard protocol).
-- Plain <C-l> stays the Nvim default: redraw, clear search, clear multicursors.
vim.keymap.set('n', '<C-S-h>', '<C-w>h', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-S-j>', '<C-w>j', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-S-k>', '<C-w>k', { desc = 'Move focus to the upper window' })
vim.keymap.set('n', '<C-S-l>', '<C-w>l', { desc = 'Move focus to the right window' })

vim.keymap.set('n', '<leader>tf', function() Snacks.terminal(nil, { win = { position = 'float' } }) end, { desc = 'Toggle floating terminal' })

-- Keep the yanked text when pasting over a visual selection.
vim.keymap.set('x', 'p', '"_dP', { noremap = true, silent = true })
