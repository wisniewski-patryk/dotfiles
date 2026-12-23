vim.lsp.config.vtsls = {
    settings = {
        typescript = {
            inlayHints = {
                parameterNames = { enabled = "all" },
                variableTypes = { enabled = true },
            },
        },
    },
}

vim.lsp.enable({ "vtsls" })
