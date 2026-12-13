{ username, ... }:
{
  networking.hostName = "D46HNH3H22";

  # Slack is installed outside this repository, so it is only pinned here.
  system.defaults.dock.persistent-apps = [ "/Applications/Slack.app" ];

  home-manager.users.${username}.imports = [ ../modules/home/spendesk.nix ];
}
