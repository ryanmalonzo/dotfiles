{ username, ... }:
{
  networking.hostName = "Ryans-MacBook-Pro";

  homebrew = {
    # Nothing outside this repository is installed on this machine, so
    # whatever is not declared gets removed.
    onActivation.cleanup = "zap";
    casks = [ "protonvpn" ];
    masApps."HP Smart" = 1474276998; # HP: Print and Support
  };

  home-manager.users.${username}.imports = [ ../modules/home/personal.nix ];
}
