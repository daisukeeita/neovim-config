return {
	{
		"tiagovla/scope.nvim",
		event = "VeryLazy",
		opts = {},
	},
	{
		"akinsho/bufferline.nvim",
		version = "*",
		dependencies = { "nvim-tree/nvim-web-devicons", "tiagovla/scope.nvim" },
		after = "catppuccin",
		opts = {
			options = {
				mode = "buffers",
				diagnostics = "nvim_lsp",
			},
		},
		config = function()
			require("bufferline").setup({
				highlights = require("catppuccin.special.bufferline").get_theme(),
			})
		end,
	},
}
