{
  config,
  lib,
  pkgs,
  self,
  ...
}:
{
  home = {
    stateVersion = "25.11";

    # Volta has no declarative configuration: install a default Node once, so
    # node and npm exist outside of pinned projects. Installing a tool also
    # creates the shims. The Volta formula is installed by Homebrew activation,
    # which runs earlier. Volta prints a note when its shim directory is not on
    # PATH, which it is not during activation.
    activation.voltaDefaultNode = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      volta=/opt/homebrew/bin/volta
      if [ -x "$volta" ] && [ -z "$("$volta" list node --default --format plain)" ]; then
        PATH="$HOME/.volta/bin:$PATH" "$volta" install node \
          || echo "volta: could not install a default Node, run 'volta install node'" >&2
      fi
    '';

    # gh extensions have no declarative configuration: install gh-stack once.
    # The gh formula is installed by Homebrew activation, which runs earlier.
    activation.ghStackExtension = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      gh=/opt/homebrew/bin/gh
      if [ -x "$gh" ] && ! "$gh" extension list | grep -q "github/gh-stack"; then
        "$gh" extension install github/gh-stack \
          || echo "gh: could not install gh-stack, run 'gh extension install github/gh-stack'" >&2
      fi
    '';

    sessionPath = [
      "$HOME/.local/bin"
      "$HOME/.volta/bin"
      "$HOME/go/bin"
    ];

    sessionVariables = {
      CLAUDE_CODE_AUTO_CONNECT_IDE = "1";
      CLAUDE_CODE_HORIZONTAL_SCROLL = "0";
      EDITOR = "nvim";
      ENABLE_LSP_TOOL = "1";
      GH_TELEMETRY = "false";
      LANG = "en_US.UTF-8";
      VOLTA_HOME = "$HOME/.volta";
      SOPS_AGE_KEY_FILE = "${config.home.homeDirectory}/.config/sops/age/keys.txt";
    };

    packages = with pkgs; [
      age
      argocd
      biome
      bun
      cargo
      csview
      deadnix
      delta
      fd
      fzf
      glow
      go
      jless
      kubectl
      kubeseal
      neovim
      nixd
      nixfmt
      ruff
      sops
      statix
      tree
      tree-sitter
      typescript-language-server
      uv
      yq-go
    ];

    file = {
      "Desktop/raycast.rayconfig".source = ../../config/raycast/raycast.rayconfig;
      ".config/ghostty/config.ghostty".source = ../../config/ghostty/config.ghostty;
      ".aerospace.toml".source = ../../config/aerospace/.aerospace.toml;
      ".claude/CLAUDE.md".source = ../../config/claude/CLAUDE.md;
      ".claude/skills/cp/SKILL.md".source = ../../config/claude/skills/cp/SKILL.md;
      ".claude/skills/cpr/SKILL.md".source = ../../config/claude/skills/cpr/SKILL.md;
      ".claude/skills/spawn-workers/SKILL.md".source = ../../config/claude/skills/spawn-workers/SKILL.md;
      ".local/bin/spawn-worker" = {
        source = ../../config/bin/spawn-worker;
        executable = true;
      };
    };
  };

  programs.home-manager.enable = true;

  fonts.fontconfig.enable = true;

  editorconfig = {
    enable = true;
    settings = {
      "*" = {
        charset = "utf-8";
        indent_size = 2;
        indent_style = "space";
        end_of_line = "lf";
        insert_final_newline = true;
        trim_trailing_whitespace = true;
      };
      "*.{md,mdx,diff}".trim_trailing_whitespace = false;
      "*.py".indent_size = 4;
      "*.{cmd,bat,ps1}".end_of_line = "crlf";
    };
  };

  sops = {
    age.keyFile = "${config.home.homeDirectory}/.config/sops/age/keys.txt";
    defaultSopsFile = "${self}/secrets/common.yaml";
    secrets.git_signing_key = { };
  };

  imports = [
    ./programs/bat.nix
    ./programs/git.nix
    ./programs/lazygit.nix
    ./programs/shell.nix
    ./programs/ssh.nix
    ./spendesk.nix
  ];
}
