{ pkgs, ... }:
{
  imports = [
    ./settings.nix
    ./plugins.nix
    ./lsp.nix
    ./keymaps.nix
    ./md-to-pdf
  ];

  programs.nixvim = {
    enable = true;
    defaultEditor = true;

    # Pakai pkgs dari Home Manager supaya tidak ada instance nixpkgs kedua.
    nixpkgs.useGlobalPackages = true;

    extraPackages = with pkgs; [
      fd
      neovim-remote
      nixfmt
      ripgrep
      stylua
      wl-clipboard
    ];
  };
}
