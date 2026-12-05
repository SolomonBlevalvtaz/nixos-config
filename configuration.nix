{ ... }:

{
  imports = [
    ./hardware-configuration.nix


    ./zsh.nix
    ./grub.nix
    ./locales.nix
 
    ./pkg-67.nix
    
    ./modules

    ./imports/sota-connect-nix
    ./imports/happ-nixos/happ-module.nix
  ];

  system.stateVersion = "26.05";
}
