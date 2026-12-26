#!/usr/bin/env sh
set -eu

REPO_RAW_URL="https://raw.githubusercontent.com/uttam282005/first-principles/main/skills/first-principles/SKILL.md"
SKILL_NAME="first-principles"
AGENT="agents"
SCOPE="global"
CUSTOM_DIR=""

usage() {
  cat << 'EOF'
Install the first-principles skill into any coding agent without Node.js/npx.

Usage:
  install.sh [options]

Options:
  -a, --agent <name>   Target agent (default: agents)
                       Supported: agents, claude, codex, cursor, antigravity,
                       gemini, opencode, copilot, windsurf, cline, all
  -g, --global         Install globally in $HOME (default)
  -p, --project        Install in the current project directory
  -d, --dir <path>     Install directly into <path>/first-principles/SKILL.md
  -h, --help           Show this help message
EOF
}

while [ "$#" -gt 0 ]; do
  case "$1" in
    -a|--agent)
      AGENT="${2:-}"
      shift 2
      ;;
    -g|--global)
      SCOPE="global"
      shift
      ;;
    -p|--project)
      SCOPE="project"
      shift
      ;;
    -d|--dir)
      CUSTOM_DIR="${2:-}"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" 2>/dev/null && pwd || pwd)"
LOCAL_SKILL="${SCRIPT_DIR}/skills/${SKILL_NAME}/SKILL.md"

fetch_skill() {
  dest_file="$1"
  mkdir -p "$(dirname "$dest_file")"
  if [ -f "$LOCAL_SKILL" ]; then
    cp "$LOCAL_SKILL" "$dest_file"
  elif command -v curl >/dev/null 2>&1; then
    curl -fsSL "$REPO_RAW_URL" -o "$dest_file"
  elif command -v wget >/dev/null 2>&1; then
    wget -qO "$dest_file" "$REPO_RAW_URL"
  else
    echo "Error: curl or wget is required when running remotely." >&2
    exit 1
  fi
  echo "Installed ${SKILL_NAME} -> ${dest_file}"
}

target_for_agent() {
  agent_name="$1"
  if [ "$SCOPE" = "project" ]; then
    case "$agent_name" in
      agents) echo ".agents/skills" ;;
      claude) echo ".claude/skills" ;;
      codex) echo ".agents/skills" ;;
      cursor) echo ".cursor/skills" ;;
      antigravity) echo ".agents/skills" ;;
      gemini) echo ".gemini/skills" ;;
      opencode) echo ".opencode/skills" ;;
      copilot) echo ".github/skills" ;;
      windsurf) echo ".windsurf/skills" ;;
      cline) echo ".cline/skills" ;;
      *) return 1 ;;
    esac
  else
    case "$agent_name" in
      agents) echo "${HOME}/.agents/skills" ;;
      claude) echo "${HOME}/.claude/skills" ;;
      codex) echo "${HOME}/.codex/skills" ;;
      cursor) echo "${HOME}/.cursor/skills" ;;
      antigravity) echo "${HOME}/.gemini/antigravity/skills" ;;
      gemini) echo "${HOME}/.gemini/skills" ;;
      opencode) echo "${HOME}/.config/opencode/skills" ;;
      copilot) echo "${HOME}/.copilot/skills" ;;
      windsurf) echo "${HOME}/.codeium/windsurf/skills" ;;
      cline) echo "${HOME}/.cline/skills" ;;
      *) return 1 ;;
    esac
  fi
}

if [ -n "$CUSTOM_DIR" ]; then
  fetch_skill "${CUSTOM_DIR}/${SKILL_NAME}/SKILL.md"
  exit 0
fi

if [ "$AGENT" = "all" ]; then
  for a in agents claude codex cursor antigravity gemini opencode copilot windsurf cline; do
    dir="$(target_for_agent "$a")"
    fetch_skill "${dir}/${SKILL_NAME}/SKILL.md"
  done
  exit 0
fi

dir="$(target_for_agent "$AGENT" || true)"
if [ -z "$dir" ]; then
  echo "Unsupported agent: ${AGENT}" >&2
  usage >&2
  exit 1
fi

fetch_skill "${dir}/${SKILL_NAME}/SKILL.md"
