-- ─────────────────────────────────────────────────────────────────────────────
--  Hyprland · Tokyo Night (Night palette)
--  Config format: Hyprland Lua API (0.56+)
--  Wallpaper: ~/Pictures/wallpapers/tokyo-night.png
-- ─────────────────────────────────────────────────────────────────────────────

----------------------
---- TOKYO NIGHT ----
----------------------

-- Night palette (https://github.com/folke/tokyonight.nvim)
local tn = {
	bg = "rgba(1a1b26ee)",
	bg_dark = "rgba(16161eee)",
	bg_high = "rgba(292e42ee)",
	fg = "rgba(c0caf5ff)",
	fg_dark = "rgba(a9b1d6ff)",
	comment = "rgba(565f89ff)",
	blue = "rgba(7aa2f7ee)",
	cyan = "rgba(7dcfffee)",
	magenta = "rgba(bb9af7ee)",
	purple = "rgba(9d7cd8ee)",
	orange = "rgba(ff9e64ee)",
	yellow = "rgba(e0af68ee)",
	green = "rgba(9ece6aee)",
	red = "rgba(f7768eee)",
	inactive = "rgba(292e42aa)",
	shadow = "rgba(0f142099)",
}

-----------------
---- MONITORS ----
-----------------

-- Fallback for anything that is not the internal panel.
hl.monitor({
	output = "",
	mode = "preferred",
	position = "auto",
	scale = "1",
})

-- Internal laptop panel (1920x1080 @ 60 Hz).
hl.monitor({
	output = "eDP-1",
	mode = "1920x1080@60",
	position = "0x0",
	scale = "0.8",
})

---------------------
---- MY PROGRAMS ----
---------------------

local terminal = "kitty"
-- No GUI file manager is installed on this system. This opens kitty in $HOME;
-- swap it for dolphin/thunar/nautilus if you install one.
local fileManager = "dolphin"
local menu = "wofi --show drun"

-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function()
	hl.exec_cmd(terminal)
	-- Audio stack: ordered start + watchdog (also keeps Chromium off raw ALSA)
	hl.exec_cmd('pgrep -x audio.sh >/dev/null 2>&1 || setsid -f "$HOME/.config/hypr/scripts/audio.sh"')
	-- Bar, wallpaper, idle and notifications
	hl.exec_cmd("sh -c 'sleep 2; pgrep -x waybar >/dev/null 2>&1 || exec waybar'")
	hl.exec_cmd("pgrep -x hyprpaper >/dev/null 2>&1 || hyprpaper")
	hl.exec_cmd("pgrep -x hypridle >/dev/null 2>&1 || hypridle")
	hl.exec_cmd("pgrep -x mako >/dev/null 2>&1 || mako")
	-- Bluetooth tray applet (needs bluez + blueman; see setup-phone-connect.sh)
	hl.exec_cmd("pgrep -x blueman-applet >/dev/null 2>&1 || blueman-applet")
	-- Apply the Tokyo Night cursor theme to the compositor at startup.
	hl.exec_cmd("sh -c 'sleep 1; hyprctl setcursor Bibata-Modern-TokyoNight 24'")
end)

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("XCURSOR_THEME", "Bibata-Modern-TokyoNight")
hl.env("HYPRCURSOR_THEME", "Bibata-Modern-TokyoNight")
hl.env("GTK_THEME", "Adwaita:dark")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")
hl.env("MOZ_ENABLE_WAYLAND", "1")

-------------------------------
---- LOOK AND FEEL ----
-------------------------------

hl.config({
	general = {
		gaps_in = 6,
		gaps_out = 14,
		border_size = 2,

		col = {
			active_border = { colors = { "rgba(7aa2f7ee)", "rgba(bb9af7ee)" }, angle = 45 },
			inactive_border = tn.inactive,
		},

		resize_on_border = true,
		allow_tearing = false,
		layout = "dwindle",

		snap = {
			enabled = true,
			window_gap = 8,
			monitor_gap = 8,
			respect_gaps = true,
		},
	},

	-- i3-style tabbed container: grouped windows share one tile and a tab bar.
	group = {
		auto_group = true,
		col = {
			border_active = tn.blue,
			border_inactive = tn.inactive,
		},
		groupbar = {
			enabled = true,
			font_family = "JetBrainsMono Nerd Font",
			font_size = 11,
			height = 24,
			gaps_in = 3,
			gaps_out = 4,
			text_color = tn.fg,
			text_color_inactive = tn.comment,
			col = {
				active = tn.blue,
				inactive = tn.bg_high,
			},
		},
	},

	decoration = {
		rounding = 14,
		rounding_power = 2.5,

		-- Slight transparency so blurred wallpapers show through terminal/windows.
		active_opacity = 0.98,
		inactive_opacity = 0.90,

		dim_inactive = true,
		dim_strength = 0.05,

		shadow = {
			enabled = true,
			range = 22,
			render_power = 3,
			color = tn.shadow,
			offset = { 0, 6 },
		},

		blur = {
			enabled = true,
			size = 8,
			passes = 3,
			new_optimizations = true,
			xray = true,
			noise = 0.04,
			contrast = 0.90,
			brightness = 0.85,
			vibrancy = 0.12,
			vibrancy_darkness = 0.20,
			popups = true,
			popups_ignorealpha = 0.2,
		},
	},

	animations = {
		enabled = true,
	},
})

