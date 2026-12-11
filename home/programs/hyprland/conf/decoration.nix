# -----------------------------------------------------
# General window decoration
# -----------------------------------------------------
{

  wayland.windowManager.hyprland.extraConfig = ''
    -- Decoration
    hl.config({
      decoration = {
        rounding = 10,
        blur = {
          enabled = true,
          size = 3,
          passes = 3,
          xray = true,
        },
        shadow = {
          enabled = true,
          range = 8,
          render_power = 3,
          color = "rgba(000000D6)",
        },
      },
    })

    -- Layer rules. Layers are matched by namespace (the old config used
    -- "match:class <ns>", which for layers is really the namespace).
    hl.layer_rule({ match = { namespace = "waybar" }, blur = true })
    hl.layer_rule({ match = { namespace = "logout_dialog" }, blur = true })
    hl.layer_rule({ match = { namespace = "swaync-control-center" }, blur = true, no_anim = true })
    hl.layer_rule({ match = { namespace = "swaync-notification-window" }, blur = true })
    hl.layer_rule({ match = { namespace = "selection" }, blur = false })
    hl.layer_rule({ match = { namespace = "rofi" }, ignore_alpha = 0.1 })
  '';

}
