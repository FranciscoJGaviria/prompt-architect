#!/usr/bin/env bash
set -euo pipefail

# Prompt Architect - Installer for Cursor & OpenAI Codex
# Installs Prompt Architect as .cursorrules in the current project

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATE_FILE="${SCRIPT_DIR}/.cursorrules.template"
TARGET_FILE="${PWD}/.cursorrules"

echo "============================================================"
echo " Prompt Architect -> Cursor & OpenAI Codex Installer"
echo "============================================================"
echo "Source: ${TEMPLATE_FILE}"
echo "Target: ${TARGET_FILE}"
echo "------------------------------------------------------------"

if [ -f "${TARGET_FILE}" ]; then
    echo "[!] Existing .cursorrules detected."
    echo "" >> "${TARGET_FILE}"
    cat "${TEMPLATE_FILE}" >> "${TARGET_FILE}"
    echo "[+] Appended Prompt Architect rules to ${TARGET_FILE}"
else
    cp "${TEMPLATE_FILE}" "${TARGET_FILE}"
    echo "[+] Created ${TARGET_FILE}"
fi

echo "============================================================"
echo "[*] Cursor & Codex setup complete!"
echo "============================================================"
