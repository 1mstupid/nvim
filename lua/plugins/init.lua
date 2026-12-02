-- Plugin management via vim.pack (Neovim 0.12+).
-- Each domain file calls vim.pack.add() for its own plugins, then configures them.

-- Hooks must be registered before the first vim.pack.add() call so that fresh
-- installs and lockfile restores run them too.
vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		local name, kind = ev.data.spec.name, ev.data.kind

		if name == "nvim-treesitter" and (kind == "install" or kind == "update") then
			if not ev.data.active then
				vim.cmd.packadd("nvim-treesitter")
			end
			vim.cmd("TSUpdate")
		end
	end,
})

require("plugins.editor")
require("plugins.lsp")
require("plugins.ui")
require("plugins.obsidian")
