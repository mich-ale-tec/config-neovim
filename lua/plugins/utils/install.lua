return {
	marks = {
		"chentoast/marks.nvim",
		event = "VeryLazy",
		opts = {},
	},
	surround = {
		"kylechui/nvim-surround",
		version = "*",
		event = "VeryLazy",
		config = true,
	},
	vim_repeat = {
		"tpope/vim-repeat",
	},
	autopairs = {
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		config = true,
	},
	comment = {
		"numToStr/Comment.nvim",
		config = true,
	},
	recorder = {
		"chrisgrieser/nvim-recorder",
		dependencies = "rcarriga/nvim-notify",
		opts = {},
	},
	markdown = {
		"MeanderingProgrammer/render-markdown.nvim",
	},
	todo = {
		"folke/todo-comments.nvim",
		dependencies = { "nvim-lua/plenary.nvim" },
		opts = {},
	},
	autotag = {
		"windwp/nvim-ts-autotag",
	},
	iluminate = {
		"RRethy/vim-illuminate",
	},
	showkeys = {
		"nvzone/showkeys",
		cmd = "ShowkeysToggle",
		opts = {
			position = "top-right",
			show_count = true,
		},
	},
	templatestring = { "axelvc/template-string.nvim" },
	notify = {
		"rcarriga/nvim-notify",
		opts = {
			background_colour = "#1a1b26",
		},
	},
}
