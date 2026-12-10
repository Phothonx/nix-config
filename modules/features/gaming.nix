{
  flake.nixosModules.gaming = {pkgs, ...}: {
    programs = {
      gamemode.enable = true;
      gamescope.enable = true;
      steam = {
        enable = true;
        package = pkgs.steam.override {extraEnv.MANGOHUD = true;};
        protontricks.enable = true;
        gamescopeSession.enable = true;
        extest.enable = true;
        extraCompatPackages = with pkgs; [proton-ge-bin];
      };
    };

    environment.systemPackages = [pkgs.mangohud];

    persist.user.directories = [
      ".local/share/Steam" # client, games (steamapps), Proton
      ".steam"
    ];
  };
}
