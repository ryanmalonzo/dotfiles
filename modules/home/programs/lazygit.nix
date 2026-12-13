_: {
  programs.lazygit = {
    enable = true;
    settings = {
      git = {
        commit.signOff = true;
        overrideGpg = true;
        pull.mode = "rebase";
      };
      os.editPreset = "nvim";
    };
  };
}
