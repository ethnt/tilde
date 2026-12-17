{
  lib,
  stdenvNoCC,
  fetchurl,
  _7zz,
}:

stdenvNoCC.mkDerivation {
  pname = "sf-pro";
  version = "0-unstable-2026-12-03";

  src = fetchurl {
    name = "SF-Pro.dmg";
    urls = [
      "https://web.archive.org/web/20261208170050id_/https://devimages-cdn.apple.com/design/resources/download/SF-Pro.dmg"
      "https://devimages-cdn.apple.com/design/resources/download/SF-Pro.dmg"
    ];
    hash = "sha256-CtitFyghLPSBIGyYseX4r+bo2XPhTRw30SXW5Uma1u0=";
  };

  nativeBuildInputs = [ _7zz ];

  unpackPhase = ''
    runHook preUnpack

    7zz x -y "$src" -odmg > /dev/null
    7zz x -y dmg/*.pkg -opkg > /dev/null
    7zz x -y pkg/*.pkg/Payload -opayload > /dev/null
    7zz x -y 'payload/Payload~' -oroot > /dev/null

    runHook postUnpack
  '';

  sourceRoot = "root/Library/Fonts";

  installPhase = ''
    runHook preInstall

    install -m444 -Dt $out/share/fonts/opentype *.otf
    install -m444 -Dt $out/share/fonts/truetype *.ttf

    runHook postInstall
  '';

  meta = {
    description = "Apple San Francisco Pro font";
    homepage = "https://developer.apple.com/fonts/";
    license = lib.licenses.unfree;
    platforms = lib.platforms.all;
  };
}
