#!/usr/bin/env bash
echo "getting bibata cursor theme from GitHub"
TEMP_DIR="$(mktemp -d)"
SAVED_FILENAME="bibata.tar.xz"
SAVE_PATH="$TEMP_DIR/$SAVED_FILENAME"
echo "saving to path:$SAVE_PATH"
wget "https://github.com/ful1e5/Bibata_Cursor/releases/download/v2.0.7/Bibata-Modern-Classic.tar.xz" -O $SAVE_PATH
pushd "$TEMP_DIR"
echo "working in:$TEMP_DIR"
ls
SHA_SUM=$(sha256sum "$PWD/$SAVED_FILENAME" | awk '{ print $1; }')
EXPECTED_SUM="7d3495864e5bbef02f5e77de760b2905903b63c71495a78ef6306d19a3b556d8"
if [ $SHA_SUM != $EXPECTED_SUM ]; then
	echo "bibata cursors tarball hash ($SHA_SUM) did not match ($EXPECTED_SUM)!";
	exit 1;
fi

mkdir extracted
tar -xf "$PWD/$SAVED_FILENAME" -C ./extracted
cp -r ./extracted/Bibata-Modern-Classic "$HOME/.local/share/icons/"
popd
