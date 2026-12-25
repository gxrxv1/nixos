
{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
  ];

  # Bootloader
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Networking
  networking.hostName = "omen-nixos";
  networking.networkmanager.enable = true;
  networking.firewall.enable = true;

  # Time and locale
  time.timeZone = "Asia/Kolkata";
  i18n.defaultLocale = "en_US.UTF-8";

  # Intel CPU
  hardware.cpu.intel.updateMicrocode =
    lib.mkDefault config.hardware.enableRedistributableFirmware;

  # Firmware
  hardware.enableRedistributableFirmware = true;

  # Graphics
  hardware.graphics.enable = true;

  services.xserver.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    open = true;
    modesetting.enable = true;
    nvidiaSettings = true;

    prime = {
      offload = {
        enable = true;
        enableOffloadCmd = true;
      };

      intelBusId = "PCI:0@0:2:0";
      nvidiaBusId = "PCI:1@0:0:0";
    };
  };

  # Hyprland
  programs.hyprland = {
  enable = true;
  withUWSM = true;
  xwayland.enable = true;
};

  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-hyprland
      xdg-desktop-portal-gtk
    ];
  };

  # Display manager
  services.displayManager.ly.enable = true;

  # Audio
  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # Disable legacy PulseAudio
  services.pulseaudio.enable = false;

  # Fish
  programs.fish.enable = true;
  users.defaultUserShell = pkgs.fish;

  # Users
  users.mutableUsers = true;

  users.users.gxrxv1 = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
      "video"
      "audio"
    ];
  };

  users.users.zygos = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
      "video"
      "audio"
    ];
  };

  # Basic utilities
  environment.systemPackages = with pkgs; [
    git
    vim
    wget
    curl
    kitty
    waybar
    rofi-wayland
    pciutils
  ];

  # Nix flakes
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # Enable SSH
  services.openssh.enable = true;

  # System version
  system.stateVersion = "26.11";
}
