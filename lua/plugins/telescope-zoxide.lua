return {
	{
		"jvgrootveld/telescope-zoxide",
		config = function()
			require("telescope").setup({
				extensions = {
					zoxide = {
						mappings = {
							default = {
								after_action = function(selection)
									vim.cmd("Neotree focus") -- open neo-tree and move the focus over to over there automatically
								end,
							},
						},
					},
				},
			})
			require("telescope").load_extension("zoxide")
		end,
		keys = {
			{ "<leader>fz", "<cmd>Telescope zoxide list<CR>", desc = "Zoxide" },
		},
	},
}
