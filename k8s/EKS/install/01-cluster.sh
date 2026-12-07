#!/usr/bin/env bash

PROJECT_ROOT=$(realpath "$(dirname "$0")/../../..")
TF_DIR="terraform"
# ls "${PROJECT_ROOT}/${TF_DIR}" # for check only
# terraform -chdir="${TF_DIR}" plan