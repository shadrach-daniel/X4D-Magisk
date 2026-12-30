#!/system/bin/sh
# Runs when the module is removed: stop the watchdog and put everything back.
STATE=/data/adb/x4d_state
if [ -f "$STATE/pid" ]; then kill "$(cat "$STATE/pid")" 2>/dev/null; fi
if [ -d "$STATE/orig" ]; then
  for f in "$STATE"/orig/*; do
    [ -f "$f" ] || continue
    b=$(basename "$f"); ns=${b%%.*}; key=${b#*.}; v=$(cat "$f")
    if [ "$v" = "__NULL__" ]; then settings delete "$ns" "$key" >/dev/null 2>&1
    else settings put "$ns" "$key" "$v" >/dev/null 2>&1; fi
  done
fi
if [ -f "$STATE/active" ]; then
  p=$(cat "$STATE/active")
  cmd game reset "$p" >/dev/null 2>&1; cmd game mode standard "$p" >/dev/null 2>&1
  device_config delete game_overlay "$p" >/dev/null 2>&1
fi
cmd power set-mode 2 false >/dev/null 2>&1; cmd power set-mode 11 false >/dev/null 2>&1
cmd power set-fixed-performance-mode-enabled false >/dev/null 2>&1
rm -rf "$STATE"
