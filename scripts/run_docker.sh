#!/usr/bin/env bash
set -euo pipefail
: "${SHOPPING_CART_ADMIN_PASSWORD:?Set SHOPPING_CART_ADMIN_PASSWORD before running}"
CONTAINER_NAME=spring-boot-shopping-cart
IMAGE_NAME="${CONTAINER_NAME}:dev"
PORT=8070
mvn -B clean package
if docker container inspect "$CONTAINER_NAME" >/dev/null 2>&1; then
  docker rm -f "$CONTAINER_NAME"
fi
docker build -t "$IMAGE_NAME" -f docker/Dockerfile .
docker run --rm -i -p "127.0.0.1:${PORT}:${PORT}" \
  --name "$CONTAINER_NAME" \
  -e SHOPPING_CART_ADMIN_PASSWORD \
  -e SHOPPING_CART_ADMIN_USERNAME \
  "$IMAGE_NAME"
