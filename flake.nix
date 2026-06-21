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
              findutils
              gawk
              gcc
              git
              glibc.bin
              gnugrep
              gnumake
              gnused
              jq
              less
              nano
              nil
              nixd
              nixfmt
              nodejs_22
              oh-my-zsh
              openssl
              openssl.dev
              pkg-config
              procps
              python3
              ripgrep
              rustup
              shadow
              tree
              unzip
              vim
              wget
              zip
              zsh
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
