-- See https://wiki.hypr.land/Configuring/Basics/Binds/
-- See https://wiki.hypr.land/Configuring/Basics/Dispatchers/

local mainMod = "SUPER"
local ipc = "noctalia msg "
local terminal = "kitty"
local fileManager = "dolphin"
local browser = "zen-browser"
local taskmanager = "kitty -e btop"
-- local menu = "rofi -show drun"
local menu = ipc .. "panel-toggle launcher"

----------------------------------------------------------------------------------
-- ##! Actions

local function toggle_monitor(name)
  return function()
    if hl.get_monitor(name) ~= nil then
      hl.monitor({ output = name, disabled = true })
    else
      hl.monitor({ output = name, disabled = false })
    end
  end
end

hl.bind(mainMod .. " + ALT + M", toggle_monitor("eDP-1"), {locked = true, desc = "toggle internal monitor on/off"})

hl.bind(mainMod .. " + escape", hl.dsp.exec_cmd("loginctl lock-session"), { desc = "lock screen" })
hl.bind(mainMod .. " + SHIFT + escape", hl.dsp.exec_cmd("systemctl suspend"), { locked = true, desc = "suspend" })
hl.bind(mainMod .. " + ALT + delete", hl.dsp.exec_cmd("poweroff"), { desc = "poweroff" })
hl.bind(mainMod .. " + ALT + escape", hl.dsp.exit(), { desc = "exit hyprland" })
hl.bind(mainMod .. " + CTRL + SHIFT + escape", hl.dsp.exec_cmd("hyprctl reload"), { locked = true })

hl.bind(mainMod .. " + ALT + insert", hl.dsp.exec_cmd(ipc .. "panel-open session"))
hl.bind("ALT + Tab", hl.dsp.exec_cmd(ipc .. "window-switcher"))
hl.bind(mainMod .. " + slash", hl.dsp.exec_cmd(ipc .. "bar-toggle"))

hl.bind(mainMod .. " + X", hl.dsp.window.close(), { desc = "close active window" })
hl.bind(mainMod .. " + ALT + X", hl.dsp.window.kill(), { desc = "kill active window" })

hl.bind("SUPER + SHIFT + code:201", hl.dsp.exec_cmd("dbus-send --session --type=method_call --dest=com.openwhispr.App /com/openwhispr/App com.openwhispr.App.Toggle"))                    -- copilot key
-- hl.bind("SUPER + SHIFT + code:201", hl.dsp.exec_cmd("voxtype record start"))                    -- copilot key
-- hl.bind("SUPER + SHIFT + code:201", hl.dsp.exec_cmd("voxtype record stop"), { release = true }) -- copilot key
-- Color picker
hl.bind("SUPER + SHIFT + C", hl.dsp.exec_cmd("hyprpicker -a")) -- Pick color (Hex) >> clipboard

-- OCR
hl.bind(
	"CTRL + SHIFT + Print",
	hl.dsp.exec_cmd(
		[[grim -g "$(slurp $SLURP_ARGS)" "tmp.png" && tesseract -l eng "tmp.png" - | wl-copy && rm "tmp.png"]]
	)
) -- Screen snip to text >> clipboard

-- Recording stuff
hl.bind(
	mainMod .. " + ALT + R",
	hl.dsp.exec_cmd("~/.config/hypr/scripts/record.sh --fullscreen-sound"),
	{ desc = "Record screen (with sound)" }
)
hl.bind(
	mainMod .. " + CTRL + R",
	hl.dsp.exec_cmd("~/.config/hypr/scripts/record.sh --fullscreen"),
	{ desc = "Record screen (no sound)" }
)
hl.bind(
	mainMod .. " + SHIFT + CTRL + R",
	hl.dsp.exec_cmd("~/.config/hypr/scripts/record.sh"),
	{ desc = "Record region (no sound)" }
)
-- Screenshots
hl.bind("Print", hl.dsp.exec_cmd(ipc .. "screenshot-region"), { desc = "screenshot a region" })
hl.bind("SUPER + Print", hl.dsp.exec_cmd(ipc .. "screenshot-window"), { desc = "screenshot a window" })
hl.bind("ALT + Print", hl.dsp.exec_cmd(ipc .. "screenshot-fullscreen"), { desc = "screenshot entire screen" })

