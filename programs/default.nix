{ config, pkgs, ... }:
{
imports = [
	./discord.nix
	./spicetify.nix
	./neovim.nix
];
}
