{ config, pkgs, ... }:


# Fonts
{
  home.packages = with pkgs; [
    jetbrains-mono
    noto-fonts
    noto-fonts-color-emoji
    fira-code
    nerd-fonts.jetbrains-mono
    monocraft
  ];

  fonts.fontconfig.enable = true;
}
