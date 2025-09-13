local wezterm = require 'wezterm'
local config = {}
if wezterm.config_builder then
	local config = wezterm.config_builder()
end

local act = wezterm.action

config.font_size = 12
config.color_scheme = 'Dracula'
config.hide_tab_bar_if_only_one_tab = true
config.use_fancy_tab_bar = true
config.tab_bar_at_bottom = true
config.window_background_opacity = 0.95
config.window_decorations = 'RESIZE'
config.window_padding = {
	left = '1cell',
	right = '1cell',
	top = '1cell',
	bottom = '0.5cell',
}

config.leader = {
	key = 'Space',
	mods = 'CTRL',
	timeout_milliseconds = 2000,
}

local function move_pane(key, dir)
	return {
		key = key,
		mods = 'CTRL|SHIFT',
		action = act.ActivatePaneDirection(dir),
	}
end

local function resize_pane(key, dir, amount)
  return {
    key = key,
    mods = 'LEADER',
    action = act.AdjustPaneSize {dir, amount},
  }
end

config.keys = {
	{
		key = 'c',
		mods = 'LEADER',
		action = act.SpawnTab 'CurrentPaneDomain',
	},
	{
		key = 'v',
		mods = 'LEADER',
		action = act.SplitVertical,
	},
	{
		key = 'b',
		mods = 'LEADER',
		action = act.SplitHorizontal,
	},
	move_pane('h', 'Left'),
	move_pane('j', 'Down'),
	move_pane('k', 'Up'),
	move_pane('l', 'Right'),
  resize_pane('h', 'Left', 6),
  resize_pane('j', 'Down', 4),
  resize_pane('k', 'Up', 4),
  resize_pane('l', 'Right', 6),
}

return config

