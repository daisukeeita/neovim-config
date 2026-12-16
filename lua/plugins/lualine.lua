local function lsp_attached()
	local clients = vim.lsp.get_clients()
	local lsp_names = {}

	for _, client in pairs(clients) do
		if client.attached_buffers[vim.api.nvim_get_current_buf()] then
			table.insert(lsp_names, client.name)
		end
	end

	return #lsp_names > 0 and "  " .. table.concat(lsp_names, ", ") or "No LSP"
end

return {
	{
		"nvim-lualine/lualine.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config = function()
			require("lualine").setup({
				options = {
					theme = "catppuccin-nvim",
					section_separators = { left = "", right = "" },
					component_separators = { left = "", right = "" },
				},

				sections = {
					lualine_a = { { "datetime", style = "  %H:%M:%S" } },
					lualine_b = { "branch", "diff", "diagnostics" },
					lualine_c = {
						{ lsp_attached },
						{ "filename" },
						{
							function()
								return require("nvim-navic").get_location()
							end,
							cond = function()
								return require("nvim-navic").is_available()
							end,
						},
					},
					lualine_x = { "encoding", "fileformat", "filetype" },
					lualine_y = { "progress", "location" },
					lualine_z = {
						{
							require("noice").api.status.command.get,
							cond = require("noice").api.status.command.has,
							color = function()
								local palette = require("catppuccin.palettes").get_palette()
								return { fg = palette.crust } -- Options: peach, mauve, blue, green, flamingo, etc.
							end,
						},
						{ "datetime", style = "󰃭 %a %b %d" },
					},
				},
			})
		end,
	},
}
