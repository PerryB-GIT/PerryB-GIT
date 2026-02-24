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
if ip route | grep -q "tun\|vpn\|wg0"; then
  echo "[WARN] VPN detected. This may block npm and GitHub."
  echo "       Please disconnect VPN and re-run this script."
  exit 1
fi
echo "[OK] No VPN detected."

# Node.js Check
echo "[CHECK] Checking for Node.js..."
if ! command -v node &> /dev/null; then
  echo "[INSTALL] Node.js not found. Downloading LTS installer..."
  curl -o /tmp/node-installer.msi https://nodejs.org/dist/lts/node-v20-x64.msi
  echo "[ACTION REQUIRED] Run the downloaded installer at /tmp/node-installer.msi"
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
cp -r ~/claude-toolkit/skills/* ~/.claude/skills/ 2>/dev/null || mkdir -p ~/.claude/skills && cp -r ~/claude-toolkit/skills/* ~/.claude/skills/
echo "[OK] Skills installed."

echo ""
echo "============================================"
echo " Installation complete."
echo " Open a new Git Bash window and type: claude"
echo "============================================"
