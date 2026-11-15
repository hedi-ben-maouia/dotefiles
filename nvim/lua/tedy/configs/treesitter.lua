-- nvim-treesitter (main branch API)
-- https://github.com/nvim-treesitter/nvim-treesitter
require("nvim-treesitter").setup({
	install_dir = vim.fn.stdpath("data") .. "/site",
})

local ensure_installed = {
	"c_sharp",
	"bash",
	"c",
	"cpp",
	"css",
	"html",
	"javascript",
	"json",
	"lua",
	"luadoc",
	"markdown",
	"markdown_inline",
	"python",
	"query",
	"tsx",
	"typescript",
	"vim",
	"vimdoc",
	"yaml",
}

-- install missing parsers asynchronously on startup
local have = {}
for _, lang in ipairs(require("nvim-treesitter").get_installed()) do
	have[lang] = true
end

local missing = vim.tbl_filter(function(lang)
	return not have[lang]
end, ensure_installed)

if #missing > 0 then
	require("nvim-treesitter").install(missing)
end

-- enable treesitter highlighting + smart indentation everywhere a parser exists
local augroup = vim.api.nvim_create_augroup("tedy_treesitter", { clear = true })
vim.api.nvim_create_autocmd("FileType", {
	group = augroup,
	desc = "Enable treesitter highlight/indent when a parser is available",
	callback = function(args)
		pcall(vim.treesitter.start, args.buf)
		-- only use the treesitter indenter when this language actually has an
		-- "indents" query; otherwise leave nvim's own indent (e.g. runtime
		-- indent files, smartindent/autoindent) untouched. Without this guard
		-- the treesitter indenter returns 0 for languages like C# that have no
		-- indents query, so pressing <CR> jumped to column 0.
		local ok, lang = pcall(vim.treesitter.language.get_lang, vim.bo[args.buf].filetype)
		if ok and lang and vim.treesitter.query.get(lang, "indents") then
			pcall(function()
				vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
			end)
		end
	end,
})
-- Auto start markdown and markdown treesitter
vim.api.nvim_create_autocmd("FileType", {
	pattern = "vimwiki",
	callback = function()
		vim.treesitter.start(0, "markdown")
	end,
})
