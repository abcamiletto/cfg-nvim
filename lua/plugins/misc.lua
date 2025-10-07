return {
	{
		"gbprod/yanky.nvim",
		opts = { system_clipboard = { sync_with_ring = false } },
		keys = {
			{ "y", "<Plug>(YankyYank)", mode = { "n", "x" }, desc = "Yank", remap = true },
			{ "p", "<Plug>(YankyPutAfter)", mode = { "n", "x" }, desc = "Put after", remap = true },
			{ "P", "<Plug>(YankyPutBefore)", mode = { "n", "x" }, desc = "Put before", remap = true },
			{ "gp", "<Plug>(YankyGPutAfter)", mode = { "n", "x" }, desc = "GPut after", remap = true },
			{ "gP", "<Plug>(YankyGPutBefore)", mode = { "n", "x" }, desc = "GPut before", remap = true },
			{ "<c-p>", "<Plug>(YankyPreviousEntry)", mode = "n", desc = "Yanky previous", remap = true },
			{ "<c-n>", "<Plug>(YankyNextEntry)", mode = "n", desc = "Yanky next", remap = true },
		},
	},
	{
		"nmac427/guess-indent.nvim",
		config = function()
			require("guess-indent").setup({})
		end,
	},
}
