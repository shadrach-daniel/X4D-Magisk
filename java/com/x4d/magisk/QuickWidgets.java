package com.x4d.magisk;

import android.app.ActivityManager;
import android.app.AlarmManager;
import android.app.PendingIntent;
import android.appwidget.AppWidgetManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.SystemClock;
import android.widget.RemoteViews;
import java.util.Locale;

/* JADX INFO: loaded from: classes4.dex */
public final class QuickWidgets {
    private static final String ACTION = "com.x4d.magisk.QUICK";
    private static final int GOOD = -10493776;
    private static final int HOT = -38037;
    private static final int OFF_TEXT = -1275068417;
    private static final int ON_TEXT = -1;
    private static final String[] PROVIDERS = {"WPanel", "WStatus", "WMaster", "WManual", "WOvl", "WSaver", "WRam", "WDeep", "WJunk"};
    private static final int WARN = -14249;

    private QuickWidgets() {
    }

    private static int id(Context context, String str, String str2) {
        return context.getResources().getIdentifier(str, str2, context.getPackageName());
    }

    public static void refreshAll(Context context) {
        try {
            AppWidgetManager appWidgetManager = AppWidgetManager.getInstance(context);
            for (String str : PROVIDERS) {
                int[] appWidgetIds = appWidgetManager.getAppWidgetIds(new ComponentName(context.getPackageName(), "com.x4d.magisk." + str));
                if (appWidgetIds != null && appWidgetIds.length != 0) {
                    RemoteViews remoteViewsBuild = build(context, typeOf(str));
                    for (int i : appWidgetIds) {
                        appWidgetManager.updateAppWidget(i, remoteViewsBuild);
                    }
                }
            }
        } catch (Throwable th) {
        }
        QTile.refreshAll(context);
    }

    private static String typeOf(String str) {
        if ("WPanel".equals(str)) {
            return "panel";
        }
        if ("WStatus".equals(str)) {
            return "status";
        }
        return str.substring(1).toLowerCase(Locale.US);
    }

    private static PendingIntent click(Context context, String str) {
        Intent intent = new Intent(context, (Class<?>) QuickReceiver.class);
        intent.setAction(ACTION);
        intent.setData(Uri.parse("x4d://quick/" + str));
        intent.putExtra("k", str);
        return PendingIntent.getBroadcast(context, 0, intent, 201326592);
    }

    static void arm(Context context) {
        try {
            ((AlarmManager) context.getSystemService("alarm")).setInexactRepeating(3, SystemClock.elapsedRealtime() + 300000, 300000L, click(context, "refresh"));
        } catch (Throwable th) {
        }
    }

    static void disarmIfNone(Context context) {
        try {
            AppWidgetManager appWidgetManager = AppWidgetManager.getInstance(context);
            for (String str : PROVIDERS) {
                int[] appWidgetIds = appWidgetManager.getAppWidgetIds(new ComponentName(context.getPackageName(), "com.x4d.magisk." + str));
                if (appWidgetIds != null && appWidgetIds.length > 0) {
                    return;
                }
            }
            ((AlarmManager) context.getSystemService("alarm")).cancel(click(context, "refresh"));
        } catch (Throwable th) {
        }
    }

    private static String tempText(float f) {
        return f < 0.0f ? "--" : String.format(Locale.US, "%.1f°C", Float.valueOf(f));
    }

    private static int tempColor(float f) {
        if (f < 0.0f) {
            return OFF_TEXT;
        }
        if (f < 38.0f) {
            return GOOD;
        }
        if (f < 42.0f) {
            return -14249;
        }
        return HOT;
    }

    public static RemoteViews build(Context context, String str) {
        String packageName = context.getPackageName();
        if ("panel".equals(str)) {
            return panel(context, packageName);
        }
        if ("status".equals(str)) {
            return status(context, packageName);
        }
        return single(context, packageName, str);
    }

    private static void ramInfo(Context context, RemoteViews remoteViews, int i, int i2) {
        ActivityManager activityManager = (ActivityManager) context.getSystemService("activity");
        ActivityManager.MemoryInfo memoryInfo = new ActivityManager.MemoryInfo();
        activityManager.getMemoryInfo(memoryInfo);
        double d = memoryInfo.totalMem / 1.073741824E9d;
        double d2 = (memoryInfo.totalMem - memoryInfo.availMem) / 1.073741824E9d;
        int i3 = memoryInfo.totalMem > 0 ? (int) (((memoryInfo.totalMem - memoryInfo.availMem) * 100) / memoryInfo.totalMem) : 0;
        remoteViews.setTextViewText(i, String.format(Locale.US, "RAM  %.1f / %.1f GB used  ·  %d%% free", Double.valueOf(d2), Double.valueOf(d), Integer.valueOf(100 - i3)));
        remoteViews.setProgressBar(i2, 100, i3, false);
    }

