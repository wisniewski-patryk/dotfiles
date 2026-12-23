vim.lsp.config.angularls = {
    -- AngularLS often requires explicitly defining root markers to activate properly
    root_dir = require('lspconfig.util').root_pattern('angular.json', 'project.json', 'package.json'),
}

vim.lsp.enable({ "angularls" })
