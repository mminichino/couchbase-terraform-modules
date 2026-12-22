#!/bin/bash
set -euo pipefail
exec > /var/log/host_init.log 2>&1

FLAG_FILE="/etc/default/.host_init_complete"
if [ -f "$FLAG_FILE" ]; then
  exit 0
fi

export DEBIAN_FRONTEND=noninteractive
apt-get update -y
apt-get install -y openjdk-17-jdk unzip curl jq zip
touch "$FLAG_FILE"
