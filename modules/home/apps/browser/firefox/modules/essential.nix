{ ... }:

{
  programs.firefox.preferences = {
    "browser.urlbar.delay" = 0; # Hidden and seldom-known preference to remove the 50ms delay when generating suggestions
  };
}
