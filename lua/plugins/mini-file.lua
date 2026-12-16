return {
	{
		"nvim-mini/mini.files",
		version = "*",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config = function()
			require("mini.files").setup()
		end,
	},
	{
		"nvim-mini/mini.pairs",
		version = "*",
		config = function()
			require("mini.pairs").setup()
		end,
	},
	{
		"nvim-mini/mini.surround",
		version = "*",
		config = function()
			require("mini.surround").setup()
		end,
	},
	{
		"nvim-mini/mini.splitjoin",
		version = "*",
		config = function()
			require("mini.splitjoin").setup()
		end,
	},
	{
		"nvim-mini/mini.indentscope",
		version = "*",
		config = function()
			require("mini.indentscope").setup()
		end,
	},
	{
		"nvim-mini/mini.jump2d",
		version = "*",
		config = function()
			require("mini.jump2d").setup()
		end,
	},
	{
		"nvim-mini/mini.diff",
		version = "*",
		config = function()
			require("mini.diff").setup({
				mappings = {
					-- Apply hunks inside a visual/operator region
					apply = "",

					-- Reset hunks inside a visual/operator region
					reset = "",

					-- Hunk range textobject to be used inside operator
					-- Works also in Visual mode if mapping differs from apply and reset
					textobject = "",

					-- Go to hunk range in corresponding direction
					goto_first = "",
					goto_prev = "",
					goto_next = "",
					goto_last = "",
				},
			})
		end,
	},
}
