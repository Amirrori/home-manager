{ pkgs, ... }:

{
  # Specify what packages we want
  home.packages = with pkgs; [
      thunderbird
      unstable.claude-code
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
      kitty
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
      # osu-lazer-bin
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
      gtkwave
      libreoffice
      moonlight-qt
  ];
nixpkgs.config.allowUnfree = true;
# nixpkgs.config.permittedInsecurePackages = [
    # "electron-39.8.10"
# ];
}
