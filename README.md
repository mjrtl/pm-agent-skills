# PM Agent Skills

Vendor-agnostic AI agent skills for Product Managers. Works with Claude Code, Cursor, Copilot, OpenCode, and Codex.

Converted from [Cursor-for-Product-Managers](https://github.com/jinjin1/Cursor-for-Product-Managers) into portable Agent Skills following the [skills.sh](https://skills.sh) standard.

## Skills

| Skill | Description | Trigger |
|---|---|---|
| [pm-strategic-copilot](skills/pm-strategic-copilot/) | Always-on PM coach and advisor persona | Auto-loaded or "act as my PM copilot" |
| [product-strategy-review](skills/product-strategy-review/) | PRISM strategy review, vision scoring, OKR coaching | "review my product strategy" |
| [continuous-discovery](skills/continuous-discovery/) | Full CDH pipeline: interviews, synthesis, opportunities, solutions, assumptions | "create interview snapshots" / "synthesize interviews" |
| [idea-prioritization](skills/idea-prioritization/) | ICE scoring with evidence-guided confidence | "score this idea with ICE" |
| [product-documents](skills/product-documents/) | PRD, 1-pager, design brief, Figma Make prompt | "create a PRD" / "create a 1-pager" |
| [task-management](skills/task-management/) | Task generation and one-at-a-time processing | "generate tasks from this PRD" |
| [setup-initiative](skills/setup-initiative/) | Scaffold initiative folders and templates | "set up a new initiative" |

## Shared References

- `_shared/writing-standards.md` - Writing style guide referenced by all skills
- `_shared/meeting-notes-guide.md` - 1:1 meeting notes format guide

## Installation

### Global install (Claude Code)

```bash
./install.sh --global
```

This symlinks all skills into `~/.claude/skills/` for use across all projects.

### Project install

```bash
./install.sh --project /path/to/your/project
```

Copies skills into your project's `.claude/skills/` directory.

### Manual install

Copy or symlink individual skill directories into your agent's skill discovery path.

## Compatibility

- **Claude Code**: Symlink to `~/.claude/skills/` or project `.claude/skills/`
- **Cursor**: Copy SKILL.md content into `.cursor/rules/` as `.mdc` files
- **GitHub Copilot**: Reference SKILL.md files in `.github/copilot-instructions.md`
- **OpenCode**: Place in `.opencode/skills/`
- **Codex**: Reference in agent configuration

## License

MIT
