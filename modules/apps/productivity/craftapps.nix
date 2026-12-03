{
  inputs,
  ...
}:
{
  dotnix.craftapps = {
    homeManager = {
      imports = [
        inputs.craftapps.homeManagerModules.default
      ];

      programs.craftapps = {
        apps = {
          deckcraft.enable = true;
          gridcraft.enable = true;
          pdfcraft.enable = true;
          photocraft.enable = true;
          wordcraft.enable = true;
        };
        enable = true;
      };
    };

    nixos = {
      imports = [
        inputs.craftapps.nixosModules.default
      ];

      programs.craftapps = {
        enable = true;
        linkFonts = true;
      };
    };
  };
  flake-file.inputs.craftapps = {
    inputs.nixpkgs.follows = "nixpkgs";
    url = "github:avivbintangaringga/nix-craftapps";
  };
}
