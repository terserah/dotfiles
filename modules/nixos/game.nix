{ pkgs, ... }:
let
  # Heroic jalan di FHS sandbox, jadi gamescope & mangohud harus ikut dimasukkan
  # ke extraPkgs biar kebaca dari dalam Heroic.
  heroic-gaming = pkgs.heroic.override {
    extraPkgs =
      p:
      with p;
      [
        gamescope
        mangohud
      ];
  };
in
{
  programs.steam = {
    enable = true;
  };
  programs.gamemode.enable = true;
  programs.gamescope.enable = true;

  environment.systemPackages = with pkgs; [
    heroic-gaming
    mangohud
  ];

  # Catatan setting Heroic untuk GTA V (biar gak lupa kalau install ulang):
  # - Gamescope: ON
  # - Game Resolution: 1280x800
  # - Upscaled Resolution: 1920x1200
  # - Upscale Filter: FSR
  # - Frame Limit: 60 (opsional)
  # - GameMode: ON
  # - MangoHud: ON
}
