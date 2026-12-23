print("Loading plugin autopairs")
vim.pack.add({
    { src = "https://github.com/windwp/nvim-autopairs" },
})

local autopairs = require("nvim-autopairs")
autopairs.setup({
    map_cr = false, -- <CR> mapped below, together with completion accept
})

-- <CR>: accept selected completion item (<C-y> applies snippets/imports from LSP),
-- otherwise autopairs' Enter (splits {} pairs etc.)
vim.keymap.set('i', '<CR>', function()
    if vim.fn.complete_info({ "selected" }).selected ~= -1 then
        return vim.keycode('<C-y>') -- autopairs_cr() returns raw keycodes, so no replace_keycodes
    end
    return autopairs.autopairs_cr()
end, With_desc("Completion accept / autopairs Enter", { expr = true, replace_keycodes = false }))
