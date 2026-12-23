-- vim.o.formatexpr = "v:lua.require'conform'.formatexpr()" -- conform for gq

-- On windows, testing mini.nvim, no need for conform
if vim.fn.has('win32') == 1 then return end

require('conform').setup({
  default_format_opts = { lsp_format = 'fallback' },
  format_on_save = function() -- bufnr
    if Config.disable_autoformat then return end
    return { timeout_ms = 3000, lsp_format = 'fallback' }
  end,
  formatters_by_ft = {
    css = { 'prettier' },
    go = { 'goimports', 'gofumpt' },
    html = { 'prettier' },
    javascript = { 'prettier' },
    json = { 'prettier' },
    jsonc = { 'prettier' },
    lua = { 'stylua' },
    markdown = { 'prettier' }, -- { "prettier", "markdownlint-cli2", "markdown-toc" }
    yaml = { 'prettier' },
  },
})

Config.toggle_conform = function()
  Config.disable_autoformat = not Config.disable_autoformat
  vim.notify('Auto-format ' .. (Config.disable_autoformat and 'off' or 'on'))
end
