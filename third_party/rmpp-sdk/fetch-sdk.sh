#!/usr/bin/env bash
# Lädt und installiert das offizielle reMarkable Paper Pro SDK (Produkt-Codename "ferrari").
# reMarkable OS 3.29.1.0, Host-Architektur x86_64, Ziel aarch64 (cortex-a53).
# Download-Quelle: https://developer.remarkable.com/links
set -euo pipefail

SDK_URL="https://storage.googleapis.com/remarkable-codex-toolchain/3.29.1.0/remarkable-production-image-6.0.112-ferrari-public-x86_64-toolchain.sh"
SDK_SHA256="e517362f102f77e0b140c0ed53a74bea8a3e6fe4048199ea44df7d9af2683ebb"
SDK_FILE="remarkable-production-image-6.0.112-ferrari-public-x86_64-toolchain.sh"
DEST_DIR="${1:-/opt/rmpp-sdk}"

if [ -x "$DEST_DIR/environment-setup-cortexa53-crypto-remarkable-linux" ]; then
    echo "SDK ist bereits installiert unter $DEST_DIR"
    exit 0
fi

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

echo "Lade SDK herunter: $SDK_URL"
curl -fSL --retry 3 -o "$TMP_DIR/$SDK_FILE" "$SDK_URL"

echo "$SDK_SHA256  $TMP_DIR/$SDK_FILE" | sha256sum -c -

chmod +x "$TMP_DIR/$SDK_FILE"
mkdir -p "$DEST_DIR"
echo "Installiere SDK nach $DEST_DIR ..."
printf 'Y\nY\nY\n' | sudo sh "$TMP_DIR/$SDK_FILE" -d "$DEST_DIR"

echo "SDK installiert. Umgebung aktivieren mit:"
echo "  source $DEST_DIR/environment-setup-cortexa53-crypto-remarkable-linux"
