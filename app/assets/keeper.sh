#!/system/bin/sh
# X4D script keeper v2. Usage: sh keeper.sh <script> <name> <statedir> <logfile>
# Runs one script and keeps it running: restarts it when it exits or hangs. POSIX sh only.
# A script can prove it is alive by touching "$X4D_BEAT" now and then. If the beat goes
# stale for BEAT_MAX seconds the script is killed and restarted.
P="$1"; N="$2"; S="$3"; L="$4"
PIDF="$S/$N.pid"; OFF="$S/$N.off"; DONE="$S/$N.done"; BEAT="$S/$N.beat"
OUT="${L%/*}/$N.out.log"
BEAT_MAX=180
CP=

# one keeper per script (make sure the old pid really is a keeper for this script)
if [ -f "$PIDF" ]; then
  old=$(cat "$PIDF" 2>/dev/null)
  if [ -n "$old" ] && [ "$old" != "$$" ] && grep -q keeper "/proc/$old/cmdline" 2>/dev/null && grep -q "$N" "/proc/$old/cmdline" 2>/dev/null; then exit 0; fi
fi
echo $$ > "$PIDF"
rm -f "$OFF" "$DONE"

SETSID=
command -v setsid >/dev/null 2>&1 && SETSID=setsid

log() {
  [ -f "$L" ] && [ "$(wc -c < "$L" 2>/dev/null || echo 0)" -gt 60000 ] && { tail -c 30000 "$L" > "$L.t" 2>/dev/null && mv "$L.t" "$L"; }
  echo "$(date '+%m-%d %H:%M:%S') [$N] $1" >> "$L" 2>/dev/null
}

killcp() {
  [ -n "$CP" ] || return 0
  kill -TERM -- "-$CP" 2>/dev/null || kill -TERM "$CP" 2>/dev/null
  sleep 1
  kill -KILL -- "-$CP" 2>/dev/null || kill -KILL "$CP" 2>/dev/null
  CP=
}

cleanup() { killcp; rm -f "$PIDF"; exit 0; }
trap cleanup TERM INT HUP

# true while the child is really running (a killed child stays a zombie until reaped)
alive() {
  kill -0 "$CP" 2>/dev/null || return 1
  grep -q '^State:[[:space:]]*Z' "/proc/$CP/status" 2>/dev/null && return 1
  return 0
}

run_once() {
  [ -f "$OUT" ] && [ "$(wc -c < "$OUT" 2>/dev/null || echo 0)" -gt 100000 ] && { tail -c 40000 "$OUT" > "$OUT.t" 2>/dev/null && mv "$OUT.t" "$OUT"; }
  rm -f "$BEAT"
  export X4D_BEAT="$BEAT"
  if [ -n "$SETSID" ]; then
    $SETSID sh "$P" </dev/null >>"$OUT" 2>&1 &
  else
    sh "$P" </dev/null >>"$OUT" 2>&1 &
  fi
  CP=$!
  while alive; do
    if [ -f "$OFF" ]; then killcp; return 143; fi
    if [ -f "$BEAT" ]; then
      now=$(date +%s); m=$(stat -c %Y "$BEAT" 2>/dev/null || echo "$now")
      if [ $((now - m)) -gt "$BEAT_MAX" ]; then
        log "no heartbeat for $((now - m))s, restarting"
        killcp
        return 142
      fi
    fi
    sleep 3
  done
  wait "$CP" 2>/dev/null
  rc=$?
  CP=
  return $rc
}

b=3
while [ ! -f "$OFF" ]; do
  t0=$(date +%s)
  log "start (uid $(id -u))"
  run_once
  rc=$?
  up=$(( $(date +%s) - t0 ))
  if [ -f "$OFF" ]; then log "stopped"; break; fi
  if [ "$rc" -eq 0 ] && [ "$up" -lt 10 ]; then
    log "finished (exit 0 in ${up}s)"; touch "$DONE"; break
  fi
  log "exit $rc after ${up}s, restart in ${b}s"
  sleep "$b"
  if [ "$up" -ge 60 ]; then b=3; else b=$((b*2)); [ "$b" -gt 60 ] && b=60; fi
done
rm -f "$PIDF"
exit 0
