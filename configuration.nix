{ ... }:

{
  imports = [
    ./hardware-configuration.nix


    ./zsh.nix
    ./grub.nix
    ./locales.nix



    ./modules/nix.nix
    ./modules/graphics.nix
    ./modules/desktop.nix
    ./modules/audio.nix
    ./modules/users.nix
    ./modules/packages.nix
    ./modules/nix-ld.nix
    ./modules/virtualisation.nix
    ./modules/services.nix
    ./modules/sota.nix
    


    ./imports/sota-connect-nix
    ./imports/happ-nixos/happ-module.nix
  ];

  system.stateVersion = "26.05";
}
