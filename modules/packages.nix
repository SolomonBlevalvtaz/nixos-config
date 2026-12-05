{ config, pkgs, ... }:
{
  services.flatpak.enable = true;
  programs.gamemode.enable = true;
  programs.firefox.enable = true;

  environment.systemPackages = with pkgs; [
    fastfetch
    ayugram-desktop
    git
    alacritty
    fuzzel
    xwayland-satellite
    btop
    discord
    qbittorrent
    (builtins.getFlake "github:areofyl/fetch").packages.${stdenv.hostPlatform.system}.default
  ];

  boot.extraModulePackages = [ config.boot.kernelPackages.r8125 ];
  # boot.kernelPackages = pkgs.linuxKernel.packages.linux_zen;
}
