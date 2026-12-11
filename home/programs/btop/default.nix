{ pkgs, ... }:
{
  home.packages = with pkgs; [ nvtop gnome-system-monitor ];

  programs.btop = {
    enable = true;
    package = pkgs.btop;
    settings = {
      color_theme = "matugen.theme";
    };
  };

}
