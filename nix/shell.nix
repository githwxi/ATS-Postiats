######
#
# Author: Shea Levy
# Authoremail: sheaATshealevyDOTcom
# Start time: April, 2015
#
######

{ useClang ? false }:

let
  inherit (import ./default.nix) tarball;
in
if useClang then
  tarball.override { stdenv = (import <nixpkgs> {}).clangStdenv; }
else
  tarball
