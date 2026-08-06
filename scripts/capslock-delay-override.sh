#!/usr/bin/env bash
set -euo pipefail

# Ensure this script is executed in a user login session on macOS.
# The only command run by this script is the required hidutil property set.

/usr/bin/env hidutil property --set '{"CapsLockDelayOverride":10}'
