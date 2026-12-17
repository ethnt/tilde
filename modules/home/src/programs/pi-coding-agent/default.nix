# Backport of nix-community/home-manager#10067
{
  config,
  lib,
  pkgs,
  ...
}:

let
  inherit (lib) mkIf mkOption;

  cfg = config.programs.pi-coding-agent;
  jsonFormat = pkgs.formats.json { };

  toPiServer =
    name: server:
    lib.hm.mcp.transformMcpServer {
      inherit server;
      extraTransforms = [
        (lib.hm.mcp.wrapEnvFilesCommand { inherit pkgs name; })
      ];
    };

  transformedMcpServers = lib.optionalAttrs (cfg.enableMcpIntegration && config.programs.mcp.enable) (
    lib.mapAttrs toPiServer config.programs.mcp.servers
  );

  mcpServers = transformedMcpServers // lib.mapAttrs toPiServer cfg.mcpServers;
in
{
  options.programs.pi-coding-agent = {
    enableMcpIntegration = mkOption {
      type = lib.types.bool;
      default = false;
      description = ''
        Whether to integrate the MCP servers config from
        {option}`programs.mcp.servers` into
        {option}`programs.pi-coding-agent.mcpServers`.

        Servers defined in {option}`programs.pi-coding-agent.mcpServers`
        take precedence over servers with the same name in
        {option}`programs.mcp.servers`. Disabled servers are retained with
        `enabled = false`.
      '';
    };

    mcpServers = mkOption {
      type = lib.types.attrsOf jsonFormat.type;
      default = { };
      description = ''
        MCP server configurations written under `mcpServers` in
        {file}`mcp.json` inside {option}`programs.pi-coding-agent.configDir`.

        Do not put secrets directly in this option: values are stored in the
        world-readable Nix store.
      '';
    };
  };

  config = mkIf (cfg.enable && mcpServers != { }) {
    home.file."${cfg.configDir}/mcp.json".source = jsonFormat.generate "pi-coding-agent-mcp.json" {
      inherit mcpServers;
    };
  };
}
