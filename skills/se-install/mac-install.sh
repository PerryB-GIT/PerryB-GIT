#!/usr/bin/env bash
# Support Forge — Mac Claude Code Installer
# Run in Terminal

set -e

echo "============================================"
echo " Support Forge Claude Code Installer"
echo " Platform: macOS"
echo "============================================"

# VPN Check
echo "[CHECK] Checking for active VPN..."
if scutil --nc list | grep -q "Connected"; then
  echo "[WARN] VPN may be active. This can block npm and GitHub."
  echo "       Please disconnect VPN and re-run this script."
  read -p "Continue anyway? (y/n): " CONTINUE
  [[ "$CONTINUE" != "y" ]] && exit 1
fi
echo "[OK] VPN check passed."

# Homebrew
echo "[CHECK] Checking for Homebrew..."
if ! command -v brew &> /dev/null; then
  echo "[INSTALL] Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
echo "[OK] Homebrew $(brew --version | head -1) found."

# Node.js
echo "[CHECK] Checking for Node.js..."
if ! command -v node &> /dev/null; then
  echo "[INSTALL] Installing Node.js via Homebrew..."
  brew install node
fi
echo "[OK] Node.js $(node --version) found."

# Git
echo "[CHECK] Checking for Git..."
if ! command -v git &> /dev/null; then
  echo "[INSTALL] Installing Git via Homebrew..."
  brew install git
fi
echo "[OK] Git $(git --version) found."

# GitHub CLI
echo "[CHECK] Checking for GitHub CLI..."
if ! command -v gh &> /dev/null; then
  echo "[INSTALL] Installing GitHub CLI via Homebrew..."
  brew install gh
fi
echo "[OK] GitHub CLI found."

# Claude Code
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
echo " Open a new Terminal window and type: claude"
echo "============================================"
