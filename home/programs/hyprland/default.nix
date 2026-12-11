{ inputs, pkgs, lib, isDesktop, ... }:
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

  wayland.windowManager.hyprland = {
    enable = true;
    package = null;
    portalPackage = null;
    # Migrated to the Lua config generator. Hyprland 0.56 reads both hyprlang
    # and Lua, so this can be tested before the 0.57 upgrade (0.57 is Lua-only).
    # The actual settings/binds are converted to the hl.* Lua API in the conf/*
    # and vars-* modules (next commit completes the migration).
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
    settings = {

      # debug.disable_logs = false;

      exec-once = [

        # Start Mullvad, then Discord
        "$scripts/mullvad_toggle.sh && mullvad-exclude vesktop &"

        # Clipboard
        "wl-clip-persist --clipboard regular &"
        "wl-paste --watch cliphist store &"

        # Start Waybar
        "$scripts/status_bar.sh &"

        # Wallpaper
        "awww kill; awww-daemon --format xrgb && $scripts/random_wallpaper.sh &"

        # Prevents hypridle from locking computer when not afk (audio running)
        "sway-audio-idle-inhibit &"

        # Gamma
        "wlsunset -t 5000 -T 6500 -d 900 -S 07:00 -s 21:00 &"

        # KDE Polkit
        "${pkgs.kdePackages.polkit-kde-agent-1}/libexec/polkit-kde-authentication-agent-1 &"

      ] ++ (if isDesktop then [
        
      ] else [ # Below is applied only on laptop
        # Print notification if battery low
        "$scripts/battery_notification.sh &"
      ]);

    };
  };

}



