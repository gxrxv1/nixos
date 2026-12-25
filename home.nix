{ inputs, ... }:
{
  imports = [
    inputs.caelestia-shell.homeManagerModules.default
  ];

  programs.caelestia = {
    enable = true;
    cli.enable = true; # Adds the `caelestia` command to your PATH

    systemd = {
      enable = false; # Set to true to autostart via systemd instead of Hyprland
      target = "graphical-session.target";
    };

    # Optional: configure ~/.config/caelestia/shell.json declaratively
    # settings = {
    #   bar.persistent = false;
    # };
  };
}