hl.bind(
	mainMod .. " + F10",
	hl.dsp.pass({ window = "class:^(com\\.obsproject\\.Studio)$" }),
	{ desc = "OBS Studio: start/stop Recording" }
)

----------------------------------------------------------------------
-- ##! Apps
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu)) -- Launch App Menu

hl.bind(mainMod .. " + I", hl.dsp.exec_cmd("systemsettings"), { desc = "open KDE settings" })
hl.bind("CTRL + SHIFT + Escape", hl.dsp.exec_cmd(taskmanager), { desc = "open task manager" })
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager), { desc = "open file manager" })
hl.bind(mainMod .. " + Z", hl.dsp.exec_cmd(browser), { desc = "launch web browser" })
hl.bind(mainMod .. " + ALT + Z", hl.dsp.exec_cmd("zotero"), { desc = "launch zotero" })
hl.bind(mainMod .. " + O", hl.dsp.exec_cmd("xdg-open 'obsidian://open?vault=mycelium'"), { desc = "launch obsidian" })
hl.bind(
	mainMod .. " + ALT + O",
	hl.dsp.exec_cmd("xdg-open 'obsidian://open?vault=thesis-md'"),
	{ desc = "launch obsidian" }
)
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal), { desc = "launch terminal: kitty" })
hl.bind(mainMod .. " + Equal", hl.dsp.exec_cmd("speedcrunch"), { desc = "launch calculator: speedcrunch" })
hl.bind(mainMod .. " + backslash", hl.dsp.exec_cmd("zeditor"), { desc = "launch zed editor" })

hl.bind(mainMod .. " + N", hl.dsp.exec_cmd(ipc .. " panel-toggle control-center notifications")) -- Notification panel

-- Clipboard manager - clipse / noctalia
--hl.bind(mainMod .. " + V", hl.dsp.exec_cmd([[kitty --class clipse -e 'clipse']]))
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd(ipc .. "panel-toggle clipboard"))

-- character selector
-- hl.bind("SUPER + Period", hl.dsp.exec_cmd("rofimoji"))
hl.bind(mainMod .. " + Period", hl.dsp.exec_cmd("plasma-emojier"))
-- hl.bind(mainMod .. " + Period", hl.dsp.exec_cmd(ipc .. " panel-toggle liamwh/emoji-picker:desktop"))

--------------------------------------------------------------------------------
-- Window management

-- Positioning mode
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
hl.bind(mainMod .. " + D", hl.dsp.window.fullscreen({ mode = "maximized" }))
hl.bind(mainMod .. " + ALT + Space", hl.dsp.window.float())
hl.bind(mainMod .. " + ALT+ P", hl.dsp.window.pin())
-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + ALT + mouse:272", hl.dsp.window.resize(), { mouse = true })
hl.bind(mainMod .. " + ALT + Backslash", hl.dsp.window.resize({ x = 960, y = 720, "exact" })) --make window not amogus large

-- Window groups
hl.bind(mainMod .. " + T", hl.dsp.group.toggle())
hl.bind(mainMod .. " + G", hl.dsp.group.next())
hl.bind(mainMod .. " + ALT + G", hl.dsp.group.prev())

--#/# bind = SUPER + ←/↑/→/↓,, -- Focus in direction
for i = 1, 4 do
	local arrowkey = { "Left", "Right", "Up", "Down" }
	local vimkey = { "h", "l", "k", "j" }
	local focusdir = { "l", "r", "u", "d" }
	hl.bind(mainMod .. " + " .. arrowkey[i], hl.dsp.focus({ direction = focusdir[i] }))
	hl.bind(mainMod .. " + " .. vimkey[i], hl.dsp.focus({ direction = focusdir[i] }))
	hl.bind(mainMod .. " + SHIFT + " .. arrowkey[i], hl.dsp.window.move({ direction = focusdir[i] }))
	hl.bind(mainMod .. " + SHIFT + " .. vimkey[i], hl.dsp.window.move({ direction = focusdir[i] }))
	hl.bind(mainMod .. " + ALT + " .. arrowkey[i], hl.dsp.window.swap({ direction = focusdir[i] }))
	hl.bind(mainMod .. " + ALT + " .. vimkey[i], hl.dsp.window.swap({ direction = focusdir[i] }))
end

