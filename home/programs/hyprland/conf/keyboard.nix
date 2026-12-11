# -----------------------------------------------------
# Keyboard layout and mouse
# -----------------------------------------------------
{ config, ... }:
{

  wayland.windowManager.hyprland.extraConfig = ''
    -- Keyboard and mouse input
    hl.config({
      input = {
        kb_layout = "${config.my.hypr.keyboardLayout}",
        kb_variant = "",
        kb_model = "",
        kb_options = "grp:alt_shift_toggle",
        kb_rules = "",
        follow_mouse = 0,                 -- click to focus, not hover
        repeat_rate = 50,
        repeat_delay = 300,
        touchpad = {
          natural_scroll = false,
        },
        scroll_method = "on_button_down",
        scroll_button = 274,
        sensitivity = -0.2,               -- -1.0 to 1.0, 0 = no modification
        float_switch_override_focus = 0,
      },
    })
  '';

}
