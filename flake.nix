{
  description = "Learning Formal Methods Through Text Adventures";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  inputs.org-to-markua = {
    url = "github:Atalanta/org-to-markua";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { self, nixpkgs, org-to-markua, ... }:
    let
      systems = [ "x86_64-linux" "aarch64-darwin" ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system:
        f system nixpkgs.legacyPackages.${system});
    in {
      checks = forAllSystems (system: pkgs: {
        manuscript = self.packages.${system}.manuscript;
      });

      devShells = forAllSystems (system: pkgs: {
        default = pkgs.mkShell {
          packages = [
            org-to-markua.packages.${system}.default
            pkgs.gh
            pkgs.jq
          ];
        };
      });

      packages = forAllSystems (system: pkgs: {
        manuscript =
          pkgs.runCommand "manuscript" {
            nativeBuildInputs = [
              org-to-markua.packages.${system}.default
            ];
          } ''
            mkdir -p $out/manuscript

            for chapter in ${./book}/*.org; do
              name=$(basename "$chapter" .org)

              org-to-markua "$chapter" \
                -o "$out/manuscript/$name.md"

              echo "$name.md" >> "$out/manuscript/Book.txt"
            done
          '';
      });
    };
}
