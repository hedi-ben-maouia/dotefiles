-- Clipboard: inside tmux Neovim uses tmux as the provider (needs `set-clipboard
-- on`, which forwards to kitty). Outside tmux, if no native clipboard tool is
-- installed, fall back to OSC 52, which kitty answers directly.
local in_tmux = vim.env.TMUX ~= nil and vim.env.TMUX ~= ""
local has_x11 = vim.fn.executable("xclip") == 1 or vim.fn.executable("xsel") == 1
local has_wayland = vim.env.WAYLAND_DISPLAY ~= nil
	and vim.env.WAYLAND_DISPLAY ~= ""
	and vim.fn.executable("wl-copy") == 1
if not in_tmux and not has_x11 and not has_wayland then
	vim.g.clipboard = "osc52"
end

local options = {
	background = "dark",
	backup = false, -- creates a backup file
	clipboard = "unnamedplus", -- allows neovim to access the system clipboard
	cmdheight = 1, -- more space in the neovim command line for displaying messages
	completeopt = { "menuone", "noselect" }, -- mostly just for cmp
	conceallevel = 0, -- so that `` is visible in markdown files
	fileencoding = "utf-8", -- the encoding written to a file
	hlsearch = true, -- highlight all matches on previous search pattern
	ignorecase = true, -- ignore case in search patterns
	mouse = "a", -- allow the mouse to be used in neovim
	pumheight = 10, -- pop up menu height
	showmode = false, -- we don't need to see things like -- INSERT -- anymore
	showtabline = 1, -- always show tabs
	smartcase = true, -- smart case
	smartindent = true, -- make indenting smarter again
	splitbelow = true, -- force all horizontal splits to go below current window
	splitright = true, -- force all vertical splits to go to the right of current window
	swapfile = false, -- creates a swapfile
	termguicolors = true, -- set term gui colors (most terminals support this)
	timeoutlen = 300, -- time to wait for a mapped sequence to complete (in milliseconds)
	undofile = true, -- enable persistent undo
	updatetime = 300, -- faster completion (4000ms default)
	writebackup = false, -- if a file is being edited by another program (or was written to file while editing with another program), it is not allowed to be edited
	expandtab = true, -- convert tabs to spaces
	shiftwidth = 4, -- the number of spaces inserted for each indentation
	foldcolumn = "1", -- show a fold gutter like VSCode
	foldlevel = 99, -- start with every fold open
	foldlevelstart = 99,
	foldmethod = "expr", -- tree-sitter based folding
	foldminlines = 1,
	foldnestmax = 10,
	foldexpr = "v:lua.vim.treesitter.foldexpr()",
	tabstop = 4, -- insert 4 spaces for a tab
	cursorline = true, -- highlight the current line
	number = true, -- set numbered lines
	relativenumber = true, -- set relative numbered lines
	numberwidth = 4, -- set number column width to 2 {default 4}
	signcolumn = "yes", -- always show the sign column, otherwise it would shift the text each time
	wrap = false, -- display lines as one long line
	scrolloff = 10,
	sidescrolloff = 10,
}

vim.opt.shortmess:append("c")
for k, v in pairs(options) do
	vim.opt[k] = v
end

vim.cmd("set whichwrap+=<,>,[,],h,l")
vim.cmd([[set iskeyword+=-]])

-- Unused built-in providers: disable them so they aren't checked at startup.
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_python3_provider = 0
vim.g.loaded_node_provider = 0
