{ lib, ... }:
{
  system.defaults = {
    NSGlobalDomain = {
      ApplePressAndHoldEnabled = false;
      AppleShowAllExtensions = true;
      InitialKeyRepeat = 15;
      KeyRepeat = 2;
      "com.apple.mouse.tapBehavior" = 1;
      AppleInterfaceStyle = "Dark";
      NSAutomaticPeriodSubstitutionEnabled = false;
      NSAutomaticWindowAnimationsEnabled = false;
      NSDocumentSaveNewDocumentsToCloud = false;
    };

    dock = {
      autohide = true;
      autohide-delay = 0.0;
      expose-group-apps = true;
      mineffect = "scale";
      mru-spaces = false;
      # Host-specific apps are inserted before System Settings.
      persistent-apps = lib.mkMerge [
        [
          "/Applications/Brave Browser.app"
          "/Applications/Slack.app"
          "/Applications/Discord.app"
          "/Applications/Ghostty.app"
          "/Applications/Thunderbird.app"
          "/Applications/Spotify.app"
          "/Applications/Tailscale.app"
          "/Applications/TablePlus.app"
        ]
        (lib.mkAfter [ "/System/Applications/System Settings.app" ])
      ];
      tilesize = 50;
      show-recents = false;
      wvous-br-corner = 1;
    };

    finder = {
      AppleShowAllExtensions = true;
      NewWindowTarget = "Home";
      ShowPathbar = true;
      _FXShowPosixPathInTitle = true;
    };

    loginwindow.GuestEnabled = false;

    spaces.spans-displays = true;

    screencapture = {
      target = "clipboard";
      type = "png";
    };

    trackpad.Clicking = true;

    WindowManager."EnableStandardClickToShowDesktop" = false;

    CustomUserPreferences = {
      "com.apple.desktopservices" = {
        DSDontWriteNetworkStores = true;
        DSDontWriteUSBStores = true;
      };
      "com.apple.AdLib".allowApplePersonalizedAdvertising = false;
      "com.apple.SoftwareUpdate" = {
        AutomaticCheckEnabled = true;
        AutomaticDownload = 1;
        CriticalUpdateInstall = 1;
      };
    };
  };
}
