{
  programs.rex = {
    enable = true;

    sshGuard = false;

    config = ''
      rex.bind("alt+cmd+t", "client.theme.import")
      rex.bind("shift+cmd+t", "client.theme.change")

      -- tmux bindings, as oh-my-tmux sets them up (see ./tmux). Both of its
      -- prefixes work, and pressing a prefix twice sends it to the terminal.
      -- Keys are written unshifted: `shift+5` is `%`.
      local tmux_prefixes = { "ctrl+b", "ctrl+a" }
      local tmux_bindings = {
        -- Windows (Rex tabs). oh-my-tmux counts windows from 1.
        { "c", "client.tab.new" },
        { ",", "client.tab.rename" },
        { "shift+7", "client.tab.close" },
        { "ctrl+h", "client.tab.previous" },
        { "ctrl+l", "client.tab.next" },
        { "ctrl+shift+h", "client.tab.move.backward" },
        { "ctrl+shift+l", "client.tab.move.forward" },
        { "0", "client.tab.goto", { index = 10 } },

        -- Panes
        { "-", "pane.split", { direction = "down" } },
        { "shift+-", "pane.split", { direction = "right" } },
        { "shift+'", "pane.split", { direction = "down" } },
        { "shift+5", "pane.split", { direction = "right" } },
        { "h", "pane.focus", { direction = "left" } },
        { "j", "pane.focus", { direction = "down" } },
        { "k", "pane.focus", { direction = "up" } },
        { "l", "pane.focus", { direction = "right" } },
        { "left", "pane.focus", { direction = "left" } },
        { "down", "pane.focus", { direction = "down" } },
        { "up", "pane.focus", { direction = "up" } },
        { "right", "pane.focus", { direction = "right" } },
        { "o", "pane.focus_next" },
        { "shift+h", "pane.resize", { direction = "left" } },
        { "shift+j", "pane.resize", { direction = "down" } },
        { "shift+k", "pane.resize", { direction = "up" } },
        { "shift+l", "pane.resize", { direction = "right" } },
        { "ctrl+left", "pane.resize", { direction = "left" } },
        { "ctrl+down", "pane.resize", { direction = "down" } },
        { "ctrl+up", "pane.resize", { direction = "up" } },
        { "ctrl+right", "pane.resize", { direction = "right" } },
        { "shift+e", "pane.balance" },
        { "z", "pane.zoom" },
        { "shift+=", "pane.zoom" },
        { "shift+1", "pane.move_to_new_tab" },
        { "x", "pane.close" },

        -- Sessions
        { "ctrl+c", "session.new" },
        { "ctrl+f", "session.switch" },
        { "s", "session.switch" },
        { "shift+4", "session.rename" },
        { "shift+9", "session.previous" },
        { "shift+0", "session.next" },

        -- Copy and paste
        { "enter", "pane.copy_mode.enter" },
        { "[", "pane.copy_mode.enter" },
        { "]", "pane.paste" },
        { "p", "pane.paste" },

        -- Other
        { "shift+;", "client.palette.toggle" },
        { "r", "client.config.reload" },
      }

      for i = 1, 9 do
        table.insert(tmux_bindings, { tostring(i), "client.tab.goto", { index = i } })
      end

      for _, prefix in ipairs(tmux_prefixes) do
        rex.bind(prefix .. ">" .. prefix, "pane.send_key", { key = prefix })
        for _, b in ipairs(tmux_bindings) do
          rex.bind(prefix .. ">" .. b[1], b[2], b[3])
        end
      end
    '';

    client.themes."Nord Dark" = ''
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

    client.themes."Nord Light" = ''
      background = e5e9f0
      foreground = 414858
      cursor-color = 7bb3c3
      cursor-text = 3b4252
      selection-background = d8dee9
      selection-foreground = 4c556a

      palette = 0=#3b4252
      palette = 1=#bf616a
      palette = 2=#96b17f
      palette = 3=#c5a565
      palette = 4=#81a1c1
      palette = 5=#b48ead
      palette = 6=#7bb3c3
      palette = 7=#a5abb6
      palette = 8=#4c566a
      palette = 9=#bf616a
      palette = 10=#96b17f
      palette = 11=#c5a565
      palette = 12=#81a1c1
      palette = 13=#b48ead
      palette = 14=#82afae
      palette = 15=#eceff4
    '';

    client.settings = {
      "interface.appearance.scheme" = "dark";
      "interface.app_icon.show_app_icon" = "dock_only";
      "interface.pane_padding.horizontal" = 8;
      "interface.toolbar.layout" = "left";

      "themes.dark.palette" = "Nord Dark";
      "themes.light.palette" = "Nord Light";

      "terminal.typography.font" = "PragmataPro Mono Liga";
      "terminal.typography.size" = 16;
      "terminal.typography.line_height" = 18;
      "terminal.advanced_fonts.smoothing" = false;
      "terminal.cursor.style" = "bar";
      "terminal.keyboard.option" = "sends_alt";
      "terminal.scrolling.smooth" = true;
    };
  };
}
