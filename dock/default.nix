{ pkgs, ... }:

{
	home.packages = with pkgs;
	[
		nwg-dock-hyprland
	];
	home.file.".config/nwg-dock-hyprland/style.css".text = import ./style.nix;
	home.file.".config/nwg-dock-hyprland/icon.svg".source = ./icon.svg;
}
