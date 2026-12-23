local M = {}

M.on_attach = function(client, bufnr)
    -- Native completion (replaces nvim-cmp)
    if client:supports_method("textDocument/completion") then
        vim.lsp.completion.enable(true, client.id, bufnr, { autotrigger = true })
        -- Let 'autocomplete' query LSP (omnifunc) alongside buffer words
        if not vim.bo[bufnr].complete:find("^o") then
            vim.bo[bufnr].complete = "o," .. vim.bo[bufnr].complete
        end
    end

    local opts = { buffer = bufnr, remap = false }
    vim.keymap.set("n", "gd", function() vim.lsp.buf.definition() end, With_desc("LSP: Go to definition", opts))
    vim.keymap.set("n", "gK", function() vim.lsp.buf.hover() end, With_desc("LSP: Hover documentations", opts))
    vim.keymap.set("n", "K", function() vim.lsp.buf.hover() end, With_desc("LSP: Hover documentations", opts))
    vim.keymap.set("n", "gra", function() vim.lsp.buf.code_action() end, With_desc("LSP: Code action", opts))
    vim.keymap.set("n", "grr", function() vim.lsp.buf.references() end, With_desc("LSP: References", opts))
    vim.keymap.set("n", "grn", function() vim.lsp.buf.rename() end, With_desc("LSP: Rename symbol", opts))
    vim.keymap.set("n", "gri", function() vim.lsp.buf.implementation() end, With_desc("LSP: Go to implementation", opts))
    vim.keymap.set("n", "grt", function() vim.lsp.buf.type_definition() end, With_desc("LSP: Jump to type definition", opts))
    vim.keymap.set("n", "grx", function() vim.lsp.codelens.run() end, With_desc("LSP: Run codelens", opts))
    vim.keymap.set("n", "<leader>vws", function() vim.lsp.buf.workspace_symbol() end, With_desc("LSP: Workspace symbol", opts))
    vim.keymap.set("n", "<leader>vd", function() vim.diagnostic.open_float() end, With_desc("LSP: Open diagnostic float", opts))
    vim.keymap.set("n", "[d", function() vim.diagnostic.get_next() end, With_desc("LSP: Next diagnostic", opts))
    vim.keymap.set("n", "]d", function() vim.diagnostic.get_prev() end, With_desc("LSP: Previous diagnostic", opts))
    vim.keymap.set("i", "<C-h>", function() vim.lsp.buf.signature_help() end, With_desc("LSP: Signature help", opts))
end

-- Capabilities (native completion is advertised by default)
M.capabilities = vim.lsp.protocol.make_client_capabilities()

return M
