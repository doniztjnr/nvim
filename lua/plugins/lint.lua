return {
	{
		"mfussenegger/nvim-lint",

		event = {
			"BufReadPost",
			"BufWritePost",
			"InsertLeave",
		},

		config = function()
			local lint = require("lint")

			-- Configuração dos linters por linguagem
			lint.linters_by_ft = {

				javascript = { "eslint" },
				javascriptreact = { "eslint" },

				typescript = { "eslint" },
				typescriptreact = { "eslint" },

				vue = { "eslint" },
			}

			-- Executar análise automaticamente
			vim.api.nvim_create_autocmd({
				"BufEnter",
				"BufWritePost",
				"InsertLeave",
			}, {
				callback = function()
					-- Executar apenas em arquivos frontend
					local filetype = vim.bo.filetype

					local frontend = {
						javascript = true,
						javascriptreact = true,
						typescript = true,
						typescriptreact = true,
						vue = true,
					}

					if frontend[filetype] then
						lint.try_lint()
					end
				end,
			})
		end,
	},
}
