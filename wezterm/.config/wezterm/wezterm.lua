-- Pull in the wezterm API
local wezterm = require("wezterm")

-- This will hold the configuration.
local config = wezterm.config_builder()
config.automatically_reload_config = true  -- 設定変更を自動反映
config.audible_bell = "Disabled"
config.adjust_window_size_when_changing_font_size = false
config.enable_tab_bar = true
config.use_fancy_tab_bar = true
config.window_decorations = "TITLE | RESIZE"
config.window_close_confirmation = "NeverPrompt"
config.max_fps = 240
config.front_end = "WebGpu"
config.font = wezterm.font_with_fallback({
  { family = "MonoLisa Nerd Font Mono" },
  { family = "MonoLisa Nerd Font Mono", style = "Italic" },
  { family = "Symbols Nerd Font Mono" },
})
config.line_height = 1.5
config.scrollback_lines = 10000
config.font_size = 13.0
config.initial_cols = 150
config.initial_rows = 42
config.window_background_opacity = 0.9
config.macos_window_background_blur = 25
config.hide_mouse_cursor_when_typing = true
config.cursor_blink_rate = 800
config.hide_tab_bar_if_only_one_tab = true    -- タブが1つなら非表示
config.show_new_tab_button_in_tab_bar = false -- +ボタンを非表示
config.tab_max_width = 40 -- 讓 tab 可以更寬
config.window_frame = {
  inactive_titlebar_bg = "#1f262f",
  active_titlebar_bg = "#1f262f",
  -- tab bar 的字号，决定 tab 的高度（默认 12.0）
  font_size = 15.0,
}

config.colors = {
	foreground = "#d8dee9",
	background = "#1f262f",
	cursor_fg = "#1f262f",
	cursor_bg = "#d8dee9",
	selection_fg = "#d8dee9",
	selection_bg = "#3d4757",
	ansi = {
		"#2c3440",
		"#bf616a",
		"#a3be8c",
		"#ebcb8b",
		"#81a1c1",
		"#b48ead",
		"#88c0d0",
		"#e5e9f0",
	},
	brights = {
		"#3c4656",
		"#bf616a",
		"#a3be8c",
		"#ebcb8b",
		"#81a1c1",
		"#b48ead",
		"#8fbcbb",
		"#eceff4",
	},
	tab_bar = {
		background = "#1f262f",
		active_tab = {
			bg_color = "#333c4a",
			fg_color = "#eceff4",
		},
		inactive_tab = {
			bg_color = "#2c3440",
			fg_color = "#d8dee9",
		},
		inactive_tab_hover = {
			bg_color = "#3c4656",
			fg_color = "#e5e9f0",
		},
		inactive_tab_edge = "#3c4656",
		new_tab = { bg_color = "#1f262f", fg_color = "#d8dee9" },
		new_tab_hover = { bg_color = "#3c4656", fg_color = "#e5e9f0" },
	},
}
config.window_padding = {
	left = 48,
	right = 48,
	top = 36,
	bottom = 36,
}

config.keys = {
	{
		key = "d",
		mods = "CTRL",
		action = wezterm.action.SplitHorizontal({ domain = "CurrentPaneDomain" }),
	},
	{
		key = "Enter",
		mods = "CMD",
		action = wezterm.action.ToggleFullScreen,
	},
	{
		key = "t",
		mods = "CMD",
		action = wezterm.action.SpawnTab("CurrentPaneDomain"),
	},
	{
		key = "n",
		mods = "CMD",
		action = wezterm.action.Nop,
	},
	-- Move active tab left/right (reorders tabs, since drag isn't supported)
	{
		key = "LeftArrow",
		mods = "CMD|SHIFT",
		action = wezterm.action.MoveTabRelative(-1),
	},
	{
		key = "RightArrow",
		mods = "CMD|SHIFT",
		action = wezterm.action.MoveTabRelative(1),
	},
}
config.mouse_bindings = {
	{
		event = { Up = { streak = 1, button = "Left" } },
		mods = "CMD",
		action = wezterm.action.CompleteSelectionOrOpenLinkAtMouseCursor("ClipboardAndPrimarySelection"),
	},
}
local TAB_PAD = 10 -- 兩側空格數，決定 tab 寬度

wezterm.on("format-tab-title", function(tab, _, _, _, _, max_width)
  local title = tab.tab_title ~= "" and tab.tab_title or tab.active_pane.title
  local room = math.max(1, max_width - TAB_PAD * 2)
  if wezterm.column_width(title) > room then
    title = wezterm.truncate_right(title, room - 1) .. "…"
  end
  local pad = string.rep(" ", TAB_PAD)
  return { { Text = pad .. title .. pad } }
end)

wezterm.on("update-right-status", function(window, _)
  local workspace = window:active_workspace()
  local key_table = window:active_key_table()

  if key_table then
    -- キーテーブル有効時はモード名を赤で表示
    window:set_right_status(wezterm.format({
      { Foreground = { Color = "#ff6b6b" } },
      { Text = "  [" .. key_table:upper() .. "]  " },
    }))
  else
    -- 通常時はワークスペース名を表示
    window:set_right_status(wezterm.format({
      { Foreground = { Color = "#aaaaaa" } },
      { Text = workspace .. "  " },
    }))
  end
end)

return config
