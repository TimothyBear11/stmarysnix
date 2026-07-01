{ config, pkgs, ... }:

{
  imports = [ ./hardware-configuration.nix ];

  # Use the systemd-boot EFI boot loader
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "church-media-pc";
  networking.networkmanager.enable = true;

  time.timeZone = "America/New_York"; # Adjust to your timezone!

  # Enable KDE Plasma 6 & SDDM Display Manager
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

  # Auto-login the media user so volunteers don't need a password on boot
  services.displayManager.autoLogin = {
    enable = true;
    user = "media";
  };

  # Define the media user account
  users.users.media = {
    isNormalUser = true;
    description = "Church Media Desk";
    extraGroups = [
      "networkmanager"
      "wheel"
      "video"
      "audio"
    ];
    # You can set an initial password here if needed, or do it via `passwd`
  };

  # The exact tools they need—rock solid from the stable channel
  environment.systemPackages = [
    pkgs.obs-studio
    pkgs.openswitcher
    pkgs.kitty # A reliable terminal just in case you ever need to SSH/remote in
    pkgs.floorp-bin
  ];

  # Weekly auto-upgrades to keep things safe without breaking Sunday morning
  system.autoUpgrade = {
    enable = true;
    dates = "Thu 04:00";
  };

  system.stateVersion = "25.11";
}
