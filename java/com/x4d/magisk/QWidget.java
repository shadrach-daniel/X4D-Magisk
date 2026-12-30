package com.x4d.magisk;

import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProvider;
import android.content.Context;

/* JADX INFO: loaded from: classes4.dex */
public abstract class QWidget extends AppWidgetProvider {
    abstract String type();

    @Override // android.appwidget.AppWidgetProvider
    public void onUpdate(Context context, AppWidgetManager appWidgetManager, int[] iArr) {
        QuickWidgets.arm(context);
        for (int i : iArr) {
            try {
                appWidgetManager.updateAppWidget(i, QuickWidgets.build(context, type()));
            } catch (Throwable th) {
            }
        }
    }

    @Override // android.appwidget.AppWidgetProvider
    public void onEnabled(Context context) {
        QuickWidgets.arm(context);
    }

    @Override // android.appwidget.AppWidgetProvider
    public void onDisabled(Context context) {
        QuickWidgets.disarmIfNone(context);
    }
}
