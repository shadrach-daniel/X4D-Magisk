#!/system/bin/sh
# Accessibility Watchdog  (part of mtcapsule-watchdog-module)
#
# Switch this script on in X4D Magisk > Manager Files, like mtcap-watchdog.sh.
#
# What it does
#   1. Shows every app that has accessibility turned on (file a11y-apps.txt, or
#      `sh accessibility-watchdog.sh list`).
#   2. Watches the apps you pick in a11y-watch.txt (remove the # in front of a line).
#   3. If a watched app's accessibility service is OFF, it switches it back ON.
#      If it crashed, is stuck connecting, or its process is gone, it switches the
#      service OFF and ON again. Either way it checks that it came back, and stops retrying as soon as it is healthy. It never gives up silently:
#      after MAX_ATTEMPTS it logs [GIVE-UP], waits COOLDOWN_SEC and may try again.
#
# Runs as the shell user (Shizuku) or root. POSIX sh only, no awk, no /data/adb.
# Files (all next to this script): a11y-watch.txt  a11y-apps.txt  a11y-watchdog.log
#
# Command line (optional, run with: sh accessibility-watchdog.sh <command>)
#   list [-a]         apps with accessibility on (-a also lists installed apps that are off)
#   status            health of the watched apps
#   watch <n|app>     start watching   (n = number from `list`, app = package or package/service)
#   unwatch <n|app>   stop watching
#   repair <n|app>    run the off/on repair once, right now
#   log [lines]       show the log
#   (no command)      run the watchdog loop (this is what the app starts)

set -f
umask 000
NL='
'
CR=$(printf '\r')
MODE=${1:-daemon}

# ---------------------------------------------------------------- paths -----
case "$0" in */*) SELF_DIR=${0%/*};; *) SELF_DIR=.;; esac
DIR=${A11Y_DIR:-$SELF_DIR}
ST=${A11Y_STATE:-/data/local/tmp/a11y_watchdog}      # private scratch, shell-writable
mkdir -p "$ST" 2>/dev/null
chmod 777 "$ST" 2>/dev/null
[ -w "$DIR" ] || DIR=$ST
WATCH="$DIR/a11y-watch.txt"
REPORT="$DIR/a11y-apps.txt"
LOG="$DIR/a11y-watchdog.log"
LEGACY_PKG="com.pryshedko.mtisland"                   # handled by mtcap-watchdog.sh
LEGACY_LOCK="/data/local/tmp/mtcap_watchdog.lock"

# ------------------------------------------------------ tunables (seconds) ---
# Override any of these in a11y-watch.txt, e.g.  CHECK_SEC=3
CHECK_SEC=3          # how often a watched app is checked
FAIL_THRESHOLD=2     # bad checks in a row before a repair starts (ignores blips)
OFF_WAIT_SEC=2       # how long the service stays off (multiplied by the attempt number)
VERIFY_SEC=24        # after switching back on, how long to wait for it to come up
CONFIRM_OK=2         # healthy checks in a row that count as "running perfectly"
MAX_ATTEMPTS=4       # off/on attempts per incident
COOLDOWN_SEC=300     # pause after giving up before trying again
REPORT_SEC=60        # how often a11y-apps.txt is refreshed

# --------------------------------------------------------------- helpers ----
log() {
  if [ -f "$LOG" ] && [ "$(wc -c < "$LOG" 2>/dev/null || echo 0)" -gt 60000 ]; then
    tail -c 30000 "$LOG" > "$LOG.t" 2>/dev/null && cat "$LOG.t" > "$LOG"
    rm -f "$LOG.t"
  fi
  printf '%s [a11y] %s\n' "$(date '+%m-%d %H:%M:%S')" "$1" >> "$LOG" 2>/dev/null
  [ -n "$ECHO_LOG" ] && printf '%s\n' "$1"
  return 0
}

beat() { [ -n "$X4D_BEAT" ] && touch "$X4D_BEAT" 2>/dev/null; return 0; }   # keeper heartbeat

nap() {   # sleep $1 seconds, keeping the heartbeat fresh
  nap_n=$1
  while [ "$nap_n" -gt 0 ]; do
    nap_s=5; [ "$nap_n" -lt 5 ] && nap_s=$nap_n
    sleep "$nap_s" &            # background + wait, so a TERM is handled at once, not after the sleep
    wait $!
    nap_n=$((nap_n - nap_s)); beat
  done
  return 0
}

has_line() { case "$NL$1$NL" in *"$NL$2$NL"*) return 0;; esac; return 1; }

key_of() { printf '%s' "$1" | tr '/$' '__'; }

rd() { v=$(cat "$ST/$1" 2>/dev/null); printf '%s' "${v:-$2}"; }     # rd file default
wr() { printf '%s\n' "$2" > "$ST/$1" 2>/dev/null; }                  # wr file value

# A package or package/Service name coming from a file: letters, digits . _ $ / only.
valid_tok() {
  case "$1" in
    ''|[!A-Za-z0-9]*|*[!A-Za-z0-9._'$'/]*|*/*/*|*/|*..*) return 1;;
  esac
  return 0
}

