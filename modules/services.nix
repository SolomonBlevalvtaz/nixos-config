{ pkgs, ... }:
{
  services.happ = {
    enable = true;
    forceXwayland = true;
  };

  systemd.services.ydotoold = {
    description = "ydotool daemon";
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      ExecStart = "${pkgs.ydotool}/bin/ydotoold";
      Restart = "always";
    };
  };
}
