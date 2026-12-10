{ lib, pkgs, ... }:

{
  wayland.windowManager.labwc = {
    environment = [
      "XKB_DEFAULT_LAYOUT=gb"
      "WLR_DRM_DEVICES=/dev/dri/amd-igpu"
    ];
    rc = {
      libinput = {
        device = {
          "@category" = "touchpad";
          naturalScroll = "yes";
        };
      };
      keyboard = {
        keybind = [
          {
            "@key" = "XF86_MonBrightnessUp";
            "@allowWhenLocked" = "yes";
            action = {
              "@name" = "Execute";
              "@command" = "${lib.getExe pkgs.brightnessctl} set +5%";
            };
          }
          {
            "@key" = "XF86_MonBrightnessDown";
            "@allowWhenLocked" = "yes";
            action = {
              "@name" = "Execute";
              "@command" = "${lib.getExe pkgs.brightnessctl} set 5%-";
            };
          }
          {
            "@key" = "XF86_AudioRaiseVolume";
            "@allowWhenLocked" = "yes";
            action = {
              "@name" = "Execute";
              "@command" = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+ -l 1.0";
            };
          }
          {
            "@key" = "XF86_AudioLowerVolume";
            "@allowWhenLocked" = "yes";
            action = {
              "@name" = "Execute";
              "@command" = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-";
            };
          }
          {
            "@key" = "XF86_AudioMute";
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
