{
  programs.waybar = {
    enable = true;
    settings = {
      mainBar = {
        layer = "top";
        position = "top";
        height = 20;
        margin-top = 0;
        margin-bottom = 0;
        margin-left = 0;
        margin-right = 0;
        modules-left = ["hyprland/workspaces"];
        modules-center = ["clock"];
        modules-right = [ "wireplumber" "battery" "tray" "custom/power"];

        "hyprland/workspaces" = {
          disable-scroll = false;
          show-special = true;
          special-visible-only = true;
          all-outputs = false;
          format = "{id}"; 
        };

        clock= {
          format = "{:%a, %d %b, %I:%M %p}";
        };

        "wireplumber" = {
          format = "{icon} {volume}%";
          format-bluetooth = "{icon} {volume}% 󰂯"; 
          format-muted = "󰝟"; 
          format-icons = {
            "headphones" = "󰋋"; 
            "handsfree" = "󰋎"; 
            "headset" = "󰋎";
            "phone" = "󰣏"; 
            "portable" = "󰣏"; 
            "car" = "󰄜"; 
            "default" = ["󰕿" "󰖀"];
          };
          on-click-right = "pwvucontrol";
          on-click = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
        };

        "battery" = {
          states = {
            warning = 30;
            critical = 1;
          };
          interval = 1;
          format = "{icon} {capacity}%";
          format-charging = " {capacity}%";
          format-icons = ["" "" "" "" ""];
        };

        "custom/power" = {
          format = "⏻";
          tooltip = true;
          tooltip-format = "Power Menu";
          on-click = "rofi -show power-menu -modi power-menu:rofi-power-menu";
        };

        "tray" = {
          icon-size = 14;
          spacing = 1;
        };
      };
    };
  };
  home.file.".config/waybar/style.css".text = import ./style.nix;
}
