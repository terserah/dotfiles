{ pkgs, ... }:
{
  home.packages = with pkgs; [
    android-studio
    datagrip
    vscode
    nautilus
    mpv
    pandoc
    # scheme-small + paket untuk code block dan inline code di PDF.
    # fancyhdr/fancyvrb dipakai presentation.tex (running-header).
    (texliveSmall.withPackages (ps: [
      ps.tcolorbox
      ps.pdfcol
      ps.fvextra
      ps.float
      ps.lua-ul
      ps.luacolor
      ps.lualatex-math
      ps.selnolig
      ps.fancyhdr
      ps.fancyvrb
    ]))
    loupe
    libreoffice
    unzip
    p7zip
    jdk
    jq
    wl-mirror 
    nodejs
  ];
  
}
