{ ... }:
{
  programs.nixvim = {
    globals = {
      mapleader = ";";
      maplocalleader = "\\";
    };

    opts = {
      number = true;
      relativenumber = true;

      shiftwidth = 2;
      tabstop = 2;
      softtabstop = 2;
      expandtab = true;
      smartindent = true;

      termguicolors = true;
      signcolumn = "yes";
      cursorline = true;

      ignorecase = true;
      smartcase = true;
      incsearch = true;
      hlsearch = true;

      splitright = true;
      splitbelow = true;
      scrolloff = 8;
      wrap = false;

      # Buka semua lipatan secara default (ala LazyVim).
      # Tanpa ini, treesitter folding (foldmethod=expr) membuat
      # semua fold tertutup saat file dibuka (foldlevel default 0).
      foldlevel = 99;

      updatetime = 250;
      timeoutlen = 300;

      clipboard = "unnamedplus";
      mouse = "a";
      undofile = true;
      swapfile = false;
    };

    # Markdown enak dibaca kalau di-wrap; jangan aktifkan spell karena teks Indonesia.
    autoCmd = [
      {
        event = "FileType";
        pattern = "markdown";
        command = "setlocal wrap linebreak";
        desc = "Wrap Markdown text";
      }
    ];

    colorschemes.tokyonight = {
      enable = true;
      settings = {
        transparent = true;
        styles = {
          sidebars = "transparent";
          floats = "transparent";
        };
      };
    };
    colorscheme = "tokyonight";
  };
}
