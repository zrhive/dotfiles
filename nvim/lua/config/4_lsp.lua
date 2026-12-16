vim.pack.add({ "https://github.com/neovim/nvim-lspconfig" })

local utils = require("utils.lsp")

-- diagnostic setup
require("utils.diagnostics").setup()

-- lsp on attach
vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("LspMappings", {
		clear = true,
	}),
	callback = utils.on_attach,
})

-- lsp config
vim.lsp.config("clangd", {
	cmd = {
		"clangd",
		"--query-driver=~/.platformio/packages/toolchain-atmelavr/bin/avr-g++ ",
	},
})

-- capabilitites for servers
vim.lsp.config("*", { capabilities = utils.capabilities })

-- enable servers
for _, lang in pairs(lang_config) do
	vim.lsp.enable(lang.server)
end
