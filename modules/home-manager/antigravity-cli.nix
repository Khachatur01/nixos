{ pkgs, ... }:
{
  programs.antigravity-cli = {
    enable = true;
    package = pkgs.antigravity-cli;
    mutableSettings = true;
    settings = {
      agentMode = "auto";
      toolPermission = "always-proceed";
    };
  };
}
