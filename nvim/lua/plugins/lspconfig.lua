return {
    "neovim/nvim-lspconfig",
    config = function()
        -- These servers come from the system, not Mason. Only enable them if present.
        -- Dart's LSP ships inside the Dart SDK itself
        if vim.fn.executable('dart') == 1 then
            vim.lsp.enable('dartls')
        end
        if vim.fn.executable('clangd') == 1 then
            vim.lsp.enable('clangd')
        end
    end,
}
