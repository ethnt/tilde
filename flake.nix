{
  description = "tilde";

  nixConfig = {
    extra-experimental-features = "nix-command flakes";

    extra-deprecated-features = "broken-string-indentation or-as-identifier";

    extra-substituters = [
      "https://cache.nixos.org"
      "https://cache.lix.systems"
      "https://cache.e10.camp/tilde"
      "https://tilde.cachix.org"
      "https://nix-community.cachix.org"
      "https://numtide.cachix.org"
      "https://cache.numtide.com"
    ];

    extra-trusted-public-keys = [
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
      "cache.lix.systems:aBnZUw8zA7H35Cz2RyKFVs3H4PlGTLawyY5KRbvJR8o="
      "tilde:Urwh7kyCsSsNmV1gu4sMYFVZCI0ZPwEXjxxtNH06G8U="
      "tilde.cachix.org-1:vjup2ixrsWKk+v8FXCqusKWBRwU0l7EzumjnMV4n2Vg="
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      "numtide.cachix.org-1:2ps1kLBUWjxIneOy1Ik6cQjb41X0iXVXeHigGmycPPE="
      "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="
    ];
  };

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";

    nixpkgs-master.url = "github:nixos/nixpkgs";

    flake-parts.url = "github:hercules-ci/flake-parts";

    nix-darwin.url = "github:nix-darwin/nix-darwin";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";

    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    flake-root.url = "github:srid/flake-root";

    haumea.url = "github:nix-community/haumea";
    haumea.inputs.nixpkgs.follows = "nixpkgs";

    sops-nix.url = "github:Mic92/sops-nix";
    sops-nix.inputs.nixpkgs.follows = "nixpkgs";

    treefmt.url = "github:numtide/treefmt-nix";
    treefmt.inputs.nixpkgs.follows = "nixpkgs";

    # tilde-secrets.url = "git+ssh://git@github.com/ethnt/tilde-secrets";
    tilde-secrets.url = "git+file:///Users/et/Workspace/personal/tilde-secrets";

    emacs-overlay.url = "github:nix-community/emacs-overlay";
    emacs-overlay.inputs.nixpkgs.follows = "nixpkgs";

    llm-agents.url = "github:numtide/llm-agents.nix";
    llm-agents.inputs.nixpkgs.follows = "nixpkgs";

    pragmatapro.url = "git+ssh://git@github.com/ethnt/pragmatapro";
    pragmatapro.inputs.nixpkgs.follows = "nixpkgs";
    pragmatapro.inputs.flake-parts.follows = "flake-parts";

    rex.url = "https://pkgs.superlogical.com/rex/nix/stable.tar.gz";
    rex.inputs.nixpkgs.follows = "nixpkgs";

    actions-nix.url = "github:nialov/actions.nix";
    actions-nix.inputs.nixpkgs.follows = "nixpkgs";

    zjstatus.url = "github:dj95/zjstatus";
    zjstatus.inputs.nixpkgs.follows = "nixpkgs";

    agent-skills.url = "github:Kyure-A/agent-skills-nix";
    agent-skills.inputs.nixpkgs.follows = "nixpkgs";

    flake-compat.url = "github:edolstra/flake-compat";
    flake-compat.flake = false;
  };

  outputs =
    inputs@{ self, flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86_64-linux"
        "aarch64-darwin"
      ];

      imports = [
        ./lib

        ./modules/packages

        ./modules/overlays

        ./modules/core/secrets.nix
        ./modules/core/flake-root.nix

        ./modules/development/ci.nix
        ./modules/development/shell.nix
        ./modules/development/treefmt.nix

        ./modules/darwin/default.nix
        ./modules/home/default.nix

        ./modules/profiles/default.nix
        ./modules/suites/default.nix

        ./hosts
        ./users
      ];

      perSystem = { system, ... }: {
        _module.args.pkgs = import inputs.nixpkgs {
          inherit system;

          overlays = with inputs; [
            self.overlays.default
            self.overlays.python-packages
            pragmatapro.overlays.default
            emacs-overlay.overlays.default
            llm-agents.overlays.shared-nixpkgs
          ];

          config = {
            allowUnfree = true;
            permittedInsecurePackages = [ "pnpm-9.15.9" ];
          };
        };
      };
    };
}
