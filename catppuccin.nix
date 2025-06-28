{ pkgs, inputs, ... }:

{

	
	gtk = {
		
		enable = true;
			
			theme = {
				
				name = "catppuccin-mocha-blue-compact";
				package = pkgs.catppuccin-gtk.override {
					accents = [ "blue" ];
					variant = "mocha";
					size = "compact";
				};
			
			};
			
			iconTheme = {
				name = "Colloid-Catppuccin-Dark";
				package = pkgs.colloid-icon-theme.override {
						#colorVariants = ["blue"];
						schemeVariants = ["catppuccin"];
					};
				};
			
	};
	
	home.packages = with pkgs; [
    (catppuccin-kvantum.override {
      accent = "blue";
      variant = "mocha";
    })
    libsForQt5.qtstyleplugin-kvantum
    libsForQt5.qt5ct
    papirus-folders
  ];

	dconf.settings = {
		"org/gnome/desktop/wm/preferences" = {
			button-layout = "icon:";
		};
	};

	home.sessionVariables = {
		GTK_THEME = "catppuccin-mocha-blue-compact";
		QT_WAYLAND_DISABLE_WINDOWDECORATION = "1";
	};

	  qt = {
    enable = true;
    platformTheme.name = "qtct";
    style.name = "kvantum";
  };

  xdg.configFile."Kvantum/kvantum.kvconfig".source = (pkgs.formats.ini { }).generate "kvantum.kvconfig" {
    General.theme = "Catppuccin-Macchiato-Blue";
  };

}
