{
  flake.nixosModules.syncthing = {config, ...}: let
    user = "nico";
    home = "/home/${user}";
  in {
    age.secrets.syncthing-gui-pw = {
      file = ../../../secrets/selfhosted/syncthing-gui-pw.age;
      owner = user;
    };

    services.syncthing = {
      enable = true;
      inherit user;
      group = "users";
      dataDir = "${home}/.local/share/syncthing";
      configDir = "${home}/.config/syncthing";
      openDefaultPorts = true; # 22000/tcp+udp (sync), 21027/udp (discovery)

      guiPasswordFile = config.age.secrets.syncthing-gui-pw.path;
      settings.gui.user = user;

      overrideDevices = false;
      overrideFolders = false;
    };

    persist.user.directories = [
      ".config/syncthing"
      ".local/share/syncthing"
    ];
  };
}
