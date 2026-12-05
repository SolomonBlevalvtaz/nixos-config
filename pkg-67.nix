{ pkgs, ... }:

let
  pkg67 = pkgs.stdenv.mkDerivation {
    pname = "67";
    version = "1.0.0";

    src = builtins.fetchGit {
      url = "https://github.com/CDatarET/67.git";
      ref = "main";
    };

    buildInputs = [ pkgs.python3 ];

    installPhase = ''
      mkdir -p $out/bin
      cp 67.py $out/bin/67
      chmod +x $out/bin/67
    '';
  };
in
{
  environment.systemPackages = [ pkg67 ];
}
