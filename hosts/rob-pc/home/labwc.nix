{ lib, pkgs, ... }:

{
  wayland.windowManager.labwc = {
    autostart = [
      "${lib.getExe pkgs.kanshi} &"
      "swaybg -c 3b4252 &"
    ];
    environment = [
      "XKB_DEFAULT_LAYOUT=us"
    ];
    rc = {
      keyboard = {
        keybind = [
          {
            "@key" = "C-S-W-a";
            "@allowWhenLocked" = "yes";
            action = {
              "@name" = "Execute";
              "@command" = "mpc prev";
            };
          }
          {
            "@key" = "C-S-W-b";
            "@allowWhenLocked" = "yes";
            action = {
              "@name" = "Execute";
              "@command" = "mpc toggle";
            };
          }
          {
            "@key" = "C-S-W-c";
            "@allowWhenLocked" = "yes";
            action = {
              "@name" = "Execute";
              "@command" = "mpc next";
            };
          }
          {
            "@key" = "C-S-W-e";
            action = {
              "@name" = "Execute";
              "@command" = "cantata";
            };
          }
          {
            "@key" = "C-S-W-o";
            "@allowWhenLocked" = "yes";
            action = {
              "@name" = "Execute";
              "@command" = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 2%+ -l 1.0";
            };
          }
          {
            "@key" = "C-S-W-m";
            "@allowWhenLocked" = "yes";
            action = {
              "@name" = "Execute";
              "@command" = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 2%-";
            };
          }
          {
            "@key" = "C-S-W-n";
            "@allowWhenLocked" = "yes";
            action = {
              "@name" = "Execute";
              "@command" = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
            };
          }
        ];
      };
    };
  };
}
