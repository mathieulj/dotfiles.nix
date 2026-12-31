{ pkgs, ... }: {
  home.file = {
   ".ssh/pi.personal.pub".source = ./pi.personal.pub;
  };

  programs = {
    ssh = {
      enable = true;
      enableDefaultConfig = false;
      settings = {
        "*" = {
          compression = true;
          forwardAgent = false;
          addKeysToAgent = "no";
          serverAliveInterval = 0;
          serverAliveCountMax = 3;
          controlMaster = "no";
          controlPersist = "no";
          identitiesOnly = true;
          IdentityAgent =
            if pkgs.stdenv.hostPlatform.isLinux then
              "/opt/1Password/TODO"
            else
              "\"~/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock\"";
        };
        "pi" = {
          hostname = "192.168.1.10";
          user = "mletendre";
          identityFile = "~/.ssh/pi.personal.pub";
          identitiesOnly = true;
          forwardAgent = true;
        };
      };
    };
  };
}
