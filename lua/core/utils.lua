---@param opts vim.keymap.set.Opts
---@param descripcion string
_G.wraperDescription = function(opts, descripcion)
	return vim.tbl_extend("force", opts, {
		desc = descripcion,
	})
end
