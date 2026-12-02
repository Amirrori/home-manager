{ pkgs, ... }:
let
  palette = import ./default.nix;
  variant = "mocha"; # keep in sync with which palette file default.nix points to
  gtkThemeName = "catppuccin-${variant}-${palette.accent}-standard";
in
{
gtk = {
  enable = true;
  theme = {
    name = gtkThemeName;
    package = pkgs.catppuccin-gtk.override {
      accents = [ palette.accent ];
      size = "standard";
      variant = variant;
    };
  };
  iconTheme = {
    name = "Papirus-Dark";
    package = pkgs.papirus-icon-theme;
  };
  gtk4.extraCss = ''
    headerbar, .titlebar,
    headerbar entry, headerbar button,
    .titlebar entry, .titlebar button {
      background-color: #${palette.mantle};
      color: #${palette.text};
    }
    headerbar entry, .titlebar entry {
      background-color: #${palette.surface0};
    }
  '';
};
}
