{
  config,
  pkgs,
  username,
  ...
}:
{
  imports = [
    ./defaults.nix
    ./home-manager.nix
    ./homebrew.nix
  ];

  nix.enable = false;
  nixpkgs.overlays = [
    (_: prev: {
      direnv = prev.direnv.overrideAttrs (_: {
        doCheck = false;
      });
    })
  ];
  system.primaryUser = username;
  system.stateVersion = 6;
  nixpkgs.config.allowUnfree = true;
  security.pam.services.sudo_local.touchIdAuth = true;
  users.users.${username}.home = "/Users/${username}";

  networking.computerName = config.networking.hostName;
  time.timeZone = "Europe/Paris";

  programs.zsh.enable = true;

  system.startup.chime = false;
  power.restartAfterFreeze = true;

  fonts.packages = [ pkgs.maple-mono.NF ];
}
