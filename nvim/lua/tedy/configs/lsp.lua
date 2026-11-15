-- Mason + nvim-lspconfig (Neovim 0.11+ vim.lsp.config API) + lspsaga
local servers = {
  "clangd", -- C / C++
  "pyright", -- Python
  "ts_ls", -- TypeScript / JavaScript
  "html",
  "cssls",
  "bashls",
  "lua_ls", -- Lua
  "emmet_language_server", -- HTML expand abbreviations
}

-- LSP UI (hover windows, rename, code actions, diagnostics)
require("lspsaga").setup({
  ui = { border = "rounded" },
})

-- mason: portable package manager for LSP servers (setup happens in plugins.lua)
require("mason-lspconfig").setup({
  ensure_installed = servers,
  automatic_installation = true,
})

-- nvim-cmp capabilities advertised to every LSP server
local capabilities = require("cmp_nvim_lsp").default_capabilities()
vim.lsp.config("*", { capabilities = capabilities })

-- per-server settings
vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      diagnostics = { globals = { "vim" } },
      workspace = { checkThirdParty = false },
      telemetry = { enable = false },
    },
  },
})
vim.lsp.config("emmet_language_server", {
  filetypes = {
    "css", "eruby", "html", "javascript", "javascriptreact",
    "less", "sass", "scss", "pug", "typescriptreact",
  },
})

-- let prettierd (none-ls) own formatting for these; servers keep diagnostics etc.
for _, server in ipairs({ "ts_ls", "html", "cssls" }) do
  vim.lsp.config(server, {
    on_init = function(client)
      client.server_capabilities.documentFormattingProvider = false
      client.server_capabilities.documentRangeFormattingProvider = false
    end,
  })
end

vim.lsp.enable(servers)

-- keymaps applied whenever a server attaches to a buffer
local augroup = vim.api.nvim_create_augroup("tedy_lsp", { clear = true })
vim.api.nvim_create_autocmd("LspAttach", {
  group = augroup,
  desc = "LSP keymaps",
  callback = function(event)
    local map = function(lhs, rhs, desc)
      vim.keymap.set("n", lhs, rhs, { buffer = event.buf, silent = true, desc = "LSP: " .. desc })
    end

    -- navigation
    map("gd", vim.lsp.buf.definition, "go to definition")
    map("gD", vim.lsp.buf.declaration, "go to declaration")
    map("gi", vim.lsp.buf.implementation, "go to implementation")
    map("<leader>D", vim.lsp.buf.type_definition, "go to type definition")
    map("gr", "<cmd>Lspsaga finder<CR>", "finder (references)")
    map("K", "<cmd>Lspsaga hover_doc<CR>", "hover documentation")

    -- actions
    map("<leader>rn", "<cmd>Lspsaga rename<CR>", "rename symbol")
    map("<leader>ca", "<cmd>Lspsaga code_action<CR>", "code action")
    map("<leader>f", function()
      vim.lsp.buf.format({ async = true })
    end, "format buffer")

    -- diagnostics
    map("gl", "<cmd>Lspsaga show_line_diagnostics<CR>", "line diagnostics")
    map("[d", "<cmd>Lspsaga diagnostic_jump_prev<CR>", "previous diagnostic")
    map("]d", "<cmd>Lspsaga diagnostic_jump_next<CR>", "next diagnostic")
  end,
})
