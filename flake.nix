{
  description = "Aider chat flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config.allowUnfree = true;
        };
        aider-chat = pkgs.callPackage ./package.nix { };
      in
      {
        packages.default = aider-chat;
        packages.aider-chat = aider-chat;

        apps.default = {
          type = "app";
          program = "${aider-chat}/bin/aider";
        };

        devShells.default = pkgs.mkShell {
          buildInputs = [ aider-chat ];
          shellHook = ''
            echo "Aider chat shell"
            echo "Run: aider"
          '';
        };
      }
    );
}
