# MathieuLJ's personal dotfiles

Dotfiles are my own and only public to share knowledge and inspire others. Hints/suggestions are welcome but you should likely fork rather than asking for customization.

## Getting started on a new machine

### macOS

1. Install Nix (ex. via [the Lix installer](https://lix.systems/install/)).
2. Install homebrew https://brew.sh/
3. `sudo nix run nix-darwin/master#darwin-rebuild -- switch --flake .#the-machine-hostname`
4. Edit configs to suit your needs
5. `sudo darwin-rebuild switch --flake .#the-machine-hostname`
6. goto 4

### nixOS

TODO

## If/when things go wrong

`darwin-rebuild --list-generations` and `sudo darwin-rebuild --rollback` are your undo button
