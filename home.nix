{ config, pkgs, inputs, ... }:

{
	# State username and home directory.
	home.username = "shrewd";
	home.homeDirectory = "/home/shrewd";
	# Imports all home-manager nix configs
	imports = [

		./packages.nix
		./hyprland
		./waybar
		./dock
		./zsh.nix
		#./ags.nix
		./rofi.nix
		./fonts.nix
		./kitty.nix
		./catppuccin.nix
	];

	# Home-manager version
	home.stateVersion = "25.11";
	# Let Home Manager install and manage itself.
	programs.home-manager.enable = true;
	services.udiskie = {
   		 enable = true;
    	settings = {
        # workaround for
        # https://github.com/nix-community/home-manager/issues/632
        program_options = {
            # replace with your favorite file manager
            file_manager = "${pkgs.xfce.thunar}/bin/thunar";
        };
    };
};
}
