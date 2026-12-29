{ ... }:
{
  system.primaryUser = "mathieulj";
  users.users.mathieulj = {
    name = "mathieulj";
    home = "/Users/mathieulj";
  };

  home-manager.users.mathieulj = import ./hm/home.nix;
}
