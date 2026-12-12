{ lib, pkgs, ... }:

{
  imports = [ ./themes.nix ];
  wayland.windowManager.labwc = {
    enable = true;
    autostart = [
      "systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP XDG_SESSION_TYPE"
      "systemctl --user restart waybar.service"
      "systemctl --user restart swayidle.service"
      "${lib.getExe pkgs.swaybg} -c 3b4252 &"
      "xfdesktop &"
    ];
    environment = [
      "QT_QPA_PLATFORMTHEME=qt6ct"
      "XCURSOR_THEME=graphite-dark-nord"
    ];
    rc = {
      core = {
        decoration = "server";
        gap = 4;
      };
      focus.followMouse = "yes";
      keyboard = {
        default = true;
        numlock = "yes";
        repeatDelay = 400;
        keybind = [
          {
            "@key" = "W-Return";
            action = {
              "@name" = "Execute";
              "@command" = "ghostty -e tmux";
            };
          }
          {
            "@key" = "W-d";
            action = {
              "@name" = "Execute";
              "@command" = "wofi -m -I --show drun";
            };
          }
          {
            "@key" = "C-S-Escape";
            action = {
              "@name" = "Execute";
              "@command" = "qps";
            };
          }
          {
            "@key" = "W-e";
            action = {
              "@name" = "Execute";
              "@command" = "thunar";
            };
          }
          {
            "@key" = "W-l";
            action = {
              "@name" = "Execute";
              "@command" = "${pkgs.gtklock}/bin/gtklock";
            };
          }
          {
            "@key" = "W-r";
            action = {
              "@name" = "Execute";
              "@command" = "wofi -m -I --show run";
            };
          }
          {
            "@key" = "W-j";
            action = {
              "@name" = "NextWindow";
            };
          }
          {
            "@key" = "W-k";
            action = {
              "@name" = "PreviousWindow";
            };
          }
          {
            "@key" = "W-1";
            action = {
              "@name" = "GoToDesktop";
              "@to" = "1";
            };
          }
          {
            "@key" = "W-2";
            action = {
              "@name" = "GoToDesktop";
              "@to" = "2";
            };
          }
          {
            "@key" = "W-3";
            action = {
              "@name" = "GoToDesktop";
              "@to" = "3";
            };
          }
          {
            "@key" = "W-4";
            action = {
              "@name" = "GoToDesktop";
              "@to" = "4";
            };
          }
          {
            "@key" = "W-5";
            action = {
              "@name" = "GoToDesktop";
              "@to" = "5";
            };
          }
          {
            "@key" = "W-6";
            action = {
              "@name" = "GoToDesktop";
              "@to" = "6";
            };
          }
          {
            "@key" = "W-7";
            action = {
              "@name" = "GoToDesktop";
              "@to" = "7";
            };
          }
          {
            "@key" = "W-8";
            action = {
              "@name" = "GoToDesktop";
              "@to" = "8";
            };
          }
          {
            "@key" = "W-9";
            action = {
              "@name" = "GoToDesktop";
              "@to" = "9";
            };
          }
          {
            "@key" = "W-S-1";
            action = {
              "@name" = "SendToDesktop";
              "@to" = "1";
              "@follow" = "no";
            };
          }
          {
            "@key" = "W-S-2";
            action = {
              "@name" = "SendToDesktop";
              "@to" = "2";
              "@follow" = "no";
            };
          }
          {
            "@key" = "W-S-3";
            action = {
              "@name" = "SendToDesktop";
              "@to" = "3";
              "@follow" = "no";
            };
          }
          {
            "@key" = "W-S-4";
            action = {
              "@name" = "SendToDesktop";
              "@to" = "4";
              "@follow" = "no";
            };
          }
          {
            "@key" = "W-S-5";
            action = {
              "@name" = "SendToDesktop";
              "@to" = "5";
              "@follow" = "no";
            };
          }
          {
            "@key" = "W-S-6";
            action = {
              "@name" = "SendToDesktop";
              "@to" = "6";
              "@follow" = "no";
            };
          }
          {
            "@key" = "W-S-7";
            action = {
              "@name" = "SendToDesktop";
              "@to" = "7";
              "@follow" = "no";
            };
          }
          {
            "@key" = "W-S-8";
            action = {
              "@name" = "SendToDesktop";
              "@to" = "8";
              "@follow" = "no";
            };
          }
          {
            "@key" = "W-S-9";
            action = {
              "@name" = "SendToDesktop";
              "@to" = "9";
              "@follow" = "no";
            };
          }
          {
            "@key" = "W-m";
            action = {
              "@name" = "ToggleMaximize";
            };
          }
        ];
      };
      mouse = {
        default = true;
        context = [
          {
            "@name" = "Root";
            mousebind = {
              "@button" = "Right";
              "@action" = "Press";
              action = {
                "@name" = "ShowMenu";
                "@menu" = "root-menu";
              };
            };
          }
          {
            "@name" = "Root";
            mousebind = {
              "@button" = "Left";
              "@action" = "Press";
            };
          }
          {
            "@name" = "Root";
            mousebind = {
              "@direction" = "Up";
              "@action" = "Scroll";
            };
          }
          {
            "@name" = "Root";
            mousebind = {
              "@direction" = "Down";
              "@action" = "Scroll";
            };
          }
        ];
      };
      desktops = {
        popupTime = 1000;
        names = {
          name = [
            "1"
            "2"
            "3"
            "4"
            "5"
            "6"
            "7"
            "8"
            "9"
          ];
        };
      };
    };
  };
}
