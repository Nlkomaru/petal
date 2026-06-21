{
  description = "petal code-server images";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    { self, nixpkgs, ... }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    {
      packages = forAllSystems (
        system:
        let
          pkgs = import nixpkgs {
            inherit system;
            config.allowUnfree = true;
          };
        in
        {
          rust-atcoder = pkgs.buildEnv {
            name = "rust-atcoder-env";
            paths = with pkgs; [
              bashInteractive
              cacert
              code-server
              coreutils
              curl
              fd
              gcc
              git
              gnumake
              jq
              nil
              nixd
              nixfmt
              nodejs_22
              openssl
              openssl.dev
              pkg-config
              python3
              ripgrep
              rustup
              shadow
              unzip
              wget
              zip
            ];
          };
          default = self.packages.${system}.rust-atcoder;
        }
      );

      devShells = forAllSystems (
        system:
        let
          pkgs = import nixpkgs { inherit system; };
        in
        {
          default = pkgs.mkShell {
            packages = [
              pkgs.docker
              pkgs.git
              pkgs.nixfmt
            ];
          };
        }
      );
    };
}
