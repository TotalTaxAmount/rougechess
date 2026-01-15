{
  description = "Rougechess Flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };
  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs {
          system = system;
          config.allowUnfree = true;
        };

        buildInputs = with pkgs; [
          rustup
          rust-analyzer
          cargo
          protobuf_27
          #      openssl_3
          nixfmt-rfc-style

          # Tokio
          tokio-console
        ];
      in
      {
        packages = {
          # TODO
        };

        devShell = pkgs.mkShell {
          nativeBuildInputs = buildInputs;
          LD_LIBRARY_PATH = "${pkgs.lib.makeLibraryPath buildInputs}";
        };
      }
    );
}
