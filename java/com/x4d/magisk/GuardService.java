package com.x4d.magisk;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Build;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.IBinder;
import android.os.PowerManager;
import android.os.SystemClock;
import android.provider.Settings;
import android.service.notification.StatusBarNotification;
import java.util.Iterator;
import java.util.List;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public class GuardService extends Service {
    static final String ACTION_REPOST = "com.x4d.magisk.REPOST";
    static final String ACTION_STOP = "com.x4d.magisk.STOP";
    private static final String CHANNEL = "x4d_watchdog";
    private static final long FAST = 2500;
    private static final long GRACE = 20000;
    private static final long MAINTAIN = 60000;
    private static final int NOTIF_ID = 4343;
    private static final long SLOW = 20000;
    private static final long SWEEP = 300000;
    public static volatile boolean running = false;
    private Handler h;
    private NotificationManager nm;
    private FpsOverlay overlay;
    private HandlerThread thread;
    private boolean yielded = false;
    private boolean alive = false;
    private boolean screenOn = true;
    private long lastSeen = 0;
    private long lastMaintain = 0;
    private long lastSweep = SystemClock.elapsedRealtime();
    private String lastText = "";
    private final BroadcastReceiver screenRx = new BroadcastReceiver() { // from class: com.x4d.magisk.GuardService.1
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            GuardService.this.screenOn = "android.intent.action.SCREEN_ON".equals(intent.getAction());
            if (GuardService.this.screenOn && GuardService.this.alive && GuardService.this.h != null) {
                GuardService.this.h.removeCallbacks(GuardService.this.tick);
                GuardService.this.h.post(GuardService.this.tick);
            }
        }
    };
    private final Runnable tick = new Runnable() { // from class: com.x4d.magisk.GuardService.2
        @Override // java.lang.Runnable
        public void run() {
            try {
                GuardService.this.step();
            } catch (Throwable th) {
            }
            if (GuardService.this.alive) {
                GuardService.this.h.postDelayed(this, GuardService.this.screenOn ? GuardService.FAST : 20000L);
            }
        }
    };

    public static void start(Context context) {
        context.startForegroundService(new Intent(context, (Class<?>) GuardService.class));
    }

    public static void stop(Context context) {
        context.stopService(new Intent(context, (Class<?>) GuardService.class));
    }

    @Override // android.app.Service
    public void onCreate() {
        super.onCreate();
        this.nm = (NotificationManager) getSystemService("notification");
        NotificationChannel notificationChannel = new NotificationChannel(CHANNEL, "X4D Magisk watchdog", 2);
        notificationChannel.setShowBadge(false);
        notificationChannel.setDescription("Shows while the game watchdog is running");
        notificationChannel.setLockscreenVisibility(1);
        this.nm.createNotificationChannel(notificationChannel);
        this.thread = new HandlerThread("x4d-guard");
        this.thread.start();
        this.h = new Handler(this.thread.getLooper());
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction("android.intent.action.SCREEN_ON");
        intentFilter.addAction("android.intent.action.SCREEN_OFF");
        if (Build.VERSION.SDK_INT >= 33) {
            registerReceiver(this.screenRx, intentFilter, 4);
        } else {
            registerReceiver(this.screenRx, intentFilter);
        }
        this.screenOn = ((PowerManager) getSystemService("power")).isInteractive();
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int i, int i2) {
        String action = intent != null ? intent.getAction() : null;
        pin();
        final Context applicationContext = getApplicationContext();
        if (ACTION_STOP.equals(action)) {
            Prefs.setBool(applicationContext, "master", false);
            Prefs.setBool(applicationContext, "manual", false);
            Prefs.setBool(applicationContext, "ovl", false);
            shutdown();
            return 2;
        }
        boolean zOn = XiaomiPerf.on(applicationContext, "master", false);
        boolean zBool = Prefs.bool(applicationContext, "ovl", false);
        if (!zOn && !zBool) {
            shutdown();
            return 2;
        }
        if (!running) {
            Detect.reset();
        }
        RootShell.probeAsync();
        ModuleLink.export(applicationContext);
        if (ShizukuHelper.state() == 2) {
            new Thread(new Runnable() { // from class: com.x4d.magisk.GuardService.3
                @Override // java.lang.Runnable
                public void run() {
                    LocalShell.grantDump(applicationContext);
                    Saver.apply(applicationContext);
                    Perf.probe(applicationContext);
                }
            }).start();
        }
        if (ShizukuHelper.state() == 2 && !Caps.battery(applicationContext)) {
            new Thread(new Runnable() { // from class: com.x4d.magisk.GuardService.4
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        Caps.exemptBattery(applicationContext);
                    } catch (Throwable th) {
                    }
                }
            }).start();
        }
        running = true;
        syncOverlay(applicationContext);
        this.h.removeCallbacks(this.tick);
        if (zOn) {
            this.alive = true;
            this.h.post(this.tick);
        } else {
            this.alive = false;
            new Thread(new Runnable() { // from class: com.x4d.magisk.GuardService.5
                @Override // java.lang.Runnable
                public void run() {
                    Boost.end(applicationContext);
                }
            }).start();
        }
        return 1;
    }

    private void syncOverlay(Context context) {
        boolean z = false;
        if (Prefs.bool(context, "ovl", false) && Settings.canDrawOverlays(context)) {
            z = true;
        }
        if (z) {
            if (this.overlay == null) {
                this.overlay = new FpsOverlay(context);
            }
            this.overlay.start();
        } else if (this.overlay != null) {
            this.overlay.stop();
            this.overlay = null;
        }
    }

    @Override // android.app.Service
    public void onTaskRemoved(Intent intent) {
        super.onTaskRemoved(intent);
        try {
            if (XiaomiPerf.on(getApplicationContext(), "master", false) || Prefs.bool(getApplicationContext(), "ovl", false)) {
                start(getApplicationContext());
            }
        } catch (Throwable th) {
        }
    }

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        return null;
    }

    @Override // android.app.Service
    public void onDestroy() {
        this.alive = false;
        running = false;
        if (this.overlay != null) {
            this.overlay.stop();
            this.overlay = null;
        }
        try {
            unregisterReceiver(this.screenRx);
        } catch (Throwable th) {
        }
        if (this.h != null) {
            this.h.removeCallbacksAndMessages(null);
        }
        final Context applicationContext = getApplicationContext();
        new Thread(new Runnable() { // from class: com.x4d.magisk.GuardService.6
            @Override // java.lang.Runnable
            public void run() {
                Boost.end(applicationContext);
            }
        }).start();
        if (this.thread != null) {
            this.thread.quitSafely();
        }
        super.onDestroy();
    }

    private void shutdown() {
        this.alive = false;
        running = false;
        if (this.overlay != null) {
            this.overlay.stop();
            this.overlay = null;
        }
        if (this.h != null) {
            this.h.removeCallbacksAndMessages(null);
        }
        stopForeground(true);
        stopSelf();
    }

    private String labelOf(String str) {
        try {
            return String.valueOf(getPackageManager().getApplicationLabel(getPackageManager().getApplicationInfo(str, 0)));
        } catch (Throwable th) {
            return str;
        }
    }

    public void step() {
        Context applicationContext = getApplicationContext();
        if (!XiaomiPerf.on(applicationContext, "master", false)) {
            this.alive = false;
            if (Boost.activePkg != null) {
                Boost.end(applicationContext);
            }
            if (!Prefs.bool(applicationContext, "ovl", false)) {
                shutdown();
                return;
            }
            return;
        }
        ensurePinned();
        ModuleLink.beat(applicationContext);
        if (ModuleLink.moduleBoosting(applicationContext) && !Prefs.bool(applicationContext, "manual", false)) {
            if (Boost.activePkg != null) {
                Boost.end(applicationContext);
            }
            if (!this.yielded) {
                this.yielded = true;
                Boost.log("Boot module owns this boost · app waits");
                return;
            }
            return;
        }
        this.yielded = false;
        if (this.screenOn) {
            long jElapsedRealtime = SystemClock.elapsedRealtime();
            if (Prefs.bool(applicationContext, "manual", false)) {
                if (!"manual".equals(Boost.activePkg)) {
                    Boost.begin(applicationContext, "manual", "Manual boost", true);
                }
            } else {
                if ("manual".equals(Boost.activePkg)) {
                    Boost.end(applicationContext);
                }
                String strForeground = Detect.foreground(applicationContext);
                Set<String> setGames = Prefs.games(applicationContext);
                if (strForeground != null && setGames.contains(strForeground)) {
                    this.lastSeen = jElapsedRealtime;
                    if (!strForeground.equals(Boost.activePkg)) {
                        Boost.begin(applicationContext, strForeground, labelOf(strForeground), false);
                    }
                } else if (Boost.activePkg != null && jElapsedRealtime - this.lastSeen > 20000) {
                    Boost.end(applicationContext);
                }
            }
            if (Boost.activePkg != null) {
                GameHold.tick(applicationContext);
                if (Prefs.bool(applicationContext, "autoOpt", false)) {
                    float fTemperature = Boost.temperature(applicationContext);
                    int i = Boost.THERMAL_LIMIT[Math.max(0, Math.min(2, Prefs.num(applicationContext, "thermal", 1)))];
                    if (fTemperature > 0.0f) {
                        if (!Boost.cooling && fTemperature >= i) {
                            Boost.setCooling(applicationContext, true, fTemperature);
                        } else if (Boost.cooling && fTemperature <= i - 3) {
                            Boost.setCooling(applicationContext, false, fTemperature);
                        }
                    }
                } else if (Boost.cooling) {
                    Boost.setCooling(applicationContext, false, Boost.temperature(applicationContext));
                }
                if (jElapsedRealtime - this.lastMaintain > MAINTAIN) {
                    this.lastMaintain = jElapsedRealtime;
                    Boost.maintain(applicationContext);
                }
            } else {
                this.lastMaintain = jElapsedRealtime;
                Boost.retry(applicationContext);
                if (!Adaptive.tick(applicationContext)) {
                    int iNum = Prefs.num(applicationContext, "ramWatch", Prefs.bool(applicationContext, "ramAlways", false) ? 2 : 1);
                    if (iNum != 0 && Prefs.bool(applicationContext, "ram", true)) {
                        boolean z = iNum == 1 && jElapsedRealtime - this.lastSweep > 90000 && Boost.ramFreePct(applicationContext) < 20;
                        boolean z2 = iNum == 2 && jElapsedRealtime - this.lastSweep > SWEEP;
                        if (z || z2) {
                            this.lastSweep = jElapsedRealtime;
                            Boost.sweep(applicationContext, Detect.foreground(applicationContext));
                        }
                    }
                }
            }
            refreshNotification();
        }
    }

    private void pin() {
        Notification notificationBuild = build();
        if (Build.VERSION.SDK_INT < 34) {
            startForeground(NOTIF_ID, notificationBuild);
        } else {
            startForeground(NOTIF_ID, notificationBuild, 1073741824);
        }
    }

    private void ensurePinned() {
        try {
            boolean z = false;
            for (StatusBarNotification statusBarNotification : this.nm.getActiveNotifications()) {
                if (statusBarNotification.getId() == NOTIF_ID) {
                    z = true;
                }
            }
            if (!z) {
                pin();
            }
        } catch (Throwable th) {
        }
    }

    private String text() {
        Context applicationContext = getApplicationContext();
        if (!XiaomiPerf.on(applicationContext, "master", false)) {
            return "Stats overlay is on";
        }
        if (Boost.activePkg == null) {
            int size = Prefs.games(applicationContext).size();
            if (size == 0) {
                return "Watching · pick games in the app";
            }
            return "Watching " + size + (size == 1 ? " game" : " games");
        }
        float fTemperature = Boost.temperature(applicationContext);
        return "Boosting " + Boost.activeLabel + (Boost.freedBytes > 0 ? " · " + UI.fmt(Boost.freedBytes) + " freed" : "") + (fTemperature > 0.0f ? " · " + Math.round(fTemperature) + "°C" : "");
    }

    private void refreshNotification() {
        String strText = text();
        if (!strText.equals(this.lastText)) {
            this.lastText = strText;
            try {
                this.nm.notify(NOTIF_ID, build());
            } catch (Throwable th) {
            }
        }
    }

    private Notification build() {
        Notification.Builder builder = new Notification.Builder(this, CHANNEL);
        int identifier = getResources().getIdentifier("ic_stat_x4d", "drawable", getPackageName());
        if (identifier == 0) {
            identifier = android.R.drawable.ic_lock_idle_low_battery;
        }
        builder.setSmallIcon(identifier);
        builder.setContentTitle(XiaomiPerf.on(getApplicationContext(), "master", false) ? "X4D Magisk · Watchdog on" : "X4D Magisk · Stats overlay");
        String strText = text();
        this.lastText = strText;
        builder.setContentText(strText);
        List<String> listRecent = Boost.recent(4);
        if (!listRecent.isEmpty()) {
            StringBuilder sb = new StringBuilder(strText);
            Iterator<String> it = listRecent.iterator();
            while (it.hasNext()) {
                sb.append('\n').append(it.next());
            }
            builder.setStyle(new Notification.BigTextStyle().bigText(sb.toString()));
        }
        builder.setOngoing(true);
        builder.setOnlyAlertOnce(true);
        builder.setShowWhen(false);
        builder.setColor(-11337776);
        builder.setCategory("service");
        builder.setVisibility(1);
        if (Build.VERSION.SDK_INT >= 31) {
            builder.setForegroundServiceBehavior(1);
        }
        builder.setContentIntent(PendingIntent.getActivity(this, 0, new Intent(this, (Class<?>) MainActivity.class).addFlags(805306368), 201326592));
        builder.setDeleteIntent(PendingIntent.getForegroundService(this, 2, new Intent(this, (Class<?>) GuardService.class).setAction(ACTION_REPOST), 201326592));
        builder.addAction(new Notification.Action.Builder(0, "Turn off", PendingIntent.getForegroundService(this, 1, new Intent(this, (Class<?>) GuardService.class).setAction(ACTION_STOP), 201326592)).build());
        return builder.build();
    }
}
