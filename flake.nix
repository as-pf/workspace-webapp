{
  description = "workspace webapp setting";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = { self, nixpkgs }:

  let
    system = "aarch64-darwin";
    pkgs = import nixpkgs { inherit system; };
  in
  {
    devShells.${system}.default = pkgs.mkShell {
      packages = [
        pkgs.nodejs_24
        pkgs.mkcert
      ];

      shellHook = ''
        echo "node: $(node -v)"
        echo "npm: $(npm -v)"
        echo "mkcert: $(mkcert -version)"
      '';
    };
  };
}
