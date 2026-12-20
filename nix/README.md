
## Using ATS-Postiats from a git repo-build

From your ATS-Postiats root directory (NOT this directory)

1.  Clone the ATS-Postiats repo to a desired location
2. `nix-shell nix/shell.nix`
3. `make -f Makefile_devl all`
4.  confirm `patscc` is on your path, and that `PATSHOME` is set!

To build ATS2 with Clang instead, start from a clean checkout and run:

```sh
nix-shell nix/shell.nix --arg useClang true
make -f Makefile_devl CC=clang CCOMP=clang ATSCCOMP=clang all
patsopt --version
```

This selects Clang for the ATS2 build and its generated C code. The ATS1
bootstrap compiler itself is still built with GCC.
