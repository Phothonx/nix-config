{
  flake.nixosModules.albion = {pkgs, ...}: let
    fhs-albion = pkgs.buildFHSEnv (pkgs.appimageTools.defaultFhsEnvArgs
      // {
        name = "fhs-albion";
        targetPkgs = pkgs:
          (pkgs.appimageTools.defaultFhsEnvArgs.targetPkgs pkgs)
          ++ (with pkgs; [
            krb5
            libxau
            libxdmcp
            zstd
            sqlite.out
            libgpg-error
          ]);
        profile = ''
          export FHS=1
          export QTWEBENGINE_CHROMIUM_FLAGS="--disable-gpu"
        '';
        runScript = "fish";
      });

    albion-online = pkgs.writeShellScriptBin "albion-online" ''
      exec ${fhs-albion}/bin/fhs-albion -c "$HOME/Games/albion-online/Albion-Online"
    '';
  in {
    # programs = {
    #   gamemode.enable = true;
    #   gamescope.enable = true;
    # };

    environment.systemPackages = [
      fhs-albion
      albion-online
    ];

    persist.user.directories = [
      ".local/share/applications"
      ".local/share/vulkan"
      ".config/unity3d/"
    ];
  };
}
