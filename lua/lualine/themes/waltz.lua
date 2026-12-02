local config = require("config")
local cs = require("colorscheme").pick()

local transparent = config.transparent
local bg_mid = transparent and "NONE" or cs.background_low
local bg_edge = transparent and "NONE" or cs.background_high
local bg_end = transparent and "NONE" or cs.background_higher

local function mode(accent, a_bg)
	return {
		a = { bg = a_bg or accent, fg = cs.background },
		b = { bg = bg_edge, fg = accent },
		c = { bg = bg_mid, fg = accent },
		x = { bg = bg_mid, fg = accent },
		y = { bg = bg_edge, fg = accent },
		z = { bg = bg_end, fg = accent },
	}
end

return {
	normal = mode(cs.moss),
	insert = mode(cs.green),
	terminal = mode(cs.moss_dark, cs.green),
	command = mode(cs.yellow, cs.moss_dark),
	visual = mode(cs.magenta, cs.yellow_dark),
	replace = mode(cs.red, cs.green_dark),
	inactive = mode(cs.grey, bg_end),
}
