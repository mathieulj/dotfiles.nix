{ pkgs, ... }:
{
  homebrew = {
   enable = true;
   onActivation.cleanup = "uninstall";
   brews = [
    "openai/tools/tart"
    # Required dependency for tart
     {
       name = "openai/tools/softnet";
       trusted = true;
     }
   ];
   casks = [
     "ghostty"
   ];
   enableZshIntegration = true;
   enableFishIntegration = true;
  };
}
