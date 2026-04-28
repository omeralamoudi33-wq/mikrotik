#!/data/data/com.termux/files/usr/bin/env bash
# setup.sh — MikroTik Hotspot Card Tester Installer
# Developer: Omar Abubakar Al-Amoudi
# Instagram: @om_.772

set -e

echo ""
echo "╔══════════════════════════════════════════════════════════════════════╗"
echo "║                                                                      ║"
echo "║      ███╗   ███╗██╗██╗  ██╗██████╗  ██████╗ ████████╗              ║"
echo "║      ████╗ ████║██║██║ ██╔╝██╔══██╗██╔═══██╗╚══██╔══╝              ║"
echo "║      ██╔████╔██║██║█████╔╝ ██████╔╝██║   ██║   ██║                 ║"
echo "║      ██║╚██╔╝██║██║██╔═██╗ ██╔══██╗██║   ██║   ██║                 ║"
echo "║      ██║ ╚═╝ ██║██║██║  ██╗██║  ██║╚██████╔╝   ██║                 ║"
echo "║      ╚═╝     ╚═╝╚═╝╚═╝  ╚═╝╚═╝  ╚═╝ ╚═════╝    ╚═╝                 ║"
echo "║                                                                      ║"
echo "║                      ██████╗ █████╗ ██████╗ ██████╗                ║"
echo "║                     ██╔════╝██╔══██╗██╔══██╗██╔══██╗               ║"
echo "║                     ██║     ███████║██████╔╝██████╔╝               ║"
echo "║                     ██║     ██╔══██║██╔══██╗██╔══██╗               ║"
echo "║                     ╚██████╗██║  ██║██║  ██║██████╔╝               ║"
echo "║                      ╚═════╝╚═╝  ╚═╝╚═╝  ╚═╝╚═════╝                ║"
echo "║                                                                      ║"
echo "║               ┌─────────────────────────────────────────┐           ║"
echo "║               │      HOTSPOT CARD TESTER v3.0           │           ║"
echo "║               │     Developer: Omar Abubakar Al-Amoudi   │           ║"
echo "║               │         Instagram: @om_.772             │           ║"
echo "║               └─────────────────────────────────────────┘           ║"
echo "║                                                                      ║"
echo "╚══════════════════════════════════════════════════════════════════════╝"
echo ""

echo "[*] Updating packages..."
pkg update -y -qq 2>/dev/null || true

echo "[*] Installing Python and dependencies..."
pkg install -y python python-pip 2>/dev/null || true

echo "[*] Installing Python libraries..."
pip install --quiet requests beautifulsoup4 rich 2>/dev/null || pip install requests beautifulsoup4 rich

echo "[*] Setting up executable permissions..."
chmod +x xm core.py 2>/dev/null || true

echo "[*] Installing xm command..."
if command -v termux-fix-shebang &>/dev/null; then
    termux-fix-shebang xm 2>/dev/null || true
fi

ln -sf "$(pwd)/xm" /data/data/com.termux/files/usr/bin/xm 2>/dev/null || \
    cp xm /data/data/com.termux/files/usr/bin/xm 2>/dev/null || true

echo ""
echo "╔══════════════════════════════════════════════════════════════════════╗"
echo "║                     ✅ INSTALLATION COMPLETE                        ║"
echo "╚══════════════════════════════════════════════════════════════════════╝"
echo ""
echo "    Run: xm"
echo "    Developer: Omar Abubakar Al-Amoudi"
echo "    Instagram: @om_.772"
echo ""
