{ config, ... }:
let
  inherit (config.my.hypr) internalM externalM;
in
{
  wayland.windowManager.hyprland.extraConfig = ''
    -- Theme colors from matugen (written at runtime to ~/.config/hypr/colors.lua).
    -- Loaded with dofile so `hyprctl reload` always re-reads the latest palette
    -- (require would cache it). pcall + fallback keeps a missing or broken
    -- colors.lua from aborting the whole config load.
    local cfgdir = (os.getenv("XDG_CONFIG_HOME") or (os.getenv("HOME") .. "/.config")) .. "/hypr"
    local ok, colors = pcall(dofile, cfgdir .. "/colors.lua")
    if not ok or type(colors) ~= "table" then
      colors = {
        primary_container   = "rgba(3b4252ff)",
        secondary_container = "rgba(434c5eff)",
        background          = "rgba(2e3440ff)",
      }
    end

    -- -----------------------------------------------------
    -- Bind workspaces to monitors
    -- -----------------------------------------------------
    hl.workspace_rule({ workspace = "1",  monitor = "${internalM}" })
    hl.workspace_rule({ workspace = "3",  monitor = "${internalM}" })
    hl.workspace_rule({ workspace = "4",  monitor = "${internalM}" })
    hl.workspace_rule({ workspace = "5",  monitor = "${internalM}" })
    hl.workspace_rule({ workspace = "9",  monitor = "${internalM}" })
    hl.workspace_rule({ workspace = "10", monitor = "${internalM}" })
    hl.workspace_rule({ workspace = "2",  monitor = "${externalM}" })
    hl.workspace_rule({ workspace = "6",  monitor = "${externalM}" })
    hl.workspace_rule({ workspace = "7",  monitor = "${externalM}" })
    hl.workspace_rule({ workspace = "8",  monitor = "${externalM}" })

    -- -----------------------------------------------------
    -- General window settings
    -- -----------------------------------------------------
    hl.config({
      general = {
        gaps_in = 3,
        gaps_out = 20,
        border_size = 2,
        col = {
          active_border = { colors = { colors.primary_container, colors.secondary_container }, angle = 45 },
          inactive_border = colors.background,
        },
        layout = "dwindle",
      },
    })

    -- -----------------------------------------------------
    -- Window rules
    -- -----------------------------------------------------
    hl.window_rule({ match = { class = ".*" }, opacity = 0.999 })

    hl.window_rule({ match = { class = "ulauncher" }, stay_focused = true, border_size = 0 })

    hl.window_rule({ match = { class = "^$" }, float = true })

    hl.window_rule({ match = { class = "^(jetbrains-.*)$", floating = true }, stay_focused = true })

    hl.window_rule({ match = { title = "^(Save File)$" }, float = true })
    hl.window_rule({ match = { title = "^(Save As)$" }, float = true })
    hl.window_rule({ match = { title = "^(Open Folder)$" }, float = true })
    hl.window_rule({ match = { title = "^(Open File)$" }, float = true })

    hl.window_rule({ match = { title = "^(Picture-in-Picture)$" }, float = true, size = "800 450", pin = true, opaque = true })

    hl.window_rule({ match = { class = "pavucontrol" }, float = true, center = true })
    hl.window_rule({ match = { class = ".blueman-manager-wrapped" }, float = true, center = true })
    hl.window_rule({ match = { class = "nm-connection-editor" }, float = true })
    hl.window_rule({ match = { class = "viewnior" }, float = true })
    hl.window_rule({ match = { class = "org.keepassxc.KeePassXC" }, float = true })
    hl.window_rule({ match = { class = "org.kde.polkit-kde-authentication-agent-1" }, float = true })
    hl.window_rule({ match = { class = "nwg-look" }, float = true })
    hl.window_rule({ match = { class = "qt5ct" }, float = true })
    hl.window_rule({ match = { class = "org.gnome.SystemMonitor" }, float = true })

    -- Personal preferences
    hl.window_rule({ match = { class = "obsidian" }, workspace = "2" })
    hl.window_rule({ match = { class = "vesktop" }, workspace = "6 silent" })
  '';
}
