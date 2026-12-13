return {
	{
		"sindrets/diffview.nvim",
		dependencies = "nvim-lua/plenary.nvim",
		cmd = { "DiffviewOpen", "DiffviewFileHistory", "DiffviewClose" },
		keys = {
			{
				"<leader>gh",
				function()
					local ok = vim.system({ "git", "rev-parse", "--verify", "@{upstream}" }):wait().code == 0
					local range = ok and "@{upstream}..HEAD" or "origin/main..HEAD"
					vim.cmd("DiffviewFileHistory --reverse --range=" .. range)
				end,
				desc = "Review unpushed commits one by one (oldest first)",
			},
			{ "<leader>gH", "<cmd>DiffviewFileHistory %<CR>", desc = "File history (current file)" },
			{ "<leader>gq", "<cmd>DiffviewClose<CR>", desc = "Close diffview" },
		},
		config = function()
			require("diffview").setup({
				diff_binaries = false, -- show diffs for binary files
				enhanced_diff_hl = true, -- better highlighting
			})
		end,
	},
}
