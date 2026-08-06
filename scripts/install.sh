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
plist_script_placeholder="__CAPSLOCK_DELAY_SCRIPT__"
readonly plist_script_placeholder
script_source_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly script_source_dir
repo_root="$(cd "${script_source_dir}/.." && pwd)"
readonly repo_root
script_source="${script_source_dir}/${script_name}"
readonly script_source
plist_source="${repo_root}/macos/${plist_name}"
readonly plist_source
install_dir="${HOME}/Library/Application Support/CapsLockDelayOverride"
readonly install_dir
install_script="${install_dir}/${script_name}"
readonly install_script
launch_agent_dir="${HOME}/Library/LaunchAgents"
readonly launch_agent_dir
plist_destination="${launch_agent_dir}/${plist_name}"
readonly plist_destination
temp_dir="$(mktemp -d "${TMPDIR:-/tmp}/capslock-delay-override.XXXXXX")"
readonly temp_dir
temp_plist="${temp_dir}/${plist_name}"
readonly temp_plist

cleanup() {
  rm -rf "${temp_dir}"
}
trap cleanup EXIT

log 'Installing Caps Lock delay override agent...'

[[ "$(uname -s)" == "Darwin" ]] || fail 'this installer only supports macOS.'
[[ -f "${script_source}" ]] || fail "source script not found at ${script_source}"
[[ -f "${plist_source}" ]] || fail "launch agent plist not found at ${plist_source}"

mkdir -p "${launch_agent_dir}" "${install_dir}"

install -m 755 -- "${script_source}" "${install_script}"

awk -v placeholder="${plist_script_placeholder}" -v script="${install_script}" \
  '{
    line = $0
    while ((start = index(line, placeholder)) > 0) {
      line = substr(line, 1, start - 1) script substr(line, start + length(placeholder))
    }
    print line
  }' "${plist_source}" >"${temp_plist}"

if command -v plutil >/dev/null 2>&1; then
  plutil -lint "${temp_plist}" >/dev/null || fail "generated launch agent plist is invalid: ${temp_plist}"
fi

install -m 644 -- "${temp_plist}" "${plist_destination}"

if command -v launchctl >/dev/null 2>&1; then
  launchctl bootout "gui/${UID}" "${plist_destination}" 2>/dev/null || true

  if launchctl bootstrap "gui/${UID}" "${plist_destination}" >/dev/null 2>&1; then
    log "LaunchAgent bootstrapped: ${plist_destination}"
  elif launchctl load "${plist_destination}" >/dev/null 2>&1; then
    log "LaunchAgent loaded: ${plist_destination}"
  else
    log "Warning: could not load or bootstrap ${plist_destination}; please load it manually if needed."
  fi
else
  log 'Warning: launchctl not found, please load the plist manually if needed.'
fi

log "Installed ${install_script} and ${plist_destination}"
