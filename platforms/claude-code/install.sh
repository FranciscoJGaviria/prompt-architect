#!/usr/bin/env bash
set -euo pipefail

# Prompt Architect - Installer for Anthropic Claude Code
# Installs Prompt Architect as a custom command/instruction for Claude Code

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/../.." && pwd)"
SRC_CMD="${SCRIPT_DIR}/prompt-architect-cmd.md"

INSTALL_TARGET="${1:-project}" # "project" (CLAUDE.md) or "global" (~/.claude/commands/prompt-architect.md)

echo "============================================================"
echo " Prompt Architect -> Anthropic Claude Code Installer"
echo "============================================================"
echo "Source: ${SRC_CMD}"
echo "Mode:   ${INSTALL_TARGET}"
echo "------------------------------------------------------------"

if [ "${INSTALL_TARGET}" = "global" ]; then
    TARGET_DIR="${HOME}/.claude/commands"
    mkdir -p "${TARGET_DIR}"
    cp "${SRC_CMD}" "${TARGET_DIR}/prompt-architect.md"
    echo "[+] Successfully installed global Claude Code command:"
    echo "    ${TARGET_DIR}/prompt-architect.md"
else
    PROJECT_CLAUDE_MD="${PWD}/CLAUDE.md"
    if [ -f "${PROJECT_CLAUDE_MD}" ]; then
        echo "" >> "${PROJECT_CLAUDE_MD}"
        cat "${SRC_CMD}" >> "${PROJECT_CLAUDE_MD}"
        echo "[+] Appended Prompt Architect instructions to existing ${PROJECT_CLAUDE_MD}"
    else
        cp "${SRC_CMD}" "${PROJECT_CLAUDE_MD}"
        echo "[+] Created ${PROJECT_CLAUDE_MD} with Prompt Architect instructions."
    fi
fi

echo "============================================================"
echo "[*] Claude Code setup complete!"
echo "============================================================"
