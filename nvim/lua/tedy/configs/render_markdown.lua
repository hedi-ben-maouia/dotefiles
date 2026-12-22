-- render-markdown.nvim: render markdown/vimwiki buffers
-- vimwiki buffers are mapped to the markdown parser in configs/treesitter.lua.
require("render-markdown").setup({
    render_modes = true,
    file_types = { "markdown", "vimwiki" },
    latex = { enabled = false },
})
