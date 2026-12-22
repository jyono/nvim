vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- <C-S-*> needs a terminal that sends Shift distinctly (kitty keyboard protocol).
-- wincmd, not <C-w>j: Shift is still down, so the replayed j becomes J and
-- CTRL-W J moves the window instead of focusing it. Same for H/K/L.
-- Windows Terminal binds Ctrl+Shift+K to Clear Buffer; unbind that chord there
-- or it never reaches nvim and the viewport goes blank.
-- Plain <C-l> stays the Nvim default: redraw, clear search, clear multicursors.
vim.keymap.set('n', '<C-S-h>', '<Cmd>wincmd h<CR>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-S-j>', '<Cmd>wincmd j<CR>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-S-k>', '<Cmd>wincmd k<CR>', { desc = 'Move focus to the upper window' })
vim.keymap.set('n', '<C-S-l>', '<Cmd>wincmd l<CR>', { desc = 'Move focus to the right window' })

vim.keymap.set('n', '<leader>tf', function() Snacks.terminal(nil, { win = { position = 'float' } }) end, { desc = 'Toggle floating terminal' })

-- Keep the yanked text when pasting over a visual selection.
vim.keymap.set('x', 'p', '"_dP', { noremap = true, silent = true })
