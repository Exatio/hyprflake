{ ... }:
let
  internalM = "eDP-1";
  externalM = "DP-1";
in
{
  my.hypr = { inherit internalM externalM; };

  wayland.windowManager.hyprland.extraConfig = ''
    -- Monitors (laptop)
    hl.monitor({ output = "${internalM}", mode = "1920x1080@60", position = "0x0",    scale = 1 })
    hl.monitor({ output = "${externalM}", mode = "1920x1080@60", position = "-1920x0", scale = 1 })
  '';
}
