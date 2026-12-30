{ config, pkgs, lib, ... }:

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
  };
  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    x11.enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Classic";
    size = 16;
  };
  programs.vim = {
    enable = true;
    #package = pkgs.vim-full;
    defaultEditor = true;
    plugins = with pkgs.vimPlugins; [ 
      vim-airline 
      SimpylFold
      rainbow
      gruvbox
      jellybeans-vim
      ctrlp-vim
      vim-surround
      emmet-vim
      coc-nvim
    ];
    extraConfig = (builtins.readFile ./vimrc.conf);
  };

  gtk = {
    enable = true;
    cursorTheme = {
      name = "Bibata-Modern-Classic";
      package = pkgs.bibata-cursors;
    };
  # Note the different syntax for gtk3 and gtk4
    gtk3.extraConfig = {
      "gtk-cursor-theme-name" = "Bibata-Modern-Classic";
    };
    gtk4.extraConfig = {
      Settings = ''
      gtk-cursor-theme-name=Bibata-Modern-Classic
      '';
    };
  };
  
  programs.gh = {
    enable = true;
    gitCredentialHelper.enable = true;  
  };

  programs.bash = {
    enable = true;
    bashrcExtra = "export GRIM_DEFAULT_DIR=/tmp";
    # Execute  only if variable is empty and TTY is non-graphical
#    profileExtra = ''
#      if [ -z "$WAYLAND_DISPLAY" ] && [ "$(tty)" = /dev/tty1 ]; then
#        exec start-hyprland
#      fi
#    '';
  };


  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    shellAliases = {
        ll = "ls -l";
    };
    profileExtra = ''
      if [ -z "$WAYLAND_DISPLAY" ] && [ "$(tty)" = "/dev/tty1" ]; then
        exec start-hyprland
      fi
    '';
    initContent = lib.mkOrder 1500 (builtins.readFile ./zshrc.conf);
    oh-my-zsh = {
      enable = true;
      theme = "agnoster";
      plugins = [
        "git"
        "sudo"
        "terraform"
        "systemadmin"
        "vi-mode"
        "python"
      ];
    };
  };
}
