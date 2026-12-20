local p = {
	background_low = "#1e1e2e",
	background = "#181825",
	background_high = "#313244",
	background_higher = "#585b70",
	foreground = "#cdd6f4",

	grey = "#6c7086",
	dark_grey = "#313244",

	red = "#f38ba8",
	red_dark = "#f38ba8",

	lavender = "#fab387",
	lavender_dark = "#f5c2e7",

	moss = "#a6e3a1",
	moss_dark = "#a6e3a1",

	green = "#89b4fa",
	green_dark = "#a6e3a1",

	yellow = "#f9e2af",
	yellow_dark = "#f9e2af",

	lime = "#89b4fa",
	lime_dark = "#a6e3a1",
}

local M = {}

function M.pick()
	local colorscheme = vim.deepcopy(p)

	colorscheme.terminal = {
		black = "#45475a",
		red = "#f38ba8",
		green = "#a6e3a1",
		yellow = "#f9e2af",
		blue = "#89b4fa",
		magenta = "#f5c2e7",
		cyan = "#94e2d5",
		white = "#bac2de",

		bright_black = "#585b70",
		bright_red = "#f38ba8",
		bright_green = "#a6e3a1",
		bright_yellow = "#f9e2af",
		bright_blue = "#89b4fa",
		bright_magenta = "#f5c2e7",
		bright_cyan = "#94e2d5",
		bright_white = "#a6adc8",

		background = "#1e1e2e",
		foreground = "#cdd6f4",
	}

	return colorscheme
end

return M
