{ ... }:
{
  users.users."me" = {
    isNormalUser = true;
    description = "me";
    extraGroups = [ "networkmanager" "wheel" ];
  };
}
