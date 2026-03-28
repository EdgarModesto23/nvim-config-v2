-- EXAMPLE
local on_attach = require("nvchad.configs.lspconfig").on_attach
local capabilities = require("nvchad.configs.lspconfig").capabilities
local util = require("lspconfig/util")

vim.lsp.config('cmake', { on_attach = on_attach,
  capabilities = capabilities,
})

vim.lsp.config('docker_compose_language_service', {
  on_attach = on_attach,
  capabilities = capabilities
})

vim.lsp.config('eslint', {
  on_attach = on_attach,
  capabilities = capabilities,
})

vim.lsp.config('bashls', {
  on_attach = on_attach,
  capabilities = capabilities,
})

vim.lsp.config('ts_ls', {
  on_attach = on_attach,
  capabilities = capabilities,
})

vim.lsp.config('tailwindcss', {
  on_attach = on_attach,
  capabilities = capabilities,
  filetypes = { "html", "css", "javascript", "typescript", "typescriptreact" },
})

vim.lsp.config('pyright', {
  on_attach = on_attach,
  capabilities = capabilities,
  filetypes = { "python" },
})

vim.lsp.config('clangd', {
  on_attach = function(client, bufnr)
    client.server_capabilities.signatureHelpProvider = false
    on_attach(client, bufnr)
  end,
  capabilities = capabilities,
})


vim.lsp.config('gopls', {
  on_attach = on_attach,
  capabilities = capabilities,
})

vim.lsp.config('rust_analyzer', {
  on_attach = on_attach,
  capabilities = capabilities,
  filetypes = { "rust" },
  root_dir = util.root_pattern("Cargo.toml"),
  settings = {
    ['rust_analyzer'] = {
      cargo = {
        allFeatures = true
      }
    }
  }
})

vim.lsp.config('lua_ls', {
  on_attach = on_attach,
  capabilities = capabilities
})

vim.lsp.config('svelte-language-server', {
  on_attach = on_attach,
  capabilities = capabilities
})

vim.lsp.enable('svelte-language-server')
vim.lsp.enable('lua_ls')
vim.lsp.enable('gopls')
vim.lsp.enable('rust_analyzer')
vim.lsp.enable('clangd')
vim.lsp.enable('pyright')
vim.lsp.enable('tailwindcss')
vim.lsp.enable('ts_ls')
vim.lsp.enable('bashls')
vim.lsp.enable('docker_compose_language_service')
vim.lsp.enable('cmake')
