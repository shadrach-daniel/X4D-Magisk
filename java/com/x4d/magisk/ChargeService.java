package com.x4d.magisk;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.Service;
import android.content.BroadcastReceiver;
import android.content.ContentResolver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.hardware.display.DisplayManager;
import android.os.Build;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.IBinder;
import android.os.SystemClock;
import android.provider.Settings;
import android.view.Display;
import java.util.Map;

/* JADX INFO: loaded from: classes16.dex */
public class ChargeService extends Service {
    private static final String LIST = "K=\" $( { dumpsys activity activities | grep ResumedActivity | grep -oE ' [A-Za-z0-9_.]+/' | tr -d ' /'; dumpsys activity services | awk '/\\* ServiceRecord/{split($4,a,\"/\");p=a[1]} /isForeground=true/{print p}'; cmd package resolve-activity --brief -a android.intent.action.MAIN -c android.intent.category.HOME | tail -n1 | cut -d/ -f1; settings get secure default_input_method | cut -d/ -f1; settings get secure enabled_accessibility_services | tr ':' '\\n' | cut -d/ -f1; cmd role get-role-holders android.app.role.SMS; cmd role get-role-holders android.app.role.DIALER; cmd appops query-op RUN_ANY_IN_BACKGROUND ignore; } | tr '\\n;' '  ') \"; for p in $(pm list packages -3 | cut -d: -f2); do case $p in com.x4d.*|moe.shizuku.*|*clock*|*alarm*) continue;; esac; case \"$K\" in *\" $p \"*) ;; *) echo $p;; esac; done";
    private long checked;
    private Handler h;
    private BroadcastReceiver r;
    private int plugged = -1;
    private final HandlerThread ht = new HandlerThread("boost");

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        return null;
    }

    @Override // android.app.Service
    public void onCreate() {
        super.onCreate();
        this.ht.start();
        this.h = new Handler(this.ht.getLooper());
        ((NotificationManager) getSystemService("notification")).createNotificationChannel(new NotificationChannel("boost", "Charge Boost", 2));
        startForeground(7302, new Notification.Builder(this, "boost").setSmallIcon(android.R.drawable.ic_lock_idle_charging).setContentTitle("Charge Boost ready").build());
        this.r = new BroadcastReceiver() { // from class: com.x4d.magisk.ChargeService.1
            @Override // android.content.BroadcastReceiver
            public void onReceive(Context context, Intent intent) {
                int i = intent.getIntExtra("plugged", 0) != 0 ? 1 : 0;
                if (i != ChargeService.this.plugged) {
                    ChargeService.this.plugged = i;
                    if (i == 1) {
                        ChargeService.this.apply();
                        return;
                    } else {
                        ChargeService.this.restore();
                        return;
                    }
                }
                if (SystemClock.elapsedRealtime() - ChargeService.this.checked >= 10000) {
                    ChargeService.this.checked = SystemClock.elapsedRealtime();
                    if (i == 1) {
                        ChargeService.this.hold();
                    } else if (!ChargeService.this.getSharedPreferences("x4dsaved", 0).getAll().isEmpty()) {
                        ChargeService.this.restore();
                    }
                }
            }
        };
        registerReceiver(this.r, new IntentFilter("android.intent.action.BATTERY_CHANGED"), null, this.h);
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int i, int i2) {
        this.h.post(new Runnable() { // from class: com.x4d.magisk.ChargeService.2
            @Override // java.lang.Runnable
            public void run() {
                if (Auto.on(ChargeService.this, "boost")) {
                    if (ChargeService.this.plugged == 1) {
                        ChargeService.this.restore();
                        ChargeService.this.apply();
                        return;
                    }
                    return;
                }
                ChargeService.this.restore();
                ChargeService.this.stopSelf();
            }
        });
        return 1;
    }

    @Override // android.app.Service
    public void onDestroy() {
        try {
            unregisterReceiver(this.r);
        } catch (Throwable th) {
        }
        this.ht.quitSafely();
        super.onDestroy();
    }

    private String get(String str, String str2) {
        String string = null;
        String strShell = shell("settings get " + str + " " + str2);
        if (strShell != null && strShell.trim().length() != 0) {
            if (strShell.trim().equals("null")) {
                return null;
            }
            return strShell.trim();
        }
        try {
            ContentResolver contentResolver = getContentResolver();
            string = str.equals("secure") ? Settings.Secure.getString(contentResolver, str2) : Settings.System.getString(contentResolver, str2);
            return string;
        } catch (Throwable th) {
            return string;
        }
    }

    private boolean put(String str, String str2, String str3) {
        boolean zPutString;
        boolean zEquals = str3.equals("null");
        if (shell(zEquals ? "settings delete " + str + " " + str2 : "settings put " + str + " " + str2 + " " + str3) != null) {
            String str4 = get(str, str2);
            if (!zEquals ? str3.equals(str4) : str4 == null) {
                return true;
            }
        }
        if (zEquals) {
            return false;
        }
        try {
            ContentResolver contentResolver = getContentResolver();
            if (str.equals("secure")) {
                zPutString = Settings.Secure.putString(contentResolver, str2, str3);
            } else {
                zPutString = Settings.System.putString(contentResolver, str2, str3);
            }
            return zPutString;
        } catch (Throwable th) {
            return false;
        }
    }

    private String shell(String str) {
        try {
            if (ShizukuHelper.state() == 2) {
                return ShizukuHelper.exec(str);
            }
        } catch (Throwable th) {
        }
        return null;
    }

    private void change(SharedPreferences sharedPreferences, String str, String str2, String str3) {
        String str4 = get(str, str2);
        if (!sharedPreferences.contains(str + "/" + str2)) {
            SharedPreferences.Editor editorEdit = sharedPreferences.edit();
            String str5 = str + "/" + str2;
            if (str4 == null) {
                str4 = "null";
            }
            editorEdit.putString(str5, str4).commit();
        }
        put(str, str2, str3);
    }

    /* JADX WARN: Code duplicated, block: B:21:0x0081 A[PHI: r2
      0x0081: PHI (r2v4 float) = (r2v1 float), (r2v1 float), (r2v6 float), (r2v6 float) binds: [B:5:0x0027, B:7:0x0031, B:12:0x0041, B:14:0x0045] A[DONT_GENERATE, DONT_INLINE]] */
    private String modeCmd(int i) {
        float refreshRate;
        int i2 = 0;
        Display display = ((DisplayManager) getSystemService("display")).getDisplay(0);
        Display.Mode mode = display.getMode();
        float f = 999.0f;
        Display.Mode[] supportedModes = display.getSupportedModes();
        int length = supportedModes.length;
        float f2 = 0.0f;
        while (i2 < length) {
            Display.Mode mode2 = supportedModes[i2];
            if (mode2.getPhysicalWidth() == mode.getPhysicalWidth() && mode2.getPhysicalHeight() == mode.getPhysicalHeight()) {
                refreshRate = mode2.getRefreshRate();
                if (refreshRate < f) {
                    f = refreshRate;
                }
                if (refreshRate > i + 1 || refreshRate <= f2) {
                    refreshRate = f2;
                }
            } else {
                refreshRate = f2;
            }
            i2++;
            f2 = refreshRate;
        }
        StringBuilder sbAppend = new StringBuilder().append("cmd display set-user-preferred-display-mode ").append(mode.getPhysicalWidth()).append(" ").append(mode.getPhysicalHeight()).append(" ");
        if (f2 > 0.0f) {
            f = f2;
        }
        return sbAppend.append(f).toString();
    }

    private int targetHz() {
        if (Auto.on(this, "hz30")) {
            Display display = ((DisplayManager) getSystemService("display")).getDisplay(0);
            Display.Mode mode = display.getMode();
            Display.Mode[] supportedModes = display.getSupportedModes();
            for (Display.Mode mode2 : supportedModes) {
                if (mode2.getPhysicalWidth() == mode.getPhysicalWidth() && mode2.getPhysicalHeight() == mode.getPhysicalHeight() && mode2.getRefreshRate() <= 31.0f) {
                    return 30;
                }
            }
        }
        return 60;
    }

    private void cap(SharedPreferences sharedPreferences) {
        int iTargetHz = targetHz();
        String str = iTargetHz + ".0";
        String strValueOf = String.valueOf(iTargetHz);
        change(sharedPreferences, "system", "peak_refresh_rate", str);
        change(sharedPreferences, "system", "min_refresh_rate", str);
        change(sharedPreferences, "system", "user_refresh_rate", strValueOf);
        change(sharedPreferences, "system", "max_refresh_rate", str);
        change(sharedPreferences, "secure", "user_refresh_rate", strValueOf);
        change(sharedPreferences, "secure", "miui_refresh_rate", strValueOf);
        if (shell(modeCmd(iTargetHz)) != null) {
            sharedPreferences.edit().putBoolean("mode", true).commit();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void hold() {
        if (Auto.on(this, "boost") && shell("true") != null) {
            String str = get("system", "peak_refresh_rate");
            Display display = ((DisplayManager) getSystemService("display")).getDisplay(0);
            if (!(targetHz() + ".0").equals(str) || display.getRefreshRate() > targetHz() + 1) {
                cap(getSharedPreferences("x4dsaved", 0));
            }
        }
    }

    public void apply() {
        String strShell;
        Auto.p(this).edit().putBoolean("capped", true).commit();
        SharedPreferences sharedPreferences = getSharedPreferences("x4dsaved", 0);
        change(sharedPreferences, "system", "screen_brightness_mode", "0");
        String str = get("system", "screen_brightness");
        if (str != null) {
            try {
                if (Integer.parseInt(str) > 40) {
                    change(sharedPreferences, "system", "screen_brightness", "40");
                }
            } catch (Throwable th) {
            }
        }
        if (Build.VERSION.SDK_INT >= 31) {
            change(sharedPreferences, "secure", "reduce_bright_colors_activated", "1");
        }
        cap(sharedPreferences);
        if (Auto.on(this, "loc")) {
            change(sharedPreferences, "secure", "location_mode", "0");
        }
        if (Auto.on(this, "bt") && Settings.Global.getInt(getContentResolver(), "bluetooth_on", 0) == 1 && shell("svc bluetooth disable") != null) {
            sharedPreferences.edit().putBoolean("bt", true).commit();
        }
        if (Auto.on(this, "limit") && (strShell = shell(LIST)) != null) {
            String strTrim = (sharedPreferences.getString("apps", "") + " " + strShell.replace('\n', ' ')).trim();
            if (strTrim.length() != 0) {
                sharedPreferences.edit().putString("apps", strTrim).commit();
                shell("for p in " + strTrim + "; do cmd appops set $p RUN_ANY_IN_BACKGROUND ignore; am kill $p; done");
            }
        }
    }

    public void restore() {
        boolean zPut;
        Auto.p(this).edit().putBoolean("capped", false).commit();
        SharedPreferences sharedPreferences = getSharedPreferences("x4dsaved", 0);
        for (Map.Entry<String, ?> entry : sharedPreferences.getAll().entrySet()) {
            String key = entry.getKey();
            if (key.equals("bt")) {
                zPut = shell("svc bluetooth enable") != null;
            } else if (key.equals("mode")) {
                zPut = shell(Prefs.num(this, "forceHz", 0) > 0 ? HzFix.cmd(this, Prefs.num(this, "forceFps", 0)) : "cmd display clear-user-preferred-display-mode") != null;
            } else if (key.equals("apps")) {
                zPut = shell(new StringBuilder().append("for p in ").append(entry.getValue()).append("; do cmd appops set $p RUN_ANY_IN_BACKGROUND allow; done").toString()) != null;
            } else {
                String[] strArrSplit = key.split("/");
                zPut = put(strArrSplit[0], strArrSplit[1], (String) entry.getValue());
            }
            if (zPut) {
                sharedPreferences.edit().remove(key).commit();
            }
        }
    }
}
