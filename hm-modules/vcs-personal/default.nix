{ lib, ... }: {
  home.file = {
    ".config/git/personal.gitconfig".source = ./personal.gitconfig;
    ".ssh/github.personal.pub".source = ./github.personal.pub;
  };

  programs = {
    jujutsu.settings = {
      user.email =  "MathieuLJ@gmail.com";
      signing.key =  "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDxpR+cRjJsj4ta5bFWB42ww+vzpYAc36qM9y8Qxmf+H";
      "--scope" = [
        {
          "--when".repositories = [ "~/code" ];
          signing.key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDxpR+cRjJsj4ta5bFWB42ww+vzpYAc36qM9y8Qxmf+H";
          user.email = "MathieuLJ@gmail.com";
        }
        {
          "--when".repositories = [ "~/.config/home-manager" ];
          signing.key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDxpR+cRjJsj4ta5bFWB42ww+vzpYAc36qM9y8Qxmf+H";
          user.email = "MathieuLJ@gmail.com";
        }
      ];
    };
    git.settings = {
      include.path = "~/.config/git/personal.gitconfig";
      "includeIf \"gitdir:~/code/**\"".path = "~/.config/git/personal.gitconfig";
      "includeIf \"hasconfig:remote.*.url:git@github.com:mathieulj/**\"".path =
        "~/.config/git/personal.gitconfig";
    };
    ssh.settings."github.com".identityFile = "~/.ssh/github.personal.pub";
  };

}
