# Caps Lock Delay Override

A tiny macOS utility that makes Caps Lock feel more responsive by applying a small Caps Lock delay override using `hidutil`.

## Download or clone

### Download from GitHub

1. Open the repository page on GitHub.
2. Click **Code** and choose **Download ZIP**.
3. Unzip the downloaded file.

### Clone the repository

```bash
git clone https://github.com/macg4dave/Macos_capslockfix.git
cd Macos_capslockfix
```

## Install

From the repository folder, run:

```bash
bash scripts/install.sh
```

If you downloaded the ZIP file, make sure you first `cd` into the extracted folder before running the command.

## Requirements

- macOS
- `bash`
- `launchctl`
- `hidutil`
- `plutil`

## What it does

The installer copies a helper script to `~/Library/Application Support/CapsLockDelayOverride` and installs a LaunchAgent in `~/Library/LaunchAgents`.

On login, the LaunchAgent runs the helper script and applies the Caps Lock delay override automatically.

By default, the helper applies `CapsLockDelayOverride` with a value of `10`. Advanced users can override this by setting `CAPSLOCK_DELAY_OVERRIDE` in the LaunchAgent environment or before running the helper manually.

## Verify

Check that the LaunchAgent is registered:

```bash
launchctl print gui/$UID/com.user.capslockdelayoverride
```

Check the current Caps Lock delay override:

```bash
hidutil property --get CapsLockDelayOverride
```

## Troubleshooting

- If the setting does not appear to take effect, log out and log back in.
- Make sure `launchctl` and `hidutil` are available on your Mac.
- If the agent does not load automatically, run:

```bash
launchctl bootstrap gui/$UID ~/Library/LaunchAgents/com.user.capslockdelayoverride.plist
```

## Uninstall

From the repository folder, run:

```bash
bash scripts/uninstall.sh
```

Or unload and remove the installed files manually:

```bash
launchctl bootout gui/$UID ~/Library/LaunchAgents/com.user.capslockdelayoverride.plist
rm ~/Library/LaunchAgents/com.user.capslockdelayoverride.plist
rm ~/Library/Application\ Support/CapsLockDelayOverride/capslock-delay-override.sh
```

## Notes

This project only changes Caps Lock delay behavior. It does not modify other keyboard settings.
