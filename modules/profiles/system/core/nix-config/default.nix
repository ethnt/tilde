{ config, pkgs, ... }: {
  sops = {
    secrets = {
      nix-conf-github-pat = {
        sopsFile = ./secrets.json;
      };

      nix-attic-cache-token = {
        sopsFile = ./secrets.json;
      };
    };

    templates = {
      "nix/nix-conf-access-tokens" = {
        content = ''
          access-tokens = github.com=${config.sops.placeholder.nix-conf-github-pat}
        '';
        mode = "0400";
      };

      "nix/netrc" = {
        content = ''
          machine cache.e10.camp
          password ${config.sops.placeholder.nix-attic-cache-token}
        '';
        mode = "0400";
      };
    };
  };

  nixpkgs = {
    # NOTE: This relies on all hosts having the same `system`. If a system comes along that is different, this cannot
    # be set to the flake-wide `pkgs`, as it is here: https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-nixpkgs.pkgs
    inherit pkgs;

    flake = {
      setFlakeRegistry = true;
      setNixPath = true;
    };
  };

  nix = {
    extraOptions = "!include ${config.sops.templates."nix/nix-conf-access-tokens".path}";
    settings = {
      netrc-file = config.sops.templates."nix/netrc".path;
      extra-substituters = [ "https://cache.e10.camp/tilde" ];
      extra-trusted-public-keys = [ "tilde:Urwh7kyCsSsNmV1gu4sMYFVZCI0ZPwEXjxxtNH06G8U=" ];
    };
    gc.automatic = true;
  };

}
