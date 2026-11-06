{
  programs.claude-code = {
    enable = true;
    context = ./claude/CLAUDE.md;
    skills = ./claude/skills;
    agentsDir = ./claude/agents;
    mutableSettings = true;
    settings.permissions.ask = [ "Edit" "Write" "NotebookEdit" ];
  };
}
