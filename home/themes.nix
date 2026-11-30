{ pkgs, ... }:

{
  gtk = {
    enable = true;
    iconTheme = {
      name = "Memphis98";
      package = pkgs.memphis98;
    };
  };

  qt = {
    enable = true;
    platformTheme.name = "qtct";
    qt6ctSettings = {
      Appearance = {
        style = "Fusion";
        icon_theme = "Memphis98";
      };
    };
  };
}
