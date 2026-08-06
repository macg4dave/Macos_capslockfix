#!/usr/bin/env bash
set -euo pipefail

log() {
  printf '%s\n' "$*"
}

fail() {
  printf 'Error: %s\n' "$*" >&2
  exit 1
}

script_name="capslock-delay-override.sh"
readonly script_name
plist_name="com.user.capslockdelayoverride.plist"
readonly plist_name
script_source_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly script_source_dir
repo_root="$(cd "${script_source_dir}/.." && pwd)"
readonly repo_root
script_source="${script_source_dir}/${script_name}"
readonly script_source
plist_source="${repo_root}/macos/${plist_name}"
readonly plist_source
install_script="/usr/local/bin/${script_name}"
readonly install_script
launch_agent_dir="${HOME}/Library/LaunchAgents"
readonly launch_agent_dir
plist_destination="${launch_agent_dir}/${plist_name}"
readonly plist_destination

log 'Installing Caps Lock delay override agent...'

[[ -f "${script_source}" ]] || fail "source script not found at ${script_source}"
[[ -f "${plist_source}" ]] || fail "launch agent plist not found at ${plist_source}"

mkdir -p "${launch_agent_dir}" "$(dirname "${install_script}")"

install -m 755 -- "${script_source}" "${install_script}"
install -m 644 -- "${plist_source}" "${plist_destination}"

if command -v launchctl >/dev/null 2>&1; then
  launchctl unload "${plist_destination}" 2>/dev/null || true
  if launchctl load "${plist_destination}" >/dev/null 2>&1; then
    log "LaunchAgent loaded: ${plist_destination}"
  else
    log "Warning: could not load ${plist_destination}; please load it manually if needed."
  fi
else
  log 'Warning: launchctl not found, please load the plist manually if needed.'
fi

log "Installed ${install_script} and ${plist_destination}"
