#!/bin/bash
# start_infra.sh — Run on gx10-9c8c
# Starts etcd for Dynamo service discovery.
# Must be running before decode or prefill workers start.

set -e
SCRIPT_DIR="$(dirname "$(readlink -f "$0")")"

echo "Starting etcd..."
docker compose -f "$SCRIPT_DIR/docker-compose.yml" up -d etcd

echo "Waiting for etcd to be ready..."
until docker exec etcd etcdctl endpoint health 2>/dev/null; do
  sleep 2
done

echo "==> etcd is ready"
