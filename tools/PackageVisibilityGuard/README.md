# Package Visibility Guard

Independent Zygisk module source for Android 17 / arm64-v8a.

## Build from GitHub Actions

Open **Actions → Build Package Visibility Guard → Run workflow**.

The optional `hidden_packages_csv` input accepts comma-separated package names. Leave it blank to use this file's contents. The workflow validates package names, builds the helper DEX and native library, packages the SukiSU/KernelSU-compatible module, and uploads the ZIP as a workflow artifact.

## Configure

Add one exact third-party package name per line to `hidden_packages.txt`, or supply comma-separated names when running the workflow.

The source archive is stored as split Base64 parts in this directory and reconstructed by the workflow before the build. It is the same source prototype previously reviewed in this conversation; this commit does not claim that the module has passed a real-device test.
