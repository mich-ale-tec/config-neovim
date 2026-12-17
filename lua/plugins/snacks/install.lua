return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	opts = {
		explorer = {
			enabled = true,
		},
		quickfile = { enabled = true },
		scroll = { enabled = true },
		statuscolumn = { enabled = true },
		picker = {
			enabled = true,
			sources = {
				explorer = {
					layout = { preview = "main" },
					jump = { close = true },
				},
			},
		},
		terminal = { enabled = true },
	},
}
