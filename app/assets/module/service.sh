#!/system/bin/sh
# Magisk late_start service: runs once per boot, in the background.
MODDIR=${0%/*}
until [ "$(getprop sys.boot_completed)" = "1" ]; do sleep 5; done
sleep 15
# wait for user storage (appears after first unlock)
n=0
until [ -d /storage/emulated/0/Android ] || [ $n -ge 120 ]; do sleep 5; n=$((n+1)); done
exec sh "$MODDIR/watchdog.sh"
