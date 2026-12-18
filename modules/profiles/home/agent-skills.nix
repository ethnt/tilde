{
  programs.agent-skills = {
    enable = true;

    sources = {
      mattpocock = {
        path =
          (fetchTree {
            type = "github";
            owner = "mattpocock";
            repo = "skills";
            rev = "61703f8f71d668e40369940cc95e0d758d02e67b";
            narHash = "sha256-DyMKTrOgl2y2Zzw8jMeSJmXpaeDROrUUjrPlN+H3fsM=";
          }).outPath;
        subdir = "skills";
      };
    };

    skills.explicit = {
      grill-me = {
        from = "mattpocock";
        path = "productivity/grill-me";
      };

      grilling = {
        from = "mattpocock";
        path = "productivity/grilling";
      };

      grill-with-docs = {
        from = "mattpocock";
        path = "engineering/grill-with-docs";
      };

      tdd = {
        from = "mattpocock";
        path = "engineering/tdd";
      };

      handoff = {
        from = "mattpocock";
        path = "productivity/handoff";
      };
    };

    targets = {
      agents = {
        enable = true;
        structure = "link";
        dest = ".agents/skills";
      };

      claude = {
        enable = true;
        structure = "link";
        dest = ".claude/skills";
      };
    };
  };
}
