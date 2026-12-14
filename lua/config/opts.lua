vim.opt.number = true;
vim.opt.relativenumber = true;
vim.opt.shiftwidth = 4;
vim.opt.tabstop = 4;
vim.opt.scrolloff = 10;

-- Set a colorcolumn at max line length
vim.opt.colorcolumn = "+1"

-- Diagnostics
vim.diagnostic.config({
	virtual_text = true,
	signs = true,
	update_in_insert = false,
	underline = true,
	severity_sort = true,
	float = {
		border = 'rounded',
		source = true,
	},
})

-- Highlighting
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "c", "lua", "markdown" },
	callback = function() vim.treesitter.start() end,
})

-- Change the colorscheme
-- vim.cmd.colorscheme "minimalist"
-- vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
