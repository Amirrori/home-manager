{ config, pkgs, inputs, ... }:

{
	# State username and home directory.
	home.username = "shrewd";
	home.homeDirectory = "/home/shrewd";
	# Imports all home-manager nix configs
	imports = [

		./packages.nix
		./programs
		./fonts.nix
        ./ags.nix
	];
	# Home-manager version
	home.stateVersion = "25.11";
	# Let Home Manager install and manage itself.
	programs.home-manager.enable = true;
}
