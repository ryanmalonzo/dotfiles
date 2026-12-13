{
  config,
  pkgs,
  username,
  ...
}:
{
  imports = [ ./home-manager.nix ];

  nix.enable = false;
  nixpkgs.overlays = [
    (_: prev: {
      direnv = prev.direnv.overrideAttrs (_: {
        doCheck = false;
      });
    })
  ];
  system.primaryUser = username;
  system.stateVersion = 6;
  nixpkgs.config.allowUnfree = true;
  security.pam.services.sudo_local.touchIdAuth = true;
  users.users.${username}.home = "/Users/${username}";

  networking.computerName = config.networking.hostName;
  time.timeZone = "Europe/Paris";

  programs.zsh.enable = true;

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

  system.startup.chime = false;
  power.restartAfterFreeze = true;

  fonts.packages = [ pkgs.maple-mono.NF ];

  homebrew = {
    enable = true;
    onActivation.autoUpdate = true;
    onActivation.upgrade = true;
    onActivation.extraEnv = {
      HOMEBREW_NO_REQUIRE_TAP_TRUST = "1";
    };
    # tfenv is a brew (not a Nixpkgs) package: the Nix store is read-only, so
    # tfenv's own installer can't write installed Terraform versions under its
    # nixpkgs-provided share dir, breaking `tfenv install`/`tfenv use`.
    taps = [ "FelixKratz/formulae" ];
    brews = [
      "borders"
      "helm"
      "mole"
      "tfenv"
    ];
    casks = [
      "brave-browser"
      "claude"
      "claude-code@latest"
      "discord"
      "ghostty"
      "nikitabobko/tap/aerospace"
      "orbstack"
      "raycast"
      "spotify"
      "tailscale-app"
      "thunderbird"
      "yaak"
    ];
  };
}
