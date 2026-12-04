-- =========================================
-- CONFIGURAÇÕES INICIAIS
-- =========================================

-- Leader
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Opções do editor
require("config.options")

-- Atalhos
require("config.keymaps")

-- =========================================
-- LAZY.NVIM
-- =========================================

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable",
        lazypath,
    })
end

vim.opt.rtp:prepend(lazypath)

-- Inicialização dos plugins
require("lazy").setup("plugins")
