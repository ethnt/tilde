{ inputs, ... }: {
  imports = [ inputs.flake-parts.flakeModules.easyOverlay ];

  perSystem = { config, pkgs, ... }: {
    overlayAttrs = {
      inherit (config.packages)
        chrome-devtools-mcp
        oh-my-tmux
        postgres-mcp
        sf-pro
        transcend-mcp
        ;
    };

    packages = {
      chrome-devtools-mcp = pkgs.callPackage ./chrome-devtools-mcp { };
      oh-my-tmux = pkgs.callPackage ./oh-my-tmux { };
      postgres-mcp = pkgs.callPackage ./postgres-mcp { };
      sf-pro = pkgs.callPackage ./fonts/sf-pro { };
      transcend-mcp = pkgs.callPackage ./transcend-mcp { };
    };
  };
}
