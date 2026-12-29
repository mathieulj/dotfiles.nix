{ pkgs, ... }:
{
  nixpkgs.hostPlatform = "aarch64-darwin";
  system.stateVersion = 7;

  nix = {
    package = pkgs.lix;
    # nix-darwin manages Nix itself (default: nix.enable = true)
    settings.experimental-features =
      "nix-command flakes";
  };

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "hm-backup";
  };
}
