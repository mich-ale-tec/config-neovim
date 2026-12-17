vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
local map = vim.keymap.set
local opts = { noremap = true, silent = true }

-- =========================
-- FUNCTIONS
-- =========================
local function clearSearchHighlight()
	vim.cmd("nohlsearch")
end
-- =========================
-- BASICO
-- =========================
map("n", "<leader>w", "<cmd>w<CR>", wraperDescription(opts, "Save"))
map("n", "<leader>q", "<cmd>q<CR>", wraperDescription(opts, "Close"))
map("n", "<leader>-", clearSearchHighlight, wraperDescription(opts, "Clear Search Highlight"))
-- =========================
-- BUFFERS
-- =========================
map("n", "<S-l>", ":BufferLineCycleNext<CR>", wraperDescription(opts, "Next Buffer"))
map("n", "<S-h>", ":BufferLineCyclePrev<CR>", wraperDescription(opts, "Back Buffer"))
-- =========================
-- EDICION
-- =========================
map("i", "jk", "<ESC>", opts)
-- =========================
-- TREE
-- =========================
map("n", "<leader>fe", function()
	Snacks.explorer()
end, wraperDescription(opts, "Explorer (abrir/cerrar)"))
map("n", "<leader>fE", function()
	Snacks.explorer.reveal()
end, wraperDescription(opts, "Explorer en el archivo actual"))
