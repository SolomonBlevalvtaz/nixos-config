{ config, pkgs, ... }:
 
{
  boot = {
    loader = {
      timeout = 3;
      systemd-boot.enable = false;
      efi.canTouchEfiVariables = true;
 
      grub = {
        enable = true;
        device = "nodev";
        efiSupport = true;
        useOSProber = true;
        configurationLimit = 10;
        gfxmodeEfi = "2560x1440,1920x1080,auto";
        gfxpayloadEfi = "keep";
        theme = pkgs.nixos-grub2-theme;
      };
    };
 
    plymouth.enable = true;
    consoleLogLevel = 0;
    #     initrd.verbose = false;
    kernelParams = [ "quiet" "splash" "udev.log_level=3" ];
 
  };
}
 
