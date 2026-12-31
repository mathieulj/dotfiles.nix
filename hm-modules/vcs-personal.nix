{ ... }: {
  programs = {
    jujutsu.settings = {
      user.email = "MathieuLJ@gmail.com";
      signing.key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDxpR+cRjJsj4ta5bFWB42ww+vzpYAc36qM9y8Qxmf+H";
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
