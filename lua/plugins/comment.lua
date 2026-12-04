return {
	{
		"numToStr/Comment.nvim",
		event = { "BufReadPre", "BufNewFile" },
		opts = {
			padding = true,
			sticky = true,
			mappings = {
				basic = true,
				extra = true,
			},
		},
	},
}
