_: {
  homebrew = {
    enable = true;
    enableZshIntegration = true;
    onActivation = {
      autoUpdate = true;
      upgrade = true;
      extraEnv.HOMEBREW_NO_REQUIRE_TAP_TRUST = "1";
    };
    # tfenv is a brew (not a Nixpkgs) package: the Nix store is read-only, so
    # tfenv's own installer can't write installed Terraform versions under its
    # nixpkgs-provided share dir, breaking `tfenv install`/`tfenv use`.
    taps = [
      "FelixKratz/formulae"
      "hashicorp/tap"
    ];
    brews = [
      "borders"
      "helm"
      "mole"
      "tfenv"
      "gh"
      "git"
      "ripgrep"
      "volta"
      "hashicorp/tap/vault"
    ];
    casks = [
      "brave-browser"
      "claude"
      "claude-code@latest"
      "discord"
      "ghostty"
      "nikitabobko/tap/aerospace"
      "orbstack"
      "postman"
      "protonvpn"
      "raycast"
      "slack"
      "spotify"
      "tableplus"
      "tailscale-app"
      "thunderbird"
      "yaak"
    ];
  };
}
