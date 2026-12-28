{ ... }:
let
  user = "mathieulj";
in
{
  nixpkgs.hostPlatform = "aarch64-darwin";
  system.stateVersion = 7;
  system.primaryUser = user;

  # nix-darwin manages Nix itself (default: nix.enable = true)
  nix.settings.experimental-features =
    "nix-command flakes";

  users.users.${user} = {
    name = user;
    home = "/Users/${user}";
  };

  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;
  home-manager.backupFileExtension = "hm-backup";
  home-manager.users.${user} = import ./home.nix;
}
