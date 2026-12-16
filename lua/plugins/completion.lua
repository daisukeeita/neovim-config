return {
	{
		"saghen/blink.cmp",
		version = "1.*",
		event = { "InsertEnter", "CmdlineEnter" },
		dependencies = { "L3MON4D3/LuaSnip" },

		--@module 'blink.cmp'
		--@type blink.cmp.Config
		opts = {
			snippets = { preset = "luasnip" },
			sources = {
				default = { "lazydev", "lsp", "path", "snippets", "buffer", "cmdline" },
				providers = {
					lazydev = {
						name = "LazyDev",
						module = "lazydev.integrations.blink",
						score_offset = 100,
					},
				},
			},
			appearance = { nerd_font_variant = "mono" },
			completion = {
				documentation = {
					auto_show = true,
					window = { border = "single" },
				},
				menu = {
					draw = {
						columns = {
							{ "kind_icon", gap = 1 },
							{ "label", "label_description", gap = 1 },
							{ "kind", gap = 1 },
							{ "source_name" },
						},
						treesitter = { "lsp" },
					},
					border = "single",
				},
			},
			cmdline = {
				enabled = true,
				keymap = { preset = "cmdline" },
				sources = function()
					local type = vim.fn.getcmdtype()
					if type == "/" or type == "?" then
						return { "buffer" }
					end -- search
					if type == ":" or type == "@" then
						return { "cmdline" }
					end -- ex commands, input()
					return {}
				end,
				completion = {
					menu = { auto_show = true }, -- show the popup as you type, not just on <Tab>
					ghost_text = { enabled = true },
					list = { selection = { preselect = false, auto_insert = true } },
				},
			},
		},
		opts_extend = { "sources.default" },
	},

	{
		"L3MON4D3/LuaSnip",
		version = "v2.*",
		dependencies = { "rafamadriz/friendly-snippets" },
		build = "make install_jsregexp",
		config = function()
			require("luasnip.loaders.from_vscode").lazy_load()
		end,
	},
}
