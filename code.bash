#!/data/data/com.termux/files/usr/bin/env bash
# MikroTik Hotspot Card Tester
# Developer: Omar Abubakar Al-Amoudi
# Instagram: @om_.772

cd "$(dirname "$(readlink -f "$0")")"

if [ -d "venv" ]; then
    source venv/bin/activate 2>/dev/null
fi

python3 core.py "$@"
exit $?
