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
    ./conf/animations.nix

  ] ++ (if isDesktop then [
    ./vars-desktop.nix
  ] else [
    ./vars-laptop.nix
  ]);

  # Host-specific values, set in vars-*.nix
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
    configType = "lua";
    plugins = [
      # Disabled: doesn't build against current hyprland
      # inputs.hypr-darkwindow.packages.${pkgs.stdenv.hostPlatform.system}.Hypr-DarkWindow
    ];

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
