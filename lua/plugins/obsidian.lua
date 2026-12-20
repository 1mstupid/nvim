vim.pack.add({
	{ src = "https://github.com/obsidian-nvim/obsidian.nvim", version = vim.version.range("*") },
})

require("obsidian").setup({
	legacy_commands = false, -- this will be removed in 4.0.0
	workspaces = {
		{
			name = "personal",
			path = "~/Documents/Vaults/personal",
		},
		{
			name = "studies",
			path = "~/Documents/Vaults/studies",
		},
	},
})
