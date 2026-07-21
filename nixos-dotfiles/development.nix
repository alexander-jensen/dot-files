
{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    wine-wayland
    winetricks
    cmake
    gcc
    gnumake
    pkg-config
  ];
}
