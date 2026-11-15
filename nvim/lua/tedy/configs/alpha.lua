-- alpha-nvim: startup dashboard (telescope-powered buttons)
local alpha = require("alpha")
local dashboard = require("alpha.themes.dashboard")

dashboard.section.header.val = {
	" ██████╗ ██╗   ██╗██████╗ ",
	"██╔═══██╗██║   ██║██╔══██╗",
	"██║   ██║██║   ██║██████╔╝",
	"██║▄▄ ██║██║   ██║██╔══██╗",
	"╚██████╔╝╚██████╔╝██║  ██║",
	" ╚══▀▀═╝  ╚═════╝ ╚═╝  ╚═╝",
}

dashboard.section.buttons.val = {
	dashboard.button("f", "  Find file", ":Telescope find_files <CR>"),
	dashboard.button("g", "  Find text", ":Telescope live_grep <CR>"),
	dashboard.button("r", "  Recent files", ":Telescope oldfiles <CR>"),
	dashboard.button("c", "  Configuration", ':lua vim.cmd.edit("~/.config/nvim/init.lua")<CR>'),
	dashboard.button("e", "  New file", ":ene <BAR> startinsert <CR>"),
	dashboard.button("q", "  Quit NVIM", ":qa<CR>"),
}

dashboard.section.footer.val = { "kira's nvim" }

alpha.setup(dashboard.config)

-- close alpha and restore buffer list when opening a file from the dashboard
vim.api.nvim_create_autocmd("User", {
	pattern = "AlphaReady",
	callback = function()
		vim.opt.showtabline = 0
		vim.opt.laststatus = 0
	end,
})
vim.api.nvim_create_autocmd("BufUnload", {
	pattern = "alpha",
	callback = function()
		vim.opt.showtabline = 1
		vim.opt.laststatus = 3
	end,
})
