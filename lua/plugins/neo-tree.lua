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
						for _, buf in ipairs(vim.api.nvim_list_bufs()) do
							if vim.api.nvim_buf_get_name(buf) == "" -- no file name
								and vim.bo[buf].buftype == "" -- normal buffer
								and vim.bo[buf].buflisted -- in the tab bar
								and not vim.bo[buf].modified -- untouched
								and vim.api.nvim_buf_line_count(buf) == 1
								and vim.api.nvim_buf_get_lines(buf, 0, 1, false)[1] == ""
								and #vim.fn.win_findbuf(buf) == 0 -- not on screen
							then
								vim.api.nvim_buf_delete(buf, {})
							end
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
			{ "<C-n>",     "<cmd>Neotree toggle left<cr>" },
			{ "<leader>q", "<C-w>q" },
		},
	}
}
