#!/usr/bin/env bash
set -euo pipefail

# clusterroles
kubectl apply -f manifests/clusterroles/

# roles
kubectl -n sales apply -f "manifests/roles/sales/"
kubectl -n tenant apply -f "manifests/roles/tenant/"
kubectl -n finance apply -f "manifests/roles/finance/"
kubectl -n data apply -f "manifests/roles/data/"

echo "Созданы роли для проекта"
