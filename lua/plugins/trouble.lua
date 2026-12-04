return {
	{
		"folke/trouble.nvim",
		cmd = "Trouble",
		opts = {},
		keys = {
			{
				"<leader>xx",
				"<cmd>Trouble diagnostics toggle<CR>",
				desc = "Mostrar diagnósticos",
			},
			{
				"<leader>xX",
				"<cmd>Trouble diagnostics toggle filter.buf=0<CR>",
				desc = "Diagnósticos do arquivo atual",
			},
			{
				"<leader>cs",
				"<cmd>Trouble symbols toggle focus=false<CR>",
				desc = "Símbolos do arquivo",
			},
			{
				"<leader>cl",
				"<cmd>Trouble lsp toggle focus=false win.position=right<CR>",
				desc = "Referências e definições LSP",
			},
		},
	},
}
