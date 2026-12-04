return {
	{
		"lewis6991/gitsigns.nvim",
		event = { "BufReadPre", "BufNewFile" },
		opts = {
			signs = {
				add = { text = "▎" },
				change = { text = "▎" },
				delete = { text = "_" },
				topdelete = { text = "‾" },
				changedelete = { text = "~" },
				untracked = { text = "┆" },
			},

			current_line_blame = false,

			on_attach = function(bufnr)
				local gs = require("gitsigns")

				local function map(mode, lhs, rhs, desc)
					vim.keymap.set(mode, lhs, rhs, {
						buffer = bufnr,
						desc = desc,
						silent = true,
					})
				end

				-- Navegação entre alterações
				map("n", "]c", function()
					gs.nav_hunk("next")
				end, "Próxima alteração")

				map("n", "[c", function()
					gs.nav_hunk("prev")
				end, "Alteração anterior")

				-- Operações com alterações
				map("n", "<leader>hs", gs.stage_hunk, "Preparar alteração")
				map("n", "<leader>hr", gs.reset_hunk, "Reverter alteração")
				map("n", "<leader>hp", gs.preview_hunk, "Visualizar alteração")
				map("n", "<leader>hb", gs.blame_line, "Consultar autoria")

				-- Blame da linha atual
				map("n", "<leader>hB", gs.toggle_current_line_blame, "Alternar autoria da linha")

				-- Diff do arquivo
				map("n", "<leader>hd", gs.diffthis, "Comparar arquivo")
			end,
		},
	},
}
