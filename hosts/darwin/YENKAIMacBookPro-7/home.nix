# Home settings that only make sense on this machine.
{
  lib,
  configLink,
  ...
}: {
  home.file.".vimrc".source = configLink "darwin/vim/vimrc";

  programs = {
    # Already installed outside Nix; managing them would replace existing
    # profiles and settings.
    firefox.enable = lib.mkForce false;
    vscode.enable = lib.mkForce false;
    discord.enable = lib.mkForce false;
    joplin-desktop.enable = lib.mkForce false;
    # ~/.ssh/config lists private hosts and this repo is public.
    ssh.enable = lib.mkForce false;

    gh.settings.git_protocol = lib.mkForce "https";

    zsh = {
      shellAliases = {
        bash = "/opt/homebrew/bin/bash";
        ssh = "/opt/homebrew/bin/ssh";
        java8 = "export JAVA_HOME=$JAVA_8_HOME";
        java17 = "export JAVA_HOME=$JAVA_17_HOME";
        java18 = "export JAVA_HOME=$JAVA_18_HOME";
        java21 = "export JAVA_HOME=$JAVA_21_HOME";
        sictools = "java -jar $HOME/Bin/sictools.jar";
        sictools-asm = "java -cp $HOME/Bin/sictools.jar sic.Asm";
        sictools-link = "java -cp $HOME/Bin/sictools.jar sic.Link";
      };
      envExtra = lib.mkBefore ''
        export LANG=zh_TW.UTF-8
      '';
      # After modules in home/profiles/common/darwin have set up brew.
      profileExtra = lib.mkAfter (builtins.readFile ./profile.zsh);
      initContent = lib.mkMerge [
        (lib.mkOrder 550 ''
          fpath=(/opt/homebrew/opt/zplug/repos/ryutok/rust-zsh-completions/src $fpath)
        '')
        (lib.mkOrder 990 (builtins.readFile ./init.zsh))
      ];
    };
  };
}
