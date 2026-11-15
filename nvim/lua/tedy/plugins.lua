-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable", -- latest stable release
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

-- Install your plugins here
require("lazy").setup({

	---------------------------------------------------------------------------
	-- Core
	---------------------------------------------------------------------------
	{
		"nvim-treesitter/nvim-treesitter", -- syntax highlighting / indentation
		lazy = false, -- the `main` branch does not support lazy-loading
		build = ":TSUpdate",
		config = function()
			require("tedy.configs.treesitter")
		end,
	},
	"nvim-lua/plenary.nvim",
	{
		"nvim-tree/nvim-web-devicons", -- File icons
		config = function()
			require("tedy.configs.devicons")
		end,
	},

	---------------------------------------------------------------------------
	-- Completion & snippets
	---------------------------------------------------------------------------
	{
		"hrsh7th/nvim-cmp", -- The completion plugin
		event = "InsertEnter",
		dependencies = {
			"hrsh7th/cmp-nvim-lsp", -- LSP completions
			"hrsh7th/cmp-buffer", -- buffer completions
			"hrsh7th/cmp-path", -- path completions
			"hrsh7th/cmp-cmdline", -- cmdline completions
			"hrsh7th/cmp-nvim-lua",
			"L3MON4D3/LuaSnip", -- snippet engine
			"saadparwaiz1/cmp_luasnip", -- snippet completions
			"rafamadriz/friendly-snippets", -- a bunch of snippets to use
			"onsails/lspkind.nvim", -- pictograms in completion menu
			{
				"windwp/nvim-autopairs", -- auto close brackets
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
		dependencies = {
			{
				"mason-org/mason.nvim", -- must set up before lspconfig configs run
				cmd = { "Mason", "MasonInstall", "MasonUpdate" },
				config = function()
					require("mason").setup({ ui = { border = "rounded" } })
				end,
			},
			"mason-org/mason-lspconfig.nvim",
			{
				"glepnir/lspsaga.nvim", -- LSP UIs (hover, rename, actions...)
				config = function()
					require("tedy.configs.lsp")
				end,
			},
		},
	},

	---------------------------------------------------------------------------
	-- Formatting
	---------------------------------------------------------------------------
	{
		"stevearc/conform.nvim", -- formatters with format-on-save
		event = { "BufWritePre" },
		cmd = { "ConformInfo" },
		config = function()
			require("tedy.configs.conform")
		end,
	},

	---------------------------------------------------------------------------
	-- Fuzzy finding
	---------------------------------------------------------------------------
	{
		"nvim-telescope/telescope.nvim", -- fzf file viewer
		dependencies = {
			"nvim-telescope/telescope-file-browser.nvim", -- file browser
		},
		config = function()
			require("tedy.configs.telescope")
		end,
	},
	{
		"goolord/alpha-nvim", -- startup dashboard
		config = function()
			require("tedy.configs.alpha")
		end,
	},

	---------------------------------------------------------------------------
	-- UI / looks
	---------------------------------------------------------------------------
	{
		"nvim-lualine/lualine.nvim", -- status line/bar
		dependencies = "nvim-tree/nvim-web-devicons",
		config = function()
			require("tedy.configs.lualine")
		end,
	},
	{
		"akinsho/bufferline.nvim", -- tab-like buffer bar
		version = "*",
		dependencies = "nvim-tree/nvim-web-devicons",
		config = function()
			require("tedy.configs.bufferline")
		end,
	},
	{
		"norcalli/nvim-colorizer.lua", -- highlights hex values with their color
		config = function()
			require("tedy.configs.colorizer")
		end,
	},
	{
		"lukas-reineke/indent-blankline.nvim", -- indentation guides
		main = "ibl",
		config = function()
			require("tedy.configs.blankline")
		end,
	},
	{
		"yamatsum/nvim-cursorline", -- highlight line/word under cursor
		config = function()
			require("tedy.configs.cursorline")
		end,
	},
	{
		"sphamba/smear-cursor.nvim", -- animated cursor trail
		config = function()
			require("tedy.configs.smear_cursor")
		end,
	},

	-- Themes (pick one in init.lua with `vim.cmd.colorscheme`)
	"Mofiqul/vscode.nvim",
	"navarasu/onedark.nvim",
	"folke/tokyonight.nvim",
	"morhetz/gruvbox",
	"sainnhe/gruvbox-material",
	"tanvirtin/monokai.nvim",
	"blazkowolf/gruber-darker.nvim",
	"rebelot/kanagawa.nvim",

	---------------------------------------------------------------------------
	-- Editing enhancements
	---------------------------------------------------------------------------
	{
		"numToStr/Comment.nvim", -- gcc/gc comment toggling
		dependencies = "JoosepAlviste/nvim-ts-context-commentstring", -- jsx commenting
		config = function()
			require("tedy.configs.comment")
		end,
	},
	{
		"RRethy/vim-illuminate", -- highlight other uses of word under cursor
		config = function()
			require("tedy.configs.illuminate")
		end,
	},
	{
		"kylechui/nvim-surround", -- add/change/delete surroundings (ys/cs/ds)
		version = "*",
		event = "VeryLazy",
		config = function()
			require("nvim-surround").setup({})
		end,
	},
	{
		"akinsho/toggleterm.nvim", -- floating terminal (<C-\>)
		config = function()
			require("tedy.configs.toggleterm")
		end,
	},
	{
		"lewis6991/gitsigns.nvim", -- git signs + hunk keymaps
		config = function()
			require("tedy.configs.gitsigns")
		end,
	},
	{
		"folke/which-key.nvim", -- popup showing pending keybinds
		config = function()
			vim.o.timeout = true
			vim.o.timeoutlen = 300
			require("which-key").setup({})
		end,
	},

	---------------------------------------------------------------------------
	-- Org mode
	---------------------------------------------------------------------------
	{
		"nvim-orgmode/orgmode",
		event = "VeryLazy",
		ft = { "org" },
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
		"lervag/vimtex", -- LaTeX support
		ft = "tex",
		init = function()
			vim.g.vimtex_view_method = "zathura"
			vim.g.vimtex_quickfix_ignore_filters = { "Underfull", "Overfull" }
		end,
	},
	{
		"vimwiki/vimwiki",
		config = function()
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
		dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" }, -- if you prefer nvim-web-devicons
		config = function()
			require("tedy.configs.render_markdown")
		end,
	},
	---------------------------------------------------------------------------
	-- Web dev helper
	---------------------------------------------------------------------------
	{
		"barrett-ruth/live-server.nvim", -- live reload dev server
		build = "npm install -g live-server",
		cmd = { "LiveServerStart", "LiveServerStop" },
		config = true,
	},
})
