# -----------------------------------------------------
# Misc settings
# -----------------------------------------------------
{

  wayland.windowManager.hyprland.extraConfig = ''
    -- Misc
    hl.config({
      misc = {
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
        vrr = 2,                      -- VRR when fullscreen (gaming)
        mouse_move_enables_dpms = true,
        key_press_enables_dpms = true,
      },
      binds = {
        workspace_back_and_forth = true,
        allow_workspace_cycles = true,
      },
    })
  '';

}
