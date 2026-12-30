package com.x4d.magisk;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.IBinder;
import android.os.SystemClock;

/* JADX INFO: loaded from: classes3.dex */
public class ScriptGuard extends Service {
    private static final String CHANNEL = "x4d_scripts";
    private static final long FAST = 5000;
    private static final long FAST_WINDOW = 180000;
    private static final int NID = 4344;
    private static final long SLOW = 30000;
    static volatile boolean alive = false;
    private long bornAt;
    private Handler h;
    private NotificationManager nm;
    private HandlerThread t;
    private int shown = -1;
    private final Runnable tick = new Runnable() { // from class: com.x4d.magisk.ScriptGuard.1
        @Override // java.lang.Runnable
        public void run() {
            int iSweep;
            try {
                iSweep = ScriptKeeper.sweep(ScriptGuard.this);
            } catch (Throwable th) {
                iSweep = 1;
            }
            if (iSweep > 0) {
                if (iSweep != ScriptGuard.this.shown) {
                    ScriptGuard.this.shown = iSweep;
                    try {
                        ScriptGuard.this.nm.notify(ScriptGuard.NID, ScriptGuard.this.build(iSweep));
                    } catch (Throwable th2) {
                    }
                }
                ScriptGuard.this.h.postDelayed(this, ScriptKeeper.pending && SystemClock.elapsedRealtime() - ScriptGuard.this.bornAt < ScriptGuard.FAST_WINDOW ? ScriptGuard.FAST : ScriptGuard.SLOW);
                return;
            }
            ScriptGuard.this.stopForeground(true);
            ScriptGuard.this.stopSelf();
        }
    };

    public static void ensure(Context context) {
        Context applicationContext = context.getApplicationContext();
        if (applicationContext != null) {
            context = applicationContext;
        }
        try {
            context.startForegroundService(new Intent(context, (Class<?>) ScriptGuard.class));
        } catch (Throwable th) {
            ScriptKeeper.sweepAsync(context);
        }
    }

    @Override // android.app.Service
    public void onCreate() {
        super.onCreate();
        A11yGuard.start(this);
        alive = true;
        this.bornAt = SystemClock.elapsedRealtime();
        this.nm = (NotificationManager) getSystemService("notification");
        NotificationChannel notificationChannel = new NotificationChannel(CHANNEL, "X4D script keeper", 2);
        notificationChannel.setShowBadge(false);
        notificationChannel.setDescription("Shows while scripts from Manager Files are being kept running");
        this.nm.createNotificationChannel(notificationChannel);
        this.t = new HandlerThread("x4d-scripts");
        this.t.start();
        this.h = new Handler(this.t.getLooper());
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int i, int i2) {
        ScriptKeeper.app = getApplicationContext();
        try {
            Notification notificationBuild = build(Math.max(this.shown, 1));
            if (Build.VERSION.SDK_INT >= 34) {
                startForeground(NID, notificationBuild, 1073741824);
            } else {
                startForeground(NID, notificationBuild);
            }
        } catch (Throwable th) {
        }
        this.h.removeCallbacks(this.tick);
        this.h.post(new Runnable() { // from class: com.x4d.magisk.ScriptGuard.2
            @Override // java.lang.Runnable
            public void run() {
                ScriptKeeper.relaxPhantomKiller(ScriptGuard.this);
            }
        });
        this.h.post(this.tick);
        return 1;
    }

    @Override // android.app.Service
    public void onTaskRemoved(Intent intent) {
        super.onTaskRemoved(intent);
        try {
            if (!ScriptKeeper.enabled(this).isEmpty()) {
                ensure(this);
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
        alive = false;
        if (this.h != null) {
            this.h.removeCallbacksAndMessages(null);
        }
        if (this.t != null) {
            this.t.quitSafely();
        }
        super.onDestroy();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Notification build(int i) {
        int identifier = getResources().getIdentifier("ic_stat_x4d", "drawable", getPackageName());
        if (identifier == 0) {
            identifier = android.R.drawable.ic_lock_idle_low_battery;
        }
        Notification.Builder builder = new Notification.Builder(this, CHANNEL);
        builder.setSmallIcon(identifier);
        builder.setContentTitle("X4D Magisk - Scripts kept alive");
        builder.setContentText(i + (i == 1 ? " script on, auto restart" : " scripts on, auto restart"));
        builder.setOngoing(true);
        builder.setOnlyAlertOnce(true);
        builder.setShowWhen(false);
        builder.setCategory("service");
        Intent launchIntentForPackage = getPackageManager().getLaunchIntentForPackage(getPackageName());
        if (launchIntentForPackage != null) {
            builder.setContentIntent(PendingIntent.getActivity(this, 0, launchIntentForPackage, 201326592));
        }
        return builder.build();
    }
}
