return {
	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = {
			{
				{ "mason-org/mason.nvim", opts = {} },
			},
			"neovim/nvim-lspconfig",
		},
		lazy = false,
		keys = {
			{ '<F2>', function() vim.lsp.buf.rename() end },
			{ '<F3>', function() vim.lsp.buf.format() end },
			{ 'gd',   function() vim.lsp.buf.definition() end },
		},
		opts = {
			ensure_installed = { "lua_ls", "clangd", "roslyn_ls" },
		},
	},
}
