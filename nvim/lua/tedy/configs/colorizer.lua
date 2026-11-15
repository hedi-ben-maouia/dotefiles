-- nvim-colorizer: highlight hex/rgb color codes with their actual color
require("colorizer").setup({
  "*", -- attach to all filetypes
}, {
  RGB = true,
  RRGGBB = true,
  names = true,
  RRGGBBAA = true,
  css_fn = true, -- enable rgb()/hsl() functions
  mode = "background",
})
