{ lib, ... }: {
  programs.rex.enable = true;

  xdg.configFile."rex/themes/nord".text = ''
    background = 2e3440
    foreground = d8dee9
    cursor-color = d8dee9
    selection-background = 4c566a
    selection-foreground = d8dee9

    palette = 0=#3b4252
    palette = 1=#bf616a
    palette = 2=#a3be8c
    palette = 3=#ebcb8b
    palette = 4=#81a1c1
    palette = 5=#b48ead
    palette = 6=#88c0d0
    palette = 7=#e5e9f0
    palette = 8=#4c566a
    palette = 9=#bf616a
    palette = 10=#a3be8c
    palette = 11=#ebcb8b
    palette = 12=#81a1c1
    palette = 13=#b48ead
    palette = 14=#8fbcbb
    palette = 15=#eceff4
  '';

  xdg.configFile."rex/init.lua".text = ''
    rex.bind("alt+cmd+t", "client.theme.import")
    rex.bind("shift+cmd+t", "client.theme.change")
  '';

  home.activation.rexConfigReload = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    if [ -x "/Applications/Rex.app/Contents/MacOS/rex" ]; then
      /Applications/Rex.app/Contents/MacOS/rex config reload >/dev/null 2>&1 || true
    fi
  '';
}
