{ ... }: {
  programs.kitty = {
    enable = true;
    themeFile = "Catppuccin-Mocha";
    shellIntegration.mode = "no-rc no-sudo";
    keybindings."f1" = "close_window_with_no_confirmation ignore-shell";
    settings = {
        copy_on_select = "clipboard";
        enable_audio_bell = false;
        window_padding_width = 5;
    };
  };

}
