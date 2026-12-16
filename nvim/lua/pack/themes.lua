local function transparentbg()
	local groups = {
		"Normal",
		"NormalNC",
		"NormalFloat",
		"SignColumn",
		"StatusLine",
		"StatusLineNC",
		"EndOfBuffer",
	}

	for _, group in ipairs(groups) do
		vim.api.nvim_set_hl(0, group, {
			bg = "NONE",
			ctermbg = "NONE",
		})
	end

	-- vim.api.nvim_set_hl(0, "FloatBorder", {
	--   fg = "#cba6f7", -- mauve
	--   bg = "NONE",
	-- })
	--
	-- vim.api.nvim_set_hl(0, "NotifyINFOBorder", {
	--   fg = "#89b4fa", -- blue
	--   bg = "NONE",
	-- })
	-- vim.api.nvim_set_hl(0, "NotifyWARNBorder", {
	--   fg = "#f9e2af", -- yellow
	--   bg = "NONE",
	-- })
	-- vim.api.nvim_set_hl(0, "NotifyERRORBorder", {
	--   fg = "#f38ba8", -- red
	--   bg = "NONE",
	-- })

	vim.api.nvim_create_autocmd("ColorScheme", {
		callback = transparentbg,
	})
end

vim.pack.add({
	gh("EdenEast/nightfox.nvim"),
	gh("folke/tokyonight.nvim"),
})

transparentbg()
