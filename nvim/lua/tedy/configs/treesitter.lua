-- nvim-treesitter (main branch API)
-- https://github.com/nvim-treesitter/nvim-treesitter
require("nvim-treesitter").setup({
    install_dir = vim.fn.stdpath("data") .. "/site",
})

-- Use an existing parser for filetypes that don't have their own.
-- `htmlangular` is Neovim's filetype for Angular component templates and
-- `vimwiki` is set by vimwiki; without these mappings those buffers get no
-- tree-sitter highlighting at all.
vim.treesitter.language.register("angular", "htmlangular")
vim.treesitter.language.register("markdown", "vimwiki")

local ensure_installed = {
    "bash",
    "c",
    "c_sharp",
    "cpp",
    "css",
    "html",
    "java",
    "javascript",
    "json",
    "lua",
    "luadoc",
    "markdown",
    "markdown_inline",
    "php",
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

        -- Only use the treesitter indenter when the language actually has an
        -- "indents" query; otherwise the indenter returns 0 (C# used to jump
        -- to column 0 on <CR>).
        local ok, lang = pcall(vim.treesitter.language.get_lang, vim.bo[args.buf].filetype)
        if ok and lang and vim.treesitter.query.get(lang, "indents") then
            vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
    end,
})

vim.filetype.add({
    pattern = {
        [".*%.component%.html"] = "htmlangular",
    },
})
