{self, ...}: {
  flake.nixosModules.desktop = {pkgs, ...}: let
    system = pkgs.stdenv.hostPlatform.system;
  in {
    imports = [
      self.nixosModules.pipewire
      self.nixosModules.librewolf
      self.nixosModules.xkb
      self.nixosModules.xdg
      self.nixosModules.gtk
      self.nixosModules.noctalia
    ];

    programs.niri = {
      enable = true;
      package = self.packages.${system}.niri;
    };

    services.udisks2.enable = true; # nautilus
    services.gvfs.enable = true; # nautilus
    services.gnome.localsearch.enable = true;
    services.gnome.tinysparql.enable = true;
    environment.systemPackages = [
      pkgs.nautilus

      pkgs.bibata-cursors
      self.packages.${system}.kitty
    ];

    services.gnome.gnome-keyring.enable = true;
    security.polkit.enable = true;

    persist.user.directories = [
      ".local/share/nautilus"
      ".config/nautilus"
      ".config/gtk-3.0"
      ".config/dconf"
      ".local/share/gvfs-metadata"
      ".cache/tracker3"
      ".local/share/flatpak/db"
      ".local/share/keyrings"
    ];
  };
}
