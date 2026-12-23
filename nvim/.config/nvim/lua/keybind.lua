print("Loading keybindings")

print("Mapping leader")
vim.g.mapleader = " "

print("Add Config reloading")
local function reloadConfig()
    vim.cmd("source $MYVIMRC")
    print("Config reloaded!")
end

local opts = { silent = true }
vim.keymap.set("n", "<leader><leader>r", reloadConfig,       With_desc("Reload Config", opts))
vim.keymap.set('n', '<leader><tab>',     ':bnext<CR>',       With_desc("Next buffer", opts))
vim.keymap.set('n', '<leader><S-tab>',   ':bprevious<CR>',   With_desc("Previous buffer", opts))
vim.keymap.set('v', '<Leader>cc',      '"+y',            With_desc("Copy to clipboard"))
vim.keymap.set('n', '<leader>s',         ':let @/ = ""<CR>', With_desc("Clear search", opts))

vim.keymap.set('n', '<leader>tt',        ':tabnew<CR>',         With_desc("Tab: new", opts))
vim.keymap.set('n', '<leader>tn',        ':tabNext<CR>',         With_desc("Tab: next", opts))
vim.keymap.set('n', '<leader>tc',        ':tabclose<CR>',        With_desc("Tab: close", opts))

-- Native completion menu navigation (<CR> to accept lives in plugins/autopairs.lua)
vim.keymap.set('i', '<Tab>', function()
    return vim.fn.pumvisible() == 1 and '<C-n>' or '<Tab>'
end, With_desc("Completion: next item", { expr = true }))
vim.keymap.set('i', '<S-Tab>', function()
    return vim.fn.pumvisible() == 1 and '<C-p>' or '<S-Tab>'
end, With_desc("Completion: previous item", { expr = true }))

local resize = {
  ['<A-H>'] = '<cmd>vertical resize -8<CR>',
  ['<A-L>'] = '<cmd>vertical resize +8<CR>',
  ['<A-K>'] = '<cmd>resize +5<CR>',
  ['<A-J>'] = '<cmd>resize -5<CR>',
  ['<A-=>'] = '<C-w>=',
}

for lhs, rhs in pairs(resize) do
  vim.keymap.set({ 'n', 't' }, lhs, rhs, { desc = 'Zmiana rozmiaru okna' })
end
