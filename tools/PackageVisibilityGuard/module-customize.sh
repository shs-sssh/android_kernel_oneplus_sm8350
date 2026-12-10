ui_print "- Package Visibility Guard 0.3.0"
ui_print "- Target packages are hidden from third-party callers."
ui_print "- Edit hidden_packages.txt and save; inotify reloads it automatically."
ui_print "- No reboot or manual reload command is required."

[ -s "$MODPATH/zygisk/arm64-v8a.so" ] || abort "Missing arm64 Zygisk library."
[ -s "$MODPATH/hooker.dex" ] || abort "Missing helper DEX."
[ -f "$MODPATH/hidden_packages.txt" ] || abort "Missing hidden_packages.txt."
[ -f "$MODPATH/sepolicy.rule" ] || abort "Missing sepolicy.rule."

set_perm "$MODPATH/zygisk/arm64-v8a.so" 0 0 0755
set_perm "$MODPATH/hidden_packages.txt" 0 0 0644
set_perm "$MODPATH/hooker.dex" 0 0 0644
