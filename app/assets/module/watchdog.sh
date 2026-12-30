#!/system/bin/sh
# X4D watchdog. Runs as root from boot. POSIX sh only.
MODDIR=${0%/*}
APPDIR=${X4D_APPDIR:-/storage/emulated/0/Android/media/com.x4d.magisk}
STATE=${X4D_STATE:-/data/adb/x4d_state}
TICK=${X4D_TICK:-4}
MAXLOOPS=${X4D_MAXLOOPS:-0}
TEMPF=${X4D_TEMPFILE:-/sys/class/power_supply/battery/temp}

mkdir -p "$STATE/orig" 2>/dev/null

# --- single instance --------------------------------------------------------
if [ -f "$STATE/pid" ] && kill -0 "$(cat "$STATE/pid")" 2>/dev/null && [ "$(cat "$STATE/pid")" != "$$" ]; then
  exit 0
fi
echo $$ > "$STATE/pid"

LOG="$APPDIR/module.log"
log() {
  [ -d "$APPDIR" ] || return 0
  echo "$(date '+%m-%d %H:%M:%S') $1" >> "$LOG" 2>/dev/null
}
trim_log() {
  [ -f "$LOG" ] && [ "$(wc -l < "$LOG")" -gt 200 ] && { tail -n 100 "$LOG" > "$LOG.t" && mv "$LOG.t" "$LOG"; }
}

# --- config (written by the app; sensible defaults if it never ran) ---------
conf() { # key default
  v=$(grep -m1 "^$1=" "$APPDIR/x4d.conf" 2>/dev/null | cut -d= -f2 | tr -d '\r ')
  if [ -n "$v" ]; then echo "$v"; else echo "$2"; fi
}
games() {
  cat "$APPDIR/games.txt" "$MODDIR/games.txt" 2>/dev/null | grep -v '^#' | tr '\r\n' '  '
}

# --- capability discovery (once) --------------------------------------------
POWERHELP=$(cmd power help 2>&1)
HAS_SETMODE=0;  case "$POWERHELP" in *set-mode*) HAS_SETMODE=1;; esac
HAS_FIXED=0;    case "$POWERHELP" in *set-fixed-performance-mode-enabled*) HAS_FIXED=1;; esac
GAMEHELP=$(cmd game help 2>&1)
HAS_GAME=0;     case "$GAMEHELP" in *mode*) HAS_GAME=1;; esac
log "module up · game-mode=$HAS_GAME power-modes=$HAS_SETMODE fixed-perf=$HAS_FIXED"

# --- settings with remembered originals -------------------------------------
sget() { v=$(settings get "$1" "$2" 2>/dev/null); [ "$v" = "null" ] && v=""; echo "$v"; }
sexists() { [ "$(settings get "$1" "$2" 2>/dev/null)" != "null" ]; }
sput() { # ns key value   (remember the first original so we can restore it)
  f="$STATE/orig/$1.$2"
  if [ ! -f "$f" ]; then
    o=$(settings get "$1" "$2" 2>/dev/null)
    [ -z "$o" ] && o=null
    if [ "$o" = "null" ]; then echo "__NULL__" > "$f"; else echo "$o" > "$f"; fi
  fi
  settings put "$1" "$2" "$3" >/dev/null 2>&1
}
srestore() {
  for f in "$STATE"/orig/*; do
    [ -f "$f" ] || continue
    b=${f##*/}; ns=${b%%.*}; key=${b#*.}; v=$(cat "$f")
    if [ "$v" = "__NULL__" ]; then settings delete "$ns" "$key" >/dev/null 2>&1
    else settings put "$ns" "$key" "$v" >/dev/null 2>&1; fi
    rm -f "$f"
  done
}

# --- boost on / off -----------------------------------------------------------
HOT=0
modes_on()  { [ $HAS_SETMODE = 1 ] && { cmd power set-mode 2 true; cmd power set-mode 11 true; } >/dev/null 2>&1
              [ "$(conf thermal 1)" -ge 2 ] 2>/dev/null && [ $HAS_FIXED = 1 ] && cmd power set-fixed-performance-mode-enabled true >/dev/null 2>&1; }
modes_off() { [ $HAS_SETMODE = 1 ] && { cmd power set-mode 2 false; cmd power set-mode 11 false; } >/dev/null 2>&1
              [ $HAS_FIXED = 1 ] && cmd power set-fixed-performance-mode-enabled false >/dev/null 2>&1; }

target_hz() {
  hz=$(conf refresh 0)
  [ "$hz" -gt 0 ] 2>/dev/null || hz=$(conf maxhz 0)
  [ "$hz" -gt 0 ] 2>/dev/null && echo "$hz"
}

