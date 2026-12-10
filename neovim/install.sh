#!/usr/bin/env bash
BRANCH="release-0.12"
echo "Installing prerequisites"
sudo pacman -S --needed base-devel cmake ninja curl git
echo "Installing Neovim"
BUILD_DIR="$(mktemp -d)"
echo "Using '$BUILD_DIR' for compilation"
pushd "$BUILD_DIR"
git clone --branch="$BRANCH" --depth=1 https://github.com/neovim/neovim .
git checkout "$BRANCH"
INSTALL_PATH="$HOME/.local/bin/nvim"
echo "Building and Installing to $INSTALL_PATH"
make CMAKE_BUILD_TYPE=Release CMAKE_EXTRA_FLAGS="-DCMAKE_INSTALL_PREFIX=$INSTALL_PATH" install
# echo "Install to $INSTALL_PATH"
# make CMAKE_INSTALL_PREFIX="$INSTALL_PATH" install
echo "Don't forget to install your Stow package for Neovim configuration, and use the Neovim package manager to install plugins."
popd
