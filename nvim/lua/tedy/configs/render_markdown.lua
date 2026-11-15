-- vimwiki sets the buffer filetype to `vimwiki` (not `markdown`), so we must
-- tell render-markdown to also handle those buffers and tell treesitter to use
-- the markdown parser for the vimwiki filetype. Otherwise render-markdown logs
-- `no treesitter parser found` on every render.
vim.treesitter.language.register("markdown", "vimwiki")

require("render-markdown").setup({
	render_modes = true,
	file_types = { "markdown", "vimwiki" },
})
