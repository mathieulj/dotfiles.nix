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

	outputs = { self, nix-darwin, home-manager, ... }: {
    darwinConfigurations."my-mac" =
      nix-darwin.lib.darwinSystem {
        modules = [
          home-manager.darwinModules.home-manager
          ./darwin.nix
        ];
      };
  };
}
