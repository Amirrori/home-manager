{ config, pkgs, ... }:
    {
    #zsh
    programs.zsh = {
        enable = true;
        enableCompletion = true;
        autosuggestion.enable = true;
        syntaxHighlighting.enable = true;
        shellAliases = {
            ll = "ls -l";
            update = "sudo nixos-rebuild switch";
        };
        history.size = 5000;
        oh-my-zsh = {
            enable = true;
            plugins = [ "git sudo" ];
            custom = "$HOME/.oh-my-zsh/custom/";
            theme = "powerlevel10k/powerlevel10k";
        };
        zplug = {
            enable = true;
            plugins = [
                { name = "zsh-users/zsh-autosuggestions"; } # Simple plugin installation
                { name = "Aloxaf/fzf-tab";}
            ];
        };
        initContent = ''

        source ~/.p10k.zsh

        ''; 
    };
}

