return {
  "saghen/blink.cmp",
  dependencies = { "rafamadriz/friendly-snippets" },
  version = "1.*",

  ---@module 'blink.cmp'
  ---@type blink.cmp.Config
  opts = {
    keymap = {
      preset = "default",

      ["<C-j>"] = { "select_next", "fallback" },
      ["<C-k>"] = { "select_prev", "fallback" },
      -- -- ["<C-y>"] = {
      -- --   function(cmp)
      -- --     return cmp.show_and_insert_or_accept_single({ force = true })
      -- --   end,
      -- --   "fallback",
      -- -- },
      ["<C-l>"] = { "select_and_accept", "fallback" },
      ["<C-h>"] = { "show_signature", "hide_signature", "fallback" },
    },

    appearance = {
      nerd_font_variant = "mono",
    },

    completion = {
      menu = { border = "single" },
      documentation = {
        auto_show = false,
        window = { border = "single" },
      },
      trigger = {
        show_on_blocked_trigger_characters = {},
      },
    },

    signature = {
      enabled = true,
      window = { border = "single" },
    },

    sources = {
      default = { "lsp", "path", "snippets", "buffer" },
      providers = {
        lsp = {
          override = {
            get_trigger_characters = function(self)
              local trigger_characters = self:get_trigger_characters()
              vim.list_extend(trigger_characters, { "\n", "\t", " " })
              return trigger_characters
            end,
          },
        },
      },
    },

    fuzzy = { implementation = "prefer_rust" },
  },
  opts_extend = { "sources.default" },
}
