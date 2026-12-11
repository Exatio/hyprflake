{ config, inputs, pkgs, lib, isDesktop, ... }:
let
  scripts = "${config.home.homeDirectory}/hyprflake/scripts";
in
{
  # Special thanks to Stephan Raabe & JaKoolit for their Hyprland configs

  imports = [
    ./conf/environment.nix
    ./conf/keyboard.nix
    ./conf/window.nix
    ./conf/decoration.nix
    ./conf/layouts.nix
    ./conf/misc.nix
    ./conf/keybindings.nix
    ./conf/animations-low.nix
    # ./conf/animations-high.nix

  ] ++ (if isDesktop then [
    ./vars-desktop.nix
  ] else [
    ./vars-laptop.nix
  ]);

  # Host-specific values shared across the conf/* modules. Set in vars-*.nix,
  # read in window.nix (workspace rules) and keyboard.nix. Replaces the old
  # hyprlang "$internalM"/"$externalM"/"$keyboardLayout" config variables,
  # which the Lua config can't express the same way.
  options.my.hypr = {
    internalM = lib.mkOption {
      type = lib.types.str;
      description = "Internal/primary monitor connector name.";
    };
    externalM = lib.mkOption {
      type = lib.types.str;
      description = "External/secondary monitor connector name.";
    };
    keyboardLayout = lib.mkOption {
      type = lib.types.str;
      default = "fr";
      description = "XKB keyboard layout passed to input.kb_layout.";
    };
  };

  config.wayland.windowManager.hyprland = {
    enable = true;
    package = null;
    portalPackage = null;
    # Migrated to the Lua config generator. Hyprland 0.56 reads both hyprlang
    # and Lua, so this can be tested before the 0.57 upgrade (0.57 is Lua-only).
    # Settings/binds are written with the hl.* Lua API in the conf/* and vars-*
    # modules via extraConfig.
    configType = "lua";
    plugins = [
      # Disabled: now that hyprland is pinned to 0.56.1, the current
      # Hypr-DarkWindow (5.5.0) no longer builds against it either. It targets
      # the newer Hyprland API and needs
      # hyprland/src/desktop/view/window/WindowPresentation.hpp, a header that
      # only exists in 0.57.x. Re-enable once it builds against our pinned
      # hyprland (or an older DarkWindow rev compatible with 0.56.x is pinned).
      # inputs.hypr-darkwindow.packages.${pkgs.stdenv.hostPlatform.system}.Hypr-DarkWindow
    ];

    # Autostart (was settings.exec-once). The home-manager module already emits
    # its own hyprland.start hook for the systemd activation environment; this
    # is a second, independent subscription for the user autostart commands.
    extraConfig = ''
      -- Autostart
      hl.on("hyprland.start", function()
        -- Start Mullvad, then Discord
        hl.exec_cmd("${scripts}/mullvad_toggle.sh && mullvad-exclude vesktop &")
        -- Clipboard
        hl.exec_cmd("wl-clip-persist --clipboard regular &")
        hl.exec_cmd("wl-paste --watch cliphist store &")
        -- Start Waybar
        hl.exec_cmd("${scripts}/status_bar.sh &")
        -- Wallpaper
        hl.exec_cmd("awww kill; awww-daemon --format xrgb && ${scripts}/random_wallpaper.sh &")
        -- Prevents hypridle from locking computer when not afk (audio running)
        hl.exec_cmd("sway-audio-idle-inhibit &")
        -- Gamma
        hl.exec_cmd("wlsunset -t 5000 -T 6500 -d 900 -S 07:00 -s 21:00 &")
        -- KDE Polkit
        hl.exec_cmd("${pkgs.kdePackages.polkit-kde-agent-1}/libexec/polkit-kde-authentication-agent-1 &")
      ${lib.optionalString (!isDesktop) ''  -- Laptop only: low-battery notification
        hl.exec_cmd("${scripts}/battery_notification.sh &")''}
      end)
    '';
  };

}
