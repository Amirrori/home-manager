{ pkgs, ... }:

{

	
	gtk = {
		
		enable = true;
			
			theme = {
				
				name = "Tokyonight-Dark";
				package = pkgs.tokyo-night-gtk.override {
					tweakVariants = [ "outline" ];
				};
			
			};
			
			iconTheme = {
				
				name = "Tokyonight-Dark";

			};

	};
	
	

	dconf.settings = {
		"org/gnome/desktop/wm/preferences" = {
			button-layout = "icon:";
		};
	};

	home.sessionVariables = {
		GTK_THEME = "Tokyonight-Dark";
		QT_WAYLAND_DISABLE_WINDOWDECORATION = "1";
	};


}

