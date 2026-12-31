# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, lib, pkgs, inputs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ./hyprland-config.nix
      ./obs.nix
      ./anki.nix
      ./mpv.nix
      ./development.nix
    ];


  services.power-profiles-daemon.enable = true;

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  # networking.hostName = "nixos"; # Define your hostname.

  # Configure network connections interactively with nmcli or nmtui.
  networking.networkmanager = {
    enable = true;
    plugins = with pkgs; [ networkmanager-openvpn ];
  };

  # Set your time zone.
  time.timeZone = "America/Los_Angeles";

  # Additional languages
  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5 = {
      waylandFrontend = true;
      addons = with pkgs; [
        fcitx5-mozc
        fcitx5-gtk
      ];
    };
  };
  services.xserver.desktopManager.runXdgAutostartIfNone = true;

  # Enable sound.
  # services.pulseaudio.enable = true;
  # OR
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;

  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.scarlex = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ]; # Enable ‘sudo’ for the user.
    packages = with pkgs; [
      tree
    ];
  };

  # services.getty.autologinUser = "scarlex"; 
  nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
    "steam"
    "steam-unwrapped"
    "discord"
    "discord-unwrapped"
    "spotify"
    "corefonts"
    "vscode"
  ];

  programs = {
    steam.enable = true; 
    gamemode.enable = true;
    firefox.enable = true;
    noisetorch.enable = true;
  };
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };
  services.blueman.enable = true;

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  xdg.portal.enable = true;
  xdg.portal.extraPortals = [pkgs.xdg-desktop-portal-gtk];

  system.stateVersion = "25.05"; # Dont change
  environment.shellAliases = {
    rebuild = "sudo nixos-rebuild switch --flake ~/dot-files/nixos-dotfiles#scarlex";
    nixedit = "vim ~/dot-files/nixos-dotfiles/";
  };

  # Fonts
  fonts.packages = with pkgs; [
    nerd-fonts.fira-code
    nerd-fonts.jetbrains-mono
    nerd-fonts.code-new-roman
    corefonts
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
    ipafont
    kochi-substitute
  ];

  programs.zsh.enable = true;
  programs.git.enable = true;
  programs.vim = {
    enable = true;
    package = pkgs.vim-full;
  };
  environment.shells = with pkgs; [ zsh ];

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = with pkgs; [
    # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    wget
    kitty
    foot
    networkmanagerapplet
    openvpn
    qbittorrent
    kdePackages.kde-cli-tools
    kdePackages.dolphin 
    kdePackages.ffmpegthumbs
    kdePackages.qtsvg 
    kdePackages.ark
    kdePackages.kolourpaint
    easyeffects
    hyfetch
    steam
    krita
    pavucontrol
    pamixer
    bluez
    bluez-tools
    noisetorch
    vencord
    discord # Swapped for webcord
    # webcord
    vesktop
    pkgs.p7zip
    swaybg
    libnotify
    spotify
    inputs.nmrs.packages.${pkgs.stdenv.hostPlatform.system}.default
    yazi
    thunar
  ];
}

