return {
	{
		"mrcjkb/rustaceanvim",
		version = "^9",
		lazy = false, -- the plugin lazy-loads itself for Rust buffers
		init = function()
			vim.g.rustaceanvim = {
				server = {
					default_settings = {
						["rust-analyzer"] = {
							check = { command = "clippy" },
						},
					},
				},
			}
		end,
	},
	{
		"saecki/crates.nvim",
		event = "BufRead Cargo.toml",
		opts = {
			lsp = { enabled = true, actions = true, completion = true, hover = true },
		},
	},
}
