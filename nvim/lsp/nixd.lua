local hostname = vim.uv.os_gethostname()
local username = vim.env.USER
local user_host = username .. "@" .. hostname
local flake = '(builtins.getFlake ("git+file://" + toString ./.)).nixosConfigurations.'

---@type vim.lsp.Config
return {
	cmd = { "nixd" },
	filetypes = { "nix" },
	root_markers = { "flake.nix", ".git" },

	settings = {
		nixd = {
			nixpkgs = {
				expr = "import <nixpkgs> {} ",
			},
			formatting = {
				command = { "nixfmt", "alejandra" },
			},
			options = {
				nixos = {
					expr = flake .. hostname .. ".options",
				},
				home_manager = {
					expr = flake .. user_host .. ".options.home-manager.users.type.getSubOptions []",
				},
			},
			diagnostic = {
				suppress = { "sema-extra-with" },
			},
		},
	},
}
