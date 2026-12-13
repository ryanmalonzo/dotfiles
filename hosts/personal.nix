{ username, ... }:
{
  networking.hostName = "Ryans-MacBook-Pro";

  homebrew = {
    onActivation.cleanup = "zap";
    casks = [ "protonvpn" ];
    masApps."HP Smart" = 1474276998; # HP: Print and Support
  };

  home-manager.users.${username}.imports = [ ../modules/home/personal.nix ];
}
