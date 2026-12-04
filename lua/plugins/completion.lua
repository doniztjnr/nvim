return {
    {
        "hrsh7th/nvim-cmp",

        event = "InsertEnter",

        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-path",

            "L3MON4D3/LuaSnip",
            "saadparwaiz1/cmp_luasnip",

            "rafamadriz/friendly-snippets",
        },

        config = function()
            local cmp = require("cmp")
            local luasnip = require("luasnip")

            -- Carregar snippets prontos
            require("luasnip.loaders.from_vscode").lazy_load()

            -- Configurar snippets
            luasnip.config.setup({
                history = true,
                update_events = "TextChanged,TextChangedI",
            })

            -- Opções de autocomplete
            vim.opt.completeopt = {
                "menu",
                "menuone",
                "noselect",
            }

            -- Ícones da Nerd Font
            local kind_icons = {
                Text = "󰉿",
                Method = "󰆧",
                Function = "󰊕",
                Constructor = "",
                Field = "󰜢",
                Variable = "󰀫",
                Class = "󰠱",
                Interface = "",
                Module = "",
                Property = "󰜢",
                Unit = "󰑭",
                Value = "󰎠",
                Enum = "",
                Keyword = "󰌋",
                Snippet = "",
                Color = "󰏘",
                File = "󰈙",
                Reference = "󰈇",
                Folder = "󰉋",
                EnumMember = "",
                Constant = "󰏿",
                Struct = "󰙅",
                Event = "",
                Operator = "󰆕",
                TypeParameter = "󰅲",
            }

            cmp.setup({

                snippet = {
                    expand = function(args)
                        luasnip.lsp_expand(args.body)
                    end,
                },

                window = {
                    completion = cmp.config.window.bordered(),
                    documentation = cmp.config.window.bordered(),
                },

                mapping = cmp.mapping.preset.insert({

                    -- Navegar nas sugestões
                    ["<C-n>"] = cmp.mapping.select_next_item(),
                    ["<C-p>"] = cmp.mapping.select_prev_item(),

                    -- Documentação
                    ["<C-b>"] = cmp.mapping.scroll_docs(-4),
                    ["<C-f>"] = cmp.mapping.scroll_docs(4),

                    -- Abrir autocomplete manualmente
                    ["<C-Space>"] = cmp.mapping.complete(),

                    -- Fechar autocomplete
                    ["<C-e>"] = cmp.mapping.abort(),

                    -- Confirmar sugestão selecionada
                    ["<CR>"] = cmp.mapping.confirm({
                        select = false,
                    }),

                    -- Tab: navegar ou expandir snippet
                    ["<Tab>"] = cmp.mapping(function(fallback)

                        if cmp.visible() then
                            cmp.select_next_item()

                        elseif luasnip.expand_or_jumpable() then
                            luasnip.expand_or_jump()

                        else
                            fallback()
                        end

                    end, { "i", "s" }),

                    -- Shift + Tab: voltar
                    ["<S-Tab>"] = cmp.mapping(function(fallback)

                        if cmp.visible() then
                            cmp.select_prev_item()

                        elseif luasnip.jumpable(-1) then
                            luasnip.jump(-1)

                        else
                            fallback()
                        end

                    end, { "i", "s" }),
                }),

                formatting = {
                    fields = {
                        "kind",
                        "abbr",
                        "menu",
                    },

                    format = function(entry, vim_item)

                        vim_item.kind = string.format(
                            "%s %s",
                            kind_icons[vim_item.kind] or "",
                            vim_item.kind
                        )

                        local source_names = {
                            nvim_lsp = "[LSP]",
                            luasnip = "[Snippet]",
                            buffer = "[Buffer]",
                            path = "[Path]",
                        }

                        vim_item.menu = source_names[entry.source.name] or ""

                        return vim_item
                    end,
                },

                sources = cmp.config.sources({

                    { name = "nvim_lsp" },
                    { name = "luasnip" },
                    { name = "path" },

                }, {

                        { name = "buffer" },

                    }),

                experimental = {
                    ghost_text = false,
                },
            })
        end,
    },
}
