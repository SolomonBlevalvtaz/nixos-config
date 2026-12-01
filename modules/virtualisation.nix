{ pkgs, ... }:
{
  virtualisation.waydroid = {
    enable = true;
    package = pkgs.waydroid-nftables;
  };
  networking.nftables.enable = true;
  networking.firewall.trustedInterfaces = [ "waydroid0" ];
}
