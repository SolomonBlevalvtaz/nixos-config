{ pkgs, username, ... }:
{
  services.sota-connect = {
    enable = true;
    users = [ username ];

    package = (pkgs.callPackage ../imports/sota-connect-nix/package.nix { }).overrideAttrs (old: {
      postFixup = ''
        gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : "$out/lib/sota-connect/lib")
      '' + old.postFixup;
    });
  };
}
