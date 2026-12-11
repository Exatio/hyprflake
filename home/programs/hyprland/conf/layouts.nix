# -----------------------------------------------------
# Layouts
# -----------------------------------------------------
{

  wayland.windowManager.hyprland.extraConfig = ''
    -- Layouts
    hl.config({
      dwindle = {
        preserve_split = true,
        force_split = 2,
      },
      master = {
        new_status = "master",
      },
    })

    hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
  '';

}
