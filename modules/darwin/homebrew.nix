{ ... }:
{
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
      # Also in devenv's Brewfile; declared here so the personal machine has it too.
      "volta"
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
