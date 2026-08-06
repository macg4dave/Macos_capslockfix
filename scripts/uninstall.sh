#!/usr/bin/env bash
set -euo pipefail

log() {
  printf '%s\n' "$*"
}

script_name="capslock-delay-override.sh"
readonly script_name
plist_name="com.user.capslockdelayoverride.plist"
readonly plist_name
install_dir="${HOME}/Library/Application Support/CapsLockDelayOverride"
readonly install_dir
install_script="${install_dir}/${script_name}"
readonly install_script
legacy_install_script="/usr/local/bin/${script_name}"
readonly legacy_install_script
plist_destination="${HOME}/Library/LaunchAgents/${plist_name}"
readonly plist_destination

log 'Uninstalling Caps Lock delay override agent...'

if command -v launchctl >/dev/null 2>&1; then
  launchctl bootout "gui/${UID}" "${plist_destination}" 2>/dev/null || true
  launchctl unload "${plist_destination}" 2>/dev/null || true
fi

rm -f "${plist_destination}"
rm -f "${install_script}"
rm -f "${legacy_install_script}"
rmdir "${install_dir}" 2>/dev/null || true

log "Removed ${plist_destination}"
log "Removed ${install_script}"
log "Removed legacy path if present: ${legacy_install_script}"
