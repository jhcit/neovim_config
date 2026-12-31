#!/bin/bash
set -e

echo "1. Installing system dependencies (without conflicting apt neovim)..."
sudo apt update && sudo apt install -y \
  git curl wget unzip tar zstd build-essential cmake \
  pkg-config libssl-dev ripgrep fd-find \
  xclip wl-clipboard fontconfig nodejs npm

echo "2. Installing latest stable Neovim tarball to /opt..."
sudo rm -rf /opt/nvim-linux-x86_64 /usr/local/bin/nvim
wget -q --show-progress https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz -O /tmp/nvim.tar.gz
sudo tar -C /opt -xzf /tmp/nvim.tar.gz
sudo ln -s /opt/nvim-linux-x86_64/bin/nvim /usr/local/bin/nvim
rm -f /tmp/nvim.tar.gz

nvim --version

echo "3. Bootstrapping lazy.nvim and syncing all plugins headlessly..."
mkdir -p ~/.config/nvim/lua
LAZY_DIR="$HOME/.local/share/nvim/lazy/lazy.nvim"
if [ ! -d "$LAZY_DIR" ]; then
  git clone --filter=blob:none https://github.com/folke/lazy.nvim.git --branch=stable "$LAZY_DIR"
fi

# Automatically download and install all plugins in plugins.lua without opening the UI
nvim --headless "+Lazy! sync" +qa
echo "Neovim and all plugins installed!"

# --- Optional Heavy Dev Tools (Skip on headless VMs) ---
read -r -p "Install local Ollama? (y/N): " choice
if [[ "$choice" =~ ^[Yy]$ ]]; then
  curl -fsSL https://ollama.com/install.sh | sh
fi

read -r -p "Install Rust toolchain (rustup)? (y/N): " choice
if [[ "$choice" =~ ^[Yy]$ ]]; then
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
fi

read -r -p "Install JetBrainsMono Nerd Font (only needed on desktop/GUI)? (y/N): " choice
if [[ "$choice" =~ ^[Yy]$ ]]; then
  FONT_NAME="JetBrainsMono"
  FONT_DIR="$HOME/.local/share/fonts/$FONT_NAME"
  ZIP_FILE="/tmp/${FONT_NAME}.zip"
  DOWNLOAD_URL="https://github.com{FONT_NAME}.zip"

  mkdir -p "$FONT_DIR"
  curl -fLo "$ZIP_FILE" "$DOWNLOAD_URL"
  unzip -o "$ZIP_FILE" -d "$FONT_DIR"
  rm -f "$ZIP_FILE"
  fc-cache -fv
  echo "Done! Select '${FONT_NAME} Nerd Font' in your terminal preferences."
fi

