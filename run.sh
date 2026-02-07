#!/bin/bash

echo "=== Proxmox LXC Mini Monitor ==="

# Charge .env
if [ ! -f .env ]; then
  echo ".env manquant ! Copie .env.example en .env"
  exit 1
fi

source .env

AUTH="Authorization: PVEAPIToken=${TOKEN_ID}=${TOKEN_SECRET}"

echo "[1/4] Installation dépendances..."

if command -v apt >/dev/null; then
    apt update -y >/dev/null 2>&1
    apt install -y curl jq bc >/dev/null 2>&1
elif command -v dnf >/dev/null; then
    dnf install -y curl jq bc >/dev/null 2>&1
elif command -v pacman >/dev/null; then
    pacman -Sy --noconfirm curl jq bc >/dev/null 2>&1
fi

echo "OK"

echo ""
echo "[2/4] Etat du NODE"
curl -sk -H "$AUTH" \
$HOST/api2/json/nodes/$NODE/status | \
jq '.data | {
  cpu_usage_percent: (.cpu*100|floor),
  ram_used_gb: (.memory.used/1024/1024/1024|floor),
  ram_total_gb: (.memory.total/1024/1024/1024|floor),
  disk_used_gb: (.rootfs.used/1024/1024/1024|floor),
  disk_total_gb: (.rootfs.total/1024/1024/1024|floor)
}'

echo ""
echo "[3/4] LXC Containers"
curl -sk -H "$AUTH" \
$HOST/api2/json/cluster/resources?type=vm | \
jq '.data[] | select(.type=="lxc") | {
  name,
  status,
  node,
  ram_mb:(.maxmem/1024/1024|floor)
}'

echo ""
echo "[4/4] Stockages"
curl -sk -H "$AUTH" \
$HOST/api2/json/storage | \
jq '.data[] | {
  storage,
  free_gb:(.avail/1024/1024/1024|floor)
}'

echo ""
echo "✅ Terminé"
