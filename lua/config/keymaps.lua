local map = vim.keymap.set

-- Atalho para salvar
map("n", "<leader>w", "<cmd>write<CR>", {
    desc = "Salvar arquivo"
})

-- Sair
map("n", "<leader>q", "<cmd>quit<CR>", {
    desc = "Sair"
})

-- Limpar pesquisa
map("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- Navegação entre janelas
map("n", "<C-h>", "<C-w>h")
map("n", "<C-l>", "<C-w>l")
map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")

-- Manter seleção ao indentar
map("v", "<", "<gv")
map("v", ">", ">gv")

-- =========================================
-- LSP KEYMAPS
-- =========================================

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(event)

        local opts = {
            buffer = event.buf,
            silent = true,
        }

        -- Ir para definição
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)

        -- Encontrar referências
        vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)

        -- Ir para implementação
        vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)

        -- Documentação
        vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)

        -- Renomear símbolo
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)

        -- Ações de código
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)

        -- Diagnósticos
        vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, opts)
        vim.keymap.set("n", "]d", vim.diagnostic.goto_next, opts)

        -- Mostrar diagnóstico
        vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, opts)

    end,
})
