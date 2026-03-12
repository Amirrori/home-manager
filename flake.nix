{
  description = "homauhfjkafhakoahfi";

  inputs = {
    # Specify the source of Home Manager and Nixpkgs.
    nixpkgs.url = "github:nixos/nixpkgs/nixos-25.11";
    nixpkgs-unstable.url = "nixpkgs/nixos-unstable";
    # add home manager, astal and ags to our inputs and specify their urls.
    home-manager = {
      url = "github:nix-community/home-manager/release-25.11/";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    astal = {
      url = "github:aylur/astal";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    ags = {
      url = "github:aylur/ags";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixvim = {
	url = "github:nix-community/nixvim/nixos-25.11";
    };
    nixcord.url = "github:FlameFlag/nixcord";

  spicetify-nix.url = "github:Gerg-L/spicetify-nix";
  };

  

  outputs =
    { nixpkgs, nixpkgs-unstable, home-manager, ags, nixcord, nixvim,  ... } @ inputs: 
    let
      system = "x86_64-linux";
      config.allowUnfree = true;
      	
      	overlay-unstable = final: prev: {
        unstable = import nixpkgs-unstable {
         inherit system;
         config.allowUnfree = true;
        };
      };
    in
    {
      homeConfigurations."shrewd" = home-manager.lib.homeManagerConfiguration {
        pkgs = import nixpkgs { inherit system; };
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
