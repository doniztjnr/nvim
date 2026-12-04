-- Números das linhas
vim.opt.number = true
vim.opt.relativenumber = true

-- Indentação
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.smartindent = true

-- Pesquisa
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true
vim.opt.incsearch = true

-- Aparência
vim.opt.termguicolors = true
vim.opt.signcolumn = "yes"
vim.opt.cursorline = true
vim.opt.wrap = false

-- Comportamento
vim.opt.mouse = "a"
vim.opt.clipboard = "unnamedplus"
vim.opt.undofile = true
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Tempo de resposta
vim.opt.updatetime = 250
vim.opt.timeoutlen = 400

-- Backspace
vim.opt.backspace = "indent,eol,start"

-- =========================================
-- DIAGNÓSTICOS
-- =========================================

vim.diagnostic.config({

	virtual_text = {
		prefix = "●",
		spacing = 4,
	},

	signs = true,

	underline = true,

	update_in_insert = false,

	severity_sort = true,

	float = {
		border = "rounded",
		source = "if_many",
		focusable = true,
	},
})
