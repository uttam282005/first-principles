# First Principles Thinking

An open [Agent Skill](https://agentskills.io) that deconstructs any problem, belief, cost, architecture, or decision from first principles—based on Farnam Street's [First Principles Thinking](https://fs.blog/first-principles/).

Instead of reasoning by analogy (*"that's how it's usually done"*), this skill pushes the model to:

- **See the Bricks, Not Just the House** — Name the inherited shape/framing vs. the actual objective.
- **Separate Laws from Shared Beliefs** — Label irreducible facts, math, and hard rules separately from conventions, habits, and "because I said so" assumptions.
- **Run Five Whys + 6-Step Socratic Questioning** — Drill a level or two deeper than default to expose where inherited belief begins and isolate the 3–5 needle-moving variables.
- **Rebuild from Scratch** — Reassemble concrete solutions purely from the irreducible bricks, compare against the theoretical floor, and end with the sharpest next test.

---

## Install in Your Choice of Agent

### Option 1: Universal CLI (`npx skills`) — Recommended

Works across **40+ agents** (Claude Code, Codex, Cursor, Antigravity, Gemini CLI, OpenCode, GitHub Copilot, Windsurf, Cline, Amp, Droid, Zed, etc.):

```bash
# Interactive (pick your agent and scope)
npx skills add uttam282005/first-principles

# Install globally for every detected agent
npx skills add uttam282005/first-principles -g -a '*' -y

# Or target a specific agent
npx skills add uttam282005/first-principles -g -a claude-code -y
npx skills add uttam282005/first-principles -g -a codex -y
npx skills add uttam282005/first-principles -g -a cursor -y
npx skills add uttam282005/first-principles -g -a antigravity -y
npx skills add uttam282005/first-principles -g -a gemini-cli -y
npx skills add uttam282005/first-principles -g -a opencode -y
```

---

### Option 2: Agent-Native Plugin / Extension Managers

#### Claude Code
Install directly in one step (Claude Code 2.1.275+):

```text
/plugin install first-principles --marketplace uttam282005/first-principles
```

Or add the marketplace and install:

```text
/plugin marketplace add uttam282005/first-principles
/plugin install first-principles@first-principles
```

#### Gemini CLI
```bash
gemini extensions install https://github.com/uttam282005/first-principles
```

#### Antigravity (`agy`)
```bash
npx skills add uttam282005/first-principles -g -a antigravity -y
```
Or clone and install as a plugin:
```bash
git clone https://github.com/uttam282005/first-principles.git /tmp/first-principles
agy plugin install /tmp/first-principles
```

---

### Option 3: Zero-Dependency Shell Installer (No Node.js Required)

Install directly with `curl` + `sh` into any agent's skill directory:

```bash
# Default (~/.agents/skills/first-principles/SKILL.md — shared by Codex, Antigravity, Gemini CLI, OpenCode, etc.)
curl -fsSL https://raw.githubusercontent.com/uttam282005/first-principles/main/install.sh | sh

# Target a specific agent globally: claude | codex | cursor | antigravity | gemini | opencode | copilot | windsurf | cline | all
curl -fsSL https://raw.githubusercontent.com/uttam282005/first-principles/main/install.sh | sh -s -- --agent claude

# Install into the current project instead of globally
curl -fsSL https://raw.githubusercontent.com/uttam282005/first-principles/main/install.sh | sh -s -- --project --agent cursor
```

---

### Option 4: Manual Copy / Web Chat Assistants

Copy [`skills/first-principles/SKILL.md`](./skills/first-principles/SKILL.md) into your agent's skills directory:

| Agent | Project Path | Global Path |
| :--- | :--- | :--- |
| **Universal (`.agents`)** | `.agents/skills/first-principles/SKILL.md` | `~/.agents/skills/first-principles/SKILL.md` |
| **Claude Code** | `.claude/skills/first-principles/SKILL.md` | `~/.claude/skills/first-principles/SKILL.md` |
| **OpenAI Codex** | `.agents/skills/first-principles/SKILL.md` | `~/.codex/skills/first-principles/SKILL.md` |
| **Cursor** | `.cursor/skills/first-principles/SKILL.md` | `~/.cursor/skills/first-principles/SKILL.md` |
| **Antigravity** | `.agents/skills/first-principles/SKILL.md` | `~/.gemini/antigravity/skills/first-principles/SKILL.md` |
| **Gemini CLI** | `.gemini/skills/first-principles/SKILL.md` | `~/.gemini/skills/first-principles/SKILL.md` |
| **OpenCode** | `.opencode/skills/first-principles/SKILL.md` | `~/.config/opencode/skills/first-principles/SKILL.md` |
| **GitHub Copilot** | `.github/skills/first-principles/SKILL.md` | `~/.copilot/skills/first-principles/SKILL.md` |
| **Windsurf** | `.windsurf/skills/first-principles/SKILL.md` | `~/.codeium/windsurf/skills/first-principles/SKILL.md` |
| **Cline** | `.cline/skills/first-principles/SKILL.md` | `~/.cline/skills/first-principles/SKILL.md` |

For **ChatGPT Custom GPTs, Claude.ai Projects, or Gemini Gems**, paste the contents of [`skills/first-principles/SKILL.md`](./skills/first-principles/SKILL.md) (below the `---` YAML frontmatter) directly into System / Project Instructions.

---

## Usage

Invoke it explicitly with `/first-principles`:

```text
/first-principles Our CI pipeline takes 25 minutes and everyone says we just need bigger runners.
```

Or ask naturally:

- *"Break this down from first principles."*
- *"Rethink this architecture from scratch."*
- *"What assumptions am I making here?"*

---

## Repository Structure

```text
first-principles/
├── .antigravity-plugin/
│   └── plugin.json              # Antigravity plugin manifest
├── .claude-plugin/
│   ├── marketplace.json         # Claude Code marketplace catalog
│   └── plugin.json              # Claude Code plugin manifest
├── gemini-extension.json        # Gemini CLI extension manifest
├── install.sh                   # Zero-dependency cross-agent installer
├── LICENSE                      # MIT License
├── README.md
└── skills/
    └── first-principles/
        └── SKILL.md             # Open Agent Skills specification entrypoint
```

## License

[MIT](./LICENSE)
