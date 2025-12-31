{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  name = "library-template";

  buildInputs = with pkgs; [
    # Compiler toolchains
    clang
    gcc

    # Build system
    cmake
    ninja

    # Tooling (optional but recommended)
    clang-tools      # clang-tidy, clang-format
    pkg-config
    gdb
  ];
}
