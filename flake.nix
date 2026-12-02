{
  description = "homauhfjkafhakoahfi";

  inputs = {
    # Specify the source of Home Manager and Nixpkgs.
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "nixpkgs/nixos-unstable";
    # add home manager and ags to our inputs and specify their urls.
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05/";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixvim = {
	    url = "github:nix-community/nixvim/nixos-26.05";
    };
    ags = {
      url = "github:aylur/ags";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  

  outputs =
    { nixpkgs, nixpkgs-unstable, home-manager, ags, nixvim,  ... } @ inputs: 
    let
      system = "x86_64-linux";
      	
      	overlay-unstable = final: prev: {
        unstable = import nixpkgs-unstable {
         inherit system;
         config.allowUnfree = true;
        };
      };
    in
    {
      homeConfigurations."shrewd" = home-manager.lib.homeManagerConfiguration {
        pkgs = import nixpkgs {
            inherit system;
            config.allowUnfree = true;
            config.permittedInsecurePackages = [
                "mbedtls-3.6.1-unstable-2025-08-11"
            ];
        };
        extraSpecialArgs = { inherit inputs; };
				
        # Specify your home configuration modules here, for example,
        # the path to your home.nix
        modules = [ 
        ({ config, pkgs,... }: { nixpkgs.overlays = [ overlay-unstable ]; })
        ./home.nix 
        ];

        # Optionally use extraSpecialArgs
        # to pass through arguments to home.nix
      };
    };
}
