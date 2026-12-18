return {
	{
		"catppuccin/nvim",
		name = "catppuccin",
		priority = 1000,
		config = function()
			require("catppuccin").setup({
				flavour = "auto",
				background = {
					light = "latte",
					dark = "frappe",
				},
				transparent_background = false,
				float = {
					transparent = true, -- enable transparent floating windows
					solid = false, -- use solid styling for floating windows, see |winborder|
				},
				dim_inactive = {
					enabled = true,
				},
				styles = { -- Handles the styles of general hi groups (see `:h highlight-args`):
					comments = { "italic" }, -- Change the style of comments
					conditionals = { "italic" },
					loops = { "italic" },
					functions = { "bold" },
					keywords = { "italic" },
					strings = {},
					variables = {},
					numbers = {},
					booleans = { "bold" },
					properties = {},
					types = {},
					operators = {},
					-- miscs = {}, -- Uncomment to turn off hard-coded styles
				},
				integrations = {
					blink_cmp = {
						style = "bordered",
					},
					dadbod_ui = true,
					dap_ui = true,
					mason = true,
					mini = {
						enabled = true,
						indentscope_color = "", -- catppuccin color (eg. `lavender`) Default: text
					},
					navic = {
						enabled = false,
						custom_bg = "NONE", -- "lualine" will set background to mantle
					},
					neotest = true,
					noice = true,
					telescope = {
						enabled = true,
					},
					treesitter_context = true,
					which_key = true,
				},
			})
			vim.cmd.colorscheme("catppuccin-nvim")
		end,
	},
	{
		"folke/noice.nvim",
		event = "VeryLazy",
		dependencies = {
			"MunifTanjim/nui.nvim",
			"rcarriga/nvim-notify",
			"nvim-telescope/telescope.nvim",
		},
		opts = {
			lsp = {
				override = {
					["vim.lsp.util.convert_input_to_markdown_lines"] = true,
					["vim.lsp.util.stylize_markdown"] = true,
				},
			},
			presets = {
				bottom_search = true, -- classic bottom search bar
				command_palette = true, -- cmdline + popupmenu grouped at top
				long_message_to_split = true, -- long output goes to a split
				lsp_doc_border = true,
			},
			routes = {
				-- Quiet the noise from "written" messages
				{
					filter = { event = "msg_show", kind = "", find = "written" },
					view = "mini",
				},
				-- Undo/redo boundary messages -> mini instead of a stacking popup
				{
					filter = { event = "msg_show", find = "Already at" },
					view = "mini",
				},
			},
		},
		config = function(_, opts)
			require("noice").setup(opts)
			require("telescope").load_extension("noice")
		end,
	},
	{
		"SmiteshP/nvim-navic",
		config = function()
			require("nvim-navic").setup({
				highlight = true,
			})
		end,
	},
	{
		"sphamba/smear-cursor.nvim",
		opts = {},
	},
	{
		"karb94/neoscroll.nvim",
		opts = {},
	},
}
