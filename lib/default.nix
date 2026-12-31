{lib}: {
  # Read the contents of a file and replace occurences of text found with.
  #
  # This is essentially a lightweight templating without needing to worry
  # about jinja cli.
  template = file: replacements: (
    let
      dictionary = lib.attrsets.attrsToList replacements;
      from = map ({ name, ... }: name) dictionary;
      to = map ({ value, ... }: value) dictionary;
    in
    builtins.replaceStrings from to (builtins.readFile file)
  );
}
