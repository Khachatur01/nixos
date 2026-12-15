# Shared configuration applied to every host.
{
  imports = [
    ./boot.nix
    ./desktop/common.nix
    ./ensemble.nix
    ./home-manager.nix
    ./locale.nix
    ./mnemosyne.nix
    ./networking.nix
    ./wireguard.nix
    ./nix.nix
    ./packages.nix
    ./pki.nix
    ./programs
    ./users.nix
  ];
}
