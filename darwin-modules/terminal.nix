{...}: {
  programs = {
    # INFO: Home-manager will configure these per user but we enable
    #       them globally to have nix loaded properly in any/all terminals
    bash.enable = true;
    fish.enable = true;
  };
}
