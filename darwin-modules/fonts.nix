{ pkgs, ... }:
{
  fonts.packages = with pkgs.nerd-fonts; [
    fira-code
    sauce-code-pro
  ];
}