norm() {   # "pkg/.Svc" -> "pkg/pkg.Svc"  (same form the system uses)  -> $NORM
  n_p=${1%%/*}; n_c=${1#*/}
  case "$n_c" in .*) n_c=$n_p$n_c;; esac
  NORM=$n_p/$n_c
}

# ------------------------------------------------------- watch list file ----
init_watch() {
  [ -f "$WATCH" ] && return 0
  cat > "$WATCH" 2>/dev/null <<'EOF'
# Accessibility Watchdog - apps to watch
#
# Remove the # in front of an app to watch it. Put the # back to stop watching it.
# The apps below are the ones that have accessibility turned on. New ones are added
# here automatically (with a #), so you never have to type a name.
# A plain package name (com.example.app) watches every accessibility service of it.
# Changes apply within a few seconds. No restart needed.
#
# For a watched app: if its accessibility service is off, the watchdog switches it
# back on. If it has crashed, is stuck connecting or its process is gone, it switches
# it off and on again. It checks that it came back and stops retrying once it is fine.
# To keep an app switched off, stop watching it.
#
# Optional settings (remove the # to change; seconds unless noted):
#CHECK_SEC=3
#FAIL_THRESHOLD=2
#OFF_WAIT_SEC=2
#VERIFY_SEC=24
#CONFIRM_OK=2
#MAX_ATTEMPTS=4
#COOLDOWN_SEC=300
#REPORT_SEC=60
#
# ---- apps ----
EOF
}

load_watch() {   # -> WATCH_ENTRIES (one validated entry per line), and the tunables
  WATCH_ENTRIES=""
  [ -f "$WATCH" ] || return 0
  while IFS= read -r lw_line || [ -n "$lw_line" ]; do
    lw_line=${lw_line%"$CR"}
    lw_line=${lw_line#"${lw_line%%[![:space:]]*}"}
    case "$lw_line" in ''|'#'*) continue;; esac
    lw_word=${lw_line%%[[:space:]]*}
    case "$lw_word" in
      [A-Z]*_*=*|[A-Z]*=*)
        lw_k=${lw_word%%=*}; lw_v=${lw_word#*=}
        case "$lw_v" in ''|*[!0-9]*) continue;; esac
        case "$lw_k" in
          CHECK_SEC|FAIL_THRESHOLD|OFF_WAIT_SEC|VERIFY_SEC|CONFIRM_OK|MAX_ATTEMPTS|COOLDOWN_SEC|REPORT_SEC)
            eval "$lw_k=\$lw_v";;
        esac;;
      *) valid_tok "$lw_word" && WATCH_ENTRIES="$WATCH_ENTRIES$lw_word$NL";;
    esac
  done < "$WATCH"
  [ "$CHECK_SEC" -ge 1 ] 2>/dev/null || CHECK_SEC=3
  [ "$FAIL_THRESHOLD" -ge 1 ] 2>/dev/null || FAIL_THRESHOLD=2
  [ "$CONFIRM_OK" -ge 1 ] 2>/dev/null || CONFIRM_OK=2
  [ "$VERIFY_SEC" -ge 2 ] 2>/dev/null || VERIFY_SEC=24
  [ "$OFF_WAIT_SEC" -ge 1 ] 2>/dev/null || OFF_WAIT_SEC=2
  [ "$MAX_ATTEMPTS" -ge 1 ] 2>/dev/null || MAX_ATTEMPTS=4
  [ "$COOLDOWN_SEC" -ge 0 ] 2>/dev/null || COOLDOWN_SEC=300
  [ "$REPORT_SEC" -ge 5 ] 2>/dev/null || REPORT_SEC=60
}

