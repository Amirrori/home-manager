{ pkgs, ... }:


# Fonts
{
  home.packages = with pkgs; [
    noto-fonts
    noto-fonts-color-emoji
    fira-code
    nerd-fonts.jetbrains-mono
    monocraft
  ];

  fonts.fontconfig.enable = true;
}
