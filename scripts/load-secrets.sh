#!/usr/bin/env bash
# Copyright Amazon.com, Inc. or its affiliates. All Rights Reserved.
# SPDX-License-Identifier: MIT-0
#
# Retrieves API keys from AWS Secrets Manager and creates
# docker-compose.override.yml for local development.
#
# Usage: source scripts/load-secrets.sh

set -euo pipefail

SECRET_NAME="${LLM_SECRET_NAME:-dev/llm-observability/api-keys}"
REGION="${AWS_REGION:-us-east-1}"

echo "Retrieving secrets from AWS Secrets Manager ($SECRET_NAME)..."

SECRET_JSON=$(aws secretsmanager get-secret-value \
  --secret-id "$SECRET_NAME" \
  --region "$REGION" \
  --query 'SecretString' \
  --output text)

export OPENAI_API_KEY=$(echo "$SECRET_JSON" | python3 -c "import sys,json; print(json.load(sys.stdin)['OPENAI_API_KEY'])")
export ANTHROPIC_API_KEY=$(echo "$SECRET_JSON" | python3 -c "import sys,json; print(json.load(sys.stdin)['ANTHROPIC_API_KEY'])")

cat > docker-compose.override.yml <<EOF
services:
  flask-recipe-app:
    environment:
      - OPENAI_API_KEY=${OPENAI_API_KEY}
      - ANTHROPIC_API_KEY=${ANTHROPIC_API_KEY}
EOF

echo "API keys loaded and docker-compose.override.yml created."
