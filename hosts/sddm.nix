{ pkgs, isDesktop, ... }: let
  # Login screen resolution follows the host: desktop is 2560x1440, laptop 1920x1080.
  screenWidth = if isDesktop then "2560" else "1920";
  screenHeight = if isDesktop then "1440" else "1080";

  sddm-astronaut = pkgs.sddm-astronaut.override {
    themeConfig = {
      ScreenWidth = screenWidth;
      ScreenHeight = screenHeight;
      FontSize = "15";
      # AccentColor = "#746385";
      # FormPosition = "right";
    };

    # values : astronaut black_hole cyberpunk hyprland_kath jake_the_dog 
    # japanese_aesthetic pixel_sakura pixel_sakura_static post-apocalyptic_hacker purple_leaves
    embeddedTheme = "purple_leaves";
  };

  sddm-chili = pkgs.sddm-chili-theme.override {
    themeConfig = {
      ScreenWidth = if isDesktop then 2560 else 1920;
      ScreenHeight = if isDesktop then 1440 else 1080;
    };
  };
in {
  
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
    autoNumlock = true;
    package = pkgs.kdePackages.sddm;
    extraPackages = [sddm-astronaut];
    theme = "sddm-astronaut-theme"; 

   /* extraPackages = [sddm-chili];
    theme = "chili";*/
  };

  environment.systemPackages = [
    sddm-astronaut
  ];
  
}
