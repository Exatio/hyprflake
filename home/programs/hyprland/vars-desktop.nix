{ ... }:
let
  internalM = "DP-1";
  externalM = "HDMI-A-1";
in
{
  my.hypr = { inherit internalM externalM; };

  wayland.windowManager.hyprland.extraConfig = ''
    -- Monitors (desktop)
    hl.monitor({ output = "${internalM}", mode = "2560x1440@165", position = "0x0",    scale = 1 })
    hl.monitor({ output = "${externalM}", mode = "2560x1440@60",  position = "-2560x0", scale = 1 })
  '';
}
