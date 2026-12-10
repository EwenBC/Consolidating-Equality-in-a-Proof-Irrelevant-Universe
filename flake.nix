{
  description = "Environment for Consolidating Equality in a Proof Irrelevant Universe";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-26.11";
  };

  outputs =
    { nixpkgs, ... }:
    let
      lib = nixpkgs.lib;
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };

      rocqPackages = pkgs.rocqPackages_9_3;
    in
    rec {
      packages.${system} = {
        rocq-sulfur = rocqPackages.mkRocqDerivation rec {
          pname = "sulfur";
          version = "0.6";
          src = pkgs.fetchFromGitHub {
            owner = "TheoWinterhalter";
            repo = "rocq-sulfur";
            tag = "v${version}";
            hash = "sha256-XrdvScn8Wc9F7/D16aQFvbOXdEMK0qbUVBeIKmNnhFI=";
          };

          useDune = true;
          mlPlugin = true;

          buildInputs = with rocqPackages; [
            equations
            stdlib
          ];
        };
      };

      devShells.${system}.default = pkgs.mkShell {
        packages = [
          (rocqPackages.rocq-core.withPackages (
            ps: with ps; [
              stdlib
              equations
              rocq-elpi
              coq
            ]
          ))
          pkgs.rocqPackages_9_1.vsrocq-language-server
          packages.${system}.rocq-sulfur
        ];
        ROCQPATH = "${packages.${system}.rocq-sulfur}/lib/coq/9.3/user-contrib";
        OCAMLPATH = "${packages.${system}.rocq-sulfur}/lib/ocaml/5.5.2/site-lib/";
        shellHook = ''
          rocq --version
        '';
      };
    };

}
