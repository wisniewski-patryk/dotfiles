print("Loading lsps and lspconfig plugin")

vim.pack.add({
    { src = "https://github.com/neovim/nvim-lspconfig" }
})

-- Load shared first so others can use it
local shared = require("lsp.shared")

vim.lsp.config("*", {
    capabilities = shared.capabilities,
})

-- Keymaps and completion for every server. LspAttach instead of on_attach in "*",
-- because lspconfig's own on_attach (roslyn_ls, rust_analyzer, clangd) would override it.
vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("lsp_shared_attach", { clear = true }),
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        if client then
            shared.on_attach(client, args.buf)
        end
    end,
})

require("lsp.lua")
require("lsp.rust")
require("lsp.zig")
require("lsp.typescript")
require("lsp.angular")
require("lsp.roslyn")
require("lsp.clang")

vim.lsp.inlay_hint.enable(true)
