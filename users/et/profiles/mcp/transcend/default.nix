{
  config,
  lib,
  pkgs,
  ...
}:
let
  transcend-mcp-wrapper = pkgs.writeShellScript "transcend-mcp-wrapper" ''
    export TRANSCEND_API_KEY="$(cat ${config.sops.secrets.transcend_consent_mcp_api_key.path})"
    exec ${lib.getExe pkgs.transcend-mcp}
  '';
in
{
  sops.secrets = {
    transcend_consent_mcp_api_key.sopsFile = ./secrets.json;
  };

  programs.mcp.servers.transcend = {
    command = toString transcend-mcp-wrapper;
    env = {
      TRANSCEND_API_URL = "https://api.us.transcend.io";
    };
  };
}
