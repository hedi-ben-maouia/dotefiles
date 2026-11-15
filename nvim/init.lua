-- cache compiled lua chunks for faster startup (replaces impatient.nvim)
if vim.loader then
	vim.loader.enable()
end

require("tedy.options")
require("tedy.keymaps")
require("tedy.plugins")

-- Colorscheme: change this line to switch between installed themes
-- e.g. "tokyonight", "gruvbox", "gruvbox-material", "onedark", "vscode",
--      "monokai", "gruber-darker", "kanagawa"
pcall(vim.cmd.colorscheme, "vscode")
