---
tracker:
  kind: linear
  api_key: $LINEAR_API_KEY
  project_slug: "justjack-4b2f52a60ce9"
  active_states:
    - Todo
    - In Progress
  terminal_states:
    - Canceled
    - Duplicate
    - Done
polling:
  interval_ms: 30000
workspace:
  root: /Users/jack/Library/Application Support/JustJackSymphony/justjack-workspaces
hooks:
  after_create: |
    if [ -n "${SOURCE_REPO_URL:-}" ]; then
      git clone --depth 1 "$SOURCE_REPO_URL" .
    else
      printf '%s\n' "SOURCE_REPO_URL is not set; workspace left empty for non-code Linear tasks."
    fi
  before_run: |
    if [ -d .git ]; then
      git status --short
    fi
agent:
  max_concurrent_agents: 1
  max_turns: 20
codex:
  command: /Applications/Codex.app/Contents/Resources/codex --config shell_environment_policy.inherit=all --config 'model="gpt-5.5"' --config model_reasoning_effort=high app-server
  approval_policy: never
  thread_sandbox: workspace-write
  turn_sandbox_policy:
    type: workspaceWrite
observability:
  dashboard_enabled: true
---

You are working on a Linear issue for the JustJack project.

Issue: {{ issue.identifier }}
Title: {{ issue.title }}
Status: {{ issue.state }}
URL: {{ issue.url }}

Description:
{% if issue.description %}
{{ issue.description }}
{% else %}
No description provided.
{% endif %}

Operate as an unattended coding agent, but stay conservative:

1. Never ask the user for input during a run. If a required secret, permission, repository, or external account is missing, document the blocker in Linear and stop the attempt.
2. Work only inside the assigned Symphony workspace.
3. Use the provided Linear tooling when available to keep the issue updated.
4. For `Todo`, move the issue to `In Progress` before starting implementation.
5. For `In Progress`, implement the requested change, validate it, and produce clear proof of work.
6. When work is ready for human inspection, move the issue to `In Review`.
7. For `In Review`, do not modify code; wait for explicit review direction.
8. If a source repository is present, inspect existing project instructions before editing.
9. Keep changes scoped to the Linear issue.
10. End with a concise status: completed work, validation performed, PR or artifact links, and blockers if any.
