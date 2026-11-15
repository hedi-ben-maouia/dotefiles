-- vim-illuminate: highlight other uses of the word under the cursor
require("illuminate").configure({
  providers = { "lsp", "treesitter", "regex" },
  delay = 100,
  filetype_overrides = {},
  filetypes_denylist = {
    "dirbuf",
    "dirvish",
    "fugitive",
    "alpha",
    "NvimTree",
    "toggleterm",
    "TelescopePrompt",
  },
  under_cursor = true,
  large_file_cutoff = 2000,
})

-- jump between references
vim.keymap.set("n", "<A-n>", function()
  require("illuminate").goto_next_reference(false)
end, { desc = "Illuminate: next reference" })
vim.keymap.set("n", "<A-p>", function()
  require("illuminate").goto_prev_reference(false)
end, { desc = "Illuminate: previous reference" })
vim.keymap.set("n", "<A-i>", function()
  require("illuminate").toggle_freeze()
end, { desc = "Illuminate: toggle freeze" })
