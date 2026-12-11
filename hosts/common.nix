{ inputs, pkgs, ... }:
{
  # NOTE: the home-manager NixOS module is already imported (and configured)
  # by `mkModules` in flake.nix, so it is intentionally not re-imported here.

  # Nix settings
  nix = {
    settings = {
      experimental-features = [ "nix-command" "flakes" ];
      auto-optimise-store = true;
      # Use Hyprland's Cachix to reduce build times
      substituters = ["https://hyprland.cachix.org"];
      trusted-substituters = ["https://hyprland.cachix.org"];
      trusted-public-keys = ["hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="];
    };
    gc = {
      automatic = true;
      dates = "monthly";
      randomizedDelaySec = "14m";
      # Age-based GC (not a generation count, despite what this used to say).
      # Kept generous at 30d so a known-good generation stays available as a
      # rollback target well beyond a couple of weeks. The current/booted
      # generation is always a GC root and is never collected regardless.
      options = "--delete-older-than 30d";
    };
  };

  # Bootloader
  boot = {
    loader = {
      efi.canTouchEfiVariables = true;
      timeout = 5;

      systemd-boot = {
        enable = pkgs.lib.mkForce false;
        configurationLimit = 3; # shows only last 3 generations on boot
      };
    };

    lanzaboote = {
      enable = true;
      pkiBundle = "/var/lib/sbctl";
    };

    # Splash, see https://github.com/adi1090x/plymouth-themes?tab=readme-ov-file
    plymouth = {
      enable = true;
      theme = "cuts";
      themePackages = [ 
        (pkgs.adi1090x-plymouth-themes.overrideAttrs {
          selectedThemes = [
            "cuts "      #fav
            "dark_planet"
            "flame"
            "hud_3"
            "loader_2"   #fav
            "loader_alt" #fav
            "pixels"
          ];
        })
      ];
    };
  };

   # For NTFS Support
  boot.supportedFilesystems = [ "ntfs" ];

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "fr";
    variant = "";
  };

  # Configure console keymap
  console.keyMap = "fr";

  # Internationalisation
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "fr_FR.UTF-8";
    LC_IDENTIFICATION = "fr_FR.UTF-8";
    LC_MEASUREMENT = "fr_FR.UTF-8";
    LC_MONETARY = "fr_FR.UTF-8";
    LC_NAME = "fr_FR.UTF-8";
    LC_NUMERIC = "fr_FR.UTF-8";
    LC_PAPER = "fr_FR.UTF-8";
    LC_TELEPHONE = "fr_FR.UTF-8";
    LC_TIME = "fr_FR.UTF-8";
  };

  security.rtkit.enable = true;

  # GPU / OpenCL (ROCm) — AMD on both desktop and laptop.
  # This ICD provides the OpenCL runtime and works on its own; the global
  # rocmSupport flag has been dropped. GPU-compute apps (ollama, llama-cpp,
  # torch) opt in per-package via `.override { rocmSupport = true; }`.
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      rocmPackages.clr.icd
    ];
  };

  services = {
    pulseaudio.enable = false;
    pipewire = {
      enable = true;
      audio.enable = true;
      pulse.enable = true;
      alsa = {
        enable = true;
        support32Bit = true;
      };
      jack.enable = true;
      wireplumber = {
        enable = true;
        package = pkgs.wireplumber;
      };
    };
  };

  # Fonts
  fonts.fontDir.enable = true;

  # Network
  networking.networkmanager.enable = true;
  programs.nm-applet = {
    enable = true;
    indicator = true;
  };

  # Theming
  environment.systemPackages = with pkgs; [
    
    kdePackages.dolphin
    kdePackages.qtwayland
    kdePackages.systemsettings
    kdePackages.kde-cli-tools
    
    krb5
    kdePackages.kservice
    libsForQt5.qtstyleplugin-kvantum

    xdg-utils

    libsForQt5.qt5ct
    kdePackages.qt6ct

    gnome-keyring
    
    mesa
    libGL

    networkmanagerapplet
  ];

  # Dynamic linking for libraries
  programs.nix-ld.enable = true;
  programs.nix-ld.package = pkgs.nix-ld;
  
  qt.enable = true;
  xdg.menus.enable = true;
  xdg.mime.enable = true;

  security.polkit.enable = true;
}
