return {
	"saghen/blink.cmp",
	version = "1.*",
	dependencies = { "rafamadriz/friendly-snippets" },

	---@module 'blink.cmp'
	---@type blink.cmp.Config
	opts = {
		keymap = {
			preset = "enter",
			["<Tab>"] = { "select_next", "fallback" },
			["<S-Tab>"] = { "select_prev", "fallback" },
		},

		completion = {
			documentation = { auto_show = true },
			accept = { auto_brackets = { enabled = false } },
		},

		sources = { default = { "lsp", "path", "snippets", "buffer" } },

		fuzzy = { implementation = "lua" },
	},
}
