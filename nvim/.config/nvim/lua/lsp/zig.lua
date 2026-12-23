vim.lsp.config.zls = {
    settings = {
        zls = {
            semantic_tokens = "partial",
        }
    }
}

vim.lsp.enable({ "zls" })
