######
#
# Author: Shea Levy
# Authoremail: sheaATshealevyDOTcom
# Start time: April, 2015
#
######

let
  pkgs    = import <nixpkgs> {};

  version = builtins.head (builtins.match "([^\n]*)\n?" (
    builtins.readFile ../VERSION
  ));
in rec {
  ats1 = pkgs.callPackage ./ats1.nix {};

  tarball = pkgs.callPackage ./tarball.nix {
    inherit version;
    ats = ats1;
    stdenv = pkgs.gcc13Stdenv;
  };

  build   = pkgs.callPackage ./build.nix { inherit tarball version; };
}
