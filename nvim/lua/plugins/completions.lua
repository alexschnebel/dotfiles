return {
  {
    "hrsh7th/cmp-nvim-lsp"
  },
	{
		"L3MON4D3/LuaSnip",
		dependencies = {
			"saadparwaiz1/cmp_luasnip",
			"rafamadriz/friendly-snippets",
		},
	},
	{
		"hrsh7th/nvim-cmp",
		config = function()
			local cmp = require("cmp")

			require("luasnip.loaders.from_vscode").lazy_load()

			cmp.setup({
				snippet = {
					expand = function(args)
						require("luasnip").lsp_expand(args.body)
					end,
				},
				window = {
					completion = cmp.config.window.bordered(),
					documentation = cmp.config.window.bordered(),
				},
				mapping = cmp.mapping.preset.insert({
          -- show → select_next → fallback
        ["<C-j>"] = cmp.mapping(function(fallback)
          if cmp.visible() then
            cmp.select_next_item({ behavior = cmp.SelectBehavior.Select })
          else
            cmp.complete()
          end
        end, { "i", "s" }),

        -- show → select_prev → fallback
        ["<C-k>"] = cmp.mapping(function(fallback)
          if cmp.visible() then
            cmp.select_prev_item({ behavior = cmp.SelectBehavior.Select })
          else
            cmp.complete()
          end
        end, { "i", "s" }),

        -- hide → fallback
        ["<C-e>"] = cmp.mapping(function(fallback)
          if cmp.visible() then cmp.abort() else fallback() end
        end, { "i", "s" }),

        -- show → select_and_accept → fallback
        ["<C-Space>"] = cmp.mapping(function(fallback)
          if cmp.visible() then
            cmp.confirm({ select = true })
          else
            cmp.complete()
          end
        end, { "i", "s" }),
        ["<C-@>"] = cmp.mapping(function(fallback) -- for terminals mapping C-Space to C-@
          if cmp.visible() then
            cmp.confirm({ select = true })
          else
            cmp.complete()
          end
        end, { "i", "s" }),

        -- select_prev/next → fallback
        ["<Up>"] = cmp.mapping(function(fallback)
          if cmp.visible() then cmp.select_prev_item({ behavior = cmp.SelectBehavior.Select }) else fallback() end
        end, { "i", "s" }),
        ["<Down>"] = cmp.mapping(function(fallback)
          if cmp.visible() then cmp.select_next_item({ behavior = cmp.SelectBehavior.Select }) else fallback() end
        end, { "i", "s" }),

        -- show_documentation ↔ hide_documentation → fallback
        ["<C-]>"] = cmp.mapping(function(fallback)
          if not cmp.visible() then
            cmp.complete()
            cmp.open_docs()
          else
            -- toggle docs
            if cmp.core.view.docs_view:visible() then
              cmp.close_docs()
            else
              cmp.open_docs()
            end
          end
        end, { "i", "s" }),

        -- scroll docs up/down → fallback
        ["<C-u>"] = cmp.mapping(function(fallback)
          if cmp.core.view.docs_view:visible() then cmp.scroll_docs(-4) else fallback() end
        end, { "i", "s" }),
        ["<C-d>"] = cmp.mapping(function(fallback)
          if cmp.core.view.docs_view:visible() then cmp.scroll_docs(4) else fallback() end
        end, { "i", "s" }),

        -- snippet forward/backward → fallback
        ["<C-f>"] = cmp.mapping(function(fallback)
          if luasnip.expand_or_locally_jumpable() then luasnip.expand_or_jump()
          elseif cmp.visible() then cmp.select_next_item({ behavior = cmp.SelectBehavior.Select })
          else fallback() end
        end, { "i", "s" }),
        ["<C-b>"] = cmp.mapping(function(fallback)
          if luasnip.locally_jumpable(-1) then luasnip.jump(-1)
          elseif cmp.visible() then cmp.select_prev_item({ behavior = cmp.SelectBehavior.Select })
          else fallback() end
        end, { "i", "s" }),

        -- keep Enter confirm (optional)
        ["<CR>"] = cmp.mapping.confirm({ select = true }),
				}),
				sources = cmp.config.sources({
					{ name = "luasnip" }, -- For luasnip users.
				}, {
					{ name = "buffer" },
				}),
			})
		end,
	},
}
