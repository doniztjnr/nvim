return {
	{
		"nvim-telescope/telescope.nvim",
		version = "*",
		dependencies = {
			"nvim-lua/plenary.nvim",
		},
		config = function()
			require("telescope").setup({
				defaults = {
					prompt_prefix = "  ",
					selection_caret = "  ",
					path_display = { "smart" },
					sorting_strategy = "ascending",
					layout_config = {
						horizontal = {
							prompt_position = "top",
							preview_width = 0.55,
						},
						width = 0.90,
						height = 0.85,
					},
				},
			})

			local builtin = require("telescope.builtin")

			vim.keymap.set("n", "<leader>ff", builtin.find_files, {
				desc = "Buscar arquivos",
			})

			vim.keymap.set("n", "<leader>fg", builtin.live_grep, {
				desc = "Buscar texto no projeto",
			})

			vim.keymap.set("n", "<leader>fb", builtin.buffers, {
				desc = "Buscar buffers abertos",
			})

			vim.keymap.set("n", "<leader>fh", builtin.help_tags, {
				desc = "Buscar ajuda do Neovim",
			})

			vim.keymap.set("n", "<leader>fr", builtin.oldfiles, {
				desc = "Arquivos recentes",
			})
		end,
	},
}
