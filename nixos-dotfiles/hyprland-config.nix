{ config, lib, pkgs, ...}:

{
  programs.hyprland = {
    enable = true;
    withUWSM = false;
    xwayland.enable = true;
  };
  programs.waybar.enable = true;
  programs.hyprlock.enable = true;
  services.hypridle.enable = true;
  security.polkit.enable = true;

  environment.systemPackages = with pkgs; [
    brightnessctl
    hyprpaper
    hyprlauncher
    hyprcursor
    hypridle
    hyprlock
    hyprshutdown
    grim
    slurp
    wev
    wl-clipboard
    swaybg
    wofi
    pywal16 # Wallpaper
    pywalfox-native # Firefox dependency i think?
    dunst
    mangohud
    nwg-look # Theming
    waybar # Waybar
    waybar-mpris # Audio module
    playerctl # Audio control
    wttrbar #Weather 
  ];
  
}
