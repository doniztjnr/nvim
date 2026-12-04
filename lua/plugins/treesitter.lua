return {
	{
		"nvim-treesitter/nvim-treesitter",

		branch = "main",

		lazy = false,

		build = ":TSUpdate",

		config = function()
			local treesitter = require("nvim-treesitter")

			treesitter.setup()
			treesitter.install({
				"php",
				"javascript",
				"typescript",
				"vue",
				"html",
				"css",
				"json",
				"lua",
				"bash",
				"yaml",
				"markdown",
				"markdown_inline",
				"vim",
				"vimdoc",
			})

			vim.api.nvim_create_autocmd("FileType", {
				pattern = {
					"php",
					"javascript",
					"typescript",
					"vue",
					"html",
					"css",
					"json",
					"lua",
					"sh",
					"yaml",
					"markdown",
					"vim",
					"help",
				},
				callback = function()
					pcall(vim.treesitter.start)
					vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
				end,
			})
		end,
	},
}
