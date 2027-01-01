
{ pkgs, ... }: {
  home.file.".ssh/pi.personal.pub".source = ./pi.personal.pub;

  programs.ssh.settings.pi = {
    hostname = "192.168.1.10";
    user = "mletendre";
    identityFile = "~/.ssh/pi.personal.pub";
    identitiesOnly = true;
    forwardAgent = true;
  };
}
