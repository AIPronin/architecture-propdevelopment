#!/usr/bin/env bash

# Namespaces
kubectl apply -f manifests/namespaces/
# ServiceAccounts
kubectl apply -f manifests/serviceaccounts/

echo "Namespaces и ServiceAccounts созданы"

for pair in "sales:developer" "data:data-viewer" "platform:devsecops" "platform:administrator"; do
  ns="${pair%%:*}"; sa="${pair##*:}"
  printf "\n--- %s/%s ---\n" "$ns" "$sa"
  kubectl -n "$ns" create token "$sa" || true
done
