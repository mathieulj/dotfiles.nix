{ pkgs, lib, ... }:
let
  myLib = import ../../lib { inherit lib;};
in
{
  home.packages = with pkgs; [
    _1password-cli
    dust
    htop
    httpie
    nixd
    nixfmt
    presenterm
    sd
    tealdeer
    watchexec
  ];

  home.file = with myLib; {
    "Library/Application Support/com.mitchellh.ghostty/config.ghostty".text =
      template ./config.ghostty
        { "$$FISH$$" = (toString pkgs.fish) + "/bin/fish"; };
  };

  programs = {
    bat.enable = true;

    eza = {
      enable = true;
      enableBashIntegration = true;
      enableFishIntegration = true;
      enableZshIntegration = true;
      git = true;
      icons = "auto";
    };

    fd.enable = true;

    fish = {
      enable = true;
      functions = {
        za = "zellij a (zellij ls -n | rg -v EXITED | fzf | cut '-d ' -f1)";
      };
    };

    fzf = {
      enable = true;
      defaultCommand = "fd --type f";
      fileWidget.command = "fd";
      changeDirWidget.command = "fd --type d";
      enableFishIntegration = true;
    };

    htop.enable = true;

    jq.enable = true;

    starship = {
      enable = true;
      enableFishIntegration = true;
      settings = {
        #  See https://starship.rs/config/ for the full list of options.
        add_newline = true;
        custom = {
          jj = {
            command = ''
              jj log --revisions @ --limit 1 --ignore-working-copy --no-graph --color always  --template '
                separate(" ",
                  bookmarks.map(|x| truncate_end(10, x.name(), "…")).join(" "),
                  tags.map(|x| truncate_end(10, x.name(), "…")).join(" "),
                  surround("\"", "\"", truncate_end(24, description.first_line(), "…")),
                  if(conflict, "conflict"),
                  if(divergent, "divergent"),
                  if(hidden, "hidden"),
                )
              '
            '';
            when = "jj --ignore-working-copy root";
            symbol = "jj";
          };

          jjstate = {
            command = ''
              jj log -r@ -n1 --ignore-working-copy --no-graph -T "" --stat | tail -n1 | sd "(\d+) files? changed, (\d+) insertions?\(\+\), (\d+) deletions?\(-\)" ': ''${1}m ''${2}+ ''${3}-' | sd " 0." ""
            '';
            when = "jj --ignore-working-copy root";

          };
        };
        env_var = {
          NODE_ENV = {
            variable = "NODE_ENV";
            format = "with NODE_ENV=[$env_value](yellow bold dimmed) ";
          };
        };
        git_branch.disabled = true;
        git_commit.disabled = true;
        git_metrics.disabled = true;
        git_status.disabled = true;
        git_state.disabled = true;
      };
    };

    ripgrep.enable = true;

    zellij = {
      enable = true;
      enableFishIntegration = true;
      settings = {
        session_name = "Main session";
        attach_to_session = true;
        default_shell = "fish";
        theme = "nightfox";
        keybinds = {
          normal = {
            unbind = [ "Alt f" ];
          };
        };
      };
    };

    zoxide.enable = true;
  };
}
