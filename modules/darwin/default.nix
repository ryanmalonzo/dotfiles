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

  system = {
    primaryUser = username;
    stateVersion = 6;
    startup.chime = false;
  };

  nix.enable = false;
  nixpkgs.overlays = [
    (_: prev: {
      direnv = prev.direnv.overrideAttrs (_: {
        doCheck = false;
      });
    })
  ];
  nixpkgs.config.allowUnfree = true;
  security.pam.services.sudo_local.touchIdAuth = true;
  users.users.${username}.home = "/Users/${username}";

  networking.computerName = config.networking.hostName;
  time.timeZone = "Europe/Paris";

  programs.zsh.enable = true;

  power.restartAfterFreeze = true;

  fonts.packages = [ pkgs.maple-mono.NF ];
}
