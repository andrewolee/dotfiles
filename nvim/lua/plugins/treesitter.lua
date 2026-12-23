local parsers = { "lua", "vim", "vimdoc", "bash", "c", "python", "c_sharp" }
-- Only install these where the language is set up
for _, lang in ipairs({ "go", "dart" }) do
    if vim.fn.executable(lang) == 1 then
        table.insert(parsers, lang)
    end
end

return {
    {
        "nvim-treesitter/nvim-treesitter",
        branch = 'master',
        lazy = false,
        build = ":TSUpdate",
        config = function()
            require('nvim-treesitter.configs').setup({
                ensure_installed = parsers,
                highlight = { enable = true },
                indent = { enable = true },
            })
        end,
    }
}
