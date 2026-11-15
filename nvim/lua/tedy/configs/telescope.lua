-- telescope: fuzzy finder + file browser extension
local telescope = require("telescope")
local actions = require("telescope.actions")

telescope.setup({
	defaults = {
		sorting_strategy = "ascending",
		layout_config = {
			horizontal = {
				prompt_position = "top",
			},
			vertical = {
				prompt_position = "top",
			},
		},
		prompt_prefix = " ",
		-- must be the same display width as entry_prefix below, otherwise the
		-- highlighted row shifts sideways every time you move the cursor
		selection_caret = " ",
		entry_prefix = " ",
		path_display = { "smart" },
		mappings = {
			i = {
				["<C-k>"] = actions.move_selection_previous,
				["<C-j>"] = actions.move_selection_next,
				["<C-q>"] = actions.send_selected_to_qflist + actions.open_qflist,
			},
			n = {
				["q"] = actions.close,
			},
		},
	},
	pickers = {
		find_files = { hidden = true },
	},
	extensions = {},
})

telescope.load_extension("file_browser")

local keymap = vim.keymap.set
keymap("n", "<leader>ff", "<cmd>Telescope find_files<CR>", { desc = "Telescope: find files" })
keymap("n", "<leader>fg", "<cmd>Telescope live_grep<CR>", { desc = "Telescope: live grep" })
keymap("n", "<leader>fb", "<cmd>Telescope buffers<CR>", { desc = "Telescope: buffers" })
keymap("n", "<leader>fh", "<cmd>Telescope help_tags<CR>", { desc = "Telescope: help tags" })
keymap("n", "<leader>fr", "<cmd>Telescope oldfiles<CR>", { desc = "Telescope: recent files" })
keymap("n", "<leader>e", "<cmd>Telescope file_browser path=%:p:h select_buffer=true<CR>", {
	desc = "Telescope: file browser",
})
