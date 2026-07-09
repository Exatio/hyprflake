{ inputs, pkgs, ... }:
{
  imports = [
    ../common.nix # whatever the host, theses settings will not change

    ../users/mainuser.nix
    # inputs.sops-nix.nixosModules.sops

    # Hardware dependent
    ./hardware-configuration.nix
    inputs.hardware.nixosModules.common-pc
    inputs.hardware.nixosModules.common-pc-ssd
    inputs.hardware.nixosModules.common-cpu-amd
    inputs.hardware.nixosModules.common-gpu-amd

  ];

  networking.nameservers = [ "1.1.1.1#one.one.one.one" "1.0.0.1#one.one.one.one" ];

  services.resolved = {
    enable = true;
    settings.Resolve = {
      DNSSEC = "true";
      Domains = [ "~." ];
      FallbackDNS = [ "1.1.1.1#one.one.one.one" "1.0.0.1#one.one.one.one" ];
      DNSOverTLS = "true";
    };
  };

  # VPN settings > enable local content sharing for KDE Connect
  services.mullvad-vpn = {
    enable = true;
    package = pkgs.mullvad-vpn;
      
  };

  # For Thunar
  services.gvfs = {
    enable = true;
    package = pkgs.gvfs;
  };
  services.tumbler.enable = true;

  # Allow KDE Connect
  networking.firewall = {
    enable = true;
    allowedTCPPortRanges = [
      { from = 1714; to = 1764; } # KDE Connect
    ];
    allowedUDPPortRanges = [
      { from = 1714; to = 1764; } # KDE Connect
    ];
  };

  # Zsh
  programs.zsh.enable = true;
  users.defaultUserShell = pkgs.zsh;
  environment.shells = with pkgs; [ zsh ];

  # Time
  time = {
    timeZone = "Europe/Paris";
  };

  # Kernel Packages
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # Network hostname
  networking.hostName = "Nixie";

  # Bluetooth
  hardware.bluetooth.enable = true;
  
  # Steam 
  programs.steam = {
    enable = true;
    package = pkgs.steam;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
  };

  programs.gamemode.enable = true;

  # Ollama — local LLM runner with AMD GPU (ROCm) acceleration
  services.ollama = {
    enable = true;
    package = pkgs.ollama-rocm; #vulkan,rocm,cuda,cpu
  };

  environment.systemPackages = with pkgs; [
    mangohud protonup-qt bottles

    # ML / GPU compute, built with ROCm (AMD) since rocmSupport is no longer global
    (llama-cpp.override { rocmSupport = true; })
    # Heavy from-source build (no binary cache) — uncomment when ready:
    # (python3.withPackages (ps: [ (ps.torch.override { rocmSupport = true; }) ]))
  ];
  
  # https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion
  system.stateVersion = "23.05";
}
