{
  lib,
  python3,
  fetchFromGitHub,
  nix-update-script,
}:

let
  python = python3.override {
    self = python;
    packageOverrides = _final: prev: {
      # psycopg's docs build pulls in shapely -> geos, which fails its tests on Darwin
      psycopg = prev.psycopg.overridePythonAttrs {
        outputs = [ "out" ];
        nativeBuildInputs = [ ];
        doCheck = false;
        # `psycopg_pool` is only present via `nativeCheckInputs`
        pythonImportsCheck = [
          "psycopg"
          "psycopg_c"
        ];
      };
    };
  };
  python3Packages = python.pkgs;
in
python3Packages.buildPythonApplication rec {
  pname = "postgres-mcp";
  version = "0.4.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "crystaldba";
    repo = "postgres-mcp";
    tag = "v${version}";
    hash = "sha256-GYVog/UTUJ3h8JMyjBL+nnKiYhipJI8a6trMua7N4HY=";
  };

  build-system = [ python3Packages.hatchling ];

  # psycopg-pool defaults to 30s timeout for acquiring connections, causing MCP initialization
  # to time out when starting an agent
  postPatch = ''
    substituteInPlace src/postgres_mcp/sql/sql_driver.py \
      --replace-fail \
        "min_size=1," \
        "min_size=1, timeout=5.0,"
  '';

  dependencies = with python3Packages; [
    mcp_1
    psycopg
    psycopg-pool
    pglast
    humanize
    attrs
    instructor
  ];

  pythonRelaxDeps = [ "pglast" ];

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "PostgreSQL MCP server with tuning and analysis capabilities";
    homepage = "https://github.com/crystaldba/postgres-mcp";
    license = lib.licenses.mit;
    mainProgram = "postgres-mcp";
  };
}
