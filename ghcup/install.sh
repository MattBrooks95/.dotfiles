echo "installing system dependencies with pacman"
sudo pacman -S --needed curl g++ gcc gmp make ncurses xz pkg-config
filename="./install_ghcup.sh"
if [ -f "$filename" ]; then
	echo "running ghcup installer"
	BOOTSTRAP_HASKELL_INSTALL_HLS=1 \
	GHC_UP_USE_XDG_DIRS=1 \
	BOOTSTRAP_HASKELL_VERBOSE=1 \
	./install_ghcup.sh
else
	echo "'./$filename' did not exist, getting it from the internet. Read the downloaded script before executing this script again."
	curl --proto '=https' --tlsv1.2 -sSf https://get-ghcup.haskell.org --output $filename
fi