# Turn an entry on/off in the file without touching anything else in it.
rewrite_watch() {   # $1 = package or package/Service (normalized)   $2 = on | off
  init_watch
  rw_found=0; : > "$ST/w.tmp"
  while IFS= read -r rw_l || [ -n "$rw_l" ]; do
    rw_l=${rw_l%"$CR"}
    rw_s=${rw_l#"#"}; rw_s=${rw_s#"${rw_s%%[![:space:]]*}"}; rw_w=${rw_s%%[[:space:]]*}
    rw_m=0
    if valid_tok "$rw_w"; then
      case "$rw_w" in */*) norm "$rw_w"; rw_n=$NORM;; *) rw_n=$rw_w;; esac
      [ "$rw_n" = "$1" ] && rw_m=1
    fi
    if [ "$rw_m" = 1 ]; then
      rw_found=1
      if [ "$2" = on ]; then printf '%s\n' "$1" >> "$ST/w.tmp"; else printf '#%s\n' "$1" >> "$ST/w.tmp"; fi
    else
      printf '%s\n' "$rw_l" >> "$ST/w.tmp"
    fi
  done < "$WATCH"
  [ "$rw_found" = 0 ] && [ "$2" = on ] && printf '%s\n' "$1" >> "$ST/w.tmp"
  cat "$ST/w.tmp" > "$WATCH"; rm -f "$ST/w.tmp"
}

discover() {   # append newly seen accessibility apps to the file as "#app" lines
  init_watch
  dc_known=""
  while IFS= read -r dc_l || [ -n "$dc_l" ]; do
    dc_s=${dc_l#"#"}; dc_s=${dc_s#"${dc_s%%[![:space:]]*}"}; dc_w=${dc_s%%[[:space:]]*}
    valid_tok "$dc_w" || continue
    case "$dc_w" in */*) norm "$dc_w"; dc_w=$NORM;; esac
    dc_known="$dc_known$dc_w$NL"
  done < "$WATCH"
  for dc_c in $EN_T; do
    has_line "$dc_known" "$dc_c" && continue
    has_line "$dc_known" "${dc_c%%/*}" && continue
    printf '#%s\n' "$dc_c" >> "$WATCH"
  done
}

# ----------------------------------------------------- system snapshot ------
read_enabled() {   # -> ENABLED_RAW  (refuses to continue if the value looks wrong)
  ENABLED_RAW=$(settings get secure enabled_accessibility_services 2>/dev/null) || { ENABLED_RAW=""; return 1; }
  [ "$ENABLED_RAW" = null ] && ENABLED_RAW=""
  case "$ENABLED_RAW" in
    *[!A-Za-z0-9._'$'/:]*) ENABLED_RAW=""; return 1;;
  esac
  return 0
}

