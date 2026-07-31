#!/usr/bin/env bash
set -Eeuo pipefail

OUTPUT_DIR="${1:-artifacts/private/phase-0-linux}"
mkdir -p "$OUTPUT_DIR"

hostnamectl > "$OUTPUT_DIR/hostnamectl.txt"
cat /etc/os-release > "$OUTPUT_DIR/os-release.txt"
uname -a > "$OUTPUT_DIR/uname.txt"
lscpu > "$OUTPUT_DIR/lscpu.txt"
free -h > "$OUTPUT_DIR/memory.txt"
lsblk -o NAME,MODEL,SERIAL,SIZE,ROTA,FSTYPE,MOUNTPOINTS > "$OUTPUT_DIR/storage.txt"
ip -br address > "$OUTPUT_DIR/ip-addresses.txt"
ip -br link > "$OUTPUT_DIR/network-links.txt"
sudo lshw -short > "$OUTPUT_DIR/lshw-short.txt"
sudo dmidecode -t baseboard -t bios > "$OUTPUT_DIR/firmware.txt"

echo "Inventory written to: $OUTPUT_DIR"
echo "Keep raw output private. Create redacted copies before publishing."
