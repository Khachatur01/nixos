{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    curl
    htop
    pciutils
    usbutils
    vim
    wget
    wl-clipboard
  ];

  programs.zsh.enable = true;
  programs.firefox.enable = true;
}
