{ pkgs, ... }:

let
  totkLibs = pkgs: with pkgs; [
    vulkan-loader alsa-lib libpulseaudio fribidi wayland libxkbcommon libdecor libGL
    xorg.libX11 xorg.libXext xorg.libXcursor xorg.libXi xorg.libXfixes
    xorg.libXrandr xorg.libXScrnSaver xorg.libXtst
  ];
in
{
  # For binaries run directly (outside the AppImage)
  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = totkLibs pkgs;

  # For the AppImage: run AppImages through appimage-run with these libs added
  programs.appimage = {
    enable = true;
    binfmt = true; # lets you launch .AppImage files directly / by double-click
    package = pkgs.appimage-run.override {
      extraPkgs = totkLibs;
    };
  };
}
