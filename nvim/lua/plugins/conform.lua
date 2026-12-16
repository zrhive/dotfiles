return {
  "stevearc/conform.nvim",
  event = { "BufReadPre", "BufNewFile" },
  cmd = { "ConformInfo" },
  keys = {
    {
      "<leader>F",
      function()
        require("conform").format({ async = true }, function(err)
          if not err then
            local mode = vim.api.nvim_get_mode().mode
            if vim.startswith(string.lower(mode), "v") then
              vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Esc>", true, false, true), "n", true)
            end
          end
        end)
      end,
      mode = "",
      desc = "Format buffer",
    },
  },

  config = function()
    local conform = require("conform")
    conform.setup({
      formatters_by_ft = {
        lua = { "stylua" },
        nix = { "nixfmt", "alejandra" },
      },

      -- format_on_save = {
      --   -- These options will be passed to conform.format()
      --   timeout_ms = 500,
      --   lsp_format = "fallback",
      --   async = false,
      -- },

      format_on_save = function(bufnr)
        -- Disable with a global or buffer-local variable
        if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
          return
        end
        return { timeout_ms = 500, lsp_format = "fallback" }
      end,
    })

    vim.api.nvim_create_user_command("FormatDisable", function(args)
      if args.bang then
        -- FormatDisable! will disable formatting just for this buffer
        vim.b.disable_autoformat = true
      else
        vim.g.disable_autoformat = true
      end
    end, {
      desc = "Disable autoformat-on-save",
      bang = true,
    })

    vim.api.nvim_create_user_command("FormatEnable", function()
      vim.b.disable_autoformat = false
      vim.g.disable_autoformat = false
    end, {
      desc = "Re-enable autoformat-on-save",
    })

    -- KEYMAPS
    vim.keymap.set("n", "<leader>f<leader><leader>", "<cmd>FormatDisable<cr>", {
      desc = "Disable autoformat globally",
    })

    vim.keymap.set("n", "<leader>f<leader><Enter>", "<cmd>FormatDisable!<cr>", {
      desc = "Disable autoformat for this buffer",
    })

    vim.keymap.set("n", "<leader>f<Enter>", "<cmd>FormatEnable<cr>", {
      desc = "Enable autoformat",
    })
    ----------------------------------------
    -- Format on save
    ----------------------------------------
    --   vim.api.nvim_create_autocmd("BufWritePre", {
    --     pattern = "*",
    --     callback = function(args)
    --       require("conform").format({ bufnr = args.buf })
    --     end,
    --   })

    -- vim.api.nvim_create_autocmd("BufWritePre", {
    --   desc = "Format before save",
    --   pattern = "*",
    --   group = vim.api.nvim_create_augroup("FormatConfig", { clear = true }),
    --   callback = function(ev)
    --     local conform_opts = { bufnr = ev.buf, lsp_format = "fallback", timeout_ms = 2000 }
    --     local client = vim.lsp.get_clients({ name = "ts_ls", bufnr = ev.buf })[1]

    --     if not client then
    --       require("conform").format(conform_opts)
    --       return
    --     end

    --     local request_result = client:request_sync("workspace/executeCommand", {
    --       command = "_typescript.organizeImports",
    --       arguments = { vim.api.nvim_buf_get_name(ev.buf) },
    --     })

    --     if request_result and request_result.err then
    --       vim.notify(request_result.err.message, vim.log.levels.ERROR)
    --       return
    --     end

    --     require("conform").format(conform_opts)
    --   end,
    -- })
  end,

  init = function()
    -- formatexpr, here is the place to set it
    vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
  end,
}
