{ config, pkgs, ... }:
{
  home.stateVersion = "26.11";
  home.packages = with pkgs; [
    bat
    tealdeer
  ];

  # anything the system already knows is on config:
  #   config.home.username   config.home.homeDirectory
}
