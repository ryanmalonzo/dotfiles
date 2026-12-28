_: {
  homebrew = {
    enable = true;
    enableZshIntegration = true;
    onActivation = {
      autoUpdate = true;
      upgrade = true;
    };
    # Homebrew refuses to load anything from a non-official tap that is not
    # trusted; marking the taps covers bare names like `borders` as well.
    taps =
      map
        (name: {
          inherit name;
          trusted = true;
        })
        [
          "FelixKratz/formulae"
          "hashicorp/tap"
          "netbirdio/tap"
          "nikitabobko/tap"
          "stablyai/orca"
        ];
    brews = [
      "borders"
      "helm"
      "mole"
      # tfenv is a brew (not a Nixpkgs) package: the Nix store is read-only, so
      # tfenv's own installer can't write installed Terraform versions under its
      # nixpkgs-provided share dir, breaking `tfenv install`/`tfenv use`.
      "tfenv"
      "gh"
      "git"
      "ripgrep"
      "volta"
      "hashicorp/tap/vault"
      "netbirdio/tap/netbird"
    ];
    casks = [
      "brave-browser"
      "claude"
      "claude-code@latest"
      "discord"
      "ghostty"
      "netbirdio/tap/netbird-ui"
      "nikitabobko/tap/aerospace"
      "orbstack"
      "postman"
      "protonvpn"
      "raycast"
      "rex-app"
      "slack"
      "spotify"
      "stablyai/orca/orca"
      "tableplus"
      "tailscale-app"
      "thunderbird"
      "yaak"
    ];
  };
}
