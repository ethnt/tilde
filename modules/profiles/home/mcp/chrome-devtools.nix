{ lib, pkgs, ... }: {
  programs.mcp.servers.chrome-devtools = {
    command = lib.getExe pkgs.chrome-devtools-mcp;
    args = [ "--no-usage-statistics" ];
  };
}
