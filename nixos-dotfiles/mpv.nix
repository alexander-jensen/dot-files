
{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    mpv
#    anki.withAddons [
#      ankiAddons.passfail
#      ankiAddons.anki-connect
#    ]
  ];
}
