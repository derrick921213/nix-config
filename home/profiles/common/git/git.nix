{...}: {
  programs.git = {
    enable = true;
    ignores = ["**/.claude/settings.local.json"];
    settings = {
      user = {
        email = "dlin12457@gmail.com";
        name = "derrick921213";
      };
      init = {
        defaultBranch = "main";
      };
      alias = {
        st = "status";
        co = "checkout";
        ci = "commit";
        br = "branch";
        lg = "log --graph --oneline --all";
      };
    };
  };
}
