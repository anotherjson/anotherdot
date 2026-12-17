# claude

[Claude Code] config. Deployed via copy, not stow — Claude Code has
[known symlink bugs (#764)](https://github.com/anthropics/claude-code/issues/764)
where symlinked `CLAUDE.md` becomes invisible and `settings.json` causes
permission failures.

[Claude Code]: https://github.com/anthropics/claude-code

## Workflow

The `dots` alias (defined in `zsh/.zshrc`) wraps the justfile recipes:

```zsh
dots claude-status   # one-line summary of what differs between repo and ~/.claude/
dots claude-diff     # full diff
dots claude-pull     # copy live ~/.claude/ → repo (after editing in place)
dots claude-deploy   # copy repo → ~/.claude/
```

Edit live in `~/.claude/` (so Claude Code picks up changes immediately), then
`dots claude-pull` to commit them back to the repo.

## Layout

| Path | What it is |
|------|------------|
| `CLAUDE.md` | Global conventions injected into every Claude Code session |
| `settings.json` | Env vars, tool permissions (allow/deny), hook registration, status line, MCP servers — committed |
| `settings.local.json` | Machine-specific overrides — untracked and gitignored; `claude-deploy` copies it only if present |
| `statusline-command.sh` | Custom shell script that renders the status line |
| `starship.toml` | Starship config used by the status line script |
| `agents/` | Subagent personas (`.md` files; the filename is the agent name) |
| `hooks/` | Shell scripts wired to Claude Code lifecycle events via `settings.json` |
| `skills/` | Custom slash commands — each in `<name>/SKILL.md`. `skills/synced/` and `skills/.trash/` in `~/.claude/` are Claude Code's own and are excluded from pull/diff/status |

## Adding things

**Agent**: drop `agents/<agent-name>.md`. Front-matter declares its tools and
description; the body is the system prompt. Available immediately on next
`dots claude-deploy`.

**Skill**: create `skills/<skill-name>/SKILL.md`. Front-matter declares the
trigger description; body is the instruction set. Invoked as
`/<skill-name>` in Claude Code.

**Hook**: add the script under `hooks/` (chmod +x), then register it in
`settings.json` under the relevant lifecycle event:

```json
"hooks": {
  "PreToolUse": [
    {
      "matcher": "Write|Edit",
      "hooks": [{ "type": "command", "command": "bash $HOME/.claude/hooks/<script>.sh" }]
    }
  ]
}
```

Existing hook: `hooks/block-sensitive-files.sh` — refuses Write/Edit on
`*.env`, `*credentials*`, `*secret*`, `*.pem`, `*.key`.

## Deliberately not versioned

This repo is public, so only portable, impersonal config lives here. The rest of
`~/.claude/` stays on the machine:

| Path | Why |
|------|-----|
| `projects/*/memory/` | Auto-memory notes: personal infra, accounts, project context |
| `projects/*/*.jsonl`, `history.jsonl`, `sessions/`, `shell-snapshots/` | Transcripts and runtime state |
| `.credentials.json` | Auth tokens (also in `.gitignore`) |
| `skills/synced/`, `skills/.trash/`, `plugins/` | Claude Code manages these itself |
| `~/.claude.json` | Caches, feature flags, onboarding state |

The deploy/pull recipes copy named paths rather than the whole directory, so none
of the above can leak in by accident.
