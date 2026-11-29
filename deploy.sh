#!/usr/bin/env bash
# Deploy RoofRadar on the dspc. Runs ON the dspc, from the deploy clone at
# /srv/deploy/roofradar (normally invoked by `dspc-deploy roofradar`, which
# first resets the clone to origin/main). Idempotent.
#
# Config is NOT in the repo (it holds the home coordinates): it lives at
# /etc/roofradar/config.json, created once from config.example.json.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"

if [ ! -s /etc/roofradar/config.json ]; then
  echo "missing /etc/roofradar/config.json — create it from config.example.json first" >&2
  exit 1
fi

sudo install -o root -g root -m 644 roofradar.service /etc/systemd/system/roofradar.service
sudo systemctl daemon-reload
sudo systemctl enable roofradar.service
sudo systemctl restart roofradar.service
sleep 2
systemctl --no-pager status roofradar.service | head -8
