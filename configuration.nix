{ config, lib, pkgs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
    ];

  # Bootloader
  boot.loader = {
    grub = {
      enable = true;
      device = "nodev"; # "nodev" is used for UEFI
      efiSupport = true;
    };
    efi.canTouchEfiVariables = true;
  };

  # Hostname
  networking.hostName = "nixbtw";

  # Wifi
  networking.networkmanager.enable = true;

  # Timezone
  time.timeZone = "Europe/Paris";
  
  # Locale
  i18n.defaultLocale = "fr_FR.UTF-8";
  console = {
    keyMap = "fr"; 
  };

  # Sound
  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  # Bluetooth
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = false;
  };

  # User
  users.users.sharpnesse = {
    isNormalUser = true;
    extraGroups = [ "wheel" ]; 
    packages = with pkgs; [
      tree
    ];
  };

  # Packages
  environment.systemPackages = with pkgs; [
    neovim
    git
    github-cli
    github-desktop
    kitty
    firefox
  ];

  # Desktop environnement
  services = {
    displayManager.plasma-login-manager.enable = true;
    desktopManager.plasma6.enable = true;
  };

  environment.plasma6.excludePackages = with pkgs.kdePackages; [
    konsole
    elisa
    qrca

  ];

  system.stateVersion = "26.11"; # Did you read the comment?

}

