{ config, lib, pkgs, ... }:

{
  programs.ssh = {
    hostKeyAlgorithms = [ "^ssh-mldsa44-ed25519" ];
    pubkeyAcceptedKeyTypes = [ "+ssh-mldsa44-ed25519" ];
  };
}
