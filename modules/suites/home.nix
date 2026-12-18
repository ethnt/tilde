{ profiles }:

with profiles;

{
  base = [
    attic
    atuin
    autojump
    bat
    certs
    direnv
    fish
    fzf
    ghostty
    helix
    jujutsu
    man
    navi
    paths
    rex
    rippkgs
    sops
    starship
    tmux.default
    tools.common
    tools.darwin
    xdg
    zed-editor
    zellij
    zsh
  ];

  development = [
    claude-code
    gh
    git.common
    git.difftastic
    git.mergiraf
    git.worktrunk
    mcp.chrome-devtools
    mcp.context7
    mcp.default
    mcp.memory
    mcp.nixos
    mise
    opencode.default
    pi.default
    tuicr
    worktrunk
    vscode
  ];

  identity = [ gnupg.default ];

  work = [
    agent-skills
    git.large-repos
    mcp.vercel
  ];

  minimal = [
    autojump
    bat
    fish
    fzf
    gh
    git.common
    navi
    starship
    tools.common
  ];
}
