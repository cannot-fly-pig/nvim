local capabilities = require("ddc_source_lsp").make_client_capabilities()

vim.lsp.config("texlab", {
  capabilities = capabilities
})

vim.lsp.enable("texlab")


vim.lsp.config("clangd", {
  capabilities = capabilities
})

vim.lsp.enable("clangd")

-- ts_ls
vim.lsp.config("ts_ls", {
  root_markers = {
    'package.json'
  },
  workspace_required = true,
  capabilities = capabilities,
})

vim.lsp.enable("ts_ls")

vim.lsp.config("denols", {
  root_markers = {
    'deno.json',
    'deno.jsonc',
    'deps.ts',
    'deno.lock'
  },
  workspace_required = true,
  capabilities = capabilities,
})

vim.lsp.enable("denols")

vim.diagnostic.config {
  severity_sort = true,
  float = {
    border = 'single',
    title = '',
    header = {},
    suffix = {},
    format = function(diag)
      if diag.code then
        return string.format('[%s](%s): %s', diag.source, diag.code, diag.message)
      else
        return string.format('[%s]: %s', diag.source, diag.message)
      end
    end,
  },
}
