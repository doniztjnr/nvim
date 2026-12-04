return {
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {
			preset = "modern",
			delay = 300,
			spec = {
				{ "<leader>f", group = "Arquivos e busca" },
				{ "<leader>g", group = "Git" },
				{ "<leader>h", group = "Alterações Git" },
				{ "<leader>l", group = "LSP" },
			},
		},
		keys = {
			{
				"<leader>?",
				function()
					require("which-key").show({ global = false })
				end,
				desc = "Mostrar atalhos locais",
			},
		},
	},
}
