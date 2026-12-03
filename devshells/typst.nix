{
  perSystem = {pkgs, ...}: {
    devShells.typst = pkgs.mkShell {
      packages = with pkgs; [
        latexrun
        (aspellWithDicts (dicts: with dicts; [fr en]))
        typst
      ];
    };
  };
}
