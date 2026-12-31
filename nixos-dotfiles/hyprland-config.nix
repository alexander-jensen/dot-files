{ config, lib, pkgs, ...}:

{
  # Enable screen sharing
  systemd.user.targets.hyprland-session = {
    description = "Hyprland session";
    bindsTo = [ "graphical-session.target" ];
    wants = [ "graphical-session-pre.target" ];
    after = [ "graphical-session-pre.target" ];
  };
  security.rtkit.enable = true;
  xdg.portal = {
    enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-hyprland
      pkgs.xdg-desktop-portal-gtk
    ];
  };
  programs.hyprland = {
    enable = true;
    #withUWSM = false;
    xwayland.enable = true;
  };
  programs.thunar.enable = true;
  programs.xfconf.enable = true; # Required outside Xfce so Thunar remembers your UI preferences
  services.tumbler.enable = true; # D-Bus thumbnailer service for images
  services.gvfs.enable = true; # Needed for trash, mounting, and virtual filesystem features
  #programs.waybar.enable = true;
  programs.hyprlock.enable = true;
  #services.hypridle.enable = true;
  security.polkit.enable = true;
  programs.regreet = { # Login manager
    enable = true;
    settings = {
      background = {
        path = ../wallpapers/sunbringer_stasis.jpg;
        fit = "Cover"; # Options: "Fill", "Contain", "Cover", "ScaleDown"
      };
      theme = {
        name = "Fluent-Dark-compact";
        package = pkgs.fluent-gtk-theme; # Replace with your exact theme package
      };
      GTK = {
        application_prefer_dark_theme = true;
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
    #pywalfox-native # Firefox dependency i think?
    dunst
    mangohud
    nwg-look # Theming
    waybar # Waybar
    waybar-mpris # Audio module
    playerctl # Audio control
    wttrbar #Weather 
    fluent-gtk-theme
  ];
  
}
