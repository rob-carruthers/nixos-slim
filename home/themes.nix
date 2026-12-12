{
  pkgs,
  lib,
  config,
  ...
}:

let
  font = config.theme.font;
in
{
  options.theme.font = {
    family = lib.mkOption {
      type = lib.types.str;
      default = "Noto Sans";
    };
    size = lib.mkOption {
      type = lib.types.numbers.positive;
      default = 10;
    };
  };

  config = {
    gtk = {
      enable = true;
      font = {
        name = font.family;
        size = font.size;
      };
      iconTheme = {
        name = "Papirus-Dark";
        package = pkgs.papirus-icon-theme;
      };
    };

    qt = {
      enable = true;
      platformTheme.name = "qtct";
      qt6ctSettings = {
        Appearance = {
          style = "Fusion";
          icon_theme = "Papirus-Dark";
        };
        Fonts = {
          general = ''"${font.family},${toString font.size},-1,5,400,0,0,0,0,0,0,0,0,0,0,1"'';
          fixed = ''"${font.family},${toString font.size},-1,5,400,0,0,0,0,0,0,0,0,0,0,1"'';
        };
      };
    };
  };
}
