{ pkgs, ... }:

{
  # Specify what packages we want
  home.packages = [
      pkgs.fzf
      pkgs.rofi-power-menu
      pkgs.nautilus
      pkgs.firefox
      pkgs.telegram-desktop
      pkgs.neofetch
      pkgs.prismlauncher
      pkgs.kitty
      pkgs.xfce.thunar
      pkgs.vesktop
      pkgs.hyprpaper
      pkgs.tutanota-desktop
      pkgs.libreoffice
      pkgs.hexchat
      pkgs.virt-manager
      pkgs.pidgin
      pkgs.fastfetch
      pkgs.transmission_4
      pkgs.vlc
      pkgs.pwvucontrol
      pkgs.gimp
      pkgs.libsForQt5.kleopatra
      pkgs.whitesur-cursors
      pkgs.nwg-look
      pkgs.hyprcursor
      pkgs.xcur2png
      pkgs.bitwarden
      pkgs.grim
      pkgs.slurp
      pkgs.xdg-user-dirs
      pkgs.wl-clipboard
      pkgs.vscode
      pkgs.kdePackages.okular
      pkgs.mullvad-vpn
      pkgs.tutanota-desktop
      pkgs.nvtopPackages.v3d
      pkgs.intel-gpu-tools
      pkgs.qbittorrent
      pkgs.duckstation
  ];
nixpkgs.config.allowUnfree = true;
}
