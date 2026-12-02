{ lib, ... }:

let
  theme = import ../theme;
  # Home Manager also runs under the Plasma build, so only start these under Hyprland
  # The modules already set WAYLAND_DISPLAY, mkForce keeps it and adds the Hyprland one
  hyprlandOnly = {
      Unit.ConditionEnvironment = lib.mkForce [
          "WAYLAND_DISPLAY"
          "XDG_CURRENT_DESKTOP=Hyprland"
      ];
  };
in
{

    # Password prompts (virt-manager, mounts etc)
    services.hyprpolkitagent.enable = true;

    # Notifications
    services.mako = {
        enable = true;
        settings = {
            default-timeout = 5000;
            background-color = "#${theme.background}";
            text-color = "#${theme.text}";
            border-color = "#${theme.primary}";
        };
    };

    # Lock after 5 min, screen off after 5.5 min, suspend after 15 min
    services.hypridle = {
        enable = true;
        settings = {
            general = {
                lock_cmd = "pidof hyprlock || hyprlock";
                before_sleep_cmd = "loginctl lock-session";
                after_sleep_cmd = "hyprctl dispatch dpms on";
            };

            listener = [
                {
                    timeout = 300;
                    on-timeout = "loginctl lock-session";
                }
                {
                    timeout = 330;
                    on-timeout = "hyprctl dispatch dpms off";
                    on-resume = "hyprctl dispatch dpms on";
                }
                {
                    timeout = 900;
                    on-timeout = "systemctl suspend";
                }
            ];
        };
    };

    # Lock screen, without settings it only shows a blank screen
    programs.hyprlock = {
        enable = true;
        settings = {
            general = {
                hide_cursor = true;
            };

            background = [
                {
                    color = "rgb(${theme.background})";
                }
            ];

            input-field = [
                {
                    size = "300, 50";
                    position = "0, 0";
                    halign = "center";
                    valign = "center";
                    outer_color = "rgb(${theme.primary})";
                    inner_color = "rgb(${theme.background})";
                    font_color = "rgb(${theme.text})";
                }
            ];
        };
    };

    systemd.user.services = {
        kanshi = hyprlandOnly;
        hypridle = hyprlandOnly;
        hyprpolkitagent = hyprlandOnly;
    };
}
