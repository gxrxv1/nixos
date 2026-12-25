{ config, pkgs, inputs, username, ... }:

let
  dots = inputs.caelestia-dots;
in
{
  imports = [
    inputs.caelestia-shell.homeManagerModules.default
  ];

  home.username = username;
  home.homeDirectory = "/home/${username}";

  # Match your system.stateVersion (check with: grep stateVersion /etc/nixos/configuration.nix)
  home.stateVersion = "25.05";

  programs.home-manager.enable = true;

  # ---------------------------------------------------------------------------
  # 1. Caelestia Shell & CLI
  # ---------------------------------------------------------------------------
  programs.caelestia = {
    enable = true;

    # Keep false if Hyprland autostarts `caelestia shell -d` (default in caelestia-dots)
    systemd = {
      enable = false;
      target = "graphical-session.target";
    };

    cli = {
      enable = true;
      settings = {
        theme = {
          enableTerm = true;
          enableHypr = true;
          enableGtk = true;
          enableQt = true;
          enableBtop = true;
          enableFuzzel = true;
        };
      };
    };

    # Leave `settings` unset if you want to edit ~/.config/caelestia/shell.json via the GUI.
  };

  # ---------------------------------------------------------------------------
  # 2. Packages Expected by Caelestia Dotfiles & CLI
  # ---------------------------------------------------------------------------
  home.packages = with pkgs; [
    # Core apps configured by caelestia-dots
    foot
    fish
    eza
    starship
    btop
    fastfetch
    fuzzel
    micro
    xfce.thunar

    # Utilities used by caelestia-cli & Hyprland keybinds
    jq
    wl-clipboard
    cliphist
    hyprpicker
    swappy
    ffmpeg
    xdg-utils
    dart-sass
    brightnessctl
    ddcutil

    # GTK / Qt theming & QML runtime support
    adw-gtk3
    papirus-icon-theme
    kdePackages.qt6ct
    kdePackages.qtmultimedia
    kdePackages.qtsvg
    libsForQt5.qt5ct
  ];

  # ---------------------------------------------------------------------------
  # 3. Link Upstream Caelestia Dotfiles into ~/.config
  # Note: Only btop/btop.conf is linked so ~/.config/btop/themes remains writable
  # for `caelestia scheme set`. GTK/Qt theme targets are also left writable.
  # ---------------------------------------------------------------------------
  xdg.configFile = {
    "hypr".source = "${dots}/hypr";
    "foot".source = "${dots}/foot";
    "fish".source = "${dots}/fish";
    "fastfetch".source = "${dots}/fastfetch";
    "btop/btop.conf".source = "${dots}/btop/btop.conf";
    "starship.toml".source = "${dots}/starship.toml";
  };
}
