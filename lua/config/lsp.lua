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

vim.lsp.config("rust_analyzer", {
  capabilities = capabilities,
  workspace_required = true,
  settings = {
    ["rust-analyzer"] = {
      imports = {
        granularity = {
          group = "module",
        },
        prefix = "self",
      },
      cargo = {
        buildScripts = {
          enable = true,
        },
      },
      procMacro = {
        enable = true,
      },
      check = {
        command = "clippy",
      },
    },
  },
})

vim.lsp.enable("rust_analyzer")

vim.lsp.config("csharp_ls", {
  capabilities = capabilities,
  cmd = { vim.fn.expand("~/.dotnet/tools/csharp-ls") },
})

vim.lsp.enable("csharp_ls")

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
