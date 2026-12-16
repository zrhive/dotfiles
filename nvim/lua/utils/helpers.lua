local M = {}

function M.gh(plug)
	return "https://github.com/" .. plug
end

function M.plug(plugins)
	for _, plugin in ipairs(plugins) do
		local name, opts = plugin[1], plugin[2] or {}
		local module = require(name)

		assert(type(module.setup) == "function", name .. " has no setup()")
		module.setup(opts)
	end
end

function M.require_all()
	local source = debug.getinfo(2, "S").source
	local caller = source:sub(1, 1) == "@" and source:sub(2) or nil
	assert(caller, "Call require_siblings() from a file on disk")

	local lua_root = vim.fn.stdpath("config") .. "/lua"
	local dir = vim.fs.dirname(caller)
	local relative_dir = dir:sub(#lua_root + 2):gsub("[/\\]", ".")

	for name, file_type in vim.fs.dir(dir) do
		if file_type == "file" and name:match("%.lua$") and name ~= "init.lua" then
			local module = name:gsub("%.lua$", "")
			require(relative_dir ~= "" and (relative_dir .. "." .. module) or module)
		end
	end
end

return M
