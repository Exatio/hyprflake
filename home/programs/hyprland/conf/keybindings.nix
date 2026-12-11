# -----------------------------------------------------
# Key bindings
# -----------------------------------------------------
{ config, ... }:
let
  scripts = "${config.home.homeDirectory}/hyprflake/scripts";
in
{

  wayland.windowManager.hyprland.extraConfig = ''
    -- Variables
    local mainMod     = "SUPER"
    local terminal    = "kitty"
    local fileManager = "thunar"
    local browser     = "firefox"

    -- Scripts / commands
    local lock        = "swaylock -fF"
    local media       = "${scripts}/media.sh"
    local volume      = "${scripts}/volume.sh"
    local touchpad    = "${scripts}/touchpad.sh"
    local lidSwitch   = "${scripts}/lid_switch.sh"
    local clipboard   = "${scripts}/clipboard.sh"
    local brightness  = "${scripts}/screen_brightness.sh"
    local emptyWs     = "${scripts}/switch_monitors_to_empty.sh"
    local appLauncher = "rofi -show drun -theme ~/.config/rofi/launcher.rasi"
    local emojis      = [[rofi -modi emoji -show emoji -p "😸" -theme ~/.config/rofi/choose.rasi]]
    local rWallpaper  = "${scripts}/random_wallpaper.sh"
    local wallpaper   = "${scripts}/wallpaper.sh"
    local screenshot  = "${scripts}/screenshot.sh"
    local powerMenu   = "${scripts}/power_menu.sh"
    local bar         = "${scripts}/choose_bar.sh"

    -- Main
    hl.bind(mainMod .. " + Q", hl.dsp.window.close())
    hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())
    hl.bind(mainMod .. " + W", hl.dsp.window.float({ action = "toggle" }))
    -- NOTE: SUPER+J is bound twice (pre-existing in the old config): togglesplit
    -- here and cyclenext below. Both are kept; the last one registered wins.
    hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))

    -- Apps
    hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
    hl.bind(mainMod .. " + T",      hl.dsp.exec_cmd(fileManager))
    hl.bind(mainMod .. " + P",      hl.dsp.exec_cmd(browser))

    -- Window / layout management
    hl.bind(mainMod .. " + CTRL + D",      hl.dsp.layout("removemaster"))
    hl.bind(mainMod .. " + Escape",        hl.dsp.exec_cmd("hyprctl kill"))
    hl.bind(mainMod .. " + I",             hl.dsp.layout("addmaster"))
    hl.bind(mainMod .. " + J",             hl.dsp.layout("cyclenext"))
    hl.bind(mainMod .. " + K",             hl.dsp.layout("cycleprev"))
    hl.bind(mainMod .. " + M",             hl.dsp.exec_cmd("hyprctl dispatch splitratio 0.3"))
    hl.bind(mainMod .. " + SHIFT + P",     hl.dsp.window.pseudo())
    hl.bind(mainMod .. " + CTRL + Return", hl.dsp.layout("swapwithmaster"))
    hl.bind(mainMod .. " + Space",         hl.dsp.exec_cmd("${scripts}/DELETE_ME_layout.sh"))
    hl.bind(mainMod .. " + G",             hl.dsp.group.toggle())
    hl.bind(mainMod .. " + tab",           hl.dsp.focus({ workspace = "m+1" }))
    hl.bind(mainMod .. " + SHIFT + tab",   hl.dsp.focus({ workspace = "m-1" }))
    hl.bind("ALT + tab",                   hl.dsp.window.cycle_next())
    hl.bind("ALT + SHIFT + tab",           hl.dsp.window.bring_to_top())
    -- NOTE: SUPER+O (Hypr-DarkWindow shadeactivewindow/chromakey) dropped: the
    -- plugin is disabled on 0.56.1.

    -- Scripts
    hl.bind(mainMod .. " + CTRL + ALT + P",   hl.dsp.exec_cmd(powerMenu))
    hl.bind(mainMod .. " + L",                hl.dsp.exec_cmd("swaylock -f"))
    hl.bind(mainMod .. " + SHIFT + W",        hl.dsp.exec_cmd(rWallpaper))
    hl.bind(mainMod .. " + CTRL + W",         hl.dsp.exec_cmd(wallpaper))
    hl.bind(mainMod .. " + CTRL + SHIFT + W", hl.dsp.exec_cmd(emptyWs))
    hl.bind(mainMod .. " + CTRL + X",         hl.dsp.exec_cmd(bar))
    hl.bind(mainMod .. " + V",                hl.dsp.exec_cmd(clipboard))
    hl.bind(mainMod .. " + semicolon",        hl.dsp.exec_cmd(emojis))
    hl.bind(mainMod .. " + D",                hl.dsp.exec_cmd(appLauncher))

    -- Keyboard media / brightness keys
    hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd(volume .. " --inc"))
    hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd(volume .. " --dec"))
    hl.bind("XF86AudioMute",         hl.dsp.exec_cmd(volume .. " --toggle"))
    hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd(volume .. " --toggle-mic"))
    hl.bind("XF86KbdBrightnessDown", hl.dsp.exec_cmd(brightness .. " --dec"))
    hl.bind("XF86KbdBrightnessUp",   hl.dsp.exec_cmd(brightness .. " --inc"))
    hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd(brightness .. " --inc"))
    hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(brightness .. " --dec"))
    hl.bind("CTRL + SUPER + XF86TouchpadToggle", hl.dsp.exec_cmd(touchpad))
    hl.bind("XF86Sleep",             hl.dsp.exec_cmd(lock))
    hl.bind("Print",                 hl.dsp.exec_cmd(screenshot))
    hl.bind("XF86AudioPlay",         hl.dsp.exec_cmd(media .. " --pause"))
    hl.bind("XF86AudioPlayPause",    hl.dsp.exec_cmd(media .. " --pause"))
    hl.bind("XF86AudioNext",         hl.dsp.exec_cmd(media .. " --nxt"))
    hl.bind("XF86AudioPrev",         hl.dsp.exec_cmd(media .. " --prv"))

    -- Workspaces: AZERTY top-row keysyms -> workspaces 1..10
    local azerty = { "ampersand", "eacute", "quotedbl", "apostrophe", "parenleft",
                     "minus", "egrave", "underscore", "ccedilla", "agrave" }
    for i, key in ipairs(azerty) do
      hl.bind(mainMod .. " + " .. key,         hl.dsp.focus({ workspace = i }))
      hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
      hl.bind(mainMod .. " + CTRL + " .. key,  hl.dsp.window.move({ workspace = i, silent = true }))
    end

    -- Workspace scrolling / cycling
    hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
    hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))
    hl.bind(mainMod .. " + period",     hl.dsp.focus({ workspace = "e+1" }))
    hl.bind(mainMod .. " + comma",      hl.dsp.focus({ workspace = "e-1" }))

    -- Move focus
    hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
    hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
    hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
    hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

    -- Move window
    hl.bind(mainMod .. " + CTRL + left",  hl.dsp.window.move({ direction = "left" }))
    hl.bind(mainMod .. " + CTRL + right", hl.dsp.window.move({ direction = "right" }))
    hl.bind(mainMod .. " + CTRL + up",    hl.dsp.window.move({ direction = "up" }))
    hl.bind(mainMod .. " + CTRL + down",  hl.dsp.window.move({ direction = "down" }))

    -- Resize active window (repeating)
    hl.bind(mainMod .. " + SHIFT + left",  hl.dsp.window.resize({ x = -100, y = 0,    relative = true }), { repeating = true })
    hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.resize({ x = 100,  y = 0,    relative = true }), { repeating = true })
    hl.bind(mainMod .. " + SHIFT + up",    hl.dsp.window.resize({ x = 0,    y = -100, relative = true }), { repeating = true })
    hl.bind(mainMod .. " + SHIFT + down",  hl.dsp.window.resize({ x = 0,    y = 100,  relative = true }), { repeating = true })

    -- Mouse move/resize (LMB/RMB)
    hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
    hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

    -- Lid switch (fires while locked)
    hl.bind("switch:Lid Switch", hl.dsp.exec_cmd(lidSwitch), { locked = true })
  '';

}
