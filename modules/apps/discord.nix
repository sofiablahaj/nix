{ inputs, ... }:

{
  imports = [ inputs.nixcord.homeModules.nixcord ];
  programs.nixcord = {
    enable = true;

    equibop.enable = true;

    # Theming
    quickCss = "/* css goes here */";
    config = {
      useQuickCss = true;
      frameless = true;
      plugins = {
        fakeNitro.enable = true;
        favoriteGifSearch.enable = true;
        gifPaste.enable = true;
        experiments.enable = true;
        expressionCloner.enable = true;
        noBlockedMessages.enable = true;
        messageLogger.enable = true;
      };
    };
  };
}
