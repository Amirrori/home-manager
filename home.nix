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
        ./theme/gtk.nix
        ./hyprland/default.nix
        ./rofi.nix

	];
    # home.backupCommand= "cp /home/shrewd/.gtkrc-2.0 /home/shrewd/.gtkrc-2.0-backup-$(date +%Y%m%d-%H%M%S)";
	# Home-manager version
	home.stateVersion = "25.11";
	# Let Home Manager install and manage itself.
	programs.home-manager.enable = true;
}
