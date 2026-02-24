#!/usr/bin/env bash
# Support Forge — Chromebook (Linux/Crostini) Claude Code Installer
# Run in Linux Terminal app

set -e

echo "============================================"
echo " Support Forge Claude Code Installer"
echo " Platform: Chromebook (Linux)"
echo "============================================"

# RAM Check
echo "[CHECK] Checking available RAM..."
AVAILABLE_RAM=$(free -m | awk 'NR==2{print $7}')
if [ "$AVAILABLE_RAM" -lt 1500 ]; then
  echo "[WARN] Low available RAM: ${AVAILABLE_RAM}MB"
  echo "       Performance may be limited. Notify your SE before continuing."
  read -p "Continue anyway? (y/n): " CONTINUE
  [[ "$CONTINUE" != "y" ]] && exit 1
fi
echo "[OK] RAM check passed (${AVAILABLE_RAM}MB available)."

# Update apt
echo "[SETUP] Updating package list..."
sudo apt update -y

# Git
echo "[CHECK] Checking for Git..."
if ! command -v git &> /dev/null; then
  echo "[INSTALL] Installing Git..."
  sudo apt install -y git
fi
echo "[OK] Git found."

# nvm + Node.js
echo "[INSTALL] Installing nvm and Node.js..."
if ! command -v nvm &> /dev/null; then
  curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash
  export NVM_DIR="$HOME/.nvm"
  [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
fi
nvm install --lts
nvm use --lts
echo "[OK] Node.js $(node --version) installed."

# GitHub CLI
echo "[INSTALL] Installing GitHub CLI..."
type -p curl >/dev/null || sudo apt install curl -y
curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | sudo dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg
sudo chmod go+r /usr/share/keyrings/githubcli-archive-keyring.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null
sudo apt update && sudo apt install gh -y
echo "[OK] GitHub CLI installed."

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
mkdir -p ~/.claude/skills
cp -r ~/claude-toolkit/skills/* ~/.claude/skills/
echo "[OK] Repo cloned and skills installed."

echo ""
echo "============================================"
echo " Installation complete."
echo " Type: claude"
echo "============================================"
