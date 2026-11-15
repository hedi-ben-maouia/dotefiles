-- nvim-autopairs: auto close brackets, integrated with cmp
require("nvim-autopairs").setup({
  check_ts = true, -- use treesitter to avoid pairing inside strings/comments
  ts_config = {
    lua = { "string" },
    javascript = { "template_string" },
  },
  disable_filetype = { "TelescopePrompt", "vim" },
  fast_wrap = {
    map = "<M-e>",
    chars = { "{", "[", "(", '"', "'" },
    pattern = string.gsub([[ [%'%"%)%>%]%)%}%,] ]], "%s+", ""),
    offset = 0,
    keys = "qwertyuiopzxcvbnmasdfghjkl",
    end_key = "$",
  },
})

-- automatically add closing pair when confirming a completion ending in "(" or quote
local cmp_autopairs = require("nvim-autopairs.completion.cmp")
local cmp = require("cmp")
cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())
