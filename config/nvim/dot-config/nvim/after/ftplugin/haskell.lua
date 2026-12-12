vim.bo.expandtab = true
vim.bo.tabstop = 4
vim.bo.shiftwidth = 4
vim.wo.list = true

local bufnr = vim.api.nvim_get_current_buf()
local haskell_add_result = vim.treesitter.language.add('haskell')
if type(haskell_add_result) == "string" then
		vim.print("Couldn't add haskell treesitter. Did you install the parser and queries? Error:" .. haskell_add_result)
else
		vim.treesitter.language.register('haskell', { 'hs', 'lhs' })
		vim.treesitter.start(bufnr, 'haskell')
end
