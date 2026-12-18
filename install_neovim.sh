#!/bin/bash
set -e

echo "1. Cleaning up any old tarball installations..."
sudo rm -rf /opt/nvim-linux-x86_64
sudo rm -f /usr/local/bin/nvim

echo "2. Downloading the latest stable Neovim tarball..."
wget https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz

echo "3. Extracting files to /opt..."
sudo tar -C /opt -xzf nvim-linux-x86_64.tar.gz

echo "4. Creating a clean system symlink..."
sudo ln -s /opt/nvim-linux-x86_64/bin/nvim /usr/local/bin/nvim

echo "5. Cleaning up local archive file..."
rm nvim-linux-x86_64.tar.gz

echo "6. Verifying installation:"
nvim --version

echo "7. Install lazy plugin"
rm -rf ~/.local/share/nvim/lazy/lazy.nvim
git clone https://github.com/folke/lazy.nvim.git ~/.local/share/nvim/lazy/lazy.nvim

echo "Success! Neovim tarball installed perfectly."

echo "Install dependencies"

sudo apt update && sudo apt install -y neovim git curl unzip tar build-essential ripgrep fd-find tree-sitter-cli xclip wl-clipboard fontconfig 

sudo apt update && sudo apt install -y pkg-config libssl-dev
sudo apt update && sudo apt install -y build-essential cmake
sudo apt update && sudo apt install -y nodejs npm
sudo apt-get install zstd

curl -fsSL https://ollama.com/install.sh | sh

read -r -p "Do you want to install rust? (y/N): " choice
if [[ "$choice" =~ ^[Yy]$ ]]; then
    curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
    cd ~/.local/share/nvim/lazy/avante.nvim && make BUILD_FROM_SOURCE=true
else
    echo "Installation skipped."
fi

choice=N

echo "Installing NerdFont"

set -e

FONT_NAME="JetBrainsMono"
FONT_DIR="$HOME/.local/share/fonts/$FONT_NAME"
ZIP_FILE="/tmp/${FONT_NAME}.zip"
DOWNLOAD_URL="https://github.com{FONT_NAME}.zip"

read -r -p "Do you want to install ${FONT_NAME} Nerd Font? (y/N): " choice

if [[ "$choice" =~ ^[Yy]$ ]]; then
    echo "Checking dependencies..."
    for cmd in curl unzip fc-cache; do
        if ! command -v "$cmd" &> /dev/null; then
            echo "Error: '$cmd' is not installed. Please install it first."
            exit 1
        fi
    done

    echo "Downloading ${FONT_NAME} Nerd Font..."
    mkdir -p "$FONT_DIR"
    curl -fLo "$ZIP_FILE" "$DOWNLOAD_URL"

    echo "Extracting font files to $FONT_DIR..."
    unzip -o "$ZIP_FILE" -d "$FONT_DIR"

    echo "Cleaning up and updating font cache..."
    rm -f "$ZIP_FILE"
    fc-cache -fv

    echo "Done! Select '${FONT_NAME} Nerd Font' in your terminal preferences."
else
    echo "Installation skipped."
fi
