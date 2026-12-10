# Package Visibility Guard

Independent Zygisk module source for Android 17 / arm64-v8a.

## Build from GitHub Actions

Open **Actions → Build Package Visibility Guard → Run workflow**. No package names are needed at build time. The workflow only compiles and packages the module, then uploads the flashable ZIP as an artifact.

## Configure after installation

1. Flash the ZIP in SukiSU and enable the module.
2. After the module is installed, edit this file on the device:

   `/data/adb/modules/package_visibility_guard/hidden_packages.txt`

3. Add one exact third-party package name per line, for example:

   ```text
   com.example.bank
   com.example.social
   ```

4. Save the file and reboot. The Zygisk module reads the list while `system_server` starts. Changes are not hot-reloaded.

Blank lines and lines beginning with `#` are ignored. The repository's `hidden_packages.txt` is only an empty template copied into the installable ZIP; the list is configured on the device after flashing.

## Intended behavior

- Only listed third-party package names are hidden.
- A listed package remains visible to itself.
- System callers are exempt.
- The feature is installed in `system_server`; ordinary app processes do not retain the module library.

The hook targets LineageOS Android 17 `AppsFilterBase.shouldFilterApplication()` and `canQueryPackage()`. It is a source prototype, not a device-verified release. A successful CI build confirms compilation and packaging only, not runtime compatibility or detection resistance.
