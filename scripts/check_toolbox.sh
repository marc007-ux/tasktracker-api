#!/usr/bin/env bash
# Verifies that every tool of the course is installed.
set -u
tools=(git python3.12 docker kubectl kind terraform ansible pre-commit jq make curl)
status=0
for t in "${tools[@]}"; do
  if command -v "$t" >/dev/null 2>&1; then
    printf 'OK       %-12s %s\n' "$t" "$($t --version 2>&1 | head -1)"
  else
    printf 'MISSING  %-12s\n' "$t"; status=1
  fi
done
docker info >/dev/null 2>&1 && echo "OK       docker daemon reachable" \
  || { echo "MISSING  docker daemon (is the service running? are you in the docker group?)"; status=1; }
exit $status