-- Layout-safe split resize
local function resize_split(delta)
	local win = hl.get_active_window()
	if not win then
		return
	end
	local layout = win.workspace.tiled_layout

	if layout == "master" then
		hl.dispatch(hl.dsp.layout("mfact " .. delta))
	elseif layout == "dwindle" then
		hl.dispatch(hl.dsp.layout("splitratio " .. delta))
	elseif layout == "scrolling" then
		hl.dispatch(hl.dsp.layout("colresize " .. delta))
	end
end
hl.bind(mainMod .. " + Semicolon", function()
	resize_split("-0.1")
end, { repeating = true })
hl.bind(mainMod .. " + Apostrophe", function()
	resize_split("+0.1")
end, { repeating = true })

---@param bind_table table<HL.LayoutNamespace, HL.Dispatcher>
---@return fun()
local function layout_bind(bind_table)
    return function ()
        local workspace = hl.get_active_special_workspace() or hl.get_active_workspace()
        if not workspace then return end
        local layout = workspace.tiled_layout

        if bind_table[layout] then
            hl.dispatch(bind_table[layout])
        end
    end
end

hl.bind(mainMod .. " + B", layout_bind({
    scrolling = hl.dsp.layout("consume_or_expel prev"),
    dwindle   = hl.dsp.layout("togglesplit"),
    master    = hl.dsp.layout("swapwithmaster"),
}))

---------------------------------------------------------------------------------
-- Workspace management

-- special workspace
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic", follow = true }))
hl.bind(mainMod .. " + CTRL + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic", follow = false }))

hl.bind(mainMod .. " + W", hl.dsp.workspace.toggle_special("work"))
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.window.move({ workspace = "special:work", follow = true }))
hl.bind(mainMod .. " + CTRL + SHIFT + W", hl.dsp.window.move({ workspace = "special:work", follow = false }))

