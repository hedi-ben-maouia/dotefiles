-- bufferline: tab-like buffer bar
require("bufferline").setup({
  options = {
    mode = "buffers",
    numbers = "none",
    diagnostics = "nvim_lsp",
    offsets = {
      { filetype = "toggleterm", text = "Terminal", separator = true, highlight = "Normal" },
      { filetype = "alpha", text = "Dashboard", separator = true, highlight = "Normal" },
    },
    show_buffer_icons = true,
    show_buffer_close_icons = true,
    show_close_icon = false,
    separator_style = "thin",
    always_show_bufferline = false,
  },
})

-- buffer navigation keymaps (complements <S-h>/<S-l>)
vim.keymap.set("n", "<leader>bp", "<Cmd>BufferLineTogglePin<CR>", { desc = "Bufferline: pin buffer" })
vim.keymap.set("n", "<leader>bd", "<Cmd>bdelete<CR>", { desc = "Bufferline: delete buffer" })
