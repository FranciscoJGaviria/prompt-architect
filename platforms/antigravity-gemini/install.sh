#!/usr/bin/env bash
set -euo pipefail

# Prompt Architect - Installer for Google Antigravity & Gemini CLI
# Installs Prompt Architect as an Antigravity custom skill

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/../.." && pwd)"
SRC_SKILL="${REPO_ROOT}/src-skill"

INSTALL_MODE="${1:-global}" # "global" or "local"

if [ "${INSTALL_MODE}" = "local" ]; then
    TARGET_DIR="${PWD}/.agents/skills/prompt-architect"
else
    GLOBAL_CONFIG_ROOT="${HOME}/.gemini/config"
    TARGET_DIR="${GLOBAL_CONFIG_ROOT}/skills/prompt-architect"
fi

echo "============================================================"
echo " Prompt Architect -> Google Antigravity & Gemini Installer"
echo "============================================================"
echo "Source: ${SRC_SKILL}"
echo "Target: ${TARGET_DIR}"
echo "Mode:   ${INSTALL_MODE}"
echo "------------------------------------------------------------"

if [ ! -d "${SRC_SKILL}" ]; then
    echo "[-] Error: Source skill directory '${SRC_SKILL}' does not exist."
    exit 1
fi

mkdir -p "${TARGET_DIR}"

# Copy all skill definition catalogs and templates
cp -R "${SRC_SKILL}"/* "${TARGET_DIR}/"
cp "${SCRIPT_DIR}/config.json" "${TARGET_DIR}/config.json"

echo "[+] Successfully installed Prompt Architect skill to:"
echo "    ${TARGET_DIR}"
echo ""
echo "[*] Quick Start:"
echo "    In Antigravity IDE or Gemini CLI, Prompt Architect is now active."
echo "    You can prompt: 'Use prompt-architect to design a Go microservice'"
echo "============================================================"
