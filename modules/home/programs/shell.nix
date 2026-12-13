_: {
  programs = {
    zsh = {
      enable = true;
      syntaxHighlighting.enable = true;

      history = {
        size = 50000;
        save = 50000;
        ignoreDups = true;
        ignoreSpace = true;
        share = true;
        extended = true;
      };

      autosuggestion.enable = true;
      autosuggestion.strategy = [
        "match_prev_cmd"
        "history"
        "completion"
      ];
      historySubstringSearch.enable = true;

      initContent = ''
        if [[ -z "$CLAUDECODE" ]]; then
          alias cd='z'
        fi
      '';

      shellAliases = {
        cat = "bat";
        ci = "zi";
        ccopy = "pbcopy < ";
        cpaste = "pbpaste";
        dcd = "docker compose down";
        dce = "docker compose exec";
        dcu = "docker compose up -d";
        dcp = "docker compose ps";
        gp = "git pull";
        gps = "git pull && git switch";
        gs = "git switch";
        lg = "lazygit";
        vi = "nvim";
        vim = "nvim";
        vx = "nvim .";
      };
    };

    starship = {
      enable = true;
      enableZshIntegration = true;
      settings = {
        add_newline = false;
        direnv.disabled = false;
      };
    };

    direnv = {
      enable = true;
      nix-direnv.enable = true;
    };

    zoxide.enable = true;
  };

}
