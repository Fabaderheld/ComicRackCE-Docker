#!/bin/bash
set -e
echo "🔧 Checking Wine prefix..."
if [ ! -f /data/.wine/drive_c/windows/system32/kernel32.dll ]; then
    echo "🧩 Initializing new prefix..."
    rm -rf /data/.wine || true
    mkdir -p /data/.wine
    chmod -R 777 /data/.wine
    timeout 60 env WINEPREFIX=/data/.wine wineboot --init || true
    env WINEPREFIX=/data/.wine wineboot --update || true
fi
echo "🔗 Mapping /comics → Z:"
mkdir -p /data/.wine/dosdevices
[ ! -e /data/.wine/dosdevices/z: ] && ln -s /comics /data/.wine/dosdevices/z: || true
echo "🚀 Launching ComicRack..."
env WINEPREFIX=/data/.wine wine /opt/ComicRackCE/ComicRack.exe
