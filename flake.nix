{

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nix-darwin, home-manager, ... }:
  {
    darwinConfigurations."tart-macos" =
      nix-darwin.lib.darwinSystem {
        modules = [
          home-manager.darwinModules.home-manager
          ./darwin-modules/darwin.nix
          ./darwin-modules/homebrew.nix
          ./darwin-modules/home-manager.nix
          ./darwin-modules/fonts.nix
          ({...} : {
            system.stateVersion = 7;
            system.primaryUser = "admin";
            users.users.admin = {
              name = "admin";
              home = "/Users/admin";
            };

            home-manager.users.admin = {
              home.stateVersion = "26.11";
              imports = [
                ./hm-modules/terminal.nix
              ];
            };
          })
        ];
      };

    darwinConfigurations."Jacquelines-MBP" =
      nix-darwin.lib.darwinSystem {
        modules = [
          home-manager.darwinModules.home-manager
          ./darwin-modules/darwin.nix
          ./darwin-modules/homebrew.nix
          ./darwin-modules/home-manager.nix
          ./darwin-modules/fonts.nix
          ./darwin-modules/terminal.nix
          ({...} : {
            system.stateVersion = 7;
            system.primaryUser = "mathieulj";
            users.users.mathieulj = {
              name = "mathieulj";
              home = "/Users/mathieulj";
            };

            home-manager.users.mathieulj = {
              home.stateVersion = "26.11";
              imports = [
                ./hm-modules/terminal.nix
                ./hm-modules/coder.nix
                ./hm-modules/vcs-common.nix
                ./hm-modules/vcs-personal.nix
                ./hm-modules/ssh.nix
                ./hm-modules/misc.nix
                ./hm-modules/neovim.nix
              ];
            };
          })
        ];
      };
  };
}
