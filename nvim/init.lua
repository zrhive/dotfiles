if vim.loader then
	vim.loader.enable()
end
-- ============================== --

_G.lang_config = {
	lua = {
		server = "lua_ls",
		formatter = "stylua",
	},
	nix = {
		server = "nixd",
		formatter = { "nixfmt", "alejandra" },
	},
	-- "clangd",
	-- "bashls",
	-- "yamlls",
	-- "taplo",
	-- "tombi",
	-- -- "eslint",
	-- "arduino_language_server",
	-- "asm_lsp",
}

-- ============================== --
require("config")
