{ pkgs, ... }: {
  home.file.".ssh/allowed_signers".text = ''
    mathieulj@gmail.com ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDxpR+cRjJsj4ta5bFWB42ww+vzpYAc36qM9y8Qxmf+H
  '';
  programs = {
    difftastic = {
      enable = true;
      git.enable = true;
      jujutsu.enable = true;
      options = {
        background = "dark";
        color = "always";
        display = "side-by-side";
      };
    };

    mergiraf = {
      enable = true;
      enableGitIntegration = true;
      enableJujutsuIntegration = true;
    };

    git = {
      enable = true;
      attributes = [ "* merge=mergiraf" ];
      signing.format = "openpgp";
      settings = {
        alias = {
          patch = "diff --no-ext-diff";
          lg = "log --graph --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset' --abbrev-commit --date=relative";
          rb = "rebase --fork-point origin/main --onto origin/main";
          pf = "push --force-with-lease";
          refs = "for-each-ref --sort=-committerdate --count=10 refs/heads/";
        };
        color.ui = true;
        commit.gpgSign = true;
        core.editor = "nvim";
        gpg.format = "ssh";
        "gpg \"ssh\"" = {
          allowedSignersFile = "~/.ssh/allowed_signers";
          program =
            if pkgs.stdenv.hostPlatform.isLinux then
              "/opt/1Password/TODO"
            else
              "/Applications/1Password.app/Contents/MacOS/op-ssh-sign";
        };
        init.defaultBranch = "main";
        merge.tool = "mergiraf";
        pull.rebase = true;
        push.autoSetupRemote = true;
        rebase.autosquash = true;
        rerere.enabled = true;
        tag.gpgSign = true;
        user.name = "Mathieu Letendre-Jauniaux";

        "url \"git@github.com:\"".insteadOf = [
         	# Force ssh over HTTP
          "https://github.com/"
          # Normalize to a specific ssh format to avoid duplicating
          # conditionals below
          "git://git@github.com/"
          "git+ssh://git@github.com/"
          "ssh://git@github.com/"
        ];
        #"include".path = "/..."
      };
      hooks.pre-commit = ./pre-commit;
    };

    jujutsu = {
      enable = true;
      settings = {
        ui = {
          default-command = [
            "log"
            "--reversed"
          ];
          merge-editor = "mergiraf";
        };
        user.name = "Mathieu Letendre-Jauniaux";
        revset-aliases = {
          "immutable_heads()" = "builtin_immutable_heads() | (trunk().. & ~mine())";
        };
        git = {
          private-commits = "description(glob:'wip:*') | description(glob:'private:*')";
        };
        remotes = {
          origin = {
            auto-local-bookmark = true;
          };
        };
        templates = {
          git_push_bookmark = "'mathieulj/push-' ++ change_id.short()";
        };
        signing = {
          behavior = "own";
          backend = "ssh";
          backends.ssh.program =
            if pkgs.stdenv.hostPlatform.isLinux then
              "/opt/1Password/TODO"
            else
              "/Applications/1Password.app/Contents/MacOS/op-ssh-sign";
        };
      };
    };
    ssh.settings."github.com" = {
      hostname = "github.com";
      user = "git";
    };
  };
}
