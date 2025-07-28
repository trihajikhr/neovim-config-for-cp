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
    "petertriho/cmp-git",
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

          require("luasnip").lsp_expand(args.body) -- For `luasnip` users.

          -- require("luasnip.loaders.from_vscode").lazy_load() -- user friendlysnippet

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
        ["<C-b>"] = cmp.mapping.scroll_docs(-4),
        ["<C-f>"] = cmp.mapping.scroll_docs(4),
        ["<C-Space>"] = cmp.mapping.complete(),
        ["<C-e>"] = cmp.mapping.abort(),

        -- tab akan memprioritaskan jump jika masih ada slot jump didepan
        -- pemilihan snipeet akan dilakukan manual dengan arrow keys
        ["<Tab>"] = cmp.mapping(function(fallback)
          if luasnip.expand_or_jumpable() then
            luasnip.expand_or_jump()
          else
            fallback()
          end
        end, { "i", "s" }),

        -- sama seperti diatas, tapi jump ke belakang
        ["<S-Tab>"] = cmp.mapping(function(fallback)
          if luasnip.jumpable(-1) then
            luasnip.jump(-1)
          else
            fallback()
          end
        end, { "i", "s" }),

        -- tombol enter akan memilih snippet teratas jika jendela auto complete muncul
        -- namun jika tidak, enter akan berfungsi normal, yaitu pindah baris (newline)
        ["<CR>"] = cmp.mapping(function(fallback)
          if cmp.visible() then
            cmp.confirm({ select = true })
          else
            fallback()
          end
        end, { "i", "s" }),
      }),

      -- sumber auto complete taruh disini!
      sources = cmp.config.sources({
        { name = "luasnip" }, -- For luasnip users.
        { name = "nvim_lsp" },
        { name = "path" },
        -- { name = 'vsnip' }, -- For vsnip users.
        -- { name = 'ultisnips' }, -- For ultisnips users.
        -- { name = 'snippy' }, -- For snippy users.
      }, {
        { name = "buffer" },
      }),
    })

    -- To use git you need to install the plugin petertriho/cmp-git and uncomment lines below
    -- Set configuration for specific filetype.
    -- membantu auto complete ketika menulis pesan commit
    cmp.setup.filetype("gitcommit", {
      sources = cmp.config.sources({
        { name = "git" },
      }, {
        { name = "buffer" },
      }),
    })
    require("cmp_git").setup()

    -- Use buffer source for `/` and `?` (if you enabled `native_menu`, this won't work anymore).
    -- autocomplete untuk pencarian buffer (window aktif)
    cmp.setup.cmdline({ "/", "?" }, {
      mapping = cmp.mapping.preset.cmdline(),
      sources = {
        { name = "buffer" },
      },
    })

    -- Use cmdline & path source for ':' (if you enabled `native_menu`, this won't work anymore).
    -- Ini mengaktifkan autocomplete di command-line Neovim (:), seperti saat kamu mengetik :edit, :w, dll.
    cmp.setup.cmdline(":", {
      mapping = cmp.mapping.preset.cmdline(),
      sources = cmp.config.sources({
        { name = "path" },
      }, {
        { name = "cmdline" },
      }),
      matching = { disallow_symbol_nonprefix_matching = false },
    })

    -- Set up lspconfig.
    -- Ini memberi tahu LSP clangd (C/C++) bahwa Neovim mendukung fitur-fitur tambahan dari nvim-cmp
    local capabilities = require("cmp_nvim_lsp").default_capabilities()
    -- Replace <YOUR_LSP_SERVER> with each lsp server you've enabled.
    require("lspconfig")["clangd"].setup({
      capabilities = capabilities,
    })
  end,
}
