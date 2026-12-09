return {
	{
		"nvim-neotest/neotest",
		dependencies = {
			"nvim-neotest/nvim-nio",
			"nvim-lua/plenary.nvim",
			"nvim-treesitter/nvim-treesitter",
			"nvim-neotest/neotest-python",
			"marilari88/neotest-vitest",
		},
		keys = {
			{ "<leader>tn", function() require("neotest").run.run() end, desc = "Test nearest" },
			{ "<leader>tf", function() require("neotest").run.run(vim.fn.expand("%")) end, desc = "Test file" },
			{ "<leader>tl", function() require("neotest").run.run_last() end, desc = "Test last" },
			{ "<leader>ts", function() require("neotest").summary.toggle() end, desc = "Test summary" },
			{ "<leader>to", function() require("neotest").output.open({ enter = true }) end, desc = "Test output" },
		},
		config = function()
			require("neotest").setup({
				adapters = {
					require("neotest-python")({ runner = "pytest" }),
					require("neotest-vitest"),
				},
			})
		end,
	},
}
