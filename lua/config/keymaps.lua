local map = function(mode, lhs, rhs, opts)
	opts = opts or {}
	vim.keymap.set(mode, lhs, rhs, {
		silent = true,
		desc = opts.desc,
		buffer = opts.buf,
	})
end

vim.g.mapleader = " "

-----------------------------------------------------------------
---                         HIGHLIGHT                         ---
-----------------------------------------------------------------
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear highlight search" })

-----------------------------------------------------------------
---                          YANKING                          ---
-----------------------------------------------------------------
map({ "n", "v" }, "<leader>y", '"+y', { desc = "Copy to clipboard" })

-----------------------------------------------------------------
---                           GIT                             ---
-----------------------------------------------------------------
map("n", "<leader>gg", "<cmd>LazyGit<CR>", { desc = "Open LazyGit" })

-----------------------------------------------------------------
---                        NAVIGATION                         ---
-----------------------------------------------------------------
--- Buffer Navigation
map("n", "<C-d>", "<C-d>zz", { desc = "Center after half-page down" })
map("n", "<C-u>", "<C-u>zz", { desc = "Center after half-page up" })
map("n", "n", "nzzzv", { desc = "Center during search next" })
map("n", "N", "Nzzzv", { desc = "Center during search prev" })

-- Line Navigation
map("v", "J", "<cmd>m '>+1<CR>gv=gv", { desc = "Move selected block down" })
map("v", "K", "<cmd>m '<-2<CR>gv=gv", { desc = "Move selected block up" })

-- Pane Navigation
map("n", "<C-h>", "<C-w>h", { desc = "Move to left split" })
map("n", "<C-j>", "<C-w>j", { desc = "Move to bottom split" })
map("n", "<C-k>", "<C-w>k", { desc = "Move to top split" })
map("n", "<C-l>", "<C-w>l", { desc = "Move to right split" })

-----------------------------------------------------------------
---                   PANE MANIPULATION                       ---
-----------------------------------------------------------------
-- Split Panes
map("n", "<leader>|", "<cmd>vsplit<CR>", { desc = "Vertical Split" })
map("n", "<leader>_", "<cmd>split<CR>", { desc = "Horizontal Split" })

-- Resize Panes
map("n", "<C-left>", "<cmd>vertical resize -4<CR>", { desc = "Decreasing the width of the pane" })
map("n", "<C-right>", "<cmd>vertical resize +4<CR>", { desc = "Increasing the width of the pane" })
map("n", "<C-up>", "<cmd>resize +4<CR>", { desc = "Increasing the height of the pane" })
map("n", "<C-down>", "<cmd>resize -4<CR>", { desc = "Decreasing the height of the pane" })

-----------------------------------------------------------------
---                    FILE EXPLORATION                       ---
-----------------------------------------------------------------
map("n", "<leader>e", "<cmd>lua MiniFiles.open()<cr>", { desc = "Toggle File Explorer" })

-----------------------------------------------------------------
---                   BUFFER NAVIGATION                       ---
-----------------------------------------------------------------
-- map("n", "<S-h>", ":bprevious<CR>", "Go to previous buffer")
-- map("n", "<S-l>", ":bnext<CR>", "Go to next buffer")
map("n", "<leader>bd", "<cmd>bp|bd #<CR>", { desc = "Delete a buffer" })

-----------------------------------------------------------------
---                      DIAGNOSTICS                          ---
-----------------------------------------------------------------
map("n", "<leader>dd", "<cmd>lua vim.diagnostic.open_float()<CR>", { desc = "Open [D]iagnostic [D]escription" })
map("n", "<leader>dq", "<cmd>lua vim.diagnostic.setloclist()<CR>", { desc = "Open [D]iagnostics [Q]uickfix List" })

