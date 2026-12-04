return {
	{
		"neovim/nvim-lspconfig",

		dependencies = {
			"hrsh7th/cmp-nvim-lsp",
		},

		config = function()
			-- Capacidades do autocomplete
			local capabilities = require("cmp_nvim_lsp").default_capabilities()

			vim.lsp.config("*", {
				capabilities = capabilities,
			})

			-- Caminho do Vue Language Server instalado pelo Mason
			local vue_language_server_path = vim.fn.stdpath("data")
				.. "/mason/packages/vue-language-server/node_modules/@vue/language-server"

			-- Plugin TypeScript do Vue
			local vue_plugin = {
				name = "@vue/typescript-plugin",

				location = vue_language_server_path,

				languages = {
					"vue",
				},

				configNamespace = "typescript",
			}

			-- Configuração do VTSLS
			vim.lsp.config("vtsls", {

				filetypes = {
					"javascript",
					"javascriptreact",
					"typescript",
					"typescriptreact",
					"vue",
				},

				settings = {
					vtsls = {
						tsserver = {
							globalPlugins = {
								vue_plugin,
							},
						},
					},
				},
			})
		end,
	},

	{
		"mason-org/mason.nvim",

		opts = {
			ui = {
				border = "rounded",
			},
		},
	},

	{
		"mason-org/mason-lspconfig.nvim",

		dependencies = {
			"mason-org/mason.nvim",
			"neovim/nvim-lspconfig",
		},

		opts = {
			ensure_installed = {
				"intelephense",
				"lua_ls",
				"html",
				"cssls",
				"jsonls",
				"vtsls",
				"vue_ls",
			},

			automatic_enable = true,
		},
	},
}