line_tokens() {   # $1 = label in dumpsys  -> one pkg/Service per line
  lt_x=$(printf '%s\n' "$DUMP" | grep -m1 "$1")
  lt_x=${lt_x#*:}
  printf '%s\n' "$lt_x" | tr -d '{} ' | tr ',' '\n' | grep '/'
}

snapshot() {
  PS_NAMES=""
  SET_OK=1; read_enabled || SET_OK=0
  MASTER=$(settings get secure accessibility_enabled 2>/dev/null)
  SET_T=""
  sn_old=$IFS; IFS=:
  for sn_t in $ENABLED_RAW; do
    case "$sn_t" in */*) norm "$sn_t"; SET_T="$SET_T$NORM$NL";; esac
  done
  IFS=$sn_old
  DUMP=$(dumpsys accessibility 2>/dev/null)
  DUMP_OK=0
  case "$DUMP" in *"Crashed services:"*) DUMP_OK=1;; esac
  CR_T=$(line_tokens "Crashed services:")
  BD_T=$(line_tokens "Binding services:")
  EN_T=$(printf '%s\n%s\n' "$SET_T" "$(line_tokens 'Enabled services:')" | grep '/' | sort -u)
}

proc_alive() {   # $1 = package
  [ -n "$(pidof "$1" 2>/dev/null)" ] && return 0
  if [ -z "$PS_NAMES" ]; then
    PS_NAMES=$(ps -A -o NAME 2>/dev/null | sed 's/ *$//')
    [ -z "$PS_NAMES" ] && PS_NAMES=$(ps 2>/dev/null | sed 's/.* //')
  fi
  case "$NL$PS_NAMES$NL" in *"$NL$1:"*|*"$NL$1$NL"*) return 0;; esac
  return 1
}

comp_state() {   # $1 = pkg/Service  ->  CS = OK | CRASHED | BINDING | NOPROC | OFF
  cs_p=${1%%/*}
  if has_line "$CR_T" "$1"; then CS=CRASHED; return 0; fi
  if ! has_line "$EN_T" "$1" || [ "$MASTER" = 0 ]; then CS=OFF; return 0; fi
  if ! proc_alive "$cs_p"; then CS=NOPROC; return 0; fi
  if has_line "$BD_T" "$1"; then CS=BINDING; return 0; fi
  CS=OK
}

installed_services() {   # -> INST_T : every accessibility service installed on the phone
  INST_T=""
  is_raw=$(cmd package query-services --components -a android.accessibilityservice.AccessibilityService 2>/dev/null | grep '/')
  for is_c in $is_raw; do
    valid_tok "$is_c" || continue
    norm "$is_c"; INST_T="$INST_T$NORM$NL"
  done
}

comps_of() {   # $1 = package -> PKG_COMPS : the services to keep on for this app
  co_f="$ST/seen.$(key_of "$1")"
  co_now=""
  for co_c in $EN_T; do
    case "$co_c" in "$1"/*) co_now="$co_now$co_c$NL";; esac
  done
  # remember which services were on, so an app that gets switched off can be restored
  PKG_COMPS=$(printf '%s\n%s\n' "$co_now" "$(cat "$co_f" 2>/dev/null)" | grep '/' | sort -u)
  [ -n "$PKG_COMPS" ] && printf '%s\n' "$PKG_COMPS" > "$co_f" 2>/dev/null
  if [ -n "$INST_T" ]; then
    co_keep=""
    for co_c in $PKG_COMPS; do has_line "$INST_T" "$co_c" && co_keep="$co_keep$co_c$NL"; done
    if [ -z "$co_keep" ]; then     # never seen on: take every service the app has
      for co_c in $INST_T; do
        case "$co_c" in "$1"/*) co_keep="$co_keep$co_c$NL";; esac
      done
    fi
    PKG_COMPS=$co_keep
  fi
}

resolve_watch() {   # WATCH_ENTRIES -> WATCH_COMPS (full pkg/Service names), ALL_T
  WATCH_COMPS=""
  installed_services
  for rs_e in $WATCH_ENTRIES; do
    case "$rs_e" in
      */*) norm "$rs_e"
           if [ -z "$INST_T" ] || has_line "$INST_T" "$NORM"; then WATCH_COMPS="$WATCH_COMPS$NORM$NL"; fi;;
      *) comps_of "$rs_e"
         for rs_c in $PKG_COMPS; do WATCH_COMPS="$WATCH_COMPS$rs_c$NL"; done;;
    esac
  done
  ALL_T=$(printf '%s\n%s\n' "$EN_T" "$WATCH_COMPS" | grep '/' | sort -u)
}

