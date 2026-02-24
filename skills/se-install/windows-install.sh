#!/usr/bin/env bash
# Support Forge — Windows Claude Code Installer
# Run in Git Bash as standard user (not admin)

set -e

echo "============================================"
echo " Support Forge Claude Code Installer"
echo " Platform: Windows (Git Bash)"
echo "============================================"

# VPN Check
echo "[CHECK] Checking for active VPN..."
VPN_DETECTED=0
# Check Windows IP configuration for VPN adapter names
if command -v ipconfig &>/dev/null; then
  if ipconfig 2>/dev/null | grep -iq "PPP\|VPN\|TAP-Windows\|Cisco\|OpenVPN\|WireGuard\|Pulse\|GlobalProtect"; then
    VPN_DETECTED=1
  fi
fi
# Fallback: check ip route if available (Linux-style, may work in some Git Bash setups)
if [ "$VPN_DETECTED" -eq 0 ] && command -v ip &>/dev/null; then
  if ip route 2>/dev/null | grep -q "tun\|vpn\|wg0"; then
    VPN_DETECTED=1
  fi
fi
if [ "$VPN_DETECTED" -eq 1 ]; then
  echo "[WARN] VPN detected. This may block npm, GitHub, and Anthropic API."
  echo "       Please disconnect VPN and re-run this script."
  read -p "Continue anyway? (y/n): " CONTINUE
  [[ "$CONTINUE" != "y" ]] && exit 1
fi
echo "[OK] VPN check passed."

# Node.js Check
echo "[CHECK] Checking for Node.js..."
if ! command -v node &> /dev/null; then
  echo "[ACTION REQUIRED] Download and install Node.js LTS from: https://nodejs.org/en/download/"
  echo "                  Then re-run this script."
  exit 1
fi
echo "[OK] Node.js $(node --version) found."

# GitHub CLI Check
echo "[CHECK] Checking for GitHub CLI..."
if ! command -v gh &> /dev/null; then
  echo "[INSTALL] Installing GitHub CLI via winget..."
  winget install --id GitHub.cli -e --source winget || {
    echo "[WARN] winget failed. Please install GitHub CLI manually from https://cli.github.com"
    exit 1
  }
fi
echo "[OK] GitHub CLI $(gh --version | head -1) found."

# Claude Code Install
echo "[INSTALL] Installing Claude Code..."
npm install -g @anthropic-ai/claude-code
echo "[OK] Claude Code installed."

# GitHub Auth
echo "[AUTH] Authenticating GitHub CLI..."
gh auth login --web
echo "[OK] GitHub authenticated."

# Repo Clone
echo "[SETUP] Cloning Support Forge toolkit repo..."
read -p "Paste the GitHub repo URL: " REPO_URL
gh repo clone "$REPO_URL" ~/claude-toolkit
echo "[OK] Repo cloned to ~/claude-toolkit."

# Install Skills
echo "[SETUP] Installing skills..."
mkdir -p ~/.claude/skills
cp -r ~/claude-toolkit/skills/* ~/.claude/skills/
echo "[OK] Skills installed."

echo ""
echo "============================================"
echo " Installation complete."
echo " Open a new Git Bash window and type: claude"
echo "============================================"
