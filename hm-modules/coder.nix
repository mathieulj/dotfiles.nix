{ pkgs, ... }: {
  home.packages = with pkgs; [
    ast-grep
    deno
    kubectl
    mirrord
    nodejs
    pnpm
    rustup
    tokei
    vbindiff
    wabt
  ];
  programs = {
    bacon = {
      enable = true;
      settings = {
        default_job = "clippy";
        env.CARGO_TERM_COLOR = "always";
        jobs = {
          clippy = {
            command = [
              "cargo"
              "clippy"
              "--all-features"
              "--all-targets"
              "--"
              "--deny"
              "warnings"
            ];
            need_stdout = false;
          };
          clippy-linux = {
            command = [
              "cargo-zigbuild"
              "clippy"
              "--all-features"
              "--target"
              "aarch64-unknown-linux-gnu"
              "--"
              "--deny"
              "warnings"
            ];
            need_stdout = false;
          };
          clippy-win = {
            command = [
              "cargo-zigbuild"
              "clippy"
              "--all-features"
              "--target"
              "x86_64-pc-windows-gnu"
              "--"
              "--deny"
              "warnings"
            ];
            need_stdout = false;
          };
        };
      };
    };

    direnv = {
      enable = true;
      enableBashIntegration = true;
      enableFishIntegration = true;
      enableZshIntegration = true;
      nix-direnv.enable = true;
      config = {
        global.hide_env_diff = true;
      };
    };
  };
}
