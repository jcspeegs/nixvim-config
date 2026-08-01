{
  description = "Personal nixvim configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nixvim = {
      url = "github:nix-community/nixvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    self,
    nixpkgs,
    nixvim,
  }: let
    systems = ["x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin"];
    forEachSystem = nixpkgs.lib.genAttrs systems;
    pkgsFor = system: nixpkgs.legacyPackages.${system};
  in {
    # For standalone testing: `nix run .#nvim` inside this repo
    packages = forEachSystem (
      system: let
        pkgs = pkgsFor system;
      in {
        nvim = nixvim.legacyPackages.${system}.makeNixvimWithModule {
          inherit pkgs;
          module = ./config;
        };
      }
    );

    # For consuming from a home-manager config (this NixOS repo).
    homeModules.default = {
      imports = [nixvim.homeModules.nixvim];
      programs.nixvim = {
        enable = true;
        imports = [./config];
      };
    };

    checks = forEachSystem (
      system: let
        pkgs = pkgsFor system;
        nvim = self.packages.${system}.nvim;
        src = pkgs.lib.cleanSource ./.;
      in {
        build = nvim;

        lint-statix = pkgs.runCommand "lint-statix" {nativeBuildInputs = [pkgs.statix];} ''
          statix check ${src}
          touch $out
        '';

        lint-deadnix = pkgs.runCommand "lint-deadnix" {nativeBuildInputs = [pkgs.deadnix];} ''
          deadnix --fail ${src}
          touch $out
        '';

        fmt-check = pkgs.runCommand "fmt-check" {nativeBuildInputs = [pkgs.alejandra];} ''
          alejandra --check ${src}
          touch $out
        '';

        smoke-test = pkgs.runCommand "smoke-test" {nativeBuildInputs = [nvim];} ''
          export HOME=$TMPDIR
          nvim --headless -c "luafile ${./test/smoke_test.lua}" -c qa
          touch $out
        '';
      }
    );
  };
}
