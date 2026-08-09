{ pkgs, ... }:

{
  # Specify what packages we want
  home.packages = with pkgs; [
      telegram-desktop
      element-desktop
      obsidian
      upower
      firefox
      fzf
      nautilus
      kitty
      xfce.thunar
      hyprpaper
      virt-manager
      fastfetch
      vlc
      pwvucontrol
      gimp
      whitesur-cursors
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
      prismlauncher
      obs-studio
      element
      vesktop
      libcpuid
      osu-lazer-bin
      vim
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
  ];
nixpkgs.config.allowUnfree = true;
}