apply() { # pkg
  pkg=$1
  echo "$pkg" > "$STATE/active"
  echo "$pkg" > "$APPDIR/module.active" 2>/dev/null
  hz=$(target_hz)
  if [ -n "$hz" ]; then
    sput system min_refresh_rate "$hz.0"
    sput system peak_refresh_rate "$hz.0"
    sexists secure miui_refresh_rate && sput secure miui_refresh_rate "$hz"
    sexists secure user_refresh_rate && sput secure user_refresh_rate "$hz"
    sexists system user_refresh_rate && sput system user_refresh_rate "$hz"
  fi
  sput global low_power 0
  if [ $HAS_GAME = 1 ]; then
    cmd game mode performance "$pkg" >/dev/null 2>&1
    [ -n "$hz" ] && device_config put game_overlay "$pkg" "mode=2,fps=$hz,downscaleFactor=1.0" >/dev/null 2>&1
  fi
  if [ "$(conf perf 1)" = "1" ]; then modes_on; fi
  HOT=0
  log "boost on · $pkg${hz:+ · $hz Hz}"
}

release() { # pkg
  pkg=$1
  modes_off
  if [ $HAS_GAME = 1 ]; then
    cmd game reset "$pkg" >/dev/null 2>&1
    cmd game mode standard "$pkg" >/dev/null 2>&1
    device_config delete game_overlay "$pkg" >/dev/null 2>&1
  fi
  srestore
  rm -f "$STATE/active" "$APPDIR/module.active"
  log "boost off · $pkg"
}

# --- helpers ---------------------------------------------------------------------
top_pkg() {
  p=$(dumpsys window 2>/dev/null | grep -m1 mCurrentFocus | sed -n 's/.* \([A-Za-z0-9_.]*\)\/.*/\1/p')
  if [ -z "$p" ]; then
    p=$(dumpsys activity activities 2>/dev/null | grep -m1 topResumedActivity | sed -n 's/.* \([A-Za-z0-9_.]*\)\/.*/\1/p')
  fi
  echo "$p"
}
app_fresh() {
  t=$(cat "$APPDIR/app.alive" 2>/dev/null)
  case "$t" in ''|*[!0-9]*) return 1;; esac
  [ $(( $(date +%s) - t )) -lt 25 ]
}
awake() { dumpsys power 2>/dev/null | grep -m1 'mWakefulness=' | grep -q Awake; }
temp10() { t=$(cat "$TEMPF" 2>/dev/null); [ -n "$t" ] && echo "$t" || echo 0; }

# --- recover from an unclean stop (reboot mid-game, killed, ...) ----------------
if [ -f "$STATE/active" ]; then release "$(cat "$STATE/active")"; fi

# --- main loop ----------------------------------------------------------------------
ACTIVE=""
LOOP=0
while :; do
  LOOP=$((LOOP+1))
  date +%s > "$APPDIR/module.alive" 2>/dev/null
  [ $((LOOP % 300)) = 0 ] && trim_log

  if [ "$(conf enabled 1)" != "1" ] || [ -f "$MODDIR/disable" ]; then
    [ -n "$ACTIVE" ] && { release "$ACTIVE"; ACTIVE=""; }
    sleep 10
  elif app_fresh && [ -z "$ACTIVE" ]; then
    sleep 8
  elif ! awake; then
    [ -n "$ACTIVE" ] && { release "$ACTIVE"; ACTIVE=""; }
    sleep 15
  else
    TOP=$(top_pkg)
    case " $(games) " in
      *" $TOP "*) ISGAME=1;;
      *) ISGAME=0;;
    esac
    [ -z "$TOP" ] && ISGAME=2   # unknown focus (shade, transition): keep state
    if [ $ISGAME = 1 ]; then
      if [ "$ACTIVE" != "$TOP" ]; then
        [ -n "$ACTIVE" ] && release "$ACTIVE"
        apply "$TOP"; ACTIVE=$TOP
      fi
      # thermal guard: drop the heavy modes when hot, bring them back when cool
      T=$(temp10)
      if [ "$HOT" = 0 ] && [ "$T" -ge 440 ] 2>/dev/null; then HOT=1; modes_off; log "hot (${T}) · power modes eased"; fi
      if [ "$HOT" = 1 ] && [ "$T" -le 410 ] 2>/dev/null; then HOT=0; [ "$(conf perf 1)" = "1" ] && modes_on; log "cooled · power modes back"; fi
    elif [ $ISGAME = 0 ] && [ -n "$ACTIVE" ]; then
      release "$ACTIVE"; ACTIVE=""
    fi
    sleep "$TICK"
  fi
  [ "$MAXLOOPS" -gt 0 ] && [ "$LOOP" -ge "$MAXLOOPS" ] && break
done
[ -n "$ACTIVE" ] && release "$ACTIVE"

exit 0
