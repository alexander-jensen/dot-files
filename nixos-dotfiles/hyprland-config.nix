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
  programs.regreet { # Login manager
    enable = true;
    settings = {
      background = {
        path = ../wallpapers/sunbringer_stasis.jpg
        fit = "Cover"; # Options: "Fill", "Contain", "Cover", "ScaleDown"
      };
    };
  };

  environment.systemPackages = with pkgs; [
    brightnessctl
    hyprpaper
    hyprlauncher
    hyprcursor
    hypridle
    hyprlock
    hyprshutdown
    feh
    loupe
    qimgv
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
