-- cache compiled lua chunks for faster startup (replaces impatient.nvim)
if vim.loader then
    vim.loader.enable()
end

require("tedy.options")
require("tedy.keymaps")
require("tedy.plugins")

-- Colorscheme (only vscode.nvim is installed to keep startup lean)
pcall(vim.cmd.colorscheme, "vscode")