legacy_active() {
  [ -f "$LEGACY_LOCK" ] || return 1
  la_p=$(cat "$LEGACY_LOCK" 2>/dev/null)
  [ -n "$la_p" ] || return 1
  grep -q mtcap-watchdog "/proc/$la_p/cmdline" 2>/dev/null
}

# --------------------------------------------------------- off / on repair --
put_enabled() {
  if [ -n "$1" ]; then settings put secure enabled_accessibility_services "$1" >/dev/null 2>&1
  else settings delete secure enabled_accessibility_services >/dev/null 2>&1; fi
}

list_without() {   # $1 = pkg/Service -> LW_LIST (setting minus it), LW_TOK (its original text)
  LW_LIST=""; LW_TOK=""
  lw_old=$IFS; IFS=:
  for lw_t in $ENABLED_RAW; do
    [ -n "$lw_t" ] || continue
    case "$lw_t" in */*) norm "$lw_t"; lw_n=$NORM;; *) lw_n=$lw_t;; esac
    if [ "$lw_n" = "$1" ]; then [ -n "$LW_TOK" ] || LW_TOK=$lw_t
    else LW_LIST=${LW_LIST:+$LW_LIST:}$lw_t; fi
  done
  IFS=$lw_old
}

switch_on() {   # $1 = text to add back
  read_enabled || ENABLED_RAW=$LW_LIST
  list_without "$tg_c"
  put_enabled "${LW_LIST:+$LW_LIST:}$1"
  settings put secure accessibility_enabled 1 >/dev/null 2>&1
}

toggle() {   # $1 = pkg/Service  $2 = 1 to force-stop first  $3 = seconds to stay off
  tg_c=$1; tg_k=$(key_of "$1")
  if ! read_enabled; then log "[ERR] could not read the enabled services safely - not touching them"; return 1; fi
  list_without "$tg_c"
  [ -n "$LW_TOK" ] || LW_TOK=$tg_c
  tg_tok=$LW_TOK
  wr "pending.$tg_k" "$tg_tok"             # so it is switched back on even if we are killed now
  [ "$2" = 1 ] && am force-stop "${tg_c%%/*}" >/dev/null 2>&1
  date +%s > "$DIR/a11y-busy" 2>/dev/null   # tells the app not to switch it on mid-repair
  nap 1
  put_enabled "$LW_LIST"                   # OFF
  nap "$3"
  switch_on "$tg_tok"                      # ON
  rm -f "$DIR/a11y-busy"
  rm -f "$ST/pending.$tg_k"
  return 0
}

restore_pending() {   # a repair was interrupted: make sure the service is back on
  set +f                                   # this one place needs the pending.* glob
  # shellcheck disable=SC2010
  rp_files=$(ls "$ST" 2>/dev/null | grep '^pending\.')
  set -f
  for rp_n in $rp_files; do
    rp_f="$ST/$rp_n"
    [ -f "$rp_f" ] || continue
    rp_t=$(cat "$rp_f" 2>/dev/null)
    rm -f "$rp_f"
    valid_tok "$rp_t" || continue
    case "$rp_t" in */*) ;; *) continue;; esac
    tg_c=$rp_t; norm "$rp_t"; tg_c=$NORM
    read_enabled || continue
    list_without "$tg_c"
    log "[RECOVER] an earlier repair was interrupted - switching $tg_c back on"
    put_enabled "${LW_LIST:+$LW_LIST:}$rp_t"
    settings put secure accessibility_enabled 1 >/dev/null 2>&1
  done
}

verify() {   # $1 = pkg/Service : true once it is healthy CONFIRM_OK checks in a row
  vf_t=0; vf_ok=0
  while [ "$vf_t" -lt "$VERIFY_SEC" ]; do
    nap 2; vf_t=$((vf_t + 2))
    snapshot; comp_state "$1"
    if [ "$CS" = OK ]; then
      vf_ok=$((vf_ok + 1))
      [ "$vf_ok" -ge "$CONFIRM_OK" ] && return 0
    else
      vf_ok=0
    fi
  done
  return 1
}

