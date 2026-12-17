local map = vim.keymap.set

local function toggleTerminal()
	Snacks.terminal.toggle(nil, { win = { position = "bottom", height = 0.3 } })
end

map({ "n", "t" }, "<M-j>", toggleTerminal, { desc = "Toggle terminal" })
