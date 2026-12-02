vim.pack.add({ "https://github.com/neovim/nvim-lspconfig" })

-- lsp config for rust
vim.lsp.config("rust_analyzer", {
    settings = {
        ["rust-analyzer"] = {
            cargo = {
                allFeatures = true,
            },
            check = {
                command = "clippy",
            },
        },
    },
})

vim.lsp.enable({ "lua_ls", "pyright", "rust_analyzer", "clangd" })
