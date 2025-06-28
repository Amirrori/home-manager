{ pkgs, ... }:

{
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
     # # Adds the 'hello' command to your environment. It prints a friendly
    # # "Hello, world!" when run.
    # pkgs.hello

    # # It is sometimes useful to fine-tune packages, for example, by applying
    # # overrides. You can do that directly here, just don't forget the
    # # parentheses. Maybe you want to install Nerd Fonts with a limited number of
    # # fonts?
    # (pkgs.nerdfonts.override { fonts = [ "FantasqueSansMono" ]; })

    # # You can also create simple shell scripts directly inside your
    # # configuration. For example, this adds a command 'my-hello' to your
    # # environment:
    # (pkgs.writeShellScriptBin "my-hello" ''
    #   echo "Hello, ${config.home.username}!"
    # '')
  ];
}