repair_comp() {   # $1 = pkg/Service  $2 = reason (CRASHED, NOPROC, BINDING, MANUAL)
  rc_c=$1; rc_r=$2; rc_p=${rc_c%%/*}; rc_k=$(key_of "$rc_c")
  if command -v pm >/dev/null 2>&1 && [ -z "$(pm path "$rc_p" 2>/dev/null)" ]; then
    log "[SKIP] $rc_p is not installed (being updated or removed?)"; return 1
  fi
  rc_a=1
  # repeated trouble within 10 minutes: skip the gentle first try
  rc_last=$(rd "lastfix.$rc_k" 0); rc_now=$(date +%s)
  [ "$rc_r" != OFF ] && [ $((rc_now - rc_last)) -lt 600 ] && [ "$MAX_ATTEMPTS" -ge 2 ] && rc_a=2
  while [ "$rc_a" -le "$MAX_ATTEMPTS" ]; do
    rc_f=0
    [ "$rc_r" = CRASHED ] && rc_f=1
    [ "$rc_a" -ge 2 ] && rc_f=1
    if [ "$rc_f" = 1 ]; then rc_fs=", app force-stopped first"; else rc_fs=""; fi
    if [ "$rc_r" = OFF ] && [ "$rc_a" = 1 ]; then rc_how="switching it on"; else rc_how="off, then on again"; fi
    log "[REPAIR] $rc_c attempt $rc_a/$MAX_ATTEMPTS ($rc_r): $rc_how$rc_fs"
    toggle "$rc_c" "$rc_f" $((OFF_WAIT_SEC * rc_a)) || return 1
    if verify "$rc_c"; then
      wr "lastfix.$rc_k" "$(date +%s)"
      log "[FIXED] $rc_c is running perfectly after $rc_a attempt(s) - retries stopped"
      return 0
    fi
    log "[WARN] $rc_c still not healthy after attempt $rc_a"
    rc_a=$((rc_a + 1))
  done
  wr "cool.$rc_k" $(( $(date +%s) + COOLDOWN_SEC ))
  log "[GIVE-UP] $rc_c did not recover after $MAX_ATTEMPTS attempts. Pausing ${COOLDOWN_SEC}s before the next try."
  return 1
}

# ------------------------------------------------------------ monitoring ----
check_all() {   # one pass over every watched service (snapshot + resolve already done)
  [ -n "$WATCH_COMPS" ] || return 0
  printf '%s' "$WATCH_COMPS" > "$ST/cycle.list"
  while IFS= read -r ca_c <&3; do
    [ -n "$ca_c" ] || continue
    ca_k=$(key_of "$ca_c")
    comp_state "$ca_c"; ca_s=$CS
    # the old script repairs crashes but the switching-on is done here
    if [ "$ca_s" != OFF ] && [ "${ca_c%%/*}" = "$LEGACY_PKG" ] && legacy_active; then
      [ "$(rd "legacy.$ca_k" 0)" = 1 ] || { log "[SKIP] $ca_c is already handled by mtcap-watchdog.sh"; wr "legacy.$ca_k" 1; }
      continue
    fi
    rm -f "$ST/legacy.$ca_k"
    if [ "$ca_s" = OFF ] && [ "$SET_OK" != 1 ]; then continue; fi   # could not read the setting
    ca_prev=$(rd "last.$ca_k" "")
    if [ "$ca_prev" != "$ca_s" ]; then
      log "[STATE] $ca_c: ${ca_prev:-new} -> $ca_s"
      wr "last.$ca_k" "$ca_s"
    fi
    case "$ca_s" in
      OK) wr "fails.$ca_k" 0;;
      *)
        ca_f=$(( $(rd "fails.$ca_k" 0) + 1 )); wr "fails.$ca_k" "$ca_f"
        ca_need=$FAIL_THRESHOLD                  # OFF and CRASHED are certain: act at once
        case "$ca_s" in OFF|CRASHED) ca_need=1;; esac
        if [ "$ca_f" -ge "$ca_need" ]; then
          if [ "$(date +%s)" -lt "$(rd "cool.$ca_k" 0)" ]; then
            :   # still cooling down after a give-up
          else
            log "[ALERT] $ca_c is $ca_s"
            if repair_comp "$ca_c" "$ca_s"; then wr "last.$ca_k" OK; else wr "last.$ca_k" "$ca_s"; fi
            wr "fails.$ca_k" 0
            snapshot; resolve_watch      # fresh view for the rest of this pass
          fi
        fi;;
    esac
  done 3< "$ST/cycle.list"
  rm -f "$ST/cycle.list"
}

build_report() {
  br_body="STATE     WATCHED  APP / SERVICE$NL"
  for br_c in $ALL_T; do
    comp_state "$br_c"
    if has_line "$WATCH_COMPS" "$br_c"; then br_w=yes; else br_w=-; fi
    br_body="$br_body$(printf '%-9s %-8s %s' "$CS" "$br_w" "$br_c")$NL"
  done
  [ "$DUMP_OK" = 1 ] || br_body="${br_body}(dumpsys format not recognised: crash detection limited to process checks)$NL"
  if [ "$br_body" != "$LAST_BODY" ]; then
    LAST_BODY=$br_body
    {
      printf 'Apps with accessibility turned on - updated %s\n' "$(date '+%Y-%m-%d %H:%M:%S')"
      printf 'Pick the ones to watch in a11y-watch.txt (remove the # in front of a line).\n\n'
      printf '%s' "$br_body"
      printf '\nOK = running   CRASHED / BINDING / NOPROC = needs a repair   OFF = switched off (switched back on if watched)\n'
    } > "$REPORT" 2>/dev/null
  fi
}

cleanup() { restore_pending; rm -f "$DIR/a11y-busy" "$ST/daemon.pid"; exit 0; }

watch_nap() {   # like nap, but returns early when a watched service leaves the enabled list
  wn_n=0
  wn_before=$(settings get secure enabled_accessibility_services 2>/dev/null)
  while [ "$wn_n" -lt "$CHECK_SEC" ]; do
    nap 1; wn_n=$((wn_n + 1))
    [ "$(settings get secure enabled_accessibility_services 2>/dev/null)" = "$wn_before" ] || return 0
  done
}

daemon() {
  if [ -f "$ST/daemon.pid" ]; then
    d_old=$(cat "$ST/daemon.pid" 2>/dev/null)
    if [ -n "$d_old" ] && [ "$d_old" != "$$" ] && grep -q accessibility-watchdog "/proc/$d_old/cmdline" 2>/dev/null; then
      printf 'Accessibility watchdog is already running (pid %s).\n' "$d_old"
      exit 0
    fi
  fi
  printf '%s\n' "$$" > "$ST/daemon.pid"
  trap cleanup TERM INT HUP

  until [ "$(getprop sys.boot_completed)" = 1 ]; do sleep 3; beat; done
  restore_pending
  init_watch
  log "[START] Accessibility watchdog v3 (keeps watched apps ON) running (pid $$, uid $(id -u))"
  nap "${A11Y_GRACE:-2}"
  d_idle_logged=0; d_next_report=0; LAST_BODY=""
  while :; do
    beat
    load_watch; snapshot; resolve_watch
    d_now=$(date +%s)
    if [ "$d_now" -ge "$d_next_report" ]; then
      discover; build_report
      d_next_report=$((d_now + REPORT_SEC))
    fi
    if [ -z "$WATCH_COMPS" ]; then
      if [ "$d_idle_logged" = 0 ]; then
        log "[IDLE] no app selected yet. Open a11y-watch.txt and remove the # in front of the app(s) to watch."
        d_idle_logged=1
      fi
    else
      if [ "$d_idle_logged" = 1 ]; then log "[WATCH] now watching:$(printf '%s' "$WATCH_COMPS" | tr '\n' ' ')"; fi
      d_idle_logged=0
      check_all
    fi
    watch_nap
  done
}

# ------------------------------------------------------------ command line --
pick() {   # $1 = number, package or package/Service -> TARGET (normalized) ; false if invalid
  case "$1" in
    ''|*[!0-9]*)
      valid_tok "$1" || return 1
      case "$1" in */*) norm "$1"; TARGET=$NORM;; *) TARGET=$1;; esac
      return 0;;
  esac
  pk_n=0
  for pk_c in $ALL_T; do
    pk_n=$((pk_n + 1))
    if [ "$pk_n" = "$1" ]; then TARGET=$pk_c; return 0; fi
  done
  return 1
}