    private static RemoteViews status(Context context, String str) {
        RemoteViews remoteViews = new RemoteViews(str, id(context, "q_widget_status", "layout"));
        float fTemperature = Boost.temperature(context);
        remoteViews.setTextViewText(id(context, "q_temp", "id"), tempText(fTemperature));
        remoteViews.setTextColor(id(context, "q_temp", "id"), tempColor(fTemperature));
        ramInfo(context, remoteViews, id(context, "q_ram_text", "id"), id(context, "q_ram_bar", "id"));
        remoteViews.setOnClickPendingIntent(id(context, "q_root", "id"), click(context, "refresh"));
        return remoteViews;
    }

    private static RemoteViews panel(Context context, String str) {
        RemoteViews remoteViews = new RemoteViews(str, id(context, "q_widget_panel", "layout"));
        float fTemperature = Boost.temperature(context);
        remoteViews.setTextViewText(id(context, "q_temp", "id"), tempText(fTemperature));
        remoteViews.setTextColor(id(context, "q_temp", "id"), tempColor(fTemperature));
        ramInfo(context, remoteViews, id(context, "q_ram_text", "id"), id(context, "q_ram_bar", "id"));
        remoteViews.setOnClickPendingIntent(id(context, "q_head", "id"), click(context, "refresh"));
        for (String str2 : QuickActions.KEYS) {
            paint(context, remoteViews, str2, id(context, "q_b_" + str2, "id"), id(context, "q_i_" + str2, "id"), id(context, "q_t_" + str2, "id"));
        }
        return remoteViews;
    }

    private static RemoteViews single(Context context, String str, String str2) {
        String str3;
        String str4;
        RemoteViews remoteViews = new RemoteViews(str, id(context, "q_widget_single", "layout"));
        int iId = id(context, "q_root", "id");
        int iId2 = id(context, "q_icon", "id");
        int iId3 = id(context, "q_name", "id");
        int iId4 = id(context, "q_state", "id");
        boolean zIsToggle = QuickActions.isToggle(str2);
        boolean z = zIsToggle && QuickActions.state(context, str2);
        boolean zBusy = QuickActions.busy(str2);
        boolean z2 = z || zBusy;
        if (z2) {
            str3 = "q_bg_on";
        } else {
            str3 = zIsToggle ? "q_bg_off" : "q_bg_act";
        }
        remoteViews.setInt(iId, "setBackgroundResource", id(context, str3, "drawable"));
        remoteViews.setImageViewResource(iId2, id(context, QuickActions.icon(str2), "drawable"));
        remoteViews.setInt(iId2, "setColorFilter", z2 ? ON_TEXT : OFF_TEXT);
        remoteViews.setTextViewText(iId3, QuickActions.label(str2));
        remoteViews.setTextColor(iId3, z2 ? ON_TEXT : OFF_TEXT);
        if (zBusy) {
            str4 = "Working…";
        } else if (zIsToggle) {
            str4 = z ? "On" : "Off";
        } else if ("ram".equals(str2)) {
            str4 = Boost.ramFreePct(context) + "% free · tap to clean";
        } else {
            str4 = "Tap to clean";
        }
        remoteViews.setTextViewText(iId4, str4);
        remoteViews.setTextColor(iId4, z2 ? -4653072 : OFF_TEXT);
        remoteViews.setOnClickPendingIntent(iId, click(context, str2));
        return remoteViews;
    }

    private static void paint(Context context, RemoteViews remoteViews, String str, int i, int i2, int i3) {
        String str2;
        int i4 = ON_TEXT;
        boolean zIsToggle = QuickActions.isToggle(str);
        boolean z = zIsToggle && QuickActions.state(context, str);
        boolean zBusy = QuickActions.busy(str);
        boolean z2 = z || zBusy;
        if (z2) {
            str2 = "q_bg_on";
        } else {
            str2 = zIsToggle ? "q_bg_off" : "q_bg_act";
        }
        remoteViews.setInt(i, "setBackgroundResource", id(context, str2, "drawable"));
        remoteViews.setInt(i2, "setColorFilter", z2 ? ON_TEXT : OFF_TEXT);
        if (!z2) {
            i4 = OFF_TEXT;
        }
        remoteViews.setTextColor(i3, i4);
        remoteViews.setTextViewText(i3, zBusy ? "Working…" : QuickActions.label(str));
        remoteViews.setOnClickPendingIntent(i, click(context, str));
    }
}
