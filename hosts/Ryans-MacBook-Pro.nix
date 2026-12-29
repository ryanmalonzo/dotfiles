_: {
  homebrew = {
    # Nothing outside this repository is installed on this machine, so
    # whatever is not declared gets removed.
    onActivation.cleanup = "zap";
    # Mac App Store apps install only for the Apple ID that owns them.
    masApps."HP Smart" = 1474276998; # HP: Print and Support
  };

  system.defaults.dock.persistent-apps = [
    "/Applications/Brave Browser.app"
    "/Applications/Discord.app"
    "/Applications/Thunderbird.app"
    "/Applications/Spotify.app"
    "/Applications/Ghostty.app"
    "/Applications/Orca.app"
    "/Applications/T3 Code (Beta).app"
    "/Applications/Tailscale.app"
    "/System/Applications/System Settings.app"
  ];
}
