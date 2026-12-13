{ username, ... }:
{
  networking.hostName = "D46HNH3H22";

  homebrew.casks = [
    "postman"
    "tableplus"
  ];

  system.defaults.dock.persistent-apps = [
    "/Applications/Slack.app"
    "/Applications/TablePlus.app"
  ];

  home-manager.users.${username}.imports = [ ../modules/home/spendesk.nix ];
}