-----------------------------------------------------------------
---                        NAVIGATE LSP                       ---
-----------------------------------------------------------------
vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("Telescope-LSP-Attach", { clear = true }),
	callback = function(event)
		local buf = event.buf

		map("n", "grr", function()
			require("telescope.builtin").lsp_references()
		end, { buf = buf, desc = "[G]o to [R]eferences" })

		map("n", "gri", function()
			require("telescope.builtin").lsp_implementations()
		end, { buf = buf, desc = "[G]o to [I]mplementations" })

		map("n", "grd", function()
			require("telescope.builtin").lsp_definitions()
		end, { buf = buf, desc = "[G]o to [D]efinitions" })

		map("n", "gO", function()
			require("telescope.builtin").lsp_document_symbols()
		end, { buf = buf, desc = "[G]o to Document Symbols" })

		map("n", "gW", function()
			require("telescope.builtin").lsp_dynamic_workspace_symbols()
		end, { buf = buf, desc = "[G]o to [W]orkspace Symbols" })

		map("n", "grt", function()
			require("telescope.builtin").lsp_type_definitions()
		end, { buf = buf, desc = "[G]o to [T]ype Definitions" })

		map({ "n", "x" }, "gra", vim.lsp.buf.code_action, { desc = "[G]o to Code [A]ction" })

		map("n", "grn", vim.lsp.buf.rename, { desc = "[R]ename" })
	end,
})

-----------------------------------------------------------------
---                        SEARCH                             ---
-----------------------------------------------------------------
map("n", "<leader>sh", function()
	require("telescope.builtin").help_tags()
end, { desc = "[S]earch [H]elp" })

map("n", "<leader>sk", function()
	require("telescope.builtin").keymaps()
end, { desc = "[S]earch [K]eymaps" })

map("n", "<leader>sf", function()
	require("telescope.builtin").find_files()
end, { desc = "[S]earch [F]iles" })

map("n", "<leader>ss", function()
	require("telescope.builtin").builtin()
end, { desc = "[S]earch [S]elect Telescope" })

map({ "n", "v" }, "<leader>sw", function()
	require("telescope.builtin").grep_string()
end, { desc = "[S]earch Current [W]ord" })

map("n", "<leader>sg", function()
	require("telescope.builtin").live_grep()
end, { desc = "[S]earch by [G]rep" })

map("n", "<leader>sd", function()
	require("telescope.builtin").diagnostics()
end, { desc = "[S]earch [D]iagnostics" })

map("n", "<leader>sr", function()
	require("telescope.builtin").resume()
end, { desc = "[S]earch [R]esume" })

map("n", "<leader>s.", function()
	require("telescope.builtin").oldfiles()
end, { desc = "[S]earch Recent Files ('.' for repeat)" })

map("n", "<leader>sc", function()
	require("telescope.builtin").commands()
end, { desc = "[S]earch Commands" })

map("n", "<leader>sn", "<cmd>Telescope noice<cr>", { desc = "Noice history (Telescope)" })

-- -----------------------------------------------------------------
-- ---                        DEBUGGER                           ---
-- -----------------------------------------------------------------
-- map("n", "<leader>dt", function()
-- 	require("dapui").toggle()
-- end, "[D]ap: Toggle UI")
--
-- map("n", "<leader>dc", function()
-- 	require("dap").continue()
-- end, "[D]ap: [C]ontinue or Start Debugging")
--
-- map("n", "<leader>dso", function()
-- 	require("dap").step_over()
-- end, "[D]ap: [S]tep [O]ver the current line")
--
-- map("n", "<leader>dsi", function()
-- 	require("dap").step_into()
-- end, "[D]ap: [S]tep [I]nto the current expression ")
--
-- map("n", "<leader>dsO", function()
-- 	require("dap").step_out()
-- end, "[D]ap: [S]tep [O]ut of the current scope")
--
-- map("n", "<leader>db", function()
-- 	require("dap").toggle_breakpoint()
-- end, "[D]ap: Toggle [B]reakpoint")
--
-- map("n", "<leader>dB", function()
-- 	require("dap").set_breakpoint()
-- end, "[D]ap: Set [B]reakpoint")
--
-- map("n", "<leader>dr", function()
-- 	require("dap").repl.open()
-- end, "[D]ap: Open [R]epl")
--
-- map("n", "<leader>dC", function()
-- 	require("dap").disconnect()
-- end, "[D]ap: Dis[C]onnect")
--
-- map("n", "<leader>dT", function()
-- 	require("dap").terminate()
-- end, "[D]ap: [T]erminate")
--
-- map("n", "<leader>dh", function()
-- 	require("dap.ui.widgets").hover()
-- end, "[D]ap: [H]over")
--
-- map("n", "<leader>dp", function()
-- 	require("dap.ui.widgets").preview()
-- end, "[D]ap: [P]review")
--
--
