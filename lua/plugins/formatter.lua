return {
	{
		"stevearc/conform.nvim",
		config = function()
			require("conform").setup({
				formatters_by_ft = {
					java = { "google-java-format" },
					lua = { "stylua" },
					xml = { "xmlformatter" },
				},
				format_on_save = { timeout_ms = 2000, lsp_format = "never" },
			})
		end,
	},

	-- For Java, use spotless to check formats
}
