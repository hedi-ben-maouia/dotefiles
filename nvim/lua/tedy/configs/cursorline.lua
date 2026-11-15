-- nvim-cursorline: highlight the line & word under the cursor
require("nvim-cursorline").setup({
  cursorline = {
    enable = true,
    timeout = 1000,
    number = false,
  },
  cursorword = {
    enable = true,
    min_length = 3,
    hl = { underline = true },
    disable_filetypes = { "TelescopePrompt" },
  },
})
