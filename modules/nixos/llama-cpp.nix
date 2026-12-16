# llama.cpp (`llama-server`, `llama-cli`, …) built with CUDA for the NVIDIA
# dGPU. Taken from its own nixpkgs input, so it can follow llama.cpp releases
# (new model architectures need them) without updating the whole system:
# `nix flake update nixpkgs-llama`. CUDA programs reach the dGPU directly; no
# `nvidia-offload` is needed.
{ inputs, pkgs, ... }:
let
  llamaPkgs = import inputs.nixpkgs-llama {
    inherit (pkgs.stdenv.hostPlatform) system;
    config.allowUnfree = true;
  };
in
{
  environment.systemPackages = [
    (llamaPkgs.llama-cpp.override { cudaSupport = true; })
  ];
}
