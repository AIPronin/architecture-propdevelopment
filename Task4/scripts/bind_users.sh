#!/usr/bin/env bash

# ClusterRoleBinding
kubectl apply -f manifests/bindings/cluster/

# RoleBinding
kubectl apply -f manifests/bindings/data/
kubectl apply -f manifests/bindings/sales/

echo "ClusterRoleBinding и RoleBinding созданы."
