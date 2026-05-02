{ pkgs, ... }:

let
  theme = import ../theme;
in
{

home.packages = with pkgs.unstable;
[
	swww
];

home.file."$HOME/.config/hypr/hypridle.conf".text = ''
  timeout=300
  locker=hyprlock
'';
programs.hyprlock.enable = true;
programs.mpv = {
  enable = true;


config = {
	hwdec="auto-safe";
	vo="gpu";
	profile="gpu-hq";
	gpu-context = "wayland";
  };
};

   home.pointerCursor = {
    gtk.enable = true;
    # x11.enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Classic";
    size = 24;
  };

wayland.windowManager.hyprland = {
enable = true;
systemd.enable = true;
settings = {
env = [
"NIXOS_OZONE_WL,1"
"XDG_CURRENT_DESKTOP,Hyprland"
"XDG_SESSION_TYPE,wayland"
"XDG_SESSION_DESKTOP,Hyprland"
"QT_QPA_PLATFORM,wayland"
"XDG_SCREENSHOTS_DIR,$HOME/screens"
"__GLX_VENDOR_LIBRARY_NAME,nvidia"
"NVD_BACKEND,direct"
"AQ_NO_MODIFIERS, 1"
"MOZ_ENABLE_WAYLAND, 1"
"GBM_BACKEND,nvidia-drm"
"__VK_LAYER_NV_optimus,NVIDIA_only"
"PROTON_ENABLE_NGX_UPDATER,1"
"VDPAU_DRIVER,nvidia"
"AQ_DRM_DEVICES=/dev/dri/card0"
];


monitor = [
"eDP-1,1920x1080@60,0x0,1"
"HDMI-A-2,2560x1440@60,1920x0,1"
];
exec-once = [
"hypridle"
# "waybar"
"/home/shrewd/.nix-profile/bin/ags run /home/shrewd/home-manager/ags"
"dunst &"
"udiskie &"
"kanshi"
"awww-daemon"
"eww daemon"

];

general = {
gaps_in = 2;
gaps_out = 5;
border_size = 2;

"col.active_border" = "rgba(${theme.primary}FF)";
resize_on_border = false;
allow_tearing = false;
layout = "dwindle";
};

# changed rounding to 0 from 10
decoration = {
rounding = 0;

active_opacity = 1.0;
inactive_opacity = 0.90;
shadow =  {
	enabled = false;
};

blur = {
enabled = false;
};
};

animations = {
enabled = true;
};

input = {
kb_layout = "us";
natural_scroll = false;
touchpad = {
natural_scroll = true;
};
follow_mouse = 2;
};

#gestures = {
#workspace_swipe = true;
#workspace_swipe_invert = true;
#workspace_swipe_create_new	= false;
#workspace_swipe_forever	= true;
#};

dwindle = {
pseudotile = true;
preserve_split = true;
};

master = {
new_status = "slave";
new_on_top = true;
mfact = 0.5;
};
misc = {
force_default_wallpaper = 1;
disable_hyprland_logo = true;
};
      
workspace = [
"1,persistent:true"
"2,persistent:true"
"3,persistent:true"
"4,persistent:true"
"5,persistent:true"
"6,persistent:true"
"7,persistent:true"
"8,persistent:true"
"9,persistent:true"
"10,persistent:true"
];

bind = [
"SUPER, grave, exec, kitty"
"SUPER,       Q, killactive,"
"CONTROLALT SHIFT, Q, exit,"
"SUPER,       F, fullscreen"
"SUPER,       R, exec, rofi -show drun"
"SUPER,       E, togglefloating"


# Moving focus
"SUPER, A, movefocus, l"
"SUPER, D, movefocus, r"
"SUPER, W, movefocus, u"
"SUPER, S, movefocus, d"

"SUPER, Z, pseudo,"
"SUPER, X, togglesplit"


# Screenshot
# "SUPER SHIFT, S, exec, sh -c 'flock -n /tmp/thinkshot.lock sh -c '\\''IMG=~/Pictures/$(date \"+%Y-%m-%d_%H-%M-%S_thinkshot.png\"); grim -g \"$(slurp)\" \"$IMG\" && wl-copy < \"$IMG\"'\\'''"
"SUPER SHIFT, S, exec, IMG=~/Pictures/$(date '+%Y-%m-%d_%H-%M-%S_thinkshot.png') && grim -g \"$(slurp)\" $IMG && wl-copy < $IMG"

"CONTROLALT, left, workspace, e-1"
"CONTROLALT SHIFT, left, movetoworkspace, e-1" 
"CONTROLALT, right, workspace, e+1"
"CONTROLALT SHIFT, right, movetoworkspace, e+1"

"SUPER SHIFT, H,  swapwindow, l"
"SUPER SHIFT, L, swapwindow, r"
"SUPER SHIFT, K,    swapwindow, u"
"SUPER SHIFT, J,  swapwindow, d"

      "SUPER CTRL, A,  resizeactive, -60 0"
      "SUPER CTRL, D, resizeactive,  60 0"
      "SUPER CTRL, W,    resizeactive,  0 -60"
      "SUPER CTRL, S,  resizeactive,  0  60"


# Switching workspaces
"CONTROLALT, 1, workspace, 1"
"CONTROLALT, 2, workspace, 2"
"CONTROLALT, 3, workspace, 3"
"CONTROLALT, 4, workspace, 4"
"CONTROLALT, 5, workspace, 5"
"CONTROLALT, 6, workspace, 6"
"CONTROLALT, 7, workspace, 7"
"CONTROLALT, 8, workspace, 8"
"CONTROLALT, 9, workspace, 9"
"CONTROLALT, 0, workspace, 10"

# Moving windows to workspaces
"CONTROLALT SHIFT, 1, movetoworkspacesilent, 1"
"CONTROLALT SHIFT, 2, movetoworkspacesilent, 2"
"CONTROLALT SHIFT, 3, movetoworkspacesilent, 3"
"CONTROLALT SHIFT, 4, movetoworkspacesilent, 4"
"CONTROLALT SHIFT, 5, movetoworkspacesilent, 5"
"CONTROLALT SHIFT, 6, movetoworkspacesilent, 6"
"CONTROLALT SHIFT, 7, movetoworkspacesilent, 7"
"CONTROLALT SHIFT, 8, movetoworkspacesilent, 8"
"CONTROLALT SHIFT, 9, movetoworkspacesilent, 9"
"CONTROLALT SHIFT, 0, movetoworkspacesilent, 10"

# locking session
"SUPER, L, exec, hyprlock"
];


    # Move/resize windows with mainMod + LMB/RMB and dragging
    bindm = [
      "SUPER, mouse:273, movewindow"
      "SUPER, mouse:272, resizewindow"
      ", mouse:276, movewindow"
      ", mouse:275, resizewindow"
    ];

    # Laptop multimedia keys for volume and LCD brightness
    bindel = [
      ",XF86AudioRaiseVolume,  exec, wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"
      ",XF86AudioLowerVolume,  exec, wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"
      ",XF86AudioMute,         exec, wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"
      ",XF86AudioMicMute,      exec, wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"
      ",XF86MonBrightnessUp, exec, brightnessctl s 10%+"
      ",XF86MonBrightnessDown,  exec, brightnessctl s 10%-"
    ];

    # Audio playback
    bindl = [
      ", XF86AudioNext,  exec, playerctl next"
      ", XF86AudioPause, exec, playerctl play-pause"
      ", XF86AudioPlay,  exec, playerctl play-pause"
      ", XF86AudioPrev,  exec, playerctl previous"
    ];
     
    windowrule = [
      "float, class:com.saivert.pwvucontrol"
    ];
    windowrulev2 = [
	"fullscreen,class:^steam_app\d+$"
    ];

};

};
}

