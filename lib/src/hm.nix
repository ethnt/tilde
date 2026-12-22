{ flake, withSystem, ... }:

let
  inherit (flake) inputs secrets;

  l = inputs.nixpkgs.lib // builtins;

  sharedModules =
    l.attrValues flake.homeModules
    ++ (with inputs; [
      sops-nix.homeManagerModules.sops
      rex.homeManagerModules.default
      agent-skills.homeManagerModules.default
    ]);

  extraSpecialArgs = {
    inherit flake inputs secrets;
    suites = flake.suites.home;
    profiles = flake.profiles.home;
  };

  # Creates a new entry for `homeConfigurations` using `homeManagerConfiguration`
  mkHomeManagerConfiguration =
    { system, configuration }:
    withSystem system (
      { pkgs, ... }:
      inputs.home-manager.lib.homeManagerConfiguration {
        inherit pkgs extraSpecialArgs;
        modules = sharedModules ++ [ configuration ];
      }
    );

in
{
  inherit sharedModules extraSpecialArgs mkHomeManagerConfiguration;
}
