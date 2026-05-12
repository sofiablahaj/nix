{ inputs, ... }:

{
  imports = [ inputs.nixcord.homeModules.nixcord ];
  programs.nixcord = {
    enable = true;

    equibop.enable = true;

    # Theming
    quickCss = "
    section.panels__5e434, div.inner__74017 {
      border-radius: 8px !important;
    }
    * {
      font-family: Adwaita Sans, Inter, sans-serif;
    }
    ";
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
