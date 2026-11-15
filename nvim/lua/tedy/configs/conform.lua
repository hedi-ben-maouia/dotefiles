-- conform.nvim: formatting (replaces none-ls formatting)
-- Formatters run on save and on demand with <leader>f.
local ok_conform, conform = pcall(require, "conform")
if not ok_conform then
	return
end

-- make sure the tool binaries exist via mason (fire and forget)
pcall(function()
	local registry = require("mason-registry")
	for _, pkg_name in ipairs({ "prettierd", "stylua" }) do
		local pkg = registry.get_package(pkg_name)
		if not registry.is_installed(pkg_name) then
			pkg:install()
		end
	end
end)

conform.setup({
	formatters_by_ft = {
		lua = { "stylua" },
		javascript = { "prettierd" },
		javascriptreact = { "prettierd" },
		typescript = { "prettierd" },
		typescriptreact = { "prettierd" },
		json = { "prettierd" },
		jsonc = { "prettierd" },
		css = { "prettierd" },
		scss = { "prettierd" },
		html = { "prettierd" },
		yaml = { "prettierd" },
		markdown = { "prettierd" },
	},
	format_on_save = {
		timeout_ms = 500,
		lsp_format = "fallback",
	},
})

-- format manually (whole buffer, or visual selection)
vim.keymap.set({ "n", "v" }, "<leader>f", function()
	conform.format({
		timeout_ms = 500,
		lsp_format = "fallback",
	})
end, { desc = "Format file or range" })
