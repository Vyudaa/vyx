{
  config,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    ./hardware.nix
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "vynix";
  networking.networkmanager.enable = true;

  time.timeZone = "America/Chicago";
  services.timesyncd.enable = false;

  i18n.defaultLocale = "en_US.UTF-8";

  programs.zsh.enable = true;
  documentation = {
    dev.enable = true;
    nixos.includeAllModules = true;
  };

  users.users.vynix = {
    isNormalUser = true;
    extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
    initialPassword = "nix";
    shell = pkgs.zsh;
    packages = with pkgs; [
      tree
      cowsay
      just
    ];
  };

  environment.systemPackages = with pkgs; [
    vim
    git
    ghostty
    man-pages
    man-pages-posix

  ];

  environment.sessionVariables = {
    "MANPAGER" = "nvim -c 'Man!'";
  };

  nix = {
    settings.experimental-features = [
      "nix-command"
      "flakes"
      "pipe-operators"
    ];
  };

  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
    withUWSM = true;
  };

  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "25.11"; # Did you read the comment?

}
