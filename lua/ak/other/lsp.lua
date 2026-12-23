-- On windows, testing mini.nvim, no need for an lsp
if vim.fn.has('win32') == 1 then return end

vim.lsp.enable({
  'basedpyright',
  'bashls',
  'clangd',
  'gopls',
  'jsonls',
  'lua_ls',
  'marksman',
  'ruff',
  'rust_analyzer',
  'texlab',
  'yamlls',
})

Config.toggle_hints = function() vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled()) end
