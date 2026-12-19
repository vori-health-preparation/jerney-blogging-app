#!/usr/bin/env bash

DIR=$(dirname "$0")
EKS_DATADOG_VALUES_FILE="${DIR}/eks-datadog-values.yaml"

kubectl create ns datadog

kubectl -n datadog create secret generic datadog-secret --from-literal api-key=$API_KEY

helm repo add datadog https://helm.datadoghq.com
helm repo update
helm install datadog-agent datadog/datadog -f "$EKS_DATADOG_VALUES_FILE" -n datadog