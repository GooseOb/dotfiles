return {
	"neovim/nvim-lspconfig",
	dependencies = {
		"williamboman/mason.nvim",
	},
	lazy = false,
	event = { "BufReadPre", "BufNewFile" },
	cmd = { "LspInfo", "LspInstall", "LspUninstall" },
	config = function()
		vim.diagnostic.config({
			underline = true,
			virtual_text = { spacing = 5 },
			severity_sort = true,
			update_in_insert = true,
		})

		for server, config in pairs(require("plugins.lsp.servers")) do
			config.capabilities = require("blink.cmp").get_lsp_capabilities(config.capabilities)
			if next(config) then
				vim.lsp.config(server, config)
			end
			vim.lsp.enable(server)
		end

		require("plugins.lsp.mappings")
	end,
}
