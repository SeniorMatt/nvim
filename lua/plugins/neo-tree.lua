return {
	{
		"nvim-neo-tree/neo-tree.nvim",
		branch = "v3.x",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"MunifTanjim/nui.nvim",
			"nvim-tree/nvim-web-devicons", -- optional, but recommended
		},
		lazy = false,             -- neo-tree will lazily load itself
		opts = {
			-- fixes that annoying empty buffer.
			event_handlers = {
				{
					event = "file_opened",
					handler = function()
						if vim.api.nvim_buf_get_name(1) == "" and not vim.bo[1].modified then
							vim.cmd("silent! bdelete 1")
						end
					end,
				},
			},
			filesystem = {
				filtered_items = {
					visible = false, -- when true, they will just be displayed differently than normal items
					hide_by_pattern = {
						"*.uid",
					},
				},
			},
		},
		keys = {
			{ "<C-n>", "<cmd>Neotree toggle left<cr>" },
			{ "<leader>q", "<C-w>q" },
		},
	}
}
