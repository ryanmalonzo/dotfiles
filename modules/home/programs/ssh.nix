{ config, ... }:
{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    # Must stay first in the generated config; OrbStack requires its Include
    # to precede any Host/Match blocks.
    includes = [ "~/.orbstack/ssh/config" ];
    settings = {
      "*" = {
        ForwardAgent = false;
        AddKeysToAgent = "no";
        Compression = false;
        ServerAliveInterval = 0;
        ServerAliveCountMax = 3;
        HashKnownHosts = false;
        UserKnownHostsFile = "~/.ssh/known_hosts";
        ControlMaster = "no";
        ControlPath = "~/.ssh/master-%r@%n:%p";
        ControlPersist = "no";
      };
      "github.com" = {
        IdentitiesOnly = true;
        IdentityFile = config.sops.secrets.git_signing_key.path;
      };
      "chaldea" = {
        HostName = "192.168.1.35";
        User = "ren";
        Port = 2222;
        IdentityFile = "~/.ssh/chaldea";
      };
    };
  };
}
