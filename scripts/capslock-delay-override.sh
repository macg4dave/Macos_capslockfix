#!/usr/bin/env bash
set -euo pipefail

# Ensure this script is executed in a user login session on macOS.
# The only command run by this script is the required hidutil property set.

if ! command -v hidutil >/dev/null 2>&1; then
  printf 'Error: hidutil is not available on this system.\n' >&2
  exit 1
fi

delay="${CAPSLOCK_DELAY_OVERRIDE:-10}"

case "${delay}" in
  ''|*[!0-9]*)
    printf 'Error: CAPSLOCK_DELAY_OVERRIDE must be a non-negative integer.\n' >&2
    exit 1
    ;;
esac

/usr/bin/env hidutil property --set "{\"CapsLockDelayOverride\":${delay}}"
