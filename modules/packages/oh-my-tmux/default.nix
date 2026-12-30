{
  stdenv,
  lib,
  fetchFromGitHub,
  nix-update-script,
}:

stdenv.mkDerivation {
  pname = "oh-my-tmux";
  version = "0-unstable-2026-08-08";

  src = fetchFromGitHub {
    name = "oh-my-tmux";
    owner = "gpakosz";
    repo = ".tmux";
    rev = "58a3dcc0d718ec0fa1c0d5a2fddd640a1ad7a5b7";
    hash = "sha256-YDzbZVFhrAMBhOI8HVDxR3rEPkrEwG57IUbnZicmfn4=";
  };

  dontConfigure = true;
  dontBuild = true;

  installPhase = ''
    runHook preInstall

    mkdir $out
    cp -r ./.tmux.conf* $out

    runHook postInstall
  '';

  passthru.updateScript = nix-update-script {
    extraArgs = [ "--version=branch=master" ];
  };

  meta = {
    homepage = "https://github.com/gpakosz/.tmux";
    description = "Oh my tmux! My self-contained, pretty & versatile tmux configuration made with love";
    platforms = lib.platforms.all;
    license = lib.licenses.mit;
  };
}
