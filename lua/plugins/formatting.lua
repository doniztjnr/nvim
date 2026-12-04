return {
	{
		"stevearc/conform.nvim",

		event = { "BufWritePre" },

		cmd = { "ConformInfo" },

		keys = {
			{
				"<leader>F",
				function()
					require("conform").format({
						async = true,
						lsp_format = "fallback",
					})
				end,
				mode = "",
				desc = "Formatar arquivo",
			},
		},

		opts = {
			formatters_by_ft = {

				-- PHP
				php = { "pint" },

				-- JavaScript
				javascript = { "prettier" },
				javascriptreact = { "prettier" },

				-- TypeScript
				typescript = { "prettier" },
				typescriptreact = { "prettier" },

				-- Vue
				vue = { "prettier" },

				-- HTML e CSS
				html = { "prettier" },
				css = { "prettier" },
				scss = { "prettier" },

				-- Outros
				json = { "prettier" },
				jsonc = { "prettier" },
				yaml = { "prettier" },
				markdown = { "prettier" },

				-- Lua
				lua = { "stylua" },
			},

			format_on_save = {
				timeout_ms = 1000,
				lsp_format = "fallback",
			},
		},
	},
}
