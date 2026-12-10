{inputs, ...}: {
  perSystem = {pkgs, ...}: {
    packages.yazi = inputs.wrappers.wrappers.yazi.wrap {
      inherit pkgs;
      settings.keymap.mgr.prepend_keymap = [
        {
          on = "d";
          run = "remove --permanently";
          desc = "Delete selected files permanently";
        }
      ];
    };
  };
}
