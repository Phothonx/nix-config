{
  flake.nixosModules.printing = {
    services.avahi = {
      enable = true;
      nssmdns4 = true;
      openFirewall = true;
    };

    services.printing.enable = true;

    services.ipp-usb.enable = true;
  };
}
