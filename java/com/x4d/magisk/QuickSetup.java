package com.x4d.magisk;

import android.app.Activity;
import android.app.StatusBarManager;
import android.appwidget.AppWidgetManager;
import android.content.ComponentName;
import android.content.Context;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.Icon;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes4.dex */
public final class QuickSetup {
    private static final int BLUE = -12615733;
    private static final int CARD = -15263977;
    private static final int DIM = -1711276033;
    private static final String[] TILES = {"TileMaster", "TileManual", "TileOvl", "TileSaver", "TileRam", "TileDeep", "TileJunk"};
    private static final int WHITE = -419430401;

    private QuickSetup() {
    }

    public static void addTo(final Activity activity, LinearLayout linearLayout) {
        try {
            new Handler(Looper.getMainLooper());
            LinearLayout linearLayout2 = new LinearLayout(activity);
            linearLayout2.setOrientation(1);
            int iDp = dp(activity, 14.0f);
            linearLayout2.setPadding(iDp, iDp, iDp, iDp);
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setCornerRadius(dp(activity, 18.0f));
            gradientDrawable.setColor(CARD);
            linearLayout2.setBackground(gradientDrawable);
            linearLayout2.addView(text(activity, "Quick Settings & Widgets", 15.0f, WHITE, true));
            TextView textViewText = text(activity, "Put the switches on your pull-down panel and home screen: Watchdog, Boost, Stats overlay, Battery saver, Clean RAM, Deep clean and Clean junk. The widget also shows the phone's temperature and RAM.", 12.0f, DIM, false);
            textViewText.setPadding(0, dp(activity, 6.0f), 0, dp(activity, 10.0f));
            linearLayout2.addView(textViewText);
            LinearLayout linearLayout3 = new LinearLayout(activity);
            linearLayout3.setOrientation(0);
            TextView textViewButton = button(activity, "Add tiles", true);
            textViewButton.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.QuickSetup.1
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    QuickSetup.addTiles(activity);
                }
            });
            linearLayout3.addView(textViewButton, new LinearLayout.LayoutParams(0, -2, 1.0f));
            TextView textViewButton2 = button(activity, "Add widget", false);
            textViewButton2.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.QuickSetup.2
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    QuickSetup.pinWidget(activity);
                }
            });
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
            layoutParams.setMargins(dp(activity, 8.0f), 0, 0, 0);
            linearLayout3.addView(textViewButton2, layoutParams);
            linearLayout2.addView(linearLayout3);
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams2.setMargins(0, 0, 0, dp(activity, 12.0f));
            linearLayout.addView(linearLayout2, layoutParams2);
        } catch (Throwable th) {
        }
    }

    private static int dp(Context context, float f) {
        return (int) ((context.getResources().getDisplayMetrics().density * f) + 0.5f);
    }

    private static TextView text(Context context, String str, float f, int i, boolean z) {
        TextView textView = new TextView(context);
        textView.setText(str);
        textView.setTextSize(f);
        textView.setTextColor(i);
        if (z) {
            textView.setTypeface(Typeface.DEFAULT_BOLD);
        }
        return textView;
    }

    private static TextView button(Context context, String str, boolean z) {
        TextView textViewText = text(context, str, 13.0f, z ? -1 : BLUE, true);
        textViewText.setGravity(17);
        textViewText.setPadding(dp(context, 12.0f), dp(context, 11.0f), dp(context, 12.0f), dp(context, 11.0f));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(dp(context, 12.0f));
        if (z) {
            gradientDrawable.setColor(BLUE);
        } else {
            gradientDrawable.setColor(0);
            gradientDrawable.setStroke(Math.max(1, dp(context, 1.0f)), BLUE);
        }
        textViewText.setBackground(gradientDrawable);
        return textViewText;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void toast(final Context context, final String str) {
        new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: com.x4d.magisk.QuickSetup.3
            @Override // java.lang.Runnable
            public void run() {
                Toast.makeText(context, str, 1).show();
            }
        });
    }

    private static String label(String str) {
        String[] strArr = QuickActions.KEYS;
        for (int i = 0; i < TILES.length; i++) {
            if (TILES[i].equals(str)) {
                return QuickActions.label(strArr[i]);
            }
        }
        return str;
    }

    static void addTiles(final Activity activity) {
        if (ShizukuHelper.state() == 2) {
            toast(activity, "Adding tiles…");
            new Thread(new Runnable() { // from class: com.x4d.magisk.QuickSetup.4
                @Override // java.lang.Runnable
                public void run() {
                    StringBuilder sb = new StringBuilder();
                    for (String str : QuickSetup.TILES) {
                        sb.append("cmd statusbar add-tile ").append(activity.getPackageName()).append("/com.x4d.magisk.").append(str).append(" 2>&1; ");
                    }
                    sb.append("echo done");
                    String strExec = "";
                    try {
                        strExec = ShizukuHelper.exec(sb.toString());
                    } catch (Throwable th) {
                    }
                    if (!strExec.contains("done") || strExec.toLowerCase().contains("exception") || strExec.toLowerCase().contains("error")) {
                        QuickSetup.askOneByOne(activity, "Pull down Quick Settings, tap the pencil (edit) and drag the X4D tiles in.");
                    } else {
                        QuickSetup.toast(activity, "Tiles added to Quick Settings. If you don't see them, " + "Pull down Quick Settings, tap the pencil (edit) and drag the X4D tiles in.".substring(0, 1).toLowerCase() + "Pull down Quick Settings, tap the pencil (edit) and drag the X4D tiles in.".substring(1));
                    }
                }
            }).start();
        } else {
            askOneByOne(activity, "Pull down Quick Settings, tap the pencil (edit) and drag the X4D tiles in.");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void askOneByOne(final Activity activity, final String str) {
        if (Build.VERSION.SDK_INT < 33) {
            toast(activity, str);
        } else {
            new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: com.x4d.magisk.QuickSetup.5
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        QuickSetup.requestNext(activity, 0, str);
                    } catch (Throwable th) {
                        QuickSetup.toast(activity, str);
                    }
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void requestNext(final Activity activity, final int i, final String str) {
        if (i < TILES.length) {
            try {
                ((StatusBarManager) activity.getSystemService(StatusBarManager.class)).requestAddTileService(new ComponentName(activity.getPackageName(), "com.x4d.magisk." + TILES[i]), label(TILES[i]), Icon.createWithResource(activity, activity.getResources().getIdentifier(QuickActions.icon(QuickActions.KEYS[i]), "drawable", activity.getPackageName())), activity.getMainExecutor(), new Consumer<Integer>() { // from class: com.x4d.magisk.QuickSetup.6
                    @Override // java.util.function.Consumer
                    public void accept(Integer num) {
                        QuickSetup.requestNext(activity, i + 1, str);
                    }
                });
            } catch (Throwable th) {
                toast(activity, str);
            }
        }
    }

    static void pinWidget(Activity activity) {
        try {
            AppWidgetManager appWidgetManager = AppWidgetManager.getInstance(activity);
            if (Build.VERSION.SDK_INT >= 26 && appWidgetManager.isRequestPinAppWidgetSupported()) {
                appWidgetManager.requestPinAppWidget(new ComponentName(activity.getPackageName(), "com.x4d.magisk.WPanel"), null, null);
                return;
            }
        } catch (Throwable th) {
        }
        toast(activity, "Long-press an empty spot on your home screen, tap Widgets and pick X4D Magisk.");
    }
}
