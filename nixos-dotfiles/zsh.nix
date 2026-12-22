{ config, lib, pkgs, ...}:

{
  programs.zsh = {
    enable = true;
    enableGlobalCompInit = false;
    enableCompletion = true;
    syntaxHighlighting.enable = true;
    shellAliases = {
        ll = "ls -l";
        update = "sudo nixos-rebuild switch";
    };
    ohMyZsh = {
      enable = true;
      theme = "agnoster";
      plugins = [
        "sudo"
        "terraform"
        "systemadmin"
        "vi-mode"
        "python"
      ];
    };
  };
  
  users.defaultUserShell = pkgs.zsh;
  environment.systemPackages = with pkgs; [
    zsh
  ];
}
