#!/bin/bash
# Kept for old habits: forwards to coach.sh  (./log.sh → coach log, ./log.sh commit → coach commit)
exec "$(dirname "$(readlink -f "$0")")/coach.sh" "${1:-log}"
