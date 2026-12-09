{ pkgs, ... }:
{
  imports = [
    ../wofi #temporary, until we remove rofi and wofi
  ];

  /* TODO: we wanna move to quickshell or ags the following :
    -> Wallpaper changer
    -> App Launcher
    -> Clipboard History
    -> Screenshots
    -> Waybar
    -> + maybe more
  */
  # NOTE: `ags`/`astal` is no longer in nixpkgs — add the upstream flake as an
  # input when we actually start building a shell with it.
  home.packages = with pkgs; [
    quickshell
  ];

}
