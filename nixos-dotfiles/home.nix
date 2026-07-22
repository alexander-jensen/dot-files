{ config, pkgs, ... }:

{
  programs.home-manager.enable = true;

  home.username = "scarlex";
  home.homeDirectory = "/home/scarlex";
  home.stateVersion = "25.05";
  
  # Not working correctly for some reason
  programs.git = {
    enable = true;
    package = pkgs.git.override { withLibsecret = true; };
    settings.user = {
        name  = "alexander-jensen";
        email = "alex.david.jensen@gmail.com";
    };
    userName = "alexander-jensen";
    userEmail = "alex.david.jensen@gmail.com";
  };
  
  programs.gh = {
    enable = true;
    gitCredentialHelper = {
      enable = true;
    };
  };

  programs.bash = {
    enable = true;
    bashrcExtra = "EXPORT GRIM_DEFAULT_DIR = /tmp";
    profileExtra = ''
        exec start-hyprland
   '';
  };

  programs.zsh= {
    enable = true;
    profileExtra = ''
        exec start-hyprland
   '';
  };
#  wayland.windowManager.hyprland = {
#    enable = true; # enable Hyprland
#    systemd.enable = true;
#    configType = "lua";
#    settings = 
#  };
}