-- Switch workspaces, move windows
-- mainMod + ` toggles the keybinds to control 1-10 or 11-20 workspaces
local offset = 0
hl.bind(mainMod .. " + grave", function()
	offset = (offset == 0) and 10 or 0
end, { description = "Toggle workspace set (1-10 / 11-20)" })

for i = 1, 10 do
	local key = i % 10
	hl.bind(mainMod .. " + " .. key, function()
		hl.dispatch(hl.dsp.focus({ workspace = i + offset }))
	end, { description = "Workspace: Focus " .. i })
	hl.bind(mainMod .. " + SHIFT + " .. key, function()
		hl.dispatch(hl.dsp.window.move({ workspace = i + offset, follow = true }))
	end)
	hl.bind(mainMod .. " + CTRL + " .. key, function()
		hl.dispatch(hl.dsp.window.move({ workspace = i + offset, follow = false }))
	end)
end

--/# bind = Super, Page_↑/↓,, # Workspace: focus left/right
hl.bind(mainMod .. " + Page_Down", hl.dsp.focus({ workspace = "r+1" }))
hl.bind(mainMod .. " + Page_Up", hl.dsp.focus({ workspace = "r-1" }))

--/# bind = Super+Shift, Page_↑/↓,, # Window: move to workspace left/right
hl.bind(mainMod .. " + SHIFT + Page_Down", hl.dsp.window.move({ workspace = "r+1", follow = true }))
hl.bind(mainMod .. " + SHIFT + Page_Up", hl.dsp.window.move({ workspace = "r-1", follow = true }))
hl.bind(mainMod .. " + CTRL + Page_Down", hl.dsp.window.move({ workspace = "r+1", follow = false }))
hl.bind(mainMod .. " + CTRL + Page_Up", hl.dsp.window.move({ workspace = "r-1", follow = false }))

-- #### MISC ########################################################

-- Media keys
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(ipc .. "volume-up"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(ipc .. "volume-down"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd(ipc .. "volume-mute"), { locked = true })
hl.bind(mainMod .. "+ XF86AudioMute", hl.dsp.exec_cmd(ipc .. "mic-mute"), { locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd(ipc .. "mic-mute"), { locked = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd(ipc .. "brightness-up"), { locked = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(ipc .. "brightness-down"), { locked = true })

hl.bind("XF86AudioPlay", hl.dsp.exec_cmd(ipc .. "media toggle"), { locked = true })
-- hl.bind("XF86AudioPause", hl.dsp.exec_cmd(ipc .. "media toggle"), { locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd(ipc .. "media next"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd(ipc .. "media previous"), { locked = true })

-- NUPHY keyboard specific
hl.bind("XF86LaunchA", hl.dsp.exec_cmd(ipc .. "panel-toggle control-center")) -- F3
-- F4 hardcoded to run super + space. reconfig in nuphy.io?
hl.bind("SUPER + space", hl.dsp.exec_cmd(ipc .. "panel-toggle launcher"))
hl.bind("XF86VoiceCommand", hl.dsp.exec_cmd("dbus-send --session --type=method_call --dest=com.openwhispr.App /com/openwhispr/App com.openwhispr.App.Toggle"))  -- F5
hl.bind("XF86DoNotDisturb", hl.dsp.exec_cmd(ipc .. "notification-dnd-toggle"), { locked = true })


--- PLUGINS ---
-- hl.plugin.load("/usr/lib/gloview.so")

-- function is_plugin_loaded(name)
--     for _,v in pairs(hl.get_loaded_plugins()) do
--         if v.name == name then return true end
--     end
--     return false
-- end
-- if is_plugin_loaded("GloView") then
--     hl.bind("SUPER + TAB", hl.plugin.gloview.toggle)
--     hl.bind("SUPER + SHIFT + TAB", hl.plugin.gloview.desktop)
--     hl.bind("SUPER + CTRL + TAB", hl.plugin.gloview.allworkspaces)
--
--     hl.bind("SUPER + bracketright", hl.plugin.gloview.next)
--     hl.bind("SUPER + bracketleft", hl.plugin.gloview.prev)
--
--     hl.config({
--         plugin = {
--             gloview = {
--                 layout         = "natural",
--                 gap            = 34,
--                 padding        = 80,
--                 padding_top    = 40,
--                 padding_bottom = 70,
--                 max_scale      = 1.0,
--                 preview_filter = "box4",
--                 duration       = 200,
--                 preview_round  = 12,
--                 blur           = 1,
--
--                 switch_animation = 1,
--                 switch_duration  = 260,
--                 move_animation   = 1,
--                 move_duration    = 240,
--
--                 anchor           = "top",
--                 strip_offset     = 0,
--                 strip_height     = 150,
--                 strip_margin     = 22,
--                 strip_gap        = 18,
--                 strip_card_round = 10,
--
--                 focus_follows_mouse       = 1,
--                 scroll_switches_workspace = 1,
--                 passthrough_keys          = 1,
--                 exit_on_click             = 1,
--                 exit_on_switch            = 0,
--
--                 key_close     = "capslock",
--                 key_next_workspace = "tab",
--                 key_prev_workspace = "shift+tab",
--                 key_activate  = "enter",
--                 key_close_window = "d",
--                 key_left      = "left",
--                 key_right     = "right",
--                 key_up        = "up",
--                 key_down      = "down",
--                 key_desktop   = "shift",
--                 key_all_workspaces = "a",
--                 key_workspace = "1,2,3,4,5,6,7,8,9,0",
--
--                 show_all_workspaces     = 0,
--                 show_empty              = 1,
--                 dynamic_workspaces      = 1,
--                 autodelete_empty        = 1,
--                 show_workspace_labels   = 1,
--                 show_window_labels      = 1,
--                 show_special            = 1,
--                 strip_all_card          = 1,
--                 drag_to_swap            = 1,
--                 switch_on_drop          = 0,
--                 switch_on_new_workspace = 1,
--
--                 hide_top_layers     = 0,
--                 hide_overlay_layers = 0,
--                 above_namespaces    = "",
--                 debug_logs = 0,
--
--                 select_border_size  = 3,
--                 select_border       = 0xf066ccff,
--                 close_button_color  = 0xe6e23b3b,
--                 backdrop_color      = 0x73070a10,
--                 strip_band_color    = 0x24ffffff,
--                 strip_card_color    = 0x3a0e131c,
--                 strip_active_color  = 0x4d1c2c44,
--                 strip_active_border = 0xf0ffffff,
--                 strip_hover_border  = 0x80ffffff,
--                 strip_active_border_size = 2,
--                 strip_hover_border_size  = 2,
--                 strip_plus_color    = 0xd0eef4ff,
--                 preview_bg          = 0xff14181f,
--                 shadow_color        = 0x70000000,
--                 hover_border        = 0xf0ffffff,
--                 hover_border_size   = 3,
--             },
--         },
--     })
-- end
