package com.x4d.magisk;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.graphics.Typeface;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import rikka.shizuku.Shizuku;

/* JADX INFO: loaded from: classes12.dex */
public final class X4dShz {
    static final String START = "( pidof shizuku_server >/dev/null && { echo X4DRUN; exit; }; A=$(pm path com.x4d.magisk | head -n1 | cut -d: -f2); D=/data/local/tmp/x4d$(id -u); mkdir -p $D; rm -f $D/server.jar; unzip -p \"$A\" assets/x4d_server.jar > $D/server.jar; chmod 400 $D/server.jar; CLASSPATH=$D/server.jar nohup setsid /system/bin/app_process -Dshizuku.library.path=$(ls -d ${A%/*}/lib/* | head -n1) /system/bin --nice-name=shizuku_server rikka.shizuku.server.ShizukuService </dev/null >$D/server.log 2>&1 & sleep 2; pidof shizuku_server >/dev/null && echo X4DRUN )";

    public static void onBoot(Context context) {
        Auto.boot(context);
    }

    public static void grant(Context context) {
        if (context != null) {
            try {
                if (context.checkSelfPermission("android.permission.WRITE_SECURE_SETTINGS") != 0 && Shizuku.pingBinder() && Shizuku.checkSelfPermission() == 0) {
                    ShizukuHelper.exec("pm grant " + context.getPackageName() + " android.permission.WRITE_SECURE_SETTINGS");
                }
            } catch (Throwable unused) {
            }
        }
    }

    public static void add(final Activity activity, LinearLayout linearLayout) {
        Auto.add(activity, linearLayout);
        try {
            TextView textView = new TextView(activity);
            textView.setText("Shizuku (built in)\nStart, allowed apps, rish terminal  ›");
            textView.setTextColor(-1);
            textView.setTextSize(15.0f);
            textView.setTypeface(Typeface.create("sans-serif-medium", 0));
            textView.setLineSpacing(UI.dp(activity, 4.0f), 1.0f);
            int iDp = UI.dp(activity, 18.0f);
            textView.setPadding(iDp, iDp, iDp, iDp);
            textView.setBackground(UI.card(activity, 24.0f, -11337776));
            textView.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.X4dShz.1
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    activity.startActivity(new Intent(activity, (Class<?>) X4dShizukuActivity.class));
                }
            });
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.setMargins(0, 0, 0, UI.dp(activity, 14.0f));
            linearLayout.addView(textView, layoutParams);
        } catch (Throwable unused) {
        }
    }

    static boolean off(Context context) {
        return context.getSharedPreferences("ladb", 0).getBoolean("shizukuOff", false);
    }

    static boolean start(Context context) throws Exception {
        if (RootShell.probeBlocking()) {
            RootShell.run(START);
            return true;
        }
        if (!context.getSharedPreferences("ladb", 0).getBoolean("paired", false) || ConnCard.ladbOff() || !Adb.connect()) {
            return false;
        }
        Adb.shell(START);
        return true;
    }
}
