-- Mason installs the language servers, nvim-lspconfig provides their default
-- configuration, and Neovim's native vim.lsp.* API runs them (no lspsaga).
local servers = {
    "clangd",                -- C / C++
    "pyright",               -- Python
    "ts_ls",                 -- TypeScript / JavaScript
    "html",
    "cssls",
    "bashls",
    "lua_ls",                -- Lua
    "jdtls",                 -- Java
    "emmet_language_server",
    "intelephense",          -- PHP
}

require("mason-lspconfig").setup({
    ensure_installed = servers,
    automatic_enable = false, -- we enable servers explicitly below
})

-- nvim-cmp capabilities advertised to every LSP server
local capabilities = require("cmp_nvim_lsp").default_capabilities()
vim.lsp.config("*", { capabilities = capabilities })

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
        "css",
        "eruby",
        "html",
        "javascript",
        "javascriptreact",
        "less",
        "sass",
        "scss",
        "pug",
        "typescriptreact",
    },
})

-- Java (jdtls): enable the Lombok agent bundled by Mason when available.
local lombok = vim.fn.stdpath("data") .. "/mason/packages/jdtls/lombok.jar"
if vim.uv.fs_stat(lombok) then
    local args = vim.env.JDTLS_JVM_ARGS or ""
    if not args:find("javaagent", 1, true) then
        vim.env.JDTLS_JVM_ARGS = (args .. " -javaagent:" .. lombok):gsub("^%s+", "")
    end
end

vim.lsp.config("jdtls", {
    settings = {
        java = {
            signatureHelp = { enabled = true },
            completion = {
                favoriteStaticMembers = {
                    "org.junit.jupiter.api.Assertions.*",
                    "org.junit.jupiter.api.Assumptions.*",
                    "java.util.List.*",
                    "java.util.Set.*",
                    "java.util.Map.*",
                    "java.util.stream.Collectors.*",
                },
                filteredTypes = {
                    "com.sun.*",
                    "io.micrometer.shaded.*",
                    "java.awt.*",
                    "jdk.*",
                    "sun.*",
                },
            },
            sources = {
                organizeImports = {
                    starThreshold = 9999,
                    staticStarThreshold = 9999,
                },
            },
            codeGeneration = {
                toString = {
                    template = "${object.className}{${member.name()}=${member.value}, ${otherMembers}}",
                },
            },
            configuration = {
                updateBuildConfiguration = "interactive",
            },
        },
    },
})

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
        map("grr", vim.lsp.buf.references, "references")
        map("K", vim.lsp.buf.hover, "hover documentation")

        -- actions
        map("<leader>rn", vim.lsp.buf.rename, "rename symbol")
        map("<leader>ca", vim.lsp.buf.code_action, "code action")
        map("<leader>f", function()
            -- Manual formatting only (there is no format-on-save). Some servers
            -- such as jdtls do not advertise a formatting provider, so guard
            -- against calling format with no capable client.
            if #vim.lsp.get_clients({ bufnr = event.buf, method = "textDocument/formatting" }) == 0 then
                vim.notify("No LSP formatter available for this buffer", vim.log.levels.WARN)
                return
            end
            vim.lsp.buf.format({ async = true, bufnr = event.buf })
        end, "format buffer")

        -- diagnostics
        map("gl", vim.diagnostic.open_float, "line diagnostics")
        map("[d", function()
            vim.diagnostic.jump({ count = -1 })
        end, "previous diagnostic")
        map("]d", function()
            vim.diagnostic.jump({ count = 1 })
        end, "next diagnostic")
    end,
})
