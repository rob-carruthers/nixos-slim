{ config, ... }:

let
  font = config.theme.font;
in
{
  programs.waybar = {
    enable = true;
    systemd.enable = true;

    settings = {
      mainBar = {
        height = 30;
        spacing = 4;
        "modules-left" = [
          "ext/workspaces"
          "wlr/taskbar"
        ];
        "modules-right" = [ "custom/pysomebar" ];
        "ext/workspaces" = {
          max-length = 20;
          on-click = "activate";
        };
        "wlr/taskbar" = {
          align = 0;
          justify = "left";
          format = "{icon} {title}";
          active-only = true;
          active-first = true;
          on-click = "activate";
        };
        "custom/pysomebar" = {
          format = "{text}";
          exec = "rm /run/user/1000/pysomebar.pid; nix develop /home/rob/code/pysomebar --command  /home/rob/code/pysomebar/.venv/bin/python  /home/rob/code/pysomebar/.venv/bin/pysomebar";
          tooltip = false;
        };
      };
    };

    style = ''
          * {
          border: none;
          border-radius: 0;
          font-family: "JetBrainsMonoNL Nerd Font Mono", "Font Awesome 6 Free";
          font-size: ${toString (font.size + 2)}px;
          min-height: 0;
          color: #ffffff;
      }

      window#waybar {
          background-color: rgba(43, 48, 59, 1.0);
          border-bottom: 3px solid rgba(100, 114, 125, 1.0);
          color: #ffffff;
          transition-property: background-color;
          transition-duration: .5s;
      }

      window#waybar.hidden {
          opacity: 0.2;
      }

      button {
          /* Use box-shadow instead of border so the text isn't offset */
          box-shadow: inset 0 -3px transparent;
          /* Avoid rounded borders under each button name */
          border: none;
          border-radius: 0;
      }

      button:hover {
          background: inherit;
          box-shadow: inset 0 -3px #ffffff;
      }

      /* you can set a style on hover for any module like this */
      #pulseaudio:hover {
          background-color: #a37800;
      }

      #workspaces button {
          padding: 0 5px;
          background-color: transparent;
          color: #ffffff;
      }

      #workspaces button:hover {
          background: rgba(0, 0, 0, 0.2);
      }

      #workspaces button.focused, #workspaces button.active {
          background-color: #64727D;
          box-shadow: inset 0 -3px #ffffff;
      }

      #workspaces button.urgent {
          background-color: #eb4d4b;
      }

      #mode {
          background-color: #64727D;
          box-shadow: inset 0 -3px #ffffff;
      }

      #custom-pysomebar {
          padding: 0 10px;
          color: #ffffff;
      }

      #window,
      #workspaces {
          margin: 0 4px;
      }

      #window {
          min-width: 200px;
      }

      /* If workspaces is the leftmost module, omit left margin */
      .modules-left > widget:first-child > #workspaces {
          margin-left: 0;
      }

      /* If workspaces is the rightmost module, omit right margin */
      .modules-right > widget:last-child > #workspaces {
          margin-right: 0;
      }

      @keyframes blink {
          to {
              background-color: #ffffff;
              color: #000000;
          }
      }

      label:focus {
          background-color: #000000;
      }


      #custom-pysomebar {
          min-width: 100px;
      }

    '';

  };

  systemd.user.services.waybar.Unit = {
    ConditionEnvironment = "WAYLAND_DISPLAY";
    StartLimitIntervalSec = 0;
  };
}
