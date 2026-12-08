{ inputs, ... }: {
  imports = [ inputs.flake-parts.flakeModules.easyOverlay ];

  flake.overlays.python-packages = _: prev: {
    pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
      (
        _: pyprev:
        prev.lib.genAttrs [ "backrefs" "httpcore2" ] (
          name:
          if pyprev.python.pythonVersion == "3.12" then
            pyprev.${name}.overridePythonAttrs (_: {
              doCheck = false;
            })
          else
            pyprev.${name}
        )
      )
    ];
  };

  perSystem = { system, ... }: {
    overlayAttrs =
      let
        nixpkgs-master = import inputs.nixpkgs-master {
          inherit system;

          config.allowUnfree = true;
        };
      in
      {
        inherit (nixpkgs-master) ghostty-bin zed-editor;

        zjstatus = inputs.zjstatus.packages.${system}.default;
      };
  };
}
