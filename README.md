# Claude Code Starter Kit (free lite edition)

Free, MIT-licensed starter files for Claude Code:
- 2 CLAUDE.md templates (Python, TypeScript/Node)
- `block-dangerous.sh`: a PreToolUse hook that blocks `rm -rf /`, force-pushes to main, `git reset --hard`, `curl | sh` and more (exit 2 = block)
- `/review-diff`: a skill for a correctness-first review of your changes

## Install
```bash
cp -r .claude /path/to/your/project/
cp .claude/settings.example.json /path/to/your/project/.claude/settings.json
chmod +x /path/to/your/project/.claude/hooks/*.sh   # needs jq
```

## Full kit
The full kit adds 3 more CLAUDE.md templates (Next.js, Go, monorepo), 3 more hooks (protect secret files,
auto-format on edit, run the related test after each edit), 5 more skills (/write-tests, /ship-pr,
/explain-codebase, /fix-ci, /changelog) and a guide: https://ramisawesome.gumroad.com/l/claude-code-starter-kit

## Notes
Checked against the Claude Code docs as of December 2026. Not affiliated with Anthropic. Issues and PRs welcome.
