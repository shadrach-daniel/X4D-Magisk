package com.x4d.magisk;

import android.content.Context;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.hardware.display.DisplayManager;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.PowerManager;
import android.os.SystemClock;
import android.provider.Settings;
import android.text.SpannableStringBuilder;
import android.text.style.AbsoluteSizeSpan;
import android.text.style.ForegroundColorSpan;
import android.text.style.StyleSpan;
import android.view.WindowManager;
import android.widget.TextView;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public final class FpsOverlay {
    private static final int BAD = -38022;
    private static final int DIM = -1275068417;
    private static final int GOOD = -9508960;
    private static final int MID = -14249;
    private static final long PERIOD = 1000;
    private final Context app;
    private Handler bg;
    private WindowManager.LayoutParams params;
    private HandlerThread thread;
    private TextView view;
    private WindowManager wm;
    private final Handler ui = new Handler(Looper.getMainLooper());
    private boolean running = false;
    private int shownPos = -1;
    private String cachePkg = null;
    private List<String> cacheLayers = new ArrayList();
    private long cacheAt = 0;
    private final HashMap<String, Long> lastSeen = new HashMap<>();
    private final Runnable loop = new Runnable() { // from class: com.x4d.magisk.FpsOverlay.1
        @Override // java.lang.Runnable
        public void run() {
            if (FpsOverlay.this.running) {
                try {
                    PowerManager powerManager = (PowerManager) FpsOverlay.this.app.getSystemService("power");
                    if (powerManager == null || powerManager.isInteractive()) {
                        FpsOverlay.this.sample();
                    }
                } catch (Throwable th) {
                }
                Handler handler = FpsOverlay.this.bg;
                if (FpsOverlay.this.running && handler != null) {
                    handler.postDelayed(this, FpsOverlay.PERIOD);
                }
            }
        }
    };

    public FpsOverlay(Context context) {
        this.app = context.getApplicationContext();
    }

    public synchronized void start() {
        if (!this.running && Settings.canDrawOverlays(this.app)) {
            this.running = true;
            this.ui.post(new Runnable() { // from class: com.x4d.magisk.FpsOverlay.2
                @Override // java.lang.Runnable
                public void run() {
                    FpsOverlay.this.addView();
                }
            });
            this.thread = new HandlerThread("x4d-fps");
            this.thread.start();
            this.bg = new Handler(this.thread.getLooper());
            this.bg.post(this.loop);
        }
    }

    public synchronized void stop() {
        this.running = false;
        if (this.bg != null) {
            this.bg.removeCallbacksAndMessages(null);
        }
        if (this.thread != null) {
            this.thread.quitSafely();
            this.thread = null;
        }
        this.bg = null;
        this.ui.post(new Runnable() { // from class: com.x4d.magisk.FpsOverlay.3
            @Override // java.lang.Runnable
            public void run() {
                FpsOverlay.this.removeView();
            }
        });
    }

    public int gravityFor(int i) {
        switch (i) {
            case 1:
                return 53;
            case 2:
                return 83;
            case 3:
                return 85;
            default:
                return 51;
        }
    }

    public void addView() {
        if (this.view == null) {
            try {
                this.wm = (WindowManager) this.app.getSystemService("window");
                TextView textView = new TextView(this.app);
                textView.setTextColor(-1);
                textView.setTextSize(12.5f);
                textView.setTypeface(Typeface.MONOSPACE);
                textView.setLineSpacing(UI.dp(this.app, 1.5f), 1.0f);
                int iDp = UI.dp(this.app, 8.0f);
                textView.setPadding(UI.dp(this.app, 2.0f) + iDp, iDp, UI.dp(this.app, 2.0f) + iDp, iDp);
                GradientDrawable gradientDrawable = new GradientDrawable();
                gradientDrawable.setColor(-1206906346);
                gradientDrawable.setCornerRadius(UI.dp(this.app, 12.0f));
                gradientDrawable.setStroke(Math.max(1, UI.dp(this.app, 1.0f)), 822083583);
                textView.setBackground(gradientDrawable);
                textView.setText("Stats…");
                WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams(-2, -2, 2038, 16777496, -3);
                int iNum = Prefs.num(this.app, "ovlPos", 0);
                layoutParams.gravity = gravityFor(iNum);
                layoutParams.x = UI.dp(this.app, 10.0f);
                layoutParams.y = UI.dp(this.app, iNum >= 2 ? 40.0f : 28.0f);
                layoutParams.setTitle("x4d-fps");
                this.wm.addView(textView, layoutParams);
                this.view = textView;
                this.params = layoutParams;
                this.shownPos = iNum;
            } catch (Throwable th) {
                this.view = null;
            }
        }
    }

    public void removeView() {
        try {
            if (this.view != null && this.wm != null) {
                this.wm.removeView(this.view);
            }
        } catch (Throwable th) {
        }
        this.view = null;
    }

    private void show(final SpannableStringBuilder spannableStringBuilder, final int i) {
        this.ui.post(new Runnable() { // from class: com.x4d.magisk.FpsOverlay.4
            @Override // java.lang.Runnable
            public void run() {
                if (FpsOverlay.this.view != null && FpsOverlay.this.running) {
                    FpsOverlay.this.view.setText(spannableStringBuilder);
                    if (i != FpsOverlay.this.shownPos && FpsOverlay.this.params != null) {
                        FpsOverlay.this.params.gravity = FpsOverlay.this.gravityFor(i);
                        FpsOverlay.this.params.y = UI.dp(FpsOverlay.this.app, i >= 2 ? 40.0f : 28.0f);
                        try {
                            FpsOverlay.this.wm.updateViewLayout(FpsOverlay.this.view, FpsOverlay.this.params);
                            FpsOverlay.this.shownPos = i;
                        } catch (Throwable th) {
                        }
                    }
                }
            }
        });
    }

    private String run(String str) throws Exception {
        return ShizukuHelper.state() == 2 ? ShizukuHelper.exec(str) : LocalShell.exec(str);
    }

    private float displayHz() {
        try {
            return ((DisplayManager) this.app.getSystemService("display")).getDisplay(0).getRefreshRate();
        } catch (Throwable th) {
            return -1.0f;
        }
    }

    public void sample() {
        String strForeground;
        String str;
        float fGameFps;
        boolean zContains = true;
        int iMode = StatsInfo.mode(this.app);
        int iNum = Prefs.num(this.app, "ovlPos", 0);
        float fDisplayHz = displayHz();
        float f = -1.0f;
        if (iMode == 1) {
            strForeground = null;
            str = null;
        } else if (ShizukuHelper.state() != 2 && !LocalShell.canRead(this.app)) {
            strForeground = null;
            str = LocalShell.dumpGranted(this.app) ? "blocked by ROM" : "run setup once";
        } else {
            strForeground = Detect.foreground(this.app);
            if (strForeground == null || strForeground.equals(this.app.getPackageName()) || !strForeground.matches("[A-Za-z0-9._]+")) {
                str = null;
            } else {
                int iNum2 = Prefs.num(this.app, "ovlTarget", 0);
                if (iNum2 == 1) {
                    zContains = ("\n" + Prefs.str(this.app, "ovlPkgs", "") + "\n").contains("\n" + strForeground + "\n");
                } else if (iNum2 == 2) {
                    zContains = Prefs.games(this.app).contains(strForeground);
                }
                if (!zContains) {
                    fGameFps = -1.0f;
                } else {
                    fGameFps = gameFps(strForeground);
                }
                f = fGameFps;
                str = null;
            }
        }
        SpannableStringBuilder spannableStringBuilderCompose = compose(iMode, fDisplayHz, strForeground, f, str);
        StatsInfo.append(this.app, spannableStringBuilderCompose);
        show(spannableStringBuilderCompose, iNum);
    }

    private static void add(SpannableStringBuilder spannableStringBuilder, String str, int i, boolean z, int i2) {
        int length = spannableStringBuilder.length();
        spannableStringBuilder.append((CharSequence) str);
        int length2 = spannableStringBuilder.length();
        spannableStringBuilder.setSpan(new ForegroundColorSpan(i), length, length2, 33);
        if (z) {
            spannableStringBuilder.setSpan(new StyleSpan(1), length, length2, 33);
        }
        if (i2 > 0) {
            spannableStringBuilder.setSpan(new AbsoluteSizeSpan(i2, true), length, length2, 33);
        }
    }

    private SpannableStringBuilder compose(int i, float f, String str, float f2, String str2) {
        int i2;
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder();
        if (i != 2) {
            add(spannableStringBuilder, "DISPLAY ", DIM, false, 0);
            add(spannableStringBuilder, f > 0.0f ? Math.round(f) + " Hz" : "—", -1, true, 0);
        }
        if (i != 1) {
            if (spannableStringBuilder.length() > 0) {
                spannableStringBuilder.append((CharSequence) "\n");
            }
            add(spannableStringBuilder, "APP ", DIM, false, 0);
            if (str2 != null) {
                add(spannableStringBuilder, str2, DIM, false, 0);
            } else if (f2 < 0.0f) {
                add(spannableStringBuilder, "—", DIM, false, 0);
            } else if (f2 < 1.0f) {
                add(spannableStringBuilder, "idle", DIM, false, 0);
            } else {
                if (f2 >= 55.0f) {
                    i2 = GOOD;
                } else {
                    i2 = f2 >= 30.0f ? -14249 : BAD;
                }
                add(spannableStringBuilder, Math.round(f2) + " FPS", i2, true, 0);
            }
            if (str != null && str2 == null) {
                if (str.length() > 30) {
                    str = "…" + str.substring(str.length() - 29);
                }
                spannableStringBuilder.append((CharSequence) "\n");
                add(spannableStringBuilder, str, DIM, false, 10);
            }
        }
        return spannableStringBuilder;
    }

    private float gameFps(String str) {
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        if (!str.equals(this.cachePkg) || this.cacheLayers.isEmpty() || jElapsedRealtime - this.cacheAt > 8000) {
            this.cacheLayers = findLayers(str);
            this.cachePkg = str;
            this.cacheAt = jElapsedRealtime;
        }
        if (this.cacheLayers.isEmpty()) {
            return -1.0f;
        }
        Iterator<String> it = this.cacheLayers.iterator();
        float f = 0.0f;
        while (it.hasNext()) {
            float fLayerFps = layerFps(it.next());
            if (fLayerFps <= f) {
                fLayerFps = f;
            }
            f = fLayerFps;
        }
        if (f == 0.0f) {
            this.cacheAt = 0L;
            return f;
        }
        return f;
    }

    private List<String> findLayers(String str) {
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        try {
            String strRun = run("dumpsys SurfaceFlinger --list 2>/dev/null");
            Pattern patternCompile = Pattern.compile("(^|[\\[\\s(])" + Pattern.quote(str) + "/");
            String[] strArrSplit = strRun.split("\n");
            for (String str2 : strArrSplit) {
                String strTrim = str2.trim();
                if (strTrim.length() != 0 && strTrim.indexOf(39) < 0 && !strTrim.startsWith("Background for") && !strTrim.startsWith("Bounds for") && patternCompile.matcher(strTrim).find()) {
                    if (strTrim.startsWith("SurfaceView")) {
                        arrayList.add(strTrim);
                    } else {
                        arrayList2.add(strTrim);
                    }
                }
            }
        } catch (Throwable th) {
        }
        ArrayList arrayList3 = new ArrayList(arrayList);
        arrayList3.addAll(arrayList2);
        return arrayList3.size() > 4 ? new ArrayList(arrayList3.subList(0, 4)) : arrayList3;
    }

    private float layerFps(String str) {
        try {
            String[] strArrSplit = run("dumpsys SurfaceFlinger --latency '" + str + "' 2>/dev/null").split("\n");
            ArrayList arrayList = new ArrayList();
            for (int i = 1; i < strArrSplit.length; i++) {
                String[] strArrSplit2 = strArrSplit[i].trim().split("\\s+");
                if (strArrSplit2.length >= 3) {
                    try {
                        long j = Long.parseLong(strArrSplit2[1]);
                        if (j > 0 && j != Long.MAX_VALUE) {
                            arrayList.add(Long.valueOf(j));
                        }
                    } catch (NumberFormatException e) {
                    }
                }
            }
            if (arrayList.size() < 3) {
                return 0.0f;
            }
            Iterator it = arrayList.iterator();
            long j2 = 0;
            while (it.hasNext()) {
                long jLongValue = ((Long) it.next()).longValue();
                if (jLongValue <= j2) {
                    jLongValue = j2;
                }
                j2 = jLongValue;
            }
            Long l = this.lastSeen.get(str);
            this.lastSeen.put(str, Long.valueOf(j2));
            if (l != null && l.longValue() == j2) {
                return 0.0f;
            }
            long j3 = j2 - 1000000000;
            int i2 = 0;
            Iterator it2 = arrayList.iterator();
            long j4 = j2;
            while (it2.hasNext()) {
                long jLongValue2 = ((Long) it2.next()).longValue();
                if (jLongValue2 >= j3) {
                    i2++;
                    if (jLongValue2 >= j4) {
                        jLongValue2 = j4;
                    }
                } else {
                    jLongValue2 = j4;
                }
                j4 = jLongValue2;
            }
            long j5 = j2 - j4;
            if (i2 < 2 || j5 <= 0) {
                return 0.0f;
            }
            return ((i2 - 1) * 1.0E9f) / j5;
        } catch (Throwable th) {
            return 0.0f;
        }
    }
}
