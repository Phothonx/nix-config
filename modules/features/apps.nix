{
  flake.nixosModules.apps = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      vlc
      loupe
      imv
      spotifast
      localsend
      ungoogled-chromium
      webcord-vencord
      wl-clipboard
      via
    ];

    persist.user.directories = [
      ".config/chromium"
      ".config/spotifast"
      ".local/share/spotifast"
      ".cache/spotifast"
      # session.json + credential-storage/ (sign-in state)
      ".local/state/spotifast"
      ".config/vlc"
      ".local/share/vlc"
      ".config/WebCord"
      ".config/localsend"
      ".config/Moonlight Game Streaming Project"
    ];

    persist.directories = [
      "/var/lib/tailscale"
    ];

    services.tailscale = {
      enable = true;
      openFirewall = true; # direct peer connections instead of relaying via DERP
    };

    hardware.uinput.enable = true;

    programs.moonlight-qt.enable = true;
    programs.moonlight-qt.capSysNice = true;
  };
}
