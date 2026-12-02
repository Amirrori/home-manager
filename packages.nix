{ pkgs, ... }:

{
  # Specify what packages we want
  home.packages = with pkgs; [
      thunderbird
      netbeans
      linphonePackages.linphone-desktop
      heroic
      telegram-desktop
      element-desktop
      obsidian
      upower
      firefox
      fzf
      glib
      nicotine-plus
      nautilus
      hyprpaper
      virt-manager
      fastfetch
      # vlc
      pwvucontrol
      gimp
      whitesur-cursors
      xdg-user-dirs
      wl-clipboard
      # vscode
      kdePackages.okular
      qbittorrent
      nmap
      john
      hashcat
      caido
      nuclei
      monero-gui
      lua
      prismlauncher
      obs-studio
      vesktop
      libcpuid
      # osu-lazer-bin
      zip
      perl
      git
      wget
      tmux
      rsync
      gcc
      pkg-config
      cargo
      rustc
      gtkwave
      libreoffice
      moonlight-qt
      bitwarden-desktop
      nextcloud-client
      # rofi
      # rofi-power-menu
      grim
      slurp
      hyprcursor
      xcur2png
  ];
# nixpkgs.config.permittedInsecurePackages = [
    # "electron-39.8.10"
# ];
}
