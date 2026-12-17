{
  lib,
  stdenvNoCC,
  fetchurl,
  nodejs,
  makeWrapper,
  nix-update-script,
}:

stdenvNoCC.mkDerivation rec {
  pname = "chrome-devtools-mcp";
  version = "1.15.0";

  src = fetchurl {
    url = "https://registry.npmjs.org/chrome-devtools-mcp/-/chrome-devtools-mcp-${version}.tgz";
    hash = "sha256-wffSD85ywWJN6wOBw6wagAm/v0pIAHz7HxorACIJ1uk=";
  };

  nativeBuildInputs = [ makeWrapper ];

  dontBuild = true;

  installPhase = ''
    runHook preInstall

    mkdir -p "$out/lib/chrome-devtools-mcp"
    cp -r . "$out/lib/chrome-devtools-mcp"

    for bin in chrome-devtools-mcp chrome-devtools; do
      makeWrapper ${lib.getExe nodejs} "$out/bin/$bin" \
        --add-flags "$out/lib/chrome-devtools-mcp/out/Default/gen/src/bin/$bin.js" \
        --set-default CHROME_DEVTOOLS_MCP_NO_UPDATE_CHECKS 1 \
        --set-default CHROME_DEVTOOLS_MCP_NO_USAGE_STATISTICS 1
    done

    runHook postInstall
  '';

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "MCP server for Chrome DevTools";
    homepage = "https://github.com/ChromeDevTools/chrome-devtools-mcp";
    license = lib.licenses.asl20;
    platforms = lib.platforms.all;
    mainProgram = "chrome-devtools-mcp";
  };
}
