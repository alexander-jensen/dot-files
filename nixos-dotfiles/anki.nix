{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    anki
#    anki.withAddons [
#      ankiAddons.passfail
#      ankiAddons.anki-connect
#    ]
  ];
}
