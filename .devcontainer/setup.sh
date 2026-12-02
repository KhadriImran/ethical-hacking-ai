#!/usr/bin/env bash
# Runs once when a student's Codespace is first created.
# Sets up the ~/hacklab folder and clones the git-based tools.
set -e

echo ">> Setting up your hacklab..."
mkdir -p ~/hacklab
cd ~/hacklab

# Sample capture for the Wireshark/tshark card (DNS + HTTP traffic)
cp /workspaces/*/.devcontainer/sample.pcap ~/hacklab/sample.pcap 2>/dev/null \
  || cp "${CODESPACE_VSCODE_FOLDER:-/workspaces}"/.devcontainer/sample.pcap ~/hacklab/sample.pcap 2>/dev/null \
  || true

# Tool 1 & 2 (demo-only phishing/camera tools) - cloned, not run until class
[ -d CamPhish ] || git clone --depth 1 https://github.com/techchipnet/CamPhish.git
[ -d zphisher ] || git clone --depth 1 https://github.com/htr-tech/zphisher.git

# AI tools (user-level installs; PentestGPT needs an API key to run)
pipx install garak        >/dev/null 2>&1 || pip install garak      --break-system-packages >/dev/null 2>&1 || true
pipx install pentestgpt   >/dev/null 2>&1 || pip install pentestgpt --break-system-packages >/dev/null 2>&1 || true

echo ">> Done. Your tools are ready. Type 'cmatrix' to test, or follow the portal."
