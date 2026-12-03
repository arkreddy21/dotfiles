-- Switch workspaces, move windows
-- for i = 1, 10 do
--     hl.bind(mainMod .. "+" .. (i % 10), hl.dsp.focus({ workspace = i }), { description = "Workspace: Focus " .. i })
--     hl.bind(mainMod .. " + ALT + " .. (i % 10), hl.dsp.focus({ workspace = i + 10 }))
--     hl.bind(mainMod .. " + SHIFT + " .. (i % 10), hl.dsp.window.move({ workspace = i, follow = true }))
--     hl.bind(mainMod .. " + SHIFT + ALT + " .. (i % 10), hl.dsp.window.move({ workspace = i + 10, follow = true }))
--     hl.bind(mainMod .. " + CTRL + " .. (i % 10), hl.dsp.window.move({ workspace = i, follow = false }))
--     hl.bind(mainMod .. " + CTRL + ALT + " .. (i % 10), hl.dsp.window.move({ workspace = i + 10, follow = false }))
-- end


--- Switch to workspace 1 - 99---
--- super+p, 1, 2 switches to workspace 12
-- hl.bind("SUPER+P", hl.dsp.submap("ws_tens"), { description = "Workspace picker (01-99)" })
-- 
-- hl.define_submap("ws_tens", function()
--     for tens = 0, 9 do
--         hl.bind(tostring(tens), hl.dsp.submap("ws_units_" .. tens))
--     end
-- 
--     local letters = "abcdefghijklmnopqrstuvwxyz"
--     for i = 1, #letters do
--         hl.bind(letters:sub(i, i), hl.dsp.submap("reset"))
--     end
--     hl.bind("escape", hl.dsp.submap("reset"))
-- end)
-- 
-- for tens = 0, 9 do
--     hl.define_submap("ws_units_" .. tens, "reset", function()
--         for units = 0, 9 do
--             local target = tens * 10 + units
--             if target > 0 then
--                 hl.bind(tostring(units), hl.dsp.focus({ workspace = target }))
--             end
--         end
--         hl.bind("escape", hl.dsp.submap("reset"))
--         hl.bind("catchall", hl.dsp.submap("reset"))
--     end)
-- end
-- 
-- hl.bind("SUPER+ALT+P", hl.dsp.submap("mv_tens"), { description = "Move all windows to workspace (01-99) and follow" })
-- 
-- hl.define_submap("mv_tens", function()
--     for tens = 0, 9 do
--         hl.bind(tostring(tens), hl.dsp.submap("mv_units_" .. tens))
--     end
-- 
--     local letters = "abcdefghijklmnopqrstuvwxyz"
--     for i = 1, #letters do
--         hl.bind(letters:sub(i, i), hl.dsp.submap("reset"))
--     end
--     hl.bind("escape", hl.dsp.submap("reset"))
--     hl.bind("catchall", hl.dsp.submap("reset"))
-- end)
-- 
-- local function moveWindowsCurrentWorkspace(ws, f)
--     local cws = hl.get_active_workspace()
--     local windows = hl.get_windows({ workspace = cws })
-- 
--     for _, w in pairs(windows) do
--         hl.dispatch(
--             hl.dsp.window.move({
--                 window = w,
--                 workspace = ws,
--                 follow = f
--             })
--         )
--     end
-- end
-- 
-- for tens = 0, 9 do
--     hl.define_submap("mv_units_" .. tens, "reset", function()
--         for units = 0, 9 do
--             local target = tens * 10 + units
--             if target > 0 then
--                 hl.bind(tostring(units), function()
--                     moveWindowsCurrentWorkspace(target, true)
--                 end)
--             end
--         end
--         hl.bind("escape", hl.dsp.submap("reset"))
--         hl.bind("catchall", hl.dsp.submap("reset"))
--     end)
-- end


---------------------------------------------
--- Old and unnecessary

-- --- auto open apps on a single bind
-- hl.bind("SUPER + w", hl.dsp.exec_cmd(browser, { workspace = "1 silent" }))
-- hl.bind("SUPER + w", hl.dsp.exec_cmd(fileManager, { workspace = "2 silent" }))
-- hl.bind("SUPER + w", hl.dsp.exec_cmd("zeditor", { workspace = "3 silent" }))
-- hl.bind("SUPER + w", hl.dsp.exec_cmd(terminal, { workspace = "9 silent" }))
-- hl.bind("SUPER + w", hl.dsp.exec_cmd("obsidian", { workspace = "10 silent" }))
-- hl.bind("SUPER + c", hl.dsp.dpms({ action = "toggle", monitor = "eDP-1" }), { locked = true })

