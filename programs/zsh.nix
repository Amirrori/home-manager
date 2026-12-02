{ config, pkgs, ... }:
    {
    home.file.".p10k.zsh".source = ./.p10k.zsh;
    #zsh
    programs.zsh = {
        # Enable zsh and options
        enable = true;
        # enableCompletion = true;
        autosuggestion.enable = true;
        syntaxHighlighting.enable = true;
	shellAliases = {
    		update-hyprland = "sudo nixos-rebuild switch --flake /home/shrewd/nixosconf#pluto --override-input local path:/home/shrewd/nixosconf/local";
            update-kde = "sudo nixos-rebuild switch --flake /home/shrewd/nixosconf#pluto-kde --override-input local path:/home/shrewd/nixosconf/local";
  	};
        # Set history size
        history.size = 5000;
        # Enable omz and add plugins/themes
        oh-my-zsh = {
            enable = true;
            plugins = [ "git" "sudo" "vi-mode" ];
            # theme = "powerlevel10k/powerlevel10k";
        };
        plugins = [
            { name = "powerlevel10k"; src = pkgs.zsh-powerlevel10k; file = "share/zsh-powerlevel10k/powerlevel10k.zsh-theme"; }
        ];
        # # Zplug plugin manager
        # zplug = {
        #     enable = true;
        #     plugins = [
        #         { name = "zsh-users/zsh-autosuggestions"; } # Simple plugin installation
        #         { name = "Aloxaf/fzf-tab";}
        #     ];
        # };
        # Add ~/.p10k.zsh
        initContent = ''
        source ${pkgs.zsh-fzf-tab}/share/fzf-tab/fzf-tab.plugin.zsh
        source ~/.p10k.zsh

        ''; 
    };
}

