{ config, pkgs, ... }:
{
  services.flatpak.enable = true;
  programs.gamemode.enable = true;
  programs.firefox.enable = true;

  environment.systemPackages = with pkgs; [
    pciutils
    fastfetch
    ayugram-desktop
    git
    alacritty
    fuzzel
    xwayland-satellite
    btop
    discord
    qbittorrent
    gh
    steam
    (builtins.getFlake "github:areofyl/fetch").packages.${pkgs.stdenv.hostPlatform.system}.default
    vlc
    ydotool
    evsieve
    xdotool
    gcc
    gnumake
    python3
    kdePackages.kdenlive
  ];

  boot.extraModulePackages = [ config.boot.kernelPackages.r8125 ];
  # boot.kernelPackages = pkgs.linuxKernel.packages.linux_zen;
}
