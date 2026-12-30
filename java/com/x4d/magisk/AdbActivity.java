package com.x4d.magisk;

import android.app.Activity;
import android.content.Intent;
import android.os.Build;
import android.os.Bundle;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes5.dex */
public class AdbActivity extends Activity {
    private LinearLayout box;
    private TextView status;

    public static void attach(final Activity activity) {
        Theme.apply(activity);
        try {
            Field declaredField = activity.getClass().getDeclaredField("vTheme");
            declaredField.setAccessible(true);
            View view = (View) ((View) declaredField.get(activity)).getParent();
            ViewGroup viewGroup = (ViewGroup) view.getParent();
            ((TextView) ((ViewGroup) ((ViewGroup) view).getChildAt(0)).getChildAt(1)).setText("Glass, Dark, Light or your own wallpaper");
            Method declaredMethod = activity.getClass().getDeclaredMethod("row", String.class, String.class, Integer.TYPE, View.class);
            declaredMethod.setAccessible(true);
            View view2 = (View) declaredMethod.invoke(activity, "Wireless debugging (LADB)", "Pair this phone with itself over Wi-Fi so features work without Shizuku or root", -11337776, null);
            view2.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.AdbActivity.1
                @Override // android.view.View.OnClickListener
                public void onClick(View view3) {
                    activity.startActivity(new Intent(activity, (Class<?>) AdbActivity.class));
                }
            });
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.bottomMargin = UI.dp(activity, 8.0f);
            viewGroup.addView(view2, viewGroup.indexOfChild(view) + 1, layoutParams);
            GameTune.launch(activity);
        } catch (Throwable th) {
            Toast.makeText(activity, "Could not add the LADB setting", 1).show();
        }
    }

    /* JADX INFO: renamed from: com.x4d.magisk.AdbActivity$2, reason: invalid class name */
    class AnonymousClass2 implements View.OnClickListener {
        final /* synthetic */ Activity val$a;
        final /* synthetic */ TextView val$info;

        AnonymousClass2(Activity activity, TextView textView) {
            this.val$a = activity;
            this.val$info = textView;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            Hz.pick(this.val$a, this.val$info);
        }
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.box = Glass.screen(this);
        int iDp = UI.dp(this, 18.0f);
        TextView textView = new TextView(this);
        textView.setTextColor(-1);
        textView.setTextSize(15.0f);
        textView.setText("Wireless debugging pairing\n\nThis lets X4D Magisk run ADB commands on your own phone, without a PC, Shizuku or root. You pair once, using a 6-digit code.\n\n1. Connect to Wi-Fi.\n2. Tap Start pairing and allow notifications.\n3. In Developer options, turn on Wireless debugging and open it.\n4. Tap Pair device with pairing code. Keep that popup open.\n5. Pull down notifications, tap Enter pairing code and type the 6 digits.\n\nAfter a restart, open the app on Wi-Fi to reconnect. To remove access, tap Forget on X4D@Magisk in Wireless debugging.");
        Glass.card(this, this.box, -11337776).addView(textView);
        Glass.button(this, this.box, "Start pairing", new View.OnClickListener() { // from class: com.x4d.magisk.AdbActivity.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (Build.VERSION.SDK_INT < 30) {
                    AdbActivity.this.status.setText("Needs Android 11 or newer.");
                    return;
                }
                if (Build.VERSION.SDK_INT >= 33 && AdbActivity.this.checkSelfPermission("android.permission.POST_NOTIFICATIONS") != 0) {
                    AdbActivity.this.requestPermissions(new String[]{"android.permission.POST_NOTIFICATIONS"}, 1);
                    return;
                }
                AdbReceiver.notify(AdbActivity.this, "Open the pairing popup, then enter the code here", true);
                try {
                    AdbActivity.this.startActivity(new Intent("android.settings.APPLICATION_DEVELOPMENT_SETTINGS"));
                } catch (Throwable th) {
                    AdbActivity.this.status.setText("Open Developer options manually.");
                }
            }
        });
        Glass.button(this, this.box, "Reconnect", new View.OnClickListener() { // from class: com.x4d.magisk.AdbActivity.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                AdbActivity.this.check();
            }
        });
        this.status = new TextView(this);
        this.status.setTextColor(-11337776);
        this.status.setPadding(0, iDp, 0, 0);
        this.box.addView(this.status);
        PersistAdb.add(this, this.box);
        DevCard.add(this, this.box);
        Theme.apply(this);
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        check();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Type inference failed for: r0v1, types: [com.x4d.magisk.AdbActivity$5] */
    public void check() {
        this.status.setText("Checking...");
        new Thread() { // from class: com.x4d.magisk.AdbActivity.5
            @Override // java.lang.Thread, java.lang.Runnable
            public void run() {
                Adb.connect();
                AdbActivity.this.runOnUiThread(new Runnable() { // from class: com.x4d.magisk.AdbActivity.5.1
                    @Override // java.lang.Runnable
                    public void run() {
                        AdbActivity.this.status.setText(Adb.last);
                    }
                });
            }
        }.start();
    }
}
