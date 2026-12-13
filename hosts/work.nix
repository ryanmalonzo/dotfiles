{ username, ... }:
{
  networking.hostName = "D46HNH3H22";

  homebrew.casks = [
    "postman"
    "tableplus"
  ];

  system.defaults.dock.persistent-apps = [
    "/Applications/Brave Browser.app"
    "/Applications/Slack.app"
    "/Applications/Ghostty.app"
    "/Applications/TablePlus.app"
    "/Applications/Thunderbird.app"
    "/Applications/Spotify.app"
    "/System/Applications/System Settings.app"
  ];

  home-manager.users.${username}.imports = [ ../modules/home/spendesk.nix ];
}
