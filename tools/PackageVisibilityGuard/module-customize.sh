ui_print "- Package Visibility Guard 0.1.0"
ui_print "- Configure package names after installation."
ui_print "- Edit /data/adb/modules/package_visibility_guard/hidden_packages.txt"
ui_print "- Add one exact package name per line, then reboot."

[ -s "$MODPATH/zygisk/arm64-v8a.so" ] || abort "Missing arm64 Zygisk library."
[ -s "$MODPATH/hooker.dex" ] || abort "Missing helper DEX."
[ -f "$MODPATH/hidden_packages.txt" ] || abort "Missing hidden_packages.txt."
[ -f "$MODPATH/sepolicy.rule" ] || abort "Missing sepolicy.rule."

set_perm "$MODPATH/zygisk/arm64-v8a.so" 0 0 0755
set_perm "$MODPATH/hidden_packages.txt" 0 0 0644
set_perm "$MODPATH/hooker.dex" 0 0 0644
