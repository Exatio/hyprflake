# -----------------------------------------------------
# Environment Variables
# -----------------------------------------------------
{ pkgs, ... }:
{

  home.packages = with pkgs; [
    cantarell-fonts
  ];

  wayland.windowManager.hyprland.extraConfig = ''
    -- Environment variables
    -- hl.env("HYPRLAND_LOG_WLR", "1")  -- enable logs

    hl.env("GDK_BACKEND", "wayland")
    hl.env("CLUTTER_BACKEND", "wayland")

    hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
    hl.env("XDG_SESSION_DESKTOP", "Hyprland")
    hl.env("XDG_SESSION_TYPE", "wayland")

    hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")
    hl.env("QT_QPA_PLATFORM", "wayland;xcb")
    hl.env("QT_SCALE_FACTOR", "1")

    hl.env("WLR_NO_HARDWARE_CURSORS", "1")
    hl.env("WLR_RENDERER_ALLOW_SOFTWARE", "1")

    -- reduce firefox cpu usage (hardware acceleration)
    hl.env("MOZ_ENABLE_WAYLAND", "1")
  '';

}
