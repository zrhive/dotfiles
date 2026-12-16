--   keys = {
--     {
--       "<leader><Enter>",
--       function()
--         Snacks.explorer()
--       end,
--       desc = "File Explorer",
--     },
--     {
--       "\\",
--       function()
--         Snacks.input()
--       end,
--       desc = "File Explorer",
--     },
--   },
-- }

vim.pack.add({ gh("folke/snacks.nvim") })

require("snacks").setup({
	animate = { enabled = true },
	scroll = { enable = true },
	-- indent = {
	-- 	enabled = true,
	-- 	indent = {
	-- 		char = "▎",
	-- 		-- only_scope = true, -- only show indent guides of the scope
	-- 		only_current = true, -- only show indent guides in the current window
	-- 	},
	-- 	scope = {
	-- 		enabled = true,
	-- 		char = "▎",
	-- 		underline = true, -- underline the start of the scope
	-- 		only_current = true,
	-- 	},
	-- },
	-- statuscolumn = { enable = true },
	explorer = { enabled = true },

	dashboard = {
		enabled = true,
		sections = {
			{
				section = "terminal",
				cmd = "feh ~/.background-image/pink-clouds.jpg",
				height = 17,
				padding = 1,
			},
			{
				pane = 2,
				{ section = "keys", gap = 1, padding = 1 },
				{ section = "startup" },
			},
		},
	},
})
