# MathieuLJ's personal dotfiles

Dotfiles are my own and only public to share knowledge and inspire others. Hints/suggestions are welcome but you should likely fork rather than asking for customization.

## Getting started on a new machine

### macOS

1. Install Nix (ex. via [the Lix installer](https://lix.systems/install/)).
2. `sudo nix run nix-darwin/master#darwin-rebuild -- switch --flake .#the-machine-hostname`
3. Edit configs to suit your needs
4. `sudo darwin-rebuild switch --flake .#the-machine-hostname`
5. goto 3

### nixOS

TODO

## If/when things go wrong

`darwin-rebuild --list-generations` and `sudo darwin-rebuild --rollback` are your undo button
