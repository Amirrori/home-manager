{ pkgs, ... }:

{
  # Specify what packages we want
  home.packages = with pkgs; [
      hypridle
      shotcut
      obsidian
      upower
      fzf
      rofi-power-menu
      nautilus
      firefox
      kitty
      xfce.thunar
      hyprpaper
      virt-manager
      fastfetch
      vlc
      pwvucontrol
      gimp
      whitesur-cursors
      nwg-look
      hyprcursor
      bitwarden-desktop
      grim
      slurp
      xdg-user-dirs
      wl-clipboard
      vscode
      kdePackages.okular
      mullvad-vpn
      qbittorrent
      wireshark
      nmap
      john
      hashcat
      caido
      nuclei
      monero-gui
      lua
      mullvad-browser
      prismlauncher
      obs-studio
  ];
nixpkgs.config.allowUnfree = true;
}
