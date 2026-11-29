{ pkgs, inputs, ... }:
{
  home.packages = with pkgs; [
    antigravity-cli
    kdePackages.kcalc
    kdePackages.krdc
    telegram-desktop
    unsloth-desktop
    vlc
    obsidian
  ];
}
