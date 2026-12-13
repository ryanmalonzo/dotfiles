{ username, ... }:
{
  networking.hostName = "D46HNH3H22";

  homebrew = {
    taps = [ "hashicorp/tap" ];
    # devenv installs vault with Homebrew when asked to; declaring it here
    # avoids a second copy from nixpkgs.
    brews = [ "hashicorp/tap/vault" ];
    casks = [
      "postman"
      "tableplus"
    ];
  };

  system.defaults.dock.persistent-apps = [
    "/Applications/Slack.app"
    "/Applications/TablePlus.app"
  ];

  home-manager.users.${username}.imports = [ ../modules/home/spendesk.nix ];
}
