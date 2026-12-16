local M = {}

-- capabilities
-- M.capabilities = require("blink.cmp").get_lsp_capabilities()
local capabilities = {
	textDocument = {
		foldingRange = {
			dynamicRegistration = false,
			lineFoldingOnly = true,
		},
	},
}

local ok, blink = pcall(require, "blink.cmp")
M.capabilities = ok and blink.get_lsp_capabilities(capabilities) or {}

-- Buffer-local LSP keymaps
function M.on_attach(_, buf)
	local map = function(keys, func, desc, mode)
		mode = mode or "n"
		vim.keymap.set(mode, keys, func, { buffer = buf, desc = desc })
	end

	map("gd", vim.lsp.buf.definition, "Go to definition")
	map("gD", vim.lsp.buf.declaration, "Go to declaration")
	map("gr", vim.lsp.buf.references, "References")
	map("gi", vim.lsp.buf.implementation, "Implementation")
	map("K", vim.lsp.buf.hover, "Hover")
	map("<leader>rn", vim.lsp.buf.rename, "Rename symbol")
	map("<leader>ca", vim.lsp.buf.code_action, "Code action")
	-- map("n", "[d", vim.diagnostic.goto_prev, "Prev diagnostic")
	-- map("n", "]d", vim.diagnostic.goto_next, "Next diagnostic")
	map("<leader>dl", vim.diagnostic.open_float, "Line diagnostics")

	-- Inlay hints
	if vim.lsp.inlay_hint then
		vim.lsp.inlay_hint.enable(true, { bufnr = buf })
	end
end

return M
