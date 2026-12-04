local telescope = require("telescope")
local actions = require("telescope.actions")
local builtin = require("telescope.builtin")
local map = vim.keymap.set
local base_opts = { noremap = true, silent = true }

local function with_desc(desc)
	return vim.tbl_extend("force", base_opts, { desc = desc })
end

telescope.setup({
	defaults = {
		prompt_prefix = "   ",
		selection_caret = "➜ ",
		path_display = { "truncate" },
		layout_strategy = "flex",
		layout_config = {
			prompt_position = "top",
			flip_columns = 120,
			horizontal = { preview_width = 0.55 },
			vertical = { preview_height = 0.5 },
		},
		sorting_strategy = "ascending",
		file_ignore_patterns = {
			"node_modules/",
			"^%.git/",
			"^dist/",
			"^build/",
			"%.idea/",
			"%.log$",
		},
		mappings = {
			i = {
				["<C-j>"] = actions.move_selection_next,
				["<C-k>"] = actions.move_selection_previous,
				["<Esc>"] = actions.close,
			},
		},
	},
	pickers = {
		find_files = { hidden = true },
		buffers = { sort_mru = true, ignore_current_buffer = true },
		lsp_references = { show_line = false },
	},
	extensions = {
		fzf = {
			fuzzy = true,
			override_generic_sorter = true,
			override_file_sorter = true,
			case_mode = "smart_case",
		},
		["ui-select"] = require("telescope.themes").get_dropdown({}),
	},
})

-- Extensiones: siempre después de setup() y protegidas
for _, ext in ipairs({ "fzf", "luasnip", "yank_history", "ui-select" }) do
	pcall(telescope.load_extension, ext)
end

-- LSP
map("n", "gd", function()
	builtin.lsp_definitions({ reuse_win = true })
end, with_desc("Go Definition"))
map("n", "gy", builtin.lsp_type_definitions, with_desc("Go Type Definition"))
map("n", "gi", builtin.lsp_implementations, with_desc("Go Implementation"))
map("n", "gr", builtin.lsp_references, with_desc("Go References"))
map("n", "<leader>ci", builtin.lsp_incoming_calls, with_desc("Incoming calls"))
map("n", "<leader>co", builtin.lsp_outgoing_calls, with_desc("Outgoing calls"))
map("n", "<leader>ds", builtin.lsp_document_symbols, with_desc("Document symbols"))
map("n", "<leader>ws", builtin.lsp_dynamic_workspace_symbols, with_desc("Workspace symbols"))
map("n", "<leader>fd", builtin.diagnostics, with_desc("Diagnostics"))

-- Búsqueda
map("n", "<C-e>", builtin.find_files, with_desc("Find files"))
map("n", "<leader>fg", builtin.live_grep, with_desc("Live grep"))
map("n", "<leader>fw", builtin.grep_string, with_desc("Grep word under cursor"))
map("n", "<leader>/", builtin.current_buffer_fuzzy_find, with_desc("Search in buffer"))
map("n", "<leader>fb", builtin.buffers, with_desc("Buffers"))
map("n", "<leader>fr", builtin.oldfiles, with_desc("Recent files"))
map("n", "<leader>fR", builtin.resume, with_desc("Resume last picker"))
map("n", "<leader>fh", builtin.help_tags, with_desc("Help tags"))

-- Git
map("n", "<leader>gf", builtin.git_files, with_desc("Git files"))
map("n", "<leader>gs", builtin.git_status, with_desc("Git status"))

-- Extensiones
map("n", "<leader>fs", "<cmd>Telescope luasnip<CR>", with_desc("Find snippets"))
map("n", "<leader>fy", "<cmd>Telescope yank_history<CR>", with_desc("Yank history"))
