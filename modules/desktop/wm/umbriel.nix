{
  dotnix,
  inputs,
  ...
}:
{
  flake-file.inputs = {
    umbriel = {
      url = "github:noctalia-dev/umbriel/cachix";
    };

    xdg-desktop-portal-umbriel = {
      url = "github:noctalia-dev/xdg-desktop-portal-umbriel/cachix";
    };
  };

  dotnix.umbriel = {
    includes = with dotnix; [
      noctalia
      vicinae
      # screenshot
    ];
    homeManager = { pkgs, ... }: {
      imports = [
        inputs.umbriel.homeModules.default
      ];
      programs.umbriel = {
        enable = true;
        settings = {
          environment.QT_QPA_PLATFORMTHEME = "qtengine";
          animation = {
            curve = "easeout";
            duration_ms = 250;
            enabled = true;
            scratchpad = {
              blur = true;
              enabled = true;
            };
            windows_in = {
              duration_ms = 150;
              style = "slide";
            };
            windows_out = {
              duration_ms = 150;
              style = "slide";
            };
          };
          appearance = {
            blur = {
              enabled = true;
              noise = 0.02;
              optimized = false;
              passes = 2;
              radius = 3;
              saturation = 1.0;
            };
            border_width = 2;
            corner_radius = 8;
            prefer_no_csd = true;
          };
          drm.ignored_pci_addresses = [
            "0000:01:00.0"
          ];
          general = {
            autostart = [
              "noctalia"
              "vicinae server"
              "valent --gapplication-service"
              "snappy-switcher --daemon"
            ];
            focus_on_activate = true;
            honor_restored_maximize = true;
            mod_key = "Super";
            show_cheatsheet = false;
            xwayland = true;
          };
          hot_corners.top_left = {
            action = "overview-toggle";
            delay_ms = 0;
            enabled = true;
          };
          include.optional.files = [
            "noctalia.toml"
            "outputs.toml"
            "noctalia-shaders.toml"
          ];
          input = {
            keyboard = {
              repeat_delay = 300;
              repeat_rate = 35;
            };
            middle_click_paste = true;
            touchpad = {
              natural_scroll = true;
              tap = true;
            };
          };
          keybinds = {
            "Alt+Space" = "spawn vicinae toggle";
            "Alt+Tab" = {
              action = "spawn noctalia msg window-switcher hold";
              repeat = false;
            };
            "Mod+Alt+Down" = {
              action = "spawn playerctl play-pause";
              allow_when_locked = true;
            };
            "Mod+Alt+Left" = {
              action = "spawn playerctl previous";
              allow_when_locked = true;
            };
            "Mod+Alt+Right" = {
              action = "spawn playerctl next";
              allow_when_locked = true;
            };
            "Mod+Alt+Up" = {
              action = "spawn playerctl play-pause";
              allow_when_locked = true;
            };
            "Mod+B" = "spawn zen-beta";
            "Mod+Ctrl+Down" = "window-move-or-workspace-down";
            "Mod+Ctrl+F" = "window-toggle-maximize-to-edges";
            "Mod+Ctrl+H" = "window-move-or-output-left";
            "Mod+Ctrl+J" = "window-move-or-workspace-down";
            "Mod+Ctrl+K" = "window-move-or-workspace-up";
            "Mod+Ctrl+L" = "window-move-or-output-right";
            "Mod+Ctrl+Left" = "window-move-or-output-left";
            "Mod+Ctrl+Right" = "window-move-or-output-right";
            "Mod+Ctrl+Shift+WheelDown" = "window-move-or-output-right";
            "Mod+Ctrl+Shift+WheelUp" = "window-move-or-output-left";
            "Mod+Ctrl+Up" = "window-move-or-workspace-up";
            "Mod+Ctrl+V" = "window-toggle-floating";
            "Mod+Ctrl+WheelDown" = "window-move-or-workspace-down";
            "Mod+Ctrl+WheelUp" = "window-move-or-workspace-up";
            "Mod+Down" = "window-focus-or-workspace-down";
            "Mod+E" = "spawn luciole";
            "Mod+F" = "window-toggle-maximize";
            "Mod+H" = "window-focus-or-output-left";
            "Mod+J" = "window-focus-or-workspace-down";
            "Mod+K" = "window-focus-or-workspace-up";
            "Mod+L" = "window-focus-or-output-right";
            "Mod+Left" = "window-focus-or-output-left";
            "Mod+O" = "overview-toggle";
            "Mod+P" = "window-toggle-pinned";
            "Mod+Period" = "spawn vicinae deeplink vicinae://launch/core/search-emojis";
            "Mod+Print" = "spawn noctalia msg screenshot-fullscreen";
            "Mod+Q" = "window-close";
            "Mod+R" = "window-cycle-primary-extent";
            "Mod+Return" = "spawn kitty";
            "Mod+Right" = "window-focus-or-output-right";
            "Mod+S" = "scratchpad-toggle";
            "Mod+Shift+F" = "window-toggle-fullscreen";
            "Mod+Shift+R" = "window-cycle-secondary-extent";
            "Mod+Shift+S" = "window-toggle-scratchpad";
            "Mod+Shift+V" = "window-focus-switch-floating";
            "Mod+Shift+WheelDown" = "window-focus-or-output-right";
            "Mod+Shift+WheelUp" = "window-focus-or-output-left";
            "Mod+Space" = "spawn vicinae toggle";
            "Mod+Tab" = "scratchpad-focus-next";
            "Mod+Up" = "window-focus-or-workspace-up";
            "Mod+V" = "spawn vicinae deeplink vicinae://launch/clipboard/history";
            "Mod+WheelDown" = {
              action = "window-focus-or-workspace-down";
              cooldown_ms = 150;
            };
            "Mod+WheelUp" = {
              action = "window-focus-or-workspace-up";
              cooldown_ms = 150;
            };
            "Mod+Z" = "spawn zeditor";
            "Print" = "spawn noctalia msg screenshot-region";
            "XF86AudioLowerVolume" = {
              action = "spawn noctalia msg volume-down 3";
              allow_when_locked = true;
            };
            "XF86AudioMicMute" = {
              action = "spawn noctalia msg mic-mute";
              allow_when_locked = true;
            };
            "XF86AudioMute" = {
              action = "spawn noctalia msg volume-mute";
              allow_when_locked = true;
            };
            "XF86AudioNext" = {
              action = "spawn playerctl next";
              allow_when_locked = true;
            };
            "XF86AudioPlay" = {
              action = "spawn playerctl play-pause";
              allow_when_locked = true;
            };
            "XF86AudioPrev" = {
              action = "spawn playerctl previous";
              allow_when_locked = true;
            };
            "XF86AudioRaiseVolume" = {
              action = "spawn noctalia msg volume-up 3";
              allow_when_locked = true;
            };
            "XF86AudioStop" = {
              action = "spawn playerctl stop";
              allow_when_locked = true;
            };
            "XF86MonBrightnessDown" = {
              action = "spawn noctalia msg brightness-down 10";
              allow_when_locked = true;
            };
            "XF86MonBrightnessUp" = {
              action = "spawn noctalia msg brightness-up 10";
              allow_when_locked = true;
            };
          };
          layer_rule = [
            {
              blur = true;
              blur_ignore_alpha = 0.5;
              blur_optimized = false;
              match.namespace = "^noctalia-(bar-[^\"]+|notification|dock|panel|attached-panel|osd)$";
            }
            {
              blur = true;
              blur_ignore_alpha = 0.5;
              blur_optimized = false;
              match.namespace = "^vicinae$";
            }
            {
              blur = true;
              blur_ignore_alpha = 0.01;
              blur_optimized = false;
              match.namespace = "snappy-switcher";
            }
          ];
          layout = {
            extent_presets = [
              0.333
              0.5
              0.667
              1.0
            ];
            gap = 8;
            mode = "scrolling";
            scrolling = {
              center_focused = "on_overflow";
              center_underfull_strip = true;
              default_extent_fraction = 0.5;
            };
          };
          overview.workspace_wallpaper = true;
          window_rule = [
            {
              blur = true;
              blur_optimized = false;
            }
            {
              default_maximize = true;
              match.is_alone = true;
            }
            {
              default_maximize_to_edges = true;
              match.app_id = "^zen-beta$";
            }
            {
              default_maximize_to_edges = true;
              match.app_id = "^Thorium-browser$";
            }
            {
              default_maximize_to_edges = true;
              match.app_id = "^dev.zed.Zed$";
            }
            {
              default_maximize_to_edges = true;
              match.app_id = "^Ferdium$";
            }
            {
              default_fullscreen = true;
              match.title = "^Wuthering Waves  $";
            }
            {
              default_floating = true;
              default_floating_size = {
                height = 0.4;
                width = 0.15;
              };
              default_pinned = true;
              default_position = {
                anchor = "bottom_right";
                x = 30;
                y = 30;
              };
              match.title = "WhatsApp call";
            }
            {
              default_floating = true;
              default_floating_size = {
                height = 0.2;
                width = 0.2;
              };
              default_maximize = false;
              default_maximize_to_edges = false;
              default_pinned = true;
              default_position = {
                anchor = "bottom_right";
                x = 30;
                y = 30;
              };
              match.title = "^(Picture-in-Picture|Picture in picture)$";
            }
            {
              default_floating = true;
              default_floating_size = {
                height = 0.75;
                width = 0.25;
              };
              default_maximize = false;
              default_maximize_to_edges = false;
              default_position = {
                anchor = "top_right";
                x = 30;
                y = 30;
              };
              match.title = "Extension: ";
            }
            {
              default_floating = true;
              default_floating_size_px = {
                height = 800;
                width = 600;
              };
              match.app_id = "^dev.noctalia.UmbrielSharePicker$";
            }
          ];
          workspaces = {
            back_and_forth = false;
            empty_above = true;
          };
        };
      };
      nixpkgs.overlays = [
        inputs.umbriel.overlays.default
        inputs.xdg-desktop-portal-umbriel.overlays.default
      ];
      xdg.portal = {
        config = {
          common = {
            default = [
              "umbriel"
              "gtk"
            ];
            "org.freedesktop.impl.portal.FileChooser" = [
              "luciole"
              "gnome"
              "gtk"
            ];
          };
        };
        extraPortals = with pkgs; [
          xdg-desktop-portal-umbriel
          xdg-desktop-portal-gtk
        ];
      };
    };
    nixos = { pkgs, ... }: {
      imports = [
        inputs.umbriel.nixosModules.default
      ];
      environment.systemPackages = with pkgs; [
        xdg-desktop-portal-umbriel
      ];
      programs.umbriel.enable = true;
      nix.settings = {
        extra-substituters = [ "https://noctalia.cachix.org" ];
        extra-trusted-public-keys = [ "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=" ];
      };
      nixpkgs.overlays = [
        inputs.umbriel.overlays.default
        inputs.xdg-desktop-portal-umbriel.overlays.default
      ];
    };
  };
}
