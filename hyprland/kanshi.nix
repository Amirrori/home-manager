{ lib, ... }:

{

	services.kanshi = {
	enable = true;
	settings = [
		{
			profile.name = "undocked";
			profile.outputs = [
				{
					criteria = "HDMI-A-2";
					mode = "1920x1080@60Hz";
					scale = 1.0;
					status = "enable";
				}
			];
			profile.exec  = "swww img /home/shrewd/Pictures/Firefox_wallpaper.png";
		}
		];
	};

}
