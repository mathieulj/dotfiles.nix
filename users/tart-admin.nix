{ ... }:
{
  system.primaryUser = "admin";
  users.users.admin = {
    name = "admin";
    home = "/Users/admin";
  };

  home-manager.users.admin = import ./hm/home.nix;
}
