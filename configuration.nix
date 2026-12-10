{ config, lib, pkgs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
    ];

  # Bootloader
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.editor = false;
  boot.loader.systemd-boot.configurationLimit = 5;

  # Nix Storage Optimisation
  nix = {
    gc.automatic = true;
    gc.dates = "weekly";
    gc.options = "--delete-older-than 14d";
    optimise.automatic = true;

  };


  # Hostname
  networking.hostName = "nixbtw";

  # Wifi
  networking.networkmanager.enable = true;

  # Timezone
  time.timeZone = "Europe/Paris";
  
  # Locale and Keyboard Layout
  i18n.defaultLocale = "fr_FR.UTF-8";
  services.xserver.xkb.layout = "fr";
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
    shell = pkgs.fish;
    extraGroups = [ "wheel" ]; 
    packages = with pkgs; [
      tree
    ];
  };

  # Packages
  nixpkgs.config.allowUnfree = true;

  programs.fish.enable = true;
  environment.systemPackages = with pkgs; [
    zoxide
    fzf
    neovim
    git
    github-cli
    fastfetch
    firefox
  ];

  # Desktop Environnement
  services = {
    displayManager.gdm.enable = true;
    desktopManager.gnome.enable = true;
  };

  environment.gnome.excludePackages = with pkgs; [
    epiphany
    seahorse
    simple-scan
    gnome-tour
    gnome-music
    gnome-contacts
    gnome-calendar
    gnome-connections
  ];

  

  system.stateVersion = "26.11"; # Did you read the comment?

}