-- ############ SUBMAP - App Launcher ##############
-- hl.bind(mainMod .. " + O", hl.dsp.submap("apps"))
-- hl.define_submap("apps", "reset", function()
--   hl.bind("O", hl.dsp.exec_cmd("obsidian"))
--   hl.bind("K", hl.dsp.exec_cmd("kitty"))
--   hl.bind("escape", hl.dsp.submap("reset"))
-- end)

-- Brightness (600 = 5% in hp laptop).
-- hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("swayosd-client --brightness -2")) -- brightnessctl set 600-
-- hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("swayosd-client --brightness +2")) -- brightnessctl set +600
-- hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("$ipc brightness increase"), { repeating = true, locked = true })
-- hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("$ipc brightness decrease"), { repeating = true, locked = true })

-- ## Fixes brightness keypresses firing twice
-- Brightness Up
-- hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd([[flock -n /tmp/swayosd_brightness.lock -c 'swayosd-client --brightness +5 && sleep 0.1']]))
-- Brightness Down
-- hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd([[flock -n /tmp/swayosd_brightness.lock -c 'swayosd-client --brightness -5 && sleep 0.1']]))

-- Audio stuff
-- hl.bind(mainMod .. " + XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_SOURCE@ toggle"), { locked = true })
-- hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("swayosd-client --output-volume 5"), { repeating = true, locked = true }) -- wpctl set-volume -l 1.4 @DEFAULT_AUDIO_SINK@ 5%+
-- hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("swayosd-client --output-volume -5"), { repeating = true, locked = true }) -- wpctl set-volume -l 1.4 @DEFAULT_AUDIO_SINK@ 5%-
-- hl.bind("XF86AudioMute", hl.dsp.exec_cmd("swayosd-client --output-volume mute-toggle"), { locked = true }) -- wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle


-- ###### Extra binds ############################################
-- hl.bind("CTRL + SUPER + SHIFT + Right", hl.dsp.window.move({ workspace = "r+1", follow = true }))
-- hl.bind("CTRL + SUPER + SHIFT + Left", hl.dsp.window.move({ workspace = "r-1", follow = true }))
-- hl.bind("CTRL + SUPER + BracketLeft", hl.dsp.focus({ workspace = "r-1" }))
-- hl.bind("CTRL + SUPER + BracketRight", hl.dsp.focus({ workspace = "r+1" }))

--/# bind = Super+Shift, Scroll ↑/↓,, # Window: move to workspace left/right
-- hl.bind("SUPER + SHIFT + mouse_down", hl.dsp.window.move({ workspace = "r-1", follow = true }))
-- hl.bind("SUPER + SHIFT + mouse_up", hl.dsp.window.move({ workspace = "r+1", follow = true }))
-- hl.bind("SUPER + ALT + mouse_down", hl.dsp.window.move({ workspace = "r-1", follow = true }))
-- hl.bind("SUPER + ALT + mouse_up", hl.dsp.window.move({ workspace = "r+1", follow = true }))

-- Scroll through existing workspaces with mainMod + scroll
-- hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
-- hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- hl.bind(mainMod .. " + Z", hl.dsp.workspace.toggle_special("z"))
-- hl.bind(mainMod .. " + SHIFT + Z", hl.dsp.window.move({ workspace = "special:z", follow = true }))


--------------------------
--- MONITORS.LUA

-- Helper function to check if eDP-1 is currently active/enabled
-- local function isInternalMonitorActive()
--     local monitors = hl.get_monitors()
--     for _, mon in ipairs(monitors) do
--         if mon.name == "eDP-1" then
--             return true
--         end
--     end
--     return false
-- end
-- 
-- function DisableLaptopMonitor()
--     if #hl.get_monitors() > 1 then
--         hl.monitor({ output = laptopMonitor.output, disabled = true })
--     end
-- end
-- 
-- function EnableLaptopMonitor()
--     if not isInternalMonitorActive() then
--         hl.monitor(laptopMonitor)
--         os.execute("hyprctl reload")
--     end
-- end
-- 
-- hl.bind("switch:on:Lid Switch", DisableLaptopMonitor, { locked = true })
-- hl.bind("switch:off:Lid Switch", EnableLaptopMonitor, { locked = true })


-- hl.bind("SUPER + P", function()
--     local monitors = hl.get_monitors()
--     local msg = "Active Monitors (" .. #monitors .. "):\n"
-- 
--     for i, m in ipairs(monitors) do
--         msg = msg .. string.format("[%d] %s, %s\n", i, m.name, m.description)
--     end
-- 
--     hl.notification.create({ text = msg, timeout = 5000 })
-- end)
