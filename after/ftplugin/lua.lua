vim.lsp.config("lua_ls", {
	capabilities = require("blink-cmp").get_lsp_capabilities(),

	on_attach = function(client, bufnr)
		require("nvim-navic").attach(client, bufnr)
	end,

	cmd = { "lua-language-server" },
	filetypes = { "lua" },
	root_markers = { ".luarc.json", ".luarc.jsonc", ".stylua.toml", "stylua.toml", ".git" },
	settings = {
		Lua = {
			runtime = { version = "LuaJIT" },
			diagnostics = { globals = { "vim" } },
			telemetry = { enable = false },
		},
	},
})
vim.lsp.enable("lua_ls")
