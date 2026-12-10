# Package Visibility Guard

Independent Zygisk module for Android 17 / LineageOS, arm64-v8a.

## Build from GitHub Actions

Open **Actions → Build Package Visibility Guard → Run workflow**. No package names are needed at build time. The workflow compiles and packages the flashable ZIP as an artifact.

## Configure after installation

1. Flash the ZIP in SukiSU and enable the module.
2. Edit this file on the device:

   `/data/adb/modules/package_visibility_guard/hidden_packages.txt`

3. Add one exact third-party package name per line, then save.

The module watches its own module directory with Linux `inotify`. Its listener blocks in the kernel while idle: no periodic polling and no timer wakeups. A completed in-place save or atomic file replacement triggers a reload. The new immutable package-list snapshot is then used by subsequent PackageManager filtering calls. Changes do not require a reboot, app restart, or manual reload command.

Use an empty file to clear the list. Do not delete the file; edit it in place or save it through an editor that atomically replaces it. Blank lines and lines beginning with `#` are ignored.

## Intended behavior

- Only listed third-party package names are hidden.
- A listed package remains visible to itself.
- System callers are exempt.
- The feature is installed in `system_server`; ordinary app processes do not retain the module library.
- The hook targets LineageOS Android 17 `AppsFilterBase.shouldFilterApplication()` and `canQueryPackage()`.

## Limitations

A successful CI build confirms compilation and packaging only. Runtime behavior must still be verified on the target Android 17 / LineageOS device. Android framework updates may change the hooked method signatures. Package visibility filtering does not eliminate every indirect inference channel, and packages sharing a UID share Android's UID-level visibility identity.
