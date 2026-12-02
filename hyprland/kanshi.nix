{ lib, ... }:

{

	services.kanshi = {
	enable = true;
	settings = [
		{
			profile.name = "laptop";
			profile.outputs = [
				{
					criteria = "eDP-1";
					mode = "1920x1200@60Hz";
					scale = 1.0;
					status = "enable";
				}
			];
		}
        {
            profile.name = "docked";
            profile.outputs = [
                {
                    criteria = "eDP-1"; 
                    position = "1920,0";
                    status = "enable";
                }
                {
                    criteria = "*";
                    position = "0,0";
                    status = "enable";
                }
            ];
        }
	];
	};
}
