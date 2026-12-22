-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable",
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
	---------------------------------------------------------------------------
	-- Core
	---------------------------------------------------------------------------
	{
		"nvim-treesitter/nvim-treesitter",
		lazy = false, -- the `main` branch does not support lazy-loading
		build = ":TSUpdate",
		config = function()
			require("tedy.configs.treesitter")
		end,
	},
	{
		"nvim-tree/nvim-web-devicons",
		lazy = true,
		config = function()
			require("tedy.configs.devicons")
		end,
	},
	{ "nvim-lua/plenary.nvim", lazy = true },

	---------------------------------------------------------------------------
	-- Completion & snippets
	---------------------------------------------------------------------------
	{
		"hrsh7th/nvim-cmp",
		event = "InsertEnter",
		dependencies = {
			"hrsh7th/cmp-nvim-lsp",
			"hrsh7th/cmp-buffer",
			"hrsh7th/cmp-path",
			"hrsh7th/cmp-cmdline",
			"hrsh7th/cmp-nvim-lua",
			"L3MON4D3/LuaSnip",
			"saadparwaiz1/cmp_luasnip",
			"rafamadriz/friendly-snippets",
			"onsails/lspkind.nvim",
			{
				"windwp/nvim-autopairs",
				config = function()
					require("tedy.configs.autopairs")
				end,
			},
		},
		config = function()
			require("tedy.configs.cmp")
		end,
	},

	---------------------------------------------------------------------------
	-- LSP
	---------------------------------------------------------------------------
	{
		"neovim/nvim-lspconfig",
		event = { "BufReadPre", "BufNewFile" },
		cmd = "LspInfo",
		dependencies = {
			{
				"mason-org/mason.nvim",
				cmd = { "Mason", "MasonInstall", "MasonUninstall", "MasonUpdate" },
				config = function()
					require("mason").setup({
						ui = { border = "rounded" },
						PATH = "prepend",
					})
				end,
			},
			"mason-org/mason-lspconfig.nvim",
		},
		config = function()
			require("tedy.configs.lsp")
		end,
	},

	---------------------------------------------------------------------------
	-- Fuzzy finding
	---------------------------------------------------------------------------
	{
		"nvim-telescope/telescope.nvim",
		cmd = "Telescope",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-telescope/telescope-file-browser.nvim",
		},
		keys = {
			{ "<leader>ff", "<cmd>Telescope find_files<CR>", desc = "Telescope: find files" },
			{ "<leader>fg", "<cmd>Telescope live_grep<CR>", desc = "Telescope: live grep" },
			{ "<leader>fb", "<cmd>Telescope buffers<CR>", desc = "Telescope: buffers" },
			{ "<leader>fh", "<cmd>Telescope help_tags<CR>", desc = "Telescope: help tags" },
			{ "<leader>fr", "<cmd>Telescope oldfiles<CR>", desc = "Telescope: recent files" },
			{ "<leader>e", "<cmd>Telescope file_browser<CR>", desc = "Telescope: file browser" },
		},
		config = function()
			require("tedy.configs.telescope")
		end,
	},

	{
		"goolord/alpha-nvim",
		lazy = false,
		config = function()
			require("tedy.configs.alpha")
		end,
	},

	---------------------------------------------------------------------------
	-- UI
	---------------------------------------------------------------------------
	{
		"Mofiqul/vscode.nvim",
		lazy = false,
		priority = 1000,
	},
	{
		"nvim-lualine/lualine.nvim",
		event = "VeryLazy",
		dependencies = "nvim-tree/nvim-web-devicons",
		config = function()
			require("tedy.configs.lualine")
		end,
	},
	{
		"akinsho/bufferline.nvim",
		version = "*",
		event = "VeryLazy",
		dependencies = "nvim-tree/nvim-web-devicons",
		config = function()
			require("tedy.configs.bufferline")
		end,
	},
	{
		"lukas-reineke/indent-blankline.nvim",
		main = "ibl",
		event = "VeryLazy",
		config = function()
			require("tedy.configs.blankline")
		end,
	},

	---------------------------------------------------------------------------
	-- Editing
	---------------------------------------------------------------------------
	{
		"numToStr/Comment.nvim",
		event = "VeryLazy",
		config = function()
			require("tedy.configs.comment")
		end,
	},
	{
		"RRethy/vim-illuminate",
		event = "VeryLazy",
		config = function()
			require("tedy.configs.illuminate")
		end,
	},
	{
		"kylechui/nvim-surround",
		version = "*",
		event = "VeryLazy",
		config = function()
			require("nvim-surround").setup({})
		end,
	},
	{
		"akinsho/toggleterm.nvim",
		event = "VeryLazy",
		config = function()
			require("tedy.configs.toggleterm")
		end,
	},
	{
		"lewis6991/gitsigns.nvim",
		event = { "BufReadPre", "BufNewFile" },
		config = function()
			require("tedy.configs.gitsigns")
		end,
	},
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		config = function()
			require("which-key").setup({})
		end,
	},

	---------------------------------------------------------------------------
	-- Org mode
	---------------------------------------------------------------------------
	{
		"nvim-orgmode/orgmode",
		ft = "org",
		config = function()
			require("orgmode").setup({
				org_agenda_files = "~/org/**/*",
				org_default_notes_file = "~/org/study-log.org",
			})
		end,
	},
	{
		"akinsho/org-bullets.nvim",
		ft = "org",
		dependencies = "nvim-orgmode/orgmode",
		config = function()
			require("org-bullets").setup()
		end,
	},

	---------------------------------------------------------------------------
	-- Writing
	---------------------------------------------------------------------------
	{
		"lervag/vimtex",
		ft = "tex",
		init = function()
			vim.g.vimtex_view_method = "zathura"
			vim.g.vimtex_quickfix_ignore_filters = { "Underfull", "Overfull" }
		end,
	},
	{
		"vimwiki/vimwiki",
		event = { "BufReadPre", "BufNewFile" },
		init = function()
			vim.g.vimwiki_list = {
				{
					path = "~/vimwiki",
					syntax = "markdown",
					ext = ".md",
				},
			}
			vim.g.vimwiki_ext2syntax = {
				[".md"] = "markdown",
				[".markdown"] = "markdown",
				[".mdown"] = "markdown",
			}
			vim.g.vimwiki_global_ext = 0 -- don't treat all md files as vimwiki
		end,
	},
	{
		"MeanderingProgrammer/render-markdown.nvim",
		ft = { "markdown", "vimwiki" },
		dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
		config = function()
			require("tedy.configs.render_markdown")
		end,
	},
}, {
	checker = { enabled = false },
	change_detection = { enabled = false },
	rocks = { enabled = false },
	install = { colorscheme = { "vscode" } },
})
