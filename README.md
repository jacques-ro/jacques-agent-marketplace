# jacques-agent-marketplace

Agent skills grouped into plugins by domain, installable in Claude Code, Codex and OpenCode.

| Plugin | Skills |
| --- | --- |
| `architecture` | `arc42-architecture`, `backend-architecture` |
| `documentation` | `documentation`, `documentation-review` |
| `frontend` | `frontend-design` |
| `testing` | `playwright-cli` |
| `devops` | `teamcity-cli` |
| `workflow` | `code-cleanup`, `semantic-review`, `implement-task` |

Run the commands from the repository root. After pushing to a Git host, replace `./` with the repository URL.

## Claude Code

```bash
claude plugin marketplace add ./
claude plugin install documentation@jacques-agent-marketplace
```

## Codex

```bash
codex plugin marketplace add ./
codex plugin add documentation@jacques-agent-marketplace
```

## OpenCode

OpenCode has no plugin marketplace for skills. The script links a plugin's skills into `~/.config/opencode/skills`, so `git pull` updates them.

```bash
bash scripts/install-opencode.sh documentation frontend
bash scripts/install-opencode.sh --all
bash scripts/install-opencode.sh --remove documentation
```

OpenCode also reads `~/.claude/skills` and `~/.agents/skills`.

## Layout

```
.claude-plugin/marketplace.json    Claude Code catalog
.agents/plugins/marketplace.json   Codex catalog
plugins/<domain>/
  .claude-plugin/plugin.json
  .codex-plugin/plugin.json
  skills/<skill>/SKILL.md          shared by all three tools
```

## Changing plugins

- Add a skill: create `plugins/<domain>/skills/<skill>/SKILL.md`.
- Add a plugin: create both `plugin.json` files and add an entry to both catalogs.
- Release a change: raise `version` in both `plugin.json` files of the plugin.
- Check: `claude plugin validate .`

## Third-party skills

These skills were not written for this repository. Check their license terms before publishing it.

| Skill | Origin |
| --- | --- |
| `frontend-design` | Anthropic; see its `LICENSE.txt` |
| `playwright-cli` | Microsoft Playwright CLI |
| `teamcity-cli` | JetBrains TeamCity CLI |
| `arc42-architecture` | Uses the arc42 template; frontmatter declares MIT |
