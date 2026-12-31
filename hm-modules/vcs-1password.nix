{ ... }: {
  programs = {
    jujutsu.settings = {
      signing.key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDCSFkqPAYyG8oOvLRnj85bf2Ocj43iQrKhaMIkalOL4";
      user.email = "Mathieu.Letendre-Jauniaux@agilebits.com";
      "--scope" = [
        {
          "--when".repositories = [ "~/code" ];
          signing.key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDxpR+cRjJsj4ta5bFWB42ww+vzpYAc36qM9y8Qxmf+H";
          user.email = "MathieuLJ@gmail.com";
        }
        {
          "--when".repositories = [ "~/work" ];
          signing.key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDCSFkqPAYyG8oOvLRnj85bf2Ocj43iQrKhaMIkalOL4";
          user.email = "Mathieu.Letendre-Jauniaux@agilebits.com";
        }
        {
          "--when".repositories = [ "~/.config/home-manager" ];
          signing.key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDxpR+cRjJsj4ta5bFWB42ww+vzpYAc36qM9y8Qxmf+H";
          user.email = "MathieuLJ@gmail.com";
        }
      ];
    };

    ssh.settings = {
      "github.com" = {
        hostname = "github.com";
        user = "git";
        identityFile = "~/.ssh/github.work.pub";
      };
      "github-enterprise" = {
        hostname = "github.com";
        user = "git";
        identityFile = "~/.ssh/github.work.pub";
      };
    };
  };
}
