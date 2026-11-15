-- toggleterm: floating terminal
require("toggleterm").setup({
  size = 15, -- height for horizontal splits / width for vertical
  open_mapping = [[<c-\>]], -- toggle terminal with Ctrl-\
  hide_numbers = true,
  shade_terminals = true,
  shading_factor = 2,
  start_in_insert = true,
  insert_mappings = true,
  persist_size = true,
  direction = "float",
  close_on_exit = true,
  shell = vim.o.shell,
  float_opts = {
    border = "curved",
    winblend = 0,
  },
})

-- exit terminal-mode with <Esc>
vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], { silent = true, desc = "Terminal: leave insert mode" })
