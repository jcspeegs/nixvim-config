{
  description = "Personal nixvim configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nixvim = {
      url = "github:nix-community/nixvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, nixvim }:
  let
    systems = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];  
    forEachSystem = nixpkgs.lib.genAttrs systems;
    pkgsFor = system: nixpkgs.legacyPackages.${system};
  in {
    # For standalone testing: `nix run .#nvim` inside this repo
    packages = forEachSystem (system:
      let pkgs = pkgsFor system; in {
        nvim = nixvim.legacyPackages.${system}.makeNixvimWithModule {
          inherit pkgs;
          module = ./config;
        };
      }
    );
   
    # For consuming from a home-manager config (this NixOS repo).
    homeModules.default = {
      imports = [ nixvim.homeModules.nixvim ];
      programs.nixvim = {
        enable = true;
        imports = [ ./config ];
      };
    };
  };
}
