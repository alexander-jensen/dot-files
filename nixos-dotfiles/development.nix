
{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    wine-wayland
    winetricks
    cmake
    gcc
    gnumake
    pkg-config
    gst_all_1.gstreamer
    gst_all_1.gst-plugins-base
    gst_all_1.gst-plugins-good
    gst_all_1.gst-plugins-ugly
    gst_all_1.gst-libav
  ];
}
