{ pkgs, ... }:
{
  # для запуска обычных linux-бинарников
  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      stdenv.cc.cc.lib
      zlib
      openssl
      glib
      dbus
      fontconfig
      freetype
      libGL
      libxkbcommon
      wayland
      alsa-lib
      libx11
      libxcb
      libxcb-cursor
      libxcb-image
      libxcb-keysyms
      libxcb-render-util
      libxcb-wm
      libxcb-util
    ];
  };
}
