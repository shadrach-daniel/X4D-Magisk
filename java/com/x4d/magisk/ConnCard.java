package com.x4d.magisk;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Typeface;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import rikka.shizuku.Shizuku;

/* JADX INFO: loaded from: classes8.dex */
public final class ConnCard {
    private static final int AMBER = -14249;
    private static final int DIM = -1711276033;
    private static final int GREEN = -11337776;
    private static final String SHIZUKU_PKG = "moe.shizuku.privileged.api";
    private static final String START = "p=$(pm path moe.shizuku.privileged.api | head -n1 | cut -d: -f2); [ -n \"$p\" ] || exit 0; f=$(ls ${p%/*}/lib/*/libshizuku.so 2>/dev/null | head -n1); if [ -n \"$f\" ]; then $f; else sh /sdcard/Android/data/moe.shizuku.privileged.api/start.sh; fi";
    private static final String STOP = "p=$(pidof shizuku_server); [ -n \"$p\" ] && kill $p";
    private final Activity act;
    private volatile boolean adbBusy;
    private TextView adbText;
    private Toggle adbToggle;
    private boolean attached;
    private volatile boolean shzBusy;
    private TextView shzText;
    private Toggle shzToggle;
    private final Handler ui = new Handler(Looper.getMainLooper());

    private ConnCard(Activity activity) {
        this.act = activity;
    }

    private static SharedPreferences flags() {
        Context contextCtx = Adb.ctx();
        if (contextCtx == null) {
            return null;
        }
        return contextCtx.getSharedPreferences("ladb", 0);
    }

