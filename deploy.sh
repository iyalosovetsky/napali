#!/usr/bin/env bash
# Викладає сторінку на zen4: ~/www/napali → https://web.ibotz.space/napali/ (один index.html, без media/ і tools/)
set -euo pipefail
cd "$(dirname "$0")"
ssh zen4 'mkdir -p ~/www/napali'
scp -q index.html LICENSE zen4:www/napali/
echo "Готово: https://web.ibotz.space/napali/"
