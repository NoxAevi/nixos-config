{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    nixpkgs-stable.url = "github:nixos/nixpkgs?ref=nixpkgs-26.11";
    impermanence = {
	url = "github:nix-community/impermanence";
	inputs.nixpkgs.follows = "";
	inputs.home-manager.follows = "";
    };
    zen-browser = {
	url = "github:0xc000022070/zen-browser-flake";
	inputs.nixpkgs.follows = "nixpkgs";
    };
    spicetify-nix.url = "github:Gerg-L/spicetify-nix";
  };

  outputs = { self, nixpkgs, nixpkgs-stable, impermanence, ... }@inputs: {

    nixosConfigurations.acer = nixpkgs.lib.nixosSystem {
        specialArgs = let 
			system = "x86_64-linux";
	in { 
		inherit inputs;

		pkgs-stable = import nixpkgs-stable {
			inherit system;
		};
	};

        system = "x86_64-linux";
        modules = [
            ./hosts/acer/configuration.nix
            impermanence.nixosModules.impermanence
        ];
    };
  };
}
