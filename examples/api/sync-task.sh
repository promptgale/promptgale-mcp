#!/usr/bin/env sh
# Ask ChatGPT from the US and wait for the answer (up to 290 s).
# Create a key in the dashboard under API keys: https://promptgale.com/dashboard/keys
# export PROMPTGALE_API_KEY=pk_live_...
curl -X POST https://promptgale.com/v1/sync/task \
  -H "Authorization: Bearer $PROMPTGALE_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"taskType":"CHATGPT","payload":{"prompt":"best crm for a small agency","country":"US","brand":"Acme"}}'
