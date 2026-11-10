{ lib, inputs, ... }:
{
  imports = [
    inputs.nixvim.homeModules.nixvim
  ];

  programs.nixvim = {
    enable = true;

    colorschemes.catppuccin.enable = true;

    plugins = {
      lsp = {
        enable = true;
        servers.verible.enable = true;
      };
      cmp = {
            enable = true;

            autoEnableSources = true;
            settings = {
                sources = [
                    { name = "nvim_lsp"; }
                    { name = "path"; }
                    { name = "buffer"; }
                ];
                mapping = {
                    "<C-Space>" = "cmp.mapping.complete()";
                    "<CR>" = "cmp.mapping.confirm({ select = true})";
                    "<Tab>" = "cmp.mapping.select_next_item()";
                    "<S-Tab>" = "cmp.mapping.select_prev_item()";
                };
            };
        };
      
      lualine.enable = true;
      treesitter = {
        enable = true;
        settings.highlight.enable = true;

      };
      telescope.enable = true;
      comment.enable = true;
      web-devicons.enable = true;
      neoscroll.enable = true;
      nvim-autopairs.enable = true;
      mini-files.enable = true;
    };

    opts = {
      mouse = "a";

      syntax = "on";

      autoindent = true;
      expandtab = true;
      shiftround = true;
      shiftwidth = 4;
      smarttab = true;
      tabstop = 4;
      softtabstop = 4;

      hlsearch = true;
      ignorecase = true;
      incsearch = true;
      smartcase = true;
      showmatch = true;

      linebreak = true;
      scrolloff = 1;
      sidescrolloff = 5;
      wrap = true;

      number = true;
      relativenumber = true;
      title = true;

      autoread = true;
      backspace = "indent,eol,start";
      confirm = true;

      backup = false;
      swapfile = false;
      modeline = false;

      history = 1000;

      directory = "~/.cache/nvim";
    };

    keymaps = [
      {
        mode = "i";
        key = "jk";
        action = "<Esc>";
      }
      {
        mode = "n";
        key = ";";
        action = ":";
      }
      {
        mode = "v";
        key = ";";
        action = ":";
      }
      {
        mode = "n";
        key = "<Tab>";
        action = ":next<CR>";
      }
      {
        mode = "n";
        key = "<S-Tab>";
        action = ":Next<CR>";
      }
    ];

    extraConfigVim = ''
      filetype on
      autocmd BufNewFile,BufRead *.v set filetype=verilog
      autocmd BufNewFile,BufRead *.vh set filetype=verilog
      autocmd BufNewFile,BufRead *.sv set filetype=systemverilog
      autocmd BufNewFile,BufRead *.svh set filetype=systemverilog


      if exists("&smoothscroll")
        set smoothscroll
      endif
    '';
  };
}
