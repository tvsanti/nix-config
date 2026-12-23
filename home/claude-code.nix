{ lib, osConfig, ... }:
let
  withWorkflow = osConfig.networking.hostName != "pc-xabia";
in
{
  programs.claude-code = {
    enable = true;
    mutableSettings = true;
    settings.permissions.ask = [ "Edit" "Write" "NotebookEdit" ];
  } // lib.optionalAttrs withWorkflow {
    context = ./claude/CLAUDE.md;
    skills = ./claude/skills;
    agentsDir = ./claude/agents;
  };
}
