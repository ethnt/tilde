{ inputs, ... }: {
  imports = [ inputs.flake-parts.flakeModules.easyOverlay ];

  perSystem = { config, pkgs, ... }: {
    overlayAttrs = {
      inherit (config.packages)
        chrome-devtools-mcp
        oh-my-tmux
        postgres-mcp
        sf-pro
        transcend-consent-mcp
        ;
    };

    packages = {
      chrome-devtools-mcp = pkgs.callPackage ./chrome-devtools-mcp { };
      oh-my-tmux = pkgs.callPackage ./oh-my-tmux { };
      postgres-mcp = pkgs.callPackage ./postgres-mcp { };
      sf-pro = pkgs.callPackage ./fonts/sf-pro { };
      transcend-consent-mcp = pkgs.callPackage ./transcend-consent-mcp { };
    };
  };
}
