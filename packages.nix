{ pkgs, ... }:

{
  # Specify what packages we want
  home.packages = with pkgs; [
      localsend
      hypridle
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
  ];
nixpkgs.config.allowUnfree = true;
}