print_table() {
  printf '%-4s %-9s %-8s %s\n' "NO." "STATE" "WATCHED" "APP / SERVICE"
  pt_n=0
  for pt_c in $ALL_T; do
    pt_n=$((pt_n + 1)); comp_state "$pt_c"
    if has_line "$WATCH_COMPS" "$pt_c"; then pt_w=yes; else pt_w=-; fi
    printf '%-4s %-9s %-8s %s\n' "$pt_n" "$CS" "$pt_w" "$pt_c"
  done
  [ "$pt_n" = 0 ] && printf '(no app has accessibility turned on)\n'
  return 0
}

cli_prepare() { load_watch; snapshot; resolve_watch; }

cli_list() {
  cli_prepare
  if [ "$1" = "-a" ]; then
    cl_all=$(cmd package query-services --components -a android.accessibilityservice.AccessibilityService 2>/dev/null | grep '/')
    for cl_c in $cl_all; do
      norm "$cl_c"; has_line "$ALL_T" "$NORM" || ALL_T=$(printf '%s\n%s\n' "$ALL_T" "$NORM" | grep '/' | sort -u)
    done
  fi
  print_table
}

cli_status() {
  cli_prepare
  if [ -z "$WATCH_COMPS" ]; then printf 'Nothing is watched yet. Use: watch <n|app>\n'; return 0; fi
  printf '%-9s %s\n' "STATE" "WATCHED APP / SERVICE"
  for cs_c in $WATCH_COMPS; do comp_state "$cs_c"; printf '%-9s %s\n' "$CS" "$cs_c"; done
  if [ -f "$ST/daemon.pid" ] && [ -d "/proc/$(cat "$ST/daemon.pid" 2>/dev/null)" ]; then
    printf '\nWatchdog loop: running (pid %s)\n' "$(cat "$ST/daemon.pid")"
  else
    printf '\nWatchdog loop: NOT running. Switch accessibility-watchdog.sh on in the app.\n'
  fi
}

