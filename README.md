# Caps Lock Delay Override

Make Caps Lock respond faster on macOS by applying a small `hidutil` delay override at login.

This is a tiny LaunchAgent-based utility. It installs a helper script in your user Library folder, loads it automatically when you sign in, and leaves the rest of your keyboard settings alone.

## Download and Install

1. Open this page on GitHub:
   <https://github.com/macg4dave/Macos_capslockfix>
2. Click the green **Code** button.
3. Click **Download ZIP**.
4. Open your **Downloads** folder.
5. Double-click the downloaded ZIP file to unzip it.
6. Open the new `Macos_capslockfix-main` or `Macos_capslockfix` folder.
7. Open the **Terminal** app.
8. Type `cd `, including the space after `cd`.
9. Drag the `Macos_capslockfix-main` or `Macos_capslockfix` folder into the Terminal window.
10. Press **Return**.
11. Copy and paste this command into Terminal, then press **Return**:

```bash
bash scripts/install.sh
```

That is it. Caps Lock should now respond faster, and the fix will be applied automatically each time you log in.

You can close Terminal when it finishes.

## If You Use Git

You can also clone the repository and install it from Terminal:

```bash
git clone https://github.com/macg4dave/Macos_capslockfix.git
cd Macos_capslockfix
bash scripts/install.sh
```

## Uninstall

Open Terminal in the downloaded folder again and run:

```bash
bash scripts/uninstall.sh
```

This removes the fix.

## Troubleshooting

If Caps Lock still feels slow:

1. Log out of your Mac.
2. Log back in.
3. Run the install command one more time:

```bash
bash scripts/install.sh
```

## Advanced Details

### What Gets Installed

The installer copies:

- `scripts/capslock-delay-override.sh` to `~/Library/Application Support/CapsLockDelayOverride/`
- `macos/com.user.capslockdelayoverride.plist` to `~/Library/LaunchAgents/`

It then loads the LaunchAgent for the current user. On login, the agent runs the helper script and applies:

```bash
hidutil property --set '{"CapsLockDelayOverride":10}'
```

### Verify

Check that the LaunchAgent is loaded:

```bash
launchctl print gui/$UID/com.user.capslockdelayoverride
```

Check the current Caps Lock delay override:

```bash
hidutil property --get CapsLockDelayOverride
```

### Customize the Delay

The default override value is `10`.

To test a different value manually:

```bash
CAPSLOCK_DELAY_OVERRIDE=0 bash "$HOME/Library/Application Support/CapsLockDelayOverride/capslock-delay-override.sh"
```

`CAPSLOCK_DELAY_OVERRIDE` must be a non-negative integer.

## Notes

- This project only changes the Caps Lock delay override.
- It does not remap Caps Lock or change other keyboard behavior.
- The setting is applied for the current macOS user.
