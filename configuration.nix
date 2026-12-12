{ ... }:

{
  _module.args.username = "me";

  imports = [
    ./hardware-configuration.nix
    ./zsh.nix
    ./grub.nix
    ./locales.nix
    ./modules
    ./imports/sota-connect-nix
    ./imports/happ-nixos/happ-module.nix
  ];

  system.stateVersion = "26.05";
}
