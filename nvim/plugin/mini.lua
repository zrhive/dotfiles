-- -------------------------------------- --
-- mini.nvim                              --
-- -------------------------------------- --
-- Library of 40+ independent Lua modules --
-- https://github.com/nvim-mini/mini.nvim --
-- -------------------------------------- --
vim.pack.add({ gh("nvim-mini/mini.nvim") })

local function req(name)
	return require("mini." .. name)
end

local function mini_default(plugins)
	for _, plugin in ipairs(plugins) do
		req(plugin).setup()
	end
end

-- -------------
-- Plugins setup
-- -------------
mini_default({
	"pairs",
	"surround",
	"cursorword",
	"icons",
	-- "bracketed",
	"splitjoin",
	"visits",
	"statuscolumn",
})

req("hipatterns").setup({
	highlighters = {
		fixme = { pattern = "%f[%w]()FIXME()%f[%W]", group = "MiniHipatternsFixme" },
		hack = { pattern = "%f[%w]()HACK()%f[%W]", group = "MiniHipatternsHack" },
		todo = { pattern = "%f[%w]()TODO()%f[%W]", group = "MiniHipatternsTodo" },
		note = { pattern = "%f[%w]()NOTE()%f[%W]", group = "MiniHipatternsNote" },
		hex_color = req("hipatterns").gen_highlighter.hex_color(),
	},
})

req("indentscope").setup({
	symbol = "▎",
	options = {
		try_as_border = true,
	},
})

req("notify").setup({
	window = {
		config = function()
			local has_statusline = vim.o.laststatus > 0
			local pad = vim.o.cmdheight + (has_statusline and 1 or 0)

			return {
				anchor = "SE",
				-- col = vim.o.columns,
				row = vim.o.lines - pad,
			}
		end,
	},
})

local clue = req("clue")
clue.setup({
	window = { delay = 500 },
	content = { { ltype = "wrap", lnum = " " } },
	triggers = {
		-- Leader triggers
		{ mode = { "n", "x" }, keys = "<Leader>" },
		-- `[` and `]` keys
		{ mode = "n", keys = "[" },
		{ mode = "n", keys = "]" },
		-- Built-in completion
		{ mode = "i", keys = "<C-x>" },
		-- `g` key
		{ mode = { "n", "x" }, keys = "g" },
		-- Marks
		{ mode = { "n", "x" }, keys = "'" },
		{ mode = { "n", "x" }, keys = "`" },
		-- Registers
		{ mode = { "n", "x" }, keys = '"' },
		{ mode = { "i", "c" }, keys = "<C-r>" },
		-- Window commands
		{ mode = "n", keys = "<C-w>" },
		-- `z` key
		{ mode = { "n", "x" }, keys = "z" },
	},

	clues = {
		-- Enhance this by adding descriptions for <Leader> mapping groups
		clue.gen_clues.square_brackets(),
		clue.gen_clues.builtin_completion(),
		clue.gen_clues.g(),
		clue.gen_clues.marks(),
		clue.gen_clues.registers(),
		clue.gen_clues.windows(),
		clue.gen_clues.z(),
	},
})
