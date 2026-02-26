{ pkgs, ... }:

{
  # Specify what packages we want
  home.packages = [
      pkgs.upower
      pkgs.fzf
      pkgs.rofi-power-menu
      pkgs.nautilus
      pkgs.firefox
      pkgs.kitty
      pkgs.xfce.thunar
      pkgs.hyprpaper
      pkgs.virt-manager
      pkgs.fastfetch
      pkgs.vlc
      pkgs.pwvucontrol
      pkgs.gimp
#      pkgs.libsForQt5.kleopatra
      pkgs.whitesur-cursors
      pkgs.nwg-look
      pkgs.hyprcursor
      pkgs.bitwarden-desktop
      pkgs.grim
      pkgs.slurp
      pkgs.xdg-user-dirs
      pkgs.wl-clipboard
#      pkgs.vscode
      pkgs.kdePackages.okular
      pkgs.mullvad-vpn
      pkgs.qbittorrent
  ];
nixpkgs.config.allowUnfree = true;
}
