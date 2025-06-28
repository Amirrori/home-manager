{ config, pkgs, inputs, ... }:

{

	home.username = "shrewd";
	home.homeDirectory = "/home/shrewd";

	imports = [

		./packages.nix
		./hyprland
		./waybar
		./dock
		./zsh.nix
		./ags.nix
		./rofi.nix
		./fonts.nix
		./kitty.nix
		./catppuccin.nix
		
		
	];

	home.stateVersion = "25.05";
	programs.home-manager.enable = true;
}
