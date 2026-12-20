vim.pack.add({
	{ src = "https://github.com/nvim-mini/mini.surround", version = vim.version.range("*") },
	"https://github.com/nvim-zh/better-escape.vim",
	"https://github.com/hiasr/vim-zellij-navigator.nvim",
	"https://github.com/numToStr/Comment.nvim",
	"https://github.com/stevearc/oil.nvim",
	"https://github.com/nvim-lua/plenary.nvim",
	"https://github.com/nvim-telescope/telescope.nvim",
	{ src = "https://github.com/saghen/blink.cmp", version = vim.version.range("*") },
})

require("mini.surround").setup({})
require("vim-zellij-navigator").setup()
require("Comment").setup({})

require("oil").setup({
	default_file_explorer = true,
	view_options = {
		show_hidden = true,
	},
})
vim.keymap.set("n", "<leader>e", "<cmd>Oil<cr>", { desc = "Oil" })

require("telescope").setup({})

require("blink.cmp").setup({
	keymap = {
		["<CR>"] = { "accept", "fallback" },
		["<C-e>"] = { "hide", "fallback" },
		["<Tab>"] = { "select_next", "fallback" },
		["<S-Tab>"] = { "select_prev" },
	},
	cmdline = {
		sources = {},
	},
})
