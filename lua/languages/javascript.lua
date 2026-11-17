local vue_language_server_path = vim.fn.stdpath("data")
	.. "/mason/packages/vue-language-server/node_modules/@vue/language-server"

local vue_plugin = {
	name = "@vue/typescript-plugin",
	location = vue_language_server_path,
	languages = { "vue" },
	configNamespace = "typescript",
}

vim.lsp.config("vtsls", {
	cmd = { "vtsls", "--stdio" },
	filetypes = {
		"typescript",
		"typescriptreact",
		"javascript",
		"javascriptreact",
		"vue",
	},
	root_markers = { "tsconfig.json", "package.json", ".git" },
	settings = {
		vtsls = {
			tsserver = {
				globalPlugins = { vue_plugin }, -- nuevo
			},
		},
	},
})
vim.lsp.enable("vtsls")

vim.lsp.config("svelte", {
	cmd = { "svelteserver", "--stdio" },
	filetypes = { "svelte" },
})
vim.lsp.enable("svelte")

vim.lsp.config("vue_ls", {
	cmd = { "vue-language-server", "--stdio" },
	filetypes = { "vue" },
	root_markers = { "package.json", "nuxt.config.ts", ".git" },
})
vim.lsp.enable("vue_ls")
