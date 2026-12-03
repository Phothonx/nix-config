{self, ...}: {
  flake.nixosModules.librewolf = {pkgs, ...}: {
    environment.systemPackages = [self.packages.${pkgs.stdenv.hostPlatform.system}.librewolf];

    systemd.user.services.librewolf-chrome = {
      description = "Link LibreWolf chrome/ (userChrome.css) into every profile";
      wantedBy = ["default.target"];
      serviceConfig.Type = "oneshot";
      script = ''
        for p in "$HOME"/.config/librewolf/librewolf/*/; do
          [ -f "$p/prefs.js" ] || continue
          if [ -e "$p/chrome" ] && [ ! -L "$p/chrome" ]; then
            echo "skipping $p: chrome/ is a real directory"
            continue
          fi
          ln -sfn ${self.packages.${pkgs.stdenv.hostPlatform.system}.librewolf-chrome} "$p/chrome"
        done
      '';
    };

    xdg.mime.defaultApplications = {
      "x-scheme-handler/https" = "librewolf.desktop";
      "x-scheme-handler/http" = "librewolf.desktop";
      "text/html" = "librewolf.desktop";
    };

    environment.variables."BROWSER" = "librewolf";

    persist.user.directories = [
      ".config/librewolf"
      ".cache/librewolf"
    ];
  };
}
