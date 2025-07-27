return {
    "hrsh7th/nvim-cmp",
    lazy = false,
    enabled = true,
    dependencies = {
        "neovim/nvim-lspconfig",
        "hrsh7th/cmp-nvim-lsp",
        "hrsh7th/cmp-buffer",
        "hrsh7th/cmp-path",
        "hrsh7th/cmp-cmdline",
        "L3MON4D3/LuaSnip",
        "saadparwaiz1/cmp_luasnip",
        "rafamadriz/friendly-snippets",
    },

    config = function()
        vim.notify("✅ nvim-cmp berhasil terpasang", vim.log.levels.INFO)
        local cmp = require("cmp")
        local luasnip = require("luasnip")

        cmp.setup({

            snippet = {
            -- REQUIRED - you must specify a snippet engine
            expand = function(args)
                -- vim.fn["vsnip#anonymous"](args.body) -- For `vsnip` users.
                require('luasnip').lsp_expand(args.body) -- For `luasnip` users.
                -- require('snippy').expand_snippet(args.body) -- For `snippy` users.
                -- vim.fn["UltiSnips#Anon"](args.body) -- For `ultisnips` users.
                -- vim.snippet.expand(args.body) -- For native neovim snippets (Neovim v0.10+)

                -- For `mini.snippets` users:
                -- local insert = MiniSnippets.config.expand.insert or MiniSnippets.default_insert
                -- insert({ body = args.body }) -- Insert at cursor
                -- cmp.resubscribe({ "TextChangedI", "TextChangedP" })
                -- require("cmp.config").set_onetime({ sources = {} })
            end,
            },

            window = {
                completion = cmp.config.window.bordered(),
                documentation = cmp.config.window.bordered(),
            },

            mapping = cmp.mapping.preset.insert({
                ['<C-b>'] = cmp.mapping.scroll_docs(-4),
                ['<C-f>'] = cmp.mapping.scroll_docs(4),
                ['<C-Space>'] = cmp.mapping.complete(),
                ['<C-e>'] = cmp.mapping.abort(),

        ["<Tab>"] = cmp.mapping(function(fallback)
          if cmp.visible() then
            -- Jika jendela completion terlihat, coba pilih item berikutnya.
            -- Jika tidak ada lagi item untuk dipilih (misal sudah di akhir daftar),
            -- atau jika sudah ada item yang dipilih dan kita ingin mengkonfirmasinya,
            -- maka kita bisa mengatur perilaku spesifik di sini.
            -- Untuk navigasi sederhana, cmp.select_next_item() sudah cukup.
            cmp.select_next_item()
          elseif luasnip.expand_or_jumpable() then
            -- Jika tidak ada jendela completion tapi ada snippet yang bisa diexpand/dijump, lakukan itu
            luasnip.expand_or_jump()
          else
            -- Jika tidak ada kondisi di atas, gunakan tab biasa (misal indentasi)
            fallback()
          end
        end, { "i", "s" }),   





      --   -- **PERUBAHAN PENTING DI SINI**
      --   -- Jika cmp.visible() (jendela completion terlihat), selalu konfirmasi dan pilih saran teratas.
      --   -- Jika tidak terlihat, biarkan Enter berfungsi normal.
      --   ["<CR>"] = cmp.mapping(function(fallback)
      --     if cmp.visible() then
      --       cmp.confirm({ select = true }) -- Ini akan memilih saran pertama secara implisit jika belum ada yang aktif, lalu mengkonfirmasi.
      --     else
      --       fallback()
      --     end
      --   end, { "i", "s" }),
      -- }),


                -- Perubahan pada <CR> agar hanya mengkonfirmasi jika ada saran yang terlihat.
                -- Jika tidak terlihat, biarkan Enter berfungsi normal (misal: new line).
                ["<CR>"] = cmp.mapping(function(fallback)
                    if cmp.visible() then
                        -- Jika ada jendela completion, konfirmasi saran yang dipilih (jika ada)
                        -- atau saran pertama jika belum ada yang dipilih.
                        cmp.confirm({ select = true }) 
                    else
                        fallback()
                    end
                end, { "i", "s" }),
            }),


            sources = cmp.config.sources({
                { name = 'luasnip' }, -- For luasnip users.
                { name = 'nvim_lsp' },
                -- { name = 'vsnip' }, -- For vsnip users.
                -- { name = 'ultisnips' }, -- For ultisnips users.
                -- { name = 'snippy' }, -- For snippy users.
            }, 
            {
                { name = 'buffer' },
            })
        })

        
        -- To use git you need to install the plugin petertriho/cmp-git and uncomment lines below
        -- Set configuration for specific filetype.
        --[[ cmp.setup.filetype('gitcommit', {
            sources = cmp.config.sources({
            { name = 'git' },
            }, {
            { name = 'buffer' },
            })
        })
        require("cmp_git").setup() ]]

        -- Use buffer source for `/` and `?` (if you enabled `native_menu`, this won't work anymore).
        cmp.setup.cmdline({ '/', '?' }, {
            mapping = cmp.mapping.preset.cmdline(),
            sources = {
            { name = 'buffer' }
            }
        })

        -- Use cmdline & path source for ':' (if you enabled `native_menu`, this won't work anymore).
        cmp.setup.cmdline(':', {
            mapping = cmp.mapping.preset.cmdline(),
            sources = cmp.config.sources({
            { name = 'path' }
            }, {
            { name = 'cmdline' }
            }),
            matching = { disallow_symbol_nonprefix_matching = false }
        })

        -- Set up lspconfig.
        local capabilities = require('cmp_nvim_lsp').default_capabilities()
        -- Replace <YOUR_LSP_SERVER> with each lsp server you've enabled.
        require('lspconfig')['clangd'].setup {
            capabilities = capabilities
        }
    end,
}