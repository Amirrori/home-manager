{ config, pkgs, ... }:
    {
    home.file.".p10k.zsh".source = ./.p10k.zsh;
    #zsh
    programs.zsh = {
        # Enable zsh and options
        enable = true;
        enableCompletion = true;
        autosuggestion.enable = true;
        syntaxHighlighting.enable = true;
	shellAliases = {
    		systemupdate = "sudo nixos-rebuild switch --flake /home/shrewd/nixosconf#pluto --override-input local path:/home/shrewd/nixosconf/local";
  	};
        # Set history size
        history.size = 5000;
        # Enable omz and add plugins/themes
        oh-my-zsh = {
            enable = true;
            plugins = [ "git sudo command-not-found vi-mode" ];
            custom = "$HOME/.oh-my-zsh/custom/";
            theme = "powerlevel10k/powerlevel10k";
        };
        # Zplug plugin manager
        zplug = {
            enable = true;
            plugins = [
                { name = "zsh-users/zsh-autosuggestions"; } # Simple plugin installation
                { name = "Aloxaf/fzf-tab";}
            ];
        };
        # Add ~/.p10k.zsh
        initContent = ''

        source ~/.p10k.zsh

        ''; 
    };
}