-- Curves -------------------------------------------------------------------
hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })
hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })
hl.curve("easy", { type = "spring", mass = 1, stiffness = 238.1191, dampening = 24.21279333 })

-- Animations ---------------------------------------------------------------
hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "border", enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 8, bezier = "linear", style = "loop" })
hl.animation({ leaf = "windows", enabled = true, speed = 4.79, spring = "easy" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.1, spring = "easy", style = "popin 87%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.49, bezier = "linear", style = "popin 87%" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 4.79, spring = "easy" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade", enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers", enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "linear", style = "fade" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn", enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "zoomFactor", enabled = true, speed = 7, bezier = "quick" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 3, bezier = "easeOutQuint", style = "slidevert" })

-- Layouts ------------------------------------------------------------------
hl.config({
	dwindle = {
		preserve_split = true,
	},
})

hl.config({
	master = {
		new_status = "master",
	},
})

hl.config({
	scrolling = {
		fullscreen_on_one_column = true,
	},
})

----------------
----  MISC  ----
----------------

hl.config({
	misc = {
		force_default_wallpaper = 0,
		disable_hyprland_logo = true,
		disable_splash_rendering = true,
		background_color = "0xff1a1b26",
		col = { splash = "0xff7aa2f7" },
		font_family = "JetBrainsMono Nerd Font",
		splash_font_family = "JetBrainsMono Nerd Font",
		session_lock_blur = true,
		key_press_enables_dpms = true,
		mouse_move_enables_dpms = true,
		focus_on_activate = true,
		enable_swallow = true,
		middle_click_paste = true,
	},
})

---------------
---- INPUT ----
---------------

hl.config({
	input = {
		kb_layout = "us",
		kb_variant = "",
		kb_model = "",
		kb_options = "",
		kb_rules = "",

		follow_mouse = 1,
		sensitivity = 0,

		touchpad = {
			natural_scroll = false,
			tap_to_click = true,
			disable_while_typing = true,
			drag_lock = true,
		},
	},

	gestures = {
		workspace_swipe_distance = 300,
		workspace_swipe_cancel_ratio = 0.2,
		workspace_swipe_invert = false,
	},
})

hl.gesture({
	fingers = 3,
	direction = "horizontal",
	action = "workspace",
})

---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER"

hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(
	mainMod .. " + M",
	hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'")
)
-- Layout modes (i3-style):
--   SUPER+W        stack  -> master layout (main window + stacked column), no tabs
--   SUPER+E        tabbed -> every tiled window on the workspace becomes one tab group
--   SUPER+SHIFT+W  split  -> normal dwindle tiling, no tabs
local function notify(text)
	hl.notification.create({ text = text, timeout = 1500 })
end

-- Tiled windows on the active workspace (floating/fullscreen ones are ignored).
local function tiled_windows()
	local ws = hl.get_active_workspace()
	if not ws then
		return {}
	end
	local out = {}
	for _, w in ipairs(hl.get_workspace_windows(ws)) do
		if w.mapped and not w.floating and (w.fullscreen or 0) == 0 then
			out[#out + 1] = w
		end
	end
	return out
end

-- Dissolve every tab group on the active workspace (stack/split modes).
local function ungroup_all()
	local ws = hl.get_active_workspace()
	if not ws then
		return
	end
	for _, w in ipairs(hl.get_workspace_windows(ws)) do
		local g = w.group
		if g then
			local members = {}
			for _, m in ipairs(g.members or {}) do
				members[#members + 1] = m
			end
			for _, m in ipairs(members) do
				pcall(function()
					g:remove(m)
				end)
			end
		end
	end
end

-- Re-focus a window after a mode switch. Without this, the pointer can end up
-- over a gap after re-tiling and (with follow_mouse = 1) no window has keyboard
-- focus until the mouse is moved onto one.
local function focus_tiled(preferred)
	local target = preferred
	if not (target and target.mapped) then
		target = tiled_windows()[1]
	end
	if target then
		hl.dispatch(hl.dsp.focus({ window = target }))
	end
end

local function set_layout(name, label, preferred)
	hl.config({ general = { layout = name } })
	focus_tiled(preferred)
	notify("Layout: " .. label)
end

-- STACK: master layout (one main tile + a stacked column of the rest), tabs dissolved.
hl.bind(mainMod .. " + W", function()
	local prev = hl.get_active_window()
	ungroup_all()
	set_layout("master", "stack", prev)
end)

-- SPLIT: the normal dwindle tiling, tabs dissolved.
hl.bind(mainMod .. " + SHIFT + W", function()
	local prev = hl.get_active_window()
	ungroup_all()
	set_layout("dwindle", "split", prev)
end)

-- TABBED: collect all tiled windows on the workspace into a single tab group.
hl.bind(mainMod .. " + E", function()
	local active = hl.get_active_window()
	if not active then
		notify("Tabbed: no active window")
		return
	end
	if active.floating then
		notify("Tabbed: focus a tiled window first")
		return
	end
	if not active.group then
		hl.dispatch(hl.dsp.group.toggle())
	end
	local g = active.group
	if not g then
		notify("Tabbed: could not create group")
		return
	end
	local in_group = {}
	for _, m in ipairs(g.members or {}) do
		in_group[m.address] = true
	end
	for _, w in ipairs(tiled_windows()) do
		if w.address ~= active.address and not in_group[w.address] then
			pcall(function()
				g:add(w)
			end)
		end
	end
	hl.config({ general = { layout = "dwindle" } })
	focus_tiled(active)
	notify("Layout: tabbed (" .. tostring(g.size) .. " tabs)")
end)

hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + R", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.layout("togglesplit"))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())
-- Per-window group toggle + tab cycling (also handy outside tabbed mode).
hl.bind(mainMod .. " + G", hl.dsp.group.toggle())
hl.bind(mainMod .. " + TAB", hl.dsp.group.next())
hl.bind(mainMod .. " + SHIFT + TAB", hl.dsp.group.prev())

-- Focus (vim-style: h left, l right).
-- Inside a tab group, h/l cycles tabs like i3's tabbed container; otherwise it
-- moves focus between tiled windows.
local function focus_horizontal(direction)
	local w = hl.get_active_window()
	if w and w.group and w.group.size > 1 then
		if direction == "left" then
			hl.dispatch(hl.dsp.group.prev())
		else
			hl.dispatch(hl.dsp.group.next())
		end
	else
		hl.dispatch(hl.dsp.focus({ direction = direction }))
	end
end

hl.bind(mainMod .. " + H", function()
	focus_horizontal("left")
end)
hl.bind(mainMod .. " + L", function()
	focus_horizontal("right")
end)
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))

