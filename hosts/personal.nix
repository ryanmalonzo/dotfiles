{ username, ... }:
{
  networking.hostName = "Ryans-MacBook-Pro";

  homebrew = {
    onActivation.cleanup = "zap";
    casks = [ "protonvpn" ];
    masApps."HP Smart" = 1474276998; # HP: Print and Support
  };

  system.defaults.dock.persistent-apps = [
    "/Applications/Brave Browser.app"
    "/Applications/Discord.app"
    "/Applications/Thunderbird.app"
    "/Applications/Spotify.app"
    "/Applications/Ghostty.app"
    "/Applications/Tailscale.app"
    "/System/Applications/System Settings.app"
  ];

  home-manager.users.${username}.imports = [ ../modules/home/personal.nix ];
}