    private static boolean flag(String str) {
        SharedPreferences sharedPreferencesFlags = flags();
        return sharedPreferencesFlags != null && sharedPreferencesFlags.getBoolean(str, false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void setFlag(String str, boolean z) {
        SharedPreferences sharedPreferencesFlags = flags();
        if (sharedPreferencesFlags != null) {
            sharedPreferencesFlags.edit().putBoolean(str, z).commit();
        }
    }

    public static boolean ladbOff() {
        return flag("off");
    }

    public static boolean shizukuOff() {
        return flag("shizukuOff");
    }

    public static void allowLadb() {
        setFlag("off", false);
    }

    public static void markPaired() {
        setFlag("paired", true);
    }

    public static void devCardAction(int i) {
        if (i == 4 || i == 5) {
            setFlag("off", i == 5);
            setFlag("shizukuOff", i == 5);
        }
    }

    public static void add(Activity activity, LinearLayout linearLayout) {
        try {
            new ConnCard(activity).build(linearLayout);
        } catch (Throwable th) {
        }
    }

    private int dp(float f) {
        return UI.dp(this.act, f);
    }

    private TextView label(String str, float f, int i) {
        TextView textView = new TextView(this.act);
        textView.setText(str);
        textView.setTextSize(f);
        textView.setTextColor(i);
        return textView;
    }

    private TextView row(LinearLayout linearLayout, String str, Toggle toggle, int i) {
        LinearLayout linearLayout2 = new LinearLayout(this.act);
        linearLayout2.setGravity(16);
        LinearLayout linearLayout3 = new LinearLayout(this.act);
        linearLayout3.setOrientation(1);
        TextView textViewLabel = label(str, 15.0f, -1);
        textViewLabel.setTypeface(Typeface.create("sans-serif-medium", 0));
        linearLayout3.addView(textViewLabel);
        TextView textViewLabel2 = label("Checking...", 12.0f, DIM);
        linearLayout3.addView(textViewLabel2);
        linearLayout2.addView(linearLayout3, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout2.addView(toggle, new LinearLayout.LayoutParams(-2, -2));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.setMargins(0, dp(i), 0, 0);
        linearLayout.addView(linearLayout2, layoutParams);
        return textViewLabel2;
    }

    private void build(LinearLayout linearLayout) {
        GlassLayout glassLayout = new GlassLayout(this.act, 24.0f, GREEN);
        glassLayout.setCalm(true);
        glassLayout.setOrientation(1);
        glassLayout.setPadding(dp(18.0f), dp(14.0f), dp(18.0f), dp(14.0f));
        this.shzToggle = new Toggle(this.act, GREEN);
        this.adbToggle = new Toggle(this.act, GREEN);
        this.shzText = row(glassLayout, "Shizuku", this.shzToggle, 0);
        this.adbText = row(glassLayout, "LADB", this.adbToggle, 14);
        this.shzToggle.setListener(new Toggle.Listener() { // from class: com.x4d.magisk.ConnCard.1
            @Override // com.x4d.magisk.Toggle.Listener
            public void onChanged(boolean z) {
                ConnCard.this.switchShizuku(z);
            }
        });
        this.adbToggle.setListener(new Toggle.Listener() { // from class: com.x4d.magisk.ConnCard.2
            @Override // com.x4d.magisk.Toggle.Listener
            public void onChanged(boolean z) {
                ConnCard.this.switchLadb(z);
            }
        });
        this.shzText.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.ConnCard.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (ConnCard.shizukuState() == 1) {
                    ShizukuHelper.requestPermission();
                }
            }
        });
        final Runnable runnable = new Runnable() { // from class: com.x4d.magisk.ConnCard.4
            @Override // java.lang.Runnable
            public void run() {
                if (ConnCard.this.attached) {
                    ConnCard.this.show();
                    ConnCard.this.ui.postDelayed(this, 2000L);
                }
            }
        };
        glassLayout.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() { // from class: com.x4d.magisk.ConnCard.5
            @Override // android.view.View.OnAttachStateChangeListener
            public void onViewAttachedToWindow(View view) {
                ConnCard.this.attached = true;
                ConnCard.this.findExistingLink();
                ConnCard.this.ui.removeCallbacks(runnable);
                ConnCard.this.ui.post(runnable);
            }

            @Override // android.view.View.OnAttachStateChangeListener
            public void onViewDetachedFromWindow(View view) {
                ConnCard.this.attached = false;
                ConnCard.this.ui.removeCallbacks(runnable);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.setMargins(0, 0, 0, dp(14.0f));
        linearLayout.addView(glassLayout, layoutParams);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int shizukuState() {
        try {
            if (Shizuku.pingBinder()) {
                return Shizuku.checkSelfPermission() == 0 ? 2 : 1;
            }
        } catch (Throwable th) {
        }
        return 0;
    }

    private boolean installed() {
        try {
            X4dBridge.realShizuku(this.act.getPackageManager(), "moe.shizuku.privileged.api", 0);
            return true;
        } catch (Throwable th) {
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean paired() {
        return this.act.getSharedPreferences("ladb", 0).getBoolean("paired", false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Type inference failed for: r0v4, types: [com.x4d.magisk.ConnCard$6] */
    public void findExistingLink() {
        if (!ladbOff() && !this.adbBusy) {
            this.adbBusy = true;
            this.adbText.setText("Checking...");
            new Thread() { // from class: com.x4d.magisk.ConnCard.6
                @Override // java.lang.Thread, java.lang.Runnable
                public void run() {
                    try {
                        if (ConnCard.localLinkWorks()) {
                            Adb.connect();
                        }
                    } catch (Throwable th) {
                    }
                    ConnCard.this.adbBusy = false;
                    ConnCard.this.done(null);
                }
            }.start();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean localLinkWorks() throws Exception {
        Adb.run(8, "connect", "localhost:5555");
        return Adb.run(8, "-s", "localhost:5555", "shell", "id").contains("uid=2000");
    }

    private void state(TextView textView, Toggle toggle, String str, int i, boolean z) {
        textView.setText(str);
        textView.setTextColor(i);
        if (toggle.isOn() != z) {
            toggle.setChecked(z, true);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void show() {
        if (!this.shzBusy) {
            int iShizukuState = shizukuState();
            if (iShizukuState == 2) {
                state(this.shzText, this.shzToggle, "Running", GREEN, true);
            } else if (iShizukuState == 1) {
                state(this.shzText, this.shzToggle, "Running, not allowed. Tap here to allow.", -14249, true);
            } else {
                state(this.shzText, this.shzToggle, installed() ? "Stopped" : "Stopped", DIM, false);
            }
        }
        if (!this.adbBusy) {
            if (!ladbOff()) {
                if (paired()) {
                    if (!Adb.ready()) {
                        state(this.adbText, this.adbToggle, "Not connected. Check Wi-Fi.", -14249, false);
                        return;
                    } else {
                        state(this.adbText, this.adbToggle, "Connected", GREEN, true);
                        return;
                    }
                }
                state(this.adbText, this.adbToggle, "Not paired. Switch on to set up.", -14249, false);
                return;
            }
            state(this.adbText, this.adbToggle, "Off", DIM, false);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void done(final String str) {
        this.ui.post(new Runnable() { // from class: com.x4d.magisk.ConnCard.7
            @Override // java.lang.Runnable
            public void run() {
                if (str != null) {
                    Toast.makeText(ConnCard.this.act, str, 1).show();
                }
                ConnCard.this.show();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Type inference failed for: r0v4, types: [com.x4d.magisk.ConnCard$8] */
    public void switchShizuku(final boolean z) {
        if (!this.shzBusy) {
            this.shzBusy = true;
            this.shzText.setText(z ? "Starting..." : "Stopping...");
            new Thread() { // from class: com.x4d.magisk.ConnCard.8
                @Override // java.lang.Thread, java.lang.Runnable
                public void run() {
                    String strStartShizuku;
                    try {
                        ConnCard.setFlag("shizukuOff", !z);
                        if (z) {
                            strStartShizuku = ConnCard.this.startShizuku();
                        } else {
                            ConnCard.this.stopShizuku();
                            strStartShizuku = ConnCard.shizukuState() == 0 ? "Shizuku stopped." : "Could not stop it. If it was started with root, stop it in the Shizuku app.";
                        }
                    } catch (Throwable th) {
                        strStartShizuku = "Failed: " + th.getMessage();
                    }
                    ConnCard.this.shzBusy = false;
                    ConnCard.this.done(strStartShizuku);
                }
            }.start();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String startShizuku() throws Exception {
        if (RootShell.ready()) {
            RootShell.run("( pidof shizuku_server >/dev/null && { echo X4DRUN; exit; }; A=$(pm path com.x4d.magisk | head -n1 | cut -d: -f2); D=/data/local/tmp/x4d$(id -u); mkdir -p $D; rm -f $D/server.jar; unzip -p \"$A\" assets/x4d_server.jar > $D/server.jar; chmod 400 $D/server.jar; CLASSPATH=$D/server.jar nohup setsid /system/bin/app_process -Dshizuku.library.path=$(ls -d ${A%/*}/lib/* | head -n1) /system/bin --nice-name=shizuku_server rikka.shizuku.server.ShizukuService </dev/null >$D/server.log 2>&1 & sleep 2; pidof shizuku_server >/dev/null && echo X4DRUN )");
        } else if (!ladbOff() && (Adb.ready() || Adb.connect())) {
            Adb.shell("( pidof shizuku_server >/dev/null && { echo X4DRUN; exit; }; A=$(pm path com.x4d.magisk | head -n1 | cut -d: -f2); D=/data/local/tmp/x4d$(id -u); mkdir -p $D; rm -f $D/server.jar; unzip -p \"$A\" assets/x4d_server.jar > $D/server.jar; chmod 400 $D/server.jar; CLASSPATH=$D/server.jar nohup setsid /system/bin/app_process -Dshizuku.library.path=$(ls -d ${A%/*}/lib/* | head -n1) /system/bin --nice-name=shizuku_server rikka.shizuku.server.ShizukuService </dev/null >$D/server.log 2>&1 & sleep 2; pidof shizuku_server >/dev/null && echo X4DRUN )");
        } else {
            Intent intentRealLaunchIntent = X4dBridge.realLaunchIntent(this.act.getPackageManager(), "moe.shizuku.privileged.api");
            if (intentRealLaunchIntent == null) {
                return "Switch LADB on first, then use this switch.";
            }
            this.act.startActivity(intentRealLaunchIntent);
            return "Tap Start in Shizuku. Or switch LADB on first, then use this switch.";
        }
        for (int i = 0; i < 16 && shizukuState() == 0; i++) {
            Thread.sleep(500L);
        }
        return shizukuState() > 0 ? "Shizuku is running." : "Start was sent. Open Shizuku if it stays stopped.";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void stopShizuku() throws Exception {
        if (RootShell.ready()) {
            RootShell.run(STOP);
        } else if (!ladbOff() && Adb.ready()) {
            Adb.shell(STOP);
        } else if (shizukuState() == 2) {
            ShizukuHelper.exec(STOP);
        }
        for (int i = 0; i < 10 && shizukuState() > 0; i++) {
            Thread.sleep(300L);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Type inference failed for: r0v4, types: [com.x4d.magisk.ConnCard$9] */
    public void switchLadb(final boolean z) {
        if (!this.adbBusy) {
            this.adbBusy = true;
            this.adbText.setText(z ? "Connecting..." : "Disconnecting...");
            new Thread() { // from class: com.x4d.magisk.ConnCard.9
                @Override // java.lang.Thread, java.lang.Runnable
                public void run() {
                    String str = null;
                    try {
                        if (z) {
                            ConnCard.setFlag("off", false);
                            DevAuto.manualOff = false;
                            if (ConnCard.this.paired() || ConnCard.localLinkWorks()) {
                                if (DevAuto.can(ConnCard.this.act)) {
                                    Settings.Global.putInt(ConnCard.this.act.getContentResolver(), "adb_wifi_enabled", 1);
                                    Thread.sleep(1500L);
                                }
                                Adb.connect();
                                str = Adb.last;
                            } else {
                                ConnCard.this.act.startActivity(new Intent(ConnCard.this.act, (Class<?>) AdbActivity.class));
                            }
                        } else {
                            ConnCard.setFlag("off", true);
                            Adb.run(8, "disconnect");
                            str = "LADB off. It stays off until you switch it on.";
                        }
                    } catch (Throwable th) {
                        str = "Failed: " + th.getMessage();
                    }
                    ConnCard.this.adbBusy = false;
                    ConnCard.this.done(str);
                }
            }.start();
        }
    }
}
