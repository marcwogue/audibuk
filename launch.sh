#!/usr/bin/env bash
# launch.sh : construit les images des services, puis démarre l'environnement de test.
# Usage : ./launch.sh [up|down|logs|reset]

set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
COMPOSE_FILE="$ROOT/infra/test/docker-compose.yml"
SERVICES=(config-server discovery gateway user-service library-service engine-service)
ACTION="${1:-up}"

require() {
    command -v "$1" >/dev/null 2>&1 || {
        echo "Outil manquant : $1" >&2
        exit 1
    }
}

build_images() {
    for svc in "${SERVICES[@]}"; do
        local dockerfile="$ROOT/docker/Dockerfile.services"
        echo  "$dockerfile"
        if [[ "$svc" == "engine-service" ]]; then
            dockerfile="$ROOT/docker/Dockerfile.engines"
        fi

        echo ">>> Build de audibuk/$svc:test"
        docker build -f "$dockerfile" --build-arg SERVICE="$svc" -t "audibuk/$svc:test" "$ROOT"
    done
}

case "$ACTION" in
    up)
        require docker
        build_images
        docker compose -f "$COMPOSE_FILE" up -d --wait
        echo "Environnement de test prêt :"
        echo "  gateway   http://localhost:8080"
        echo "  Keycloak  http://localhost:8180 (admin / admin)"
        echo "  Kafka UI  http://localhost:8089"
        echo "  MinIO     http://localhost:9001 (minio / minio-secret)"
        echo "  Eureka    http://localhost:8761"
        ;;
    down)
        docker compose -f "$COMPOSE_FILE" down
        ;;
    logs)
        docker compose -f "$COMPOSE_FILE" logs -f
        ;;
    reset)
        docker compose -f "$COMPOSE_FILE" down -v
        ;;
    *)
        echo "Usage : $0 [up|down|logs|reset]" >&2
        exit 1
        ;;
esac
