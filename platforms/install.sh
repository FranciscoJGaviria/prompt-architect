#!/usr/bin/env bash
set -euo pipefail

# Prompt Architect - Universal Platform Installer
# Installs Prompt Architect across Antigravity/Gemini, Claude Code, and Cursor/Codex

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
    echo "Usage: $0 [OPTIONS]"
    echo ""
    echo "Options:"
    echo "  --platform <antigravity|claude|cursor|all>   Target platform to install"
    echo "  --mode <global|local|project>               Installation mode (default: global)"
    echo "  -h, --help                                  Display this help message"
    echo ""
    echo "Examples:"
    echo "  $0 --platform antigravity --mode global"
    echo "  $0 --platform claude --mode project"
    echo "  $0 --platform all"
}

PLATFORM=""
MODE=""

while [[ $# -gt 0 ]]; do
    case $1 in
        --platform)
            PLATFORM="$2"
            shift 2
            ;;
        --mode)
            MODE="$2"
            shift 2
            ;;
        -h|--help)
            show_help
            exit 0
            ;;
        *)
            echo "[-] Unknown option: $1"
            show_help
            exit 1
            ;;
    esac
done

if [ -z "${PLATFORM}" ]; then
    echo "============================================================"
    echo "   Prompt Architect - Universal Multi-Platform Installer    "
    echo "============================================================"
    echo "Select target platform:"
    echo "  1) Google Antigravity & Gemini CLI (Skill)"
    echo "  2) Anthropic Claude Code (Command / CLAUDE.md)"
    echo "  3) Cursor & OpenAI Codex (.cursorrules)"
    echo "  4) All Platforms"
    echo "  5) Exit"
    read -rp "Enter choice [1-5]: " choice
    case ${choice} in
        1) PLATFORM="antigravity" ;;
        2) PLATFORM="claude" ;;
        3) PLATFORM="cursor" ;;
        4) PLATFORM="all" ;;
        5) exit 0 ;;
        *) echo "[-] Invalid selection."; exit 1 ;;
    esac
fi

install_antigravity() {
    local m="${MODE:-global}"
    bash "${SCRIPT_DIR}/antigravity-gemini/install.sh" "${m}"
}

install_claude() {
    local m="${MODE:-project}"
    bash "${SCRIPT_DIR}/claude-code/install.sh" "${m}"
}

install_cursor() {
    bash "${SCRIPT_DIR}/codex-cursor/install.sh"
}

case "${PLATFORM}" in
    antigravity)
        install_antigravity
        ;;
    claude)
        install_claude
        ;;
    cursor)
        install_cursor
        ;;
    all)
        echo "[*] Installing Prompt Architect for all platforms..."
        install_antigravity
        install_claude
        install_cursor
        ;;
    *)
        echo "[-] Invalid platform: ${PLATFORM}"
        exit 1
        ;;
esac

echo ""
echo "[+] Prompt Architect installation finished successfully."
