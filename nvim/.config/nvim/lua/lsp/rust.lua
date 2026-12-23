vim.lsp.config.rust_analyzer = {
    settings = {
        rust_analyzer = {
            cargo = {
                allFeatures = true,
                loadOutDirsFromCheck = true,
            },
            procMacro = {
                enable = true,
            },
        }
    },
}

vim.lsp.enable({ "rust_analyzer" })
