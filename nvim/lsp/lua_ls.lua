return {
	settings = {
		Lua = {
			runtime = { version = "LuaJIT", path = vim.split(package.path, ";") },

			workspace = {
				library = {
					vim.env.VIMRUNTIME,

					-- vim.api.nvim_get_runtime_file("", true),

					-- -- For LSP Settings Type Annotations:
					-- https://github.com/neovim/nvim-lspconfig#lsp-settings-type-annotations
					-- vim.api.nvim_get_runtime_file("lua/lspconfig", false),
				},

				-- library = vim.tbl_filter(function(d)
				--   return not d:match(vim.fn.stdpath("config") .. "/?a?f?t?e?r?")
				-- end, vim.api.nvim_get_runtime_file("", true)),

				checkThirdParty = false,
			},

			-- Get the language server to recognize the `vim` global
			diagnostics = { globals = { "vim", "require" } },
			-- Do not send telemetry data containing a randomized but unique identifier
			telemetry = { enable = false },
		},
	},
}
