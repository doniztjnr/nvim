return {
	{
		"tpope/vim-fugitive",
		cmd = {
			"Git",
			"G",
			"Gdiffsplit",
			"Gvdiffsplit",
			"Gclog",
		},
		keys = {
			{
				"<leader>gg",
				"<cmd>Git<CR>",
				desc = "Abrir painel Git",
			},
			{
				"<leader>gc",
				"<cmd>Git commit<CR>",
				desc = "Criar commit",
			},
			{
				"<leader>gl",
				"<cmd>Git log --oneline --graph --decorate<CR>",
				desc = "Histórico Git",
			},
			{
				"<leader>gd",
				"<cmd>Gdiffsplit<CR>",
				desc = "Comparar arquivo com Git",
			},
			{
				"<leader>gB",
				"<cmd>Git blame<CR>",
				desc = "Histórico de autoria",
			},
		},
	},
}