-- Workspaces
for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Previous / next workspace (i3-style vim keys).
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.focus({ workspace = "e+1" }))

-- Scratchpad
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through workspaces
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move / resize with the mouse
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Session & utilities
hl.bind(mainMod .. " + ALT + L", hl.dsp.exec_cmd("hyprlock"))
hl.bind(mainMod .. " + ALT + R", hl.dsp.exec_cmd("hyprctl reload"))
hl.bind("PRINT", hl.dsp.exec_cmd([[mkdir -p "$HOME/Pictures/Screenshots" && grim -g "$(slurp)" - | wl-copy]]))
hl.bind(
	mainMod .. " + PRINT",
	hl.dsp.exec_cmd(
		[[mkdir -p "$HOME/Pictures/Screenshots" && grim "$HOME/Pictures/Screenshots/$(date +%F-%H%M%S).png"]]
	)
)

-- Audio
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind(
	mainMod .. " + SHIFT + A",
	hl.dsp.exec_cmd(
		'pkill -x audio.sh; pkill -x pipewire-pulse; pkill -x wireplumber; pkill -x pipewire; sleep 1; setsid -f "$HOME/.config/hypr/scripts/audio.sh"'
	)
)

-- Media keys
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

-- Brightness (guarded: only works when brightnessctl is installed)
hl.bind(
	"XF86MonBrightnessUp",
	hl.dsp.exec_cmd("command -v brightnessctl >/dev/null && brightnessctl -e4 -n2 set 5%+"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86MonBrightnessDown",
	hl.dsp.exec_cmd("command -v brightnessctl >/dev/null && brightnessctl -e4 -n2 set 5%-"),
	{ locked = true, repeating = true }
)

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- Ignore maximize requests from all apps.
hl.window_rule({
	name = "suppress-maximize-events",
	match = { class = ".*" },
	suppress_event = "maximize",
})

-- Fix dragging issues with XWayland.
hl.window_rule({
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},
	no_focus = true,
})

-- Floating utility windows.
hl.window_rule({
	name = "pavucontrol",
	match = { class = "^(org.pulseaudio.pavucontrol|pavucontrol)$" },
	float = true,
	size = "900 600",
})

hl.window_rule({
	name = "blueman",
	match = { class = "^(blueman-manager)$" },
	float = true,
	size = "900 600",
})

hl.window_rule({
	name = "nm-connection-editor",
	match = { class = "^(nm-connection-editor)$" },
	float = true,
	size = "900 600",
})

hl.window_rule({
	name = "picture-in-picture",
	match = { title = "^(Picture-in-Picture)$" },
	float = true,
	pin = true,
	size = "480 270",
})

-- Hyprland-run popup.
hl.window_rule({
	name = "move-hyprland-run",
	match = { class = "hyprland-run" },
	move = "20 monitor_h-120",
	float = true,
})

-- Blur the bar and menus so they sit naturally over the wallpaper.
hl.layer_rule({
	name = "blur-shell-layers",
	match = { namespace = "^(waybar|wofi|mako|notifications)$" },
	blur = true,
	ignore_alpha = 0.1,
})
