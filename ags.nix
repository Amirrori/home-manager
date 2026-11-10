{ pkgs, system,  inputs,   ... }:


let
    astal = inputs.ags.packages.${pkgs.stdenv.hostPlatform.system};
in
{
  imports = [ inputs.ags.homeManagerModules.default ];


  # Enable ags
  programs.ags = {
    enable = true;
    configDir = null;
    extraPackages = [ astal.hyprland astal.battery astal.wireplumber astal.tray ];
  };
  

}

