{
  lib,
  stdenv,
  fetchFromGitHub,
  nodejs,
  pnpm_10,
  fetchPnpmDeps,
  pnpmConfigHook,
  makeWrapper,
  nix-update-script,
}:

stdenv.mkDerivation rec {
  pname = "transcend-mcp";
  version = "2.7.4";

  src = fetchFromGitHub {
    owner = "transcend-io";
    repo = "tools";
    tag = "@transcend-io/mcp@${version}";
    hash = "sha256-QDYSfVCtPrOf94Kqz5LeXgHbKrIohW+p9gareL6JHFo=";
  };

  pnpmWorkspaces = [ "@transcend-io/mcp..." ];

  pnpmDeps = fetchPnpmDeps {
    inherit
      pname
      version
      src
      pnpmWorkspaces
      ;
    pnpm = pnpm_10;
    fetcherVersion = 4;
    hash = "sha256-28nTH6Xe3v/MuJU6I5sQovcENJquP3Oj6GnyNnov9as=";
  };

  nativeBuildInputs = [
    nodejs
    pnpm_10
    pnpmConfigHook
    makeWrapper
  ];

  buildPhase = ''
    runHook preBuild

    pnpm exec turbo run build --filter="@transcend-io/mcp..."

    pnpm --filter="@transcend-io/mcp" exec \
      tsdown src/cli.ts \
      --deps.alwaysBundle '/.*/' \
      --no-dts --no-sourcemap --no-clean \
      --out-dir "$NIX_BUILD_TOP/dist-standalone"

    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p "$out/lib"
    cp -r "$NIX_BUILD_TOP/dist-standalone" "$out/lib/transcend-mcp"

    makeWrapper ${lib.getExe nodejs} "$out/bin/transcend-mcp" \
      --add-flags "$out/lib/transcend-mcp/cli.mjs"

    runHook postInstall
  '';

  passthru.updateScript = nix-update-script {
    extraArgs = [
      "--version-regex"
      "@transcend-io/mcp@(.*)"
    ];
  };

  meta = {
    description = "Transcend MCP server with all domain tools";
    homepage = "https://github.com/transcend-io/tools/tree/main/packages/mcp/mcp";
    license = lib.licenses.asl20;
    platforms = lib.platforms.all;
    mainProgram = "transcend-mcp";
  };
}
