local function on_cursor_hold()
  if vim.lsp.status() then
    vim.diagnostic.open_float()
  end
end

local diagnostic_hover_augroup_name = "lspconfig-diagnostic"
vim.api.nvim_set_option('updatetime', 200)
vim.api.nvim_create_augroup(diagnostic_hover_augroup_name, { clear = true })
vim.api.nvim_create_autocmd({ "CursorHold" }, { group = diagnostic_hover_augroup_name, callback = on_cursor_hold })

local template_augroup_name = "template"
vim.api.nvim_create_augroup(template_augroup_name, { clear = true })
vim.api.nvim_create_autocmd({ 'BufNewFile' }, { group = template_augroup_name,  pattern = '*.tex', command = "execute '0r ' . fnameescape(stdpath('config') . '/template/template.tex')",})
