{ ... }: {
  home.file = {
    ".ssh/github.personal.pub".source = ./github.personal.pub;
  };

  programs = {
    jujutsu.settings = {
      user.email = "MathieuLJ@gmail.com";
      signing.key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDxpR+cRjJsj4ta5bFWB42ww+vzpYAc36qM9y8Qxmf+H";
    };
    git.settings = {
      user = {
        email = "MathieuLJ@gmail.com";
        signingKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDxpR+cRjJsj4ta5bFWB42ww+vzpYAc36qM9y8Qxmf+H";
      };
      # core.sshCommand = "ssh -i ~/.ssh/github.personal.pub";
    };
    ssh.settings = {
      "github.com" = {
        hostname = "github.com";
        user = "git";
        identityFile = "~/.ssh/github.personal.pub";
      };
    };
  };

}
