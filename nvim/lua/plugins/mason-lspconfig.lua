-- Only install servers whose runtime is available on this machine
local servers = { "lua_ls" }
if vim.fn.executable('dotnet') == 1 then
    table.insert(servers, "omnisharp")
end
if vim.fn.executable('npm') == 1 then
    table.insert(servers, "pyright")
end

return {
    "mason-org/mason-lspconfig.nvim",
    opts = {
        ensure_installed = servers,
        automatic_enable = {
            exclude = { "stylua" },
        },
    },
    dependencies = {
        { "mason-org/mason.nvim", opts = {} },
        "neovim/nvim-lspconfig",
    },
}
