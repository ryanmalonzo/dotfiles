# Company tooling and credentials.
{
  config,
  lib,
  pkgs,
  self,
  ...
}:
{
  home = {
    packages = with pkgs; [ ngrok ];

    # The variable is left unexpanded: pnpm reads it from the environment, so
    # the token stays out of the Nix store.
    file.".npmrc".text = "//npm.pkg.github.com/:_authToken=\${GITHUB_TOKEN}\n";

    sessionVariables = {
      DD_SITE = "datadoghq.eu";
      DD_TRACE_ENABLED = "false";
      VAULT_ADDR = "https://vault-k8s.tools.spendesk.services";
    };

    # Repositories that use yarn pin their own version through Volta; this is
    # the classic yarn for those that do not.
    activation.voltaDefaultYarn = lib.hm.dag.entryAfter [ "voltaDefaultNode" ] ''
      volta=/opt/homebrew/bin/volta
      if [ -x "$volta" ] && [ -z "$("$volta" list yarn --default --format plain)" ]; then
        PATH="$HOME/.volta/bin:$PATH" "$volta" install yarn@1 \
          || echo "volta: could not install a default yarn, run 'volta install yarn@1'" >&2
      fi
    '';

    # Volta only shims pnpm: without an installed version, the shim fails with
    # "Could not find executable". Repositories pin their own version through
    # the packageManager field, which pnpm resolves itself.
    activation.voltaDefaultPnpm = lib.hm.dag.entryAfter [ "voltaDefaultNode" ] ''
      volta=/opt/homebrew/bin/volta
      if [ -x "$volta" ] && [ -z "$("$volta" list pnpm --default --format plain)" ]; then
        PATH="$HOME/.volta/bin:$PATH" "$volta" install pnpm \
          || echo "volta: could not install a default pnpm, run 'volta install pnpm'" >&2
      fi
    '';
  };

  sops.secrets =
    lib.genAttrs
      [
        "gh_token"
        "github_token"
        "lokalise_api_token"
        "npm_token"
      ]
      (_: {
        sopsFile = "${self}/secrets/work.yaml";
      });

  programs = {
    zsh = {
      shellAliases.dbc = "db-connect";
      initContent = ''
        export GH_TOKEN=$(cat ${config.sops.secrets.gh_token.path})
        export GITHUB_TOKEN=$(cat ${config.sops.secrets.github_token.path})
        export HOMEBREW_GITHUB_API_TOKEN=$(cat ${config.sops.secrets.github_token.path})
        export LOKALISE_API_TOKEN=$(cat ${config.sops.secrets.lokalise_api_token.path})
        export NPM_TOKEN=$(cat ${config.sops.secrets.npm_token.path})

        dev() {
          case "$PWD" in
            "$HOME"/dev/spendesk*|"$HOME"/dev/app-desktop*)
              pnpm dev
              ;;
            *)
              return 1
              ;;
          esac
        }

        forest() {
          local model environment
          case "$1" in
            company)
              model="Company"
              ;;
            user)
              model="User"
              ;;
            card)
              model="Card"
              ;;
            *)
              echo "Usage: forest <company|user|card> <id> [production|trunk|demo]"
              return 1
              ;;
          esac
          if [[ -z "$2" ]]; then
            echo "Usage: forest $1 <id> [production|trunk|demo]"
            return 1
          fi
          case "''${3:-production}" in
            production)
              environment="Production"
              ;;
            trunk)
              environment="Trunk"
              ;;
            demo)
              environment="Demo"
              ;;
            *)
              echo "Usage: forest $1 $2 [production|trunk|demo]"
              return 1
              ;;
          esac
          open "https://app.forestadmin.com/Spendesk/$environment/Spendesk%20(Read)/data/$model/index/record/$model/$2/summary"
        }
      '';
    };
  };
}
