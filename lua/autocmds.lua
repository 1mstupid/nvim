local config_root = "/home/waltz/Projects/nvim"
local theme_file = config_root .. "/lua/colorscheme.lua"

local function reload_theme()
	-- Ensure the development config is in runtimepath
	vim.opt.runtimepath:prepend(config_root)

	-- Invalidate the palette cache
	package.loaded["colorscheme"] = nil

	-- Reload the colorscheme directly
	local ok, err = pcall(function()
		dofile(config_root .. "/colors/waltz.lua")
	end)

	if not ok then
		vim.notify("Theme reload failed:\n" .. err, vim.log.levels.ERROR)
		return
	end

	vim.notify("Theme reloaded!", vim.log.levels.INFO)
end

local watcher = vim.uv.new_fs_event()

watcher:start(config_root .. "/lua", {}, function(err, filename)
	if err or filename ~= "colorscheme.lua" then
		return
	end

	vim.schedule(reload_theme)
end)

_G.reload_theme = reload_theme
-- Highlight the current line on only the active buffer
local cursorline_group = vim.api.nvim_create_augroup("CursorLine", { clear = true })
vim.api.nvim_create_autocmd({ "VimEnter", "WinEnter", "BufWinEnter" }, {
	group = cursorline_group,
	pattern = "*",
	command = "setlocal cursorline",
})
vim.api.nvim_create_autocmd("WinLeave", {
	group = cursorline_group,
	pattern = "*",
	command = "setlocal nocursorline",
})

-- Highlight yanked text
vim.api.nvim_create_autocmd("TextYankPost", {
	group = augroup,
	callback = function()
		vim.highlight.on_yank()
	end,
})
vim.opt.laststatus = 0

if vim.env.ZELLIJ then
	local zellij_group = vim.api.nvim_create_augroup("ZellijStatus", { clear = true })
	local mode_map = {
		n = "NORMAL",
		i = "INSERT",
		v = "VISUAL",
		V = "V-LINE",
		["\22"] = "V-BLOCK",
		c = "COMMAND",
		R = "REPLACE",
		t = "TERMINAL",
	}

	local function update_zjstatus()
		local mode = mode_map[vim.fn.mode()] or vim.fn.mode()
		local file = vim.fn.expand("%:t")
		if file == "" then
			file = "[No Name]"
		end
		local modified = vim.bo.modified and " [+]" or ""

		local payload = string.format(" %s | %s%s ", mode, file, modified)

		vim.system({ "zellij", "pipe", "--name", "nvim_status", "--", payload })
	end

	vim.api.nvim_create_autocmd({ "ModeChanged", "BufEnter", "BufModifiedSet", "FocusGained" }, {
		group = zellij_group,
		callback = update_zjstatus,
	})

	vim.api.nvim_create_autocmd("VimLeavePre", {
		group = zellij_group,
		callback = function()
			vim.fn.system({ "zellij", "pipe", "--name", "nvim_status", "--", "" })
		end,
	})
end
