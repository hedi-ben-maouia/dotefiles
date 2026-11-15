-- gitsigns: git gutter signs + hunk keymaps
require("gitsigns").setup({
  signs = {
    add = { text = "▎" },
    change = { text = "▎" },
    delete = { text = "" },
    topdelete = { text = "" },
    changedelete = { text = "▎" },
    untracked = { text = "▎" },
  },
  signcolumn = true,
  numhl = false,
  linehl = false,
  word_diff = false,
  current_line_blame = false,
  current_line_blame_opts = {
    virt_text = true,
    virt_text_pos = "eol",
    delay = 1000,
  },
  on_attach = function(bufnr)
    local gs = package.loaded.gitsigns
    local map = function(lhs, rhs, desc)
      vim.keymap.set("n", lhs, rhs, { buffer = bufnr, silent = true, desc = "Git: " .. desc })
    end

    -- navigation
    map("]h", function()
      if vim.wo.diff then
        return "]h"
      end
      vim.schedule(function()
        gs.next_hunk()
      end)
      return "<Ignore>"
    end, "next hunk")
    map("[h", function()
      if vim.wo.diff then
        return "[h"
      end
      vim.schedule(function()
        gs.prev_hunk()
      end)
      return "<Ignore>"
    end, "previous hunk")

    -- actions
    map("<leader>hs", gs.stage_hunk, "stage hunk")
    map("<leader>hr", gs.reset_hunk, "reset hunk")
    map("<leader>hS", gs.stage_buffer, "stage buffer")
    map("<leader>hu", gs.undo_stage_hunk, "undo stage hunk")
    map("<leader>hR", gs.reset_buffer, "reset buffer")
    map("<leader>hp", gs.preview_hunk, "preview hunk")
    map("<leader>hb", function()
      gs.blame_line({ full = true })
    end, "blame line")
  end,
})