cli_watch() {
  cli_prepare
  if ! pick "$1"; then printf 'Unknown app "%s". Run: list\n' "$1"; return 1; fi
  rewrite_watch "$TARGET" "$2"
  if [ "$2" = on ]; then printf 'Watching %s\n' "$TARGET"; else printf 'Stopped watching %s\n' "$TARGET"; fi
  if [ "$2" = on ] && [ "${TARGET%%/*}" = "$LEGACY_PKG" ]; then
    printf 'Note: mtcap-watchdog.sh already covers this app; it keeps handling it while it is on.\n'
  fi
}

cli_repair() {
  cli_prepare; ECHO_LOG=1
  if ! pick "$1"; then printf 'Unknown app "%s". Run: list\n' "$1"; return 1; fi
  rp_targets=""
  case "$TARGET" in
    */*) rp_targets=$TARGET;;
    *) comps_of "$TARGET"; rp_targets=$PKG_COMPS;;
  esac
  [ -n "$rp_targets" ] || { printf '%s has no accessibility service.\n' "$TARGET"; return 1; }
  for rp_c in $rp_targets; do
    repair_comp "$rp_c" MANUAL
  done
}

usage() { sed -n '2,/^set -f/p' "$0" | sed '$d' | sed 's/^# \{0,1\}//'; }

case "$MODE" in
  daemon|run) daemon;;
  list|ls) cli_list "$2";;
  status) cli_status;;
  watch) cli_watch "$2" on;;
  unwatch) cli_watch "$2" off;;
  repair) cli_repair "$2";;
  log) tail -n "${2:-40}" "$LOG" 2>/dev/null;;
  *) usage;;
esac
exit 0
