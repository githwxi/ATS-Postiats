{ gcc13Stdenv, gmp }:

# ATS/Anairiats is the bootstrap compiler for the ATS2 Git sources.
# Use GCC 13 for the legacy C code emitted by ATS1.
gcc13Stdenv.mkDerivation rec {
  pname = "ats";
  version = "0.2.12";
  src = ../xassets/ATS1/ats-lang-anairiats-0.2.12.tgz;

  buildInputs = [ gmp ];
  buildFlags = [ "all_ngc" ];

  postPatch = ''
    substituteInPlace Makefile \
      --replace-fail 'contrib doc libats libc prelude' 'contrib doc libats libatsdoc libc prelude'
  '';

  # The ATS2 code generator imports the atsdoc headers via ATSHOME.
  postInstall = ''
    install -Dm644 -t "$out/lib/ats-anairiats-${version}/utils/atsdoc/HATS" \
      utils/atsdoc/HATS/*.hats
  '';
}
