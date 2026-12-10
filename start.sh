#!/usr/bin/env bash
set -e

trap 'exit 0' TERM INT

# Jalankan skrip startup custom dari Volume jika tersedia
if [ -f /data/autostart.sh ]; then
    chmod +x /data/autostart.sh
    exec /data/autostart.sh
fi

# Pertahankan container tetap aktif dengan penanganan sinyal yang bersih
while true; do
    sleep 3600 &
    wait $!
done
