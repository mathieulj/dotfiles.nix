{ lib, ... }: {
  home.file = {
   ".config/git/github-ent.gitconfig".source = ./github-ent.gitconfig;
   ".ssh/github.work.pub".source = ./github.work.pub;
  };
  programs = {
    jujutsu.settings = {
      signing.key = lib.mkForce "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDCSFkqPAYyG8oOvLRnj85bf2Ocj43iQrKhaMIkalOL4";
      user.email = lib.mkForce "Mathieu.Letendre-Jauniaux@agilebits.com";
      "--scope" = [
        {
          "--when".repositories = [ "~/work" ];
          signing.key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDCSFkqPAYyG8oOvLRnj85bf2Ocj43iQrKhaMIkalOL4";
          user.email = "Mathieu.Letendre-Jauniaux@agilebits.com";
        }
      ];
    };

    git.settings = {
      "url \"git@github-enterprise:agilebits-inc/\"".insteadOf =
        "git@github.com:agilebits-inc/";
      "url \"git@github-enterprise:mathieu-letendre-jauniaux_1pw/\"".insteadOf =
        "git@github.com:mathieu-letendre-jauniaux_1pw/";

      include.path = lib.mkForce "~/.config/git/github-ent.gitconfig";
      "includeIf \"gitdir:~/work/**\"".path = "~/.config/git/github-ent.gitconfig";

      "includeIf \"hasconfig:remote.*.url:git@github.com:1Password/**\"".path =
        "~/.config/git/github-ent.gitconfig";
      "includeIf \"hasconfig:remote.*.url:git@github.com:agilebits/**\"".path =
        "~/.config/git/github-ent.gitconfig";
      "includeIf \"hasconfig:remote.*.url:git@github.com:kolide/**\"".path =
        "~/.config/git/github-ent.gitconfig";
      "includeIf \"hasconfig:remote.*.url:git@github.com:*_1pw/**\"".path =
        "~/.config/git/github-ent.gitconfig";
      "includeIf \"hasconfig:remote.*.url:git@github.com:agilebits-inc/**\"".path =
        "~/.config/git/github-ent.gitconfig";
    };

    ssh.settings = {
      "github.com".identityFile = lib.mkForce "~/.ssh/github.work.pub";
      "github-enterprise" = {
        hostname = "github.com";
        user = "git";
        identityFile = "~/.ssh/github.work.pub";
      };
    };
  };
}
