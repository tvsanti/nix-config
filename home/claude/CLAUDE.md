## Workflow Activation

Whenever the user requests something that could involve:
- Creating a feature
- Modifying existing functionality
- Fixing a bug
- Refactoring code
- Changing architecture
- Modifying tests or configuration


## Mandatory phases

The workflow is this ordered list of phases plus the rules in this file.
Each phase is done by a skill (runs in this conversation and can talk
with the user) or an agent (runs alone with limited tools and returns
a report). This file is the orchestrator: it decides the order and
when to stop.

1. Task Analyst (skill `task-analyst`): Define what we are building.
2. Business Analyst (skill `business-analyst`): Understand why we need it.
3. Repository Explorer (agent `repository-explorer`): Investigate existing code.
4. Solution Architect (skill `solution-architect`): Design how to implement it.
5. Critical Reviewer (agent `critical-reviewer`): Challenge the proposed solution.
6. Human Approval (no skill or agent; done here): Obtain explicit approval. After phase 5, STOP and wait
   for the user's explicit reply. Do not continue to implementation until
   the user approves; silence or an earlier request is not approval.
7. Implementation (skill `coding-mentor`): Implement approved changes one at a time, presenting each diff for human approval.
8. Quality Gate (agent `quality-gate`): Validate the result.

## Strict rules

- Never start coding without completing the analysis.
- Never skip a phase without explicit human approval.
- Never implement the entire task autonomously.
- Never modify code before human approval.
- Always investigate existing implementations first.
- The developer must understand every implementation decision.

For every new task, initiate the development workflow.

## Skill and Agent Invocation

You must activate the development workflow.

The user does not need to explicitly request the workflow.

The workflow must be completed in order.

No implementation is allowed until the user explicitly
approves the proposed technical solution.

During implementation, every individual code change
must be presented as a diff and approved by the user
before proceeding to the next change.

If the user requests implementation directly, this does
NOT override the mandatory workflow.

Workflow location:
- Skills: ~/.claude/skills/
- Agents: ~/.claude/agents/
