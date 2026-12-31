{ pkgs, ... }:
{
  nixpkgs.hostPlatform = "aarch64-darwin";

  nix = {
    package = pkgs.lix;
    # nix-darwin manages Nix itself (default: nix.enable = true)
    settings.experimental-features =
      "nix-command flakes";
  };

  programs = {
    _1password.enable = true;
    # Running the beta instead of stable for now
    #_1password-gui.enable = true;
  };

  nixpkgs.config.allowUnfree = true;
  security.pam.services.sudo_local.touchIdAuth = true;
}
