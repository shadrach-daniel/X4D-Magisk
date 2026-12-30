package com.x4d.magisk;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes15.dex */
public final class BrightGuard {
    private static final String[] NAMES = {"Off", "On", "Auto"};
    private static boolean boosting;

    public static synchronized void sync(Context context, boolean z) {
        boosting = z;
        update(context);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static synchronized boolean update(Context context) {
        boolean z = true;
        synchronized (BrightGuard.class) {
            int iNum = Prefs.num(context, "hdrGuard", 0);
            boolean z2 = iNum == 1 || (iNum == 2 && boosting);
            if (z2 != (Prefs.num(context, "hdrBlocked", 0) == 1)) {
                if (ShizukuHelper.state() != 2) {
                    z = false;
                } else {
                    try {
                        if (z2) {
                            for (String str : ShizukuHelper.exec("echo \"A=$(settings get global are_user_disabled_hdr_formats_allowed)\"; echo \"F=$(settings get global user_disabled_hdr_formats)\"").split("\n")) {
                                if (str.startsWith("A=")) {
                                    Prefs.setStr(context, "hdrOldAllowed", str.substring(2).trim());
                                }
                                if (str.startsWith("F=")) {
                                    Prefs.setStr(context, "hdrOldFormats", str.substring(2).trim());
                                }
                            }
                            Prefs.setNum(context, "hdrBlocked", 1);
                            ShizukuHelper.exec("{ cmd display set-user-disabled-hdr-types 1 2 3 4\nsettings put global user_disabled_hdr_formats 1,2,3,4\nsettings put global are_user_disabled_hdr_formats_allowed 0\n} >/dev/null 2>&1");
                        } else {
                            String str2 = Prefs.str(context, "hdrOldAllowed", "null");
                            String str3 = Prefs.str(context, "hdrOldFormats", "null");
                            StringBuilder sb = new StringBuilder("{ ");
                            if (str3.matches("[0-9]+(,[0-9]+)*")) {
                                sb.append("cmd display set-user-disabled-hdr-types ").append(str3.replace(',', ' ')).append("\nsettings put global user_disabled_hdr_formats ").append(str3);
                            } else {
                                sb.append("cmd display set-user-disabled-hdr-types\nsettings delete global user_disabled_hdr_formats");
                            }
                            if (str2.matches("[01]")) {
                                sb.append("\nsettings put global are_user_disabled_hdr_formats_allowed ").append(str2);
                            } else {
                                sb.append("\nsettings delete global are_user_disabled_hdr_formats_allowed");
                            }
                            sb.append("\n} >/dev/null 2>&1");
                            ShizukuHelper.exec(sb.toString());
                            Prefs.setNum(context, "hdrBlocked", 0);
                        }
                    } catch (Throwable th) {
                        z = false;
                    }
                }
            }
        }
        return z;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object call(Activity activity, String str, Class<?>[] clsArr, Object... objArr) throws Exception {
        Method declaredMethod = activity.getClass().getDeclaredMethod(str, clsArr);
        declaredMethod.setAccessible(true);
        return declaredMethod.invoke(activity, objArr);
    }

    public static void addRow(final Activity activity, final View view) {
        view.post(new Runnable() { // from class: com.x4d.magisk.BrightGuard.1
            @Override // java.lang.Runnable
            public void run() {
                try {
                    Class cls = Integer.TYPE;
                    final TextView textView = (TextView) BrightGuard.call(activity, "value", new Class[]{cls}, Integer.valueOf(UI.ROSE));
                    textView.setText(BrightGuard.NAMES[Prefs.num(activity, "hdrGuard", 0)] + "  ›");
                    View view2 = (View) BrightGuard.call(activity, "row", new Class[]{String.class, String.class, cls, View.class}, "Brightness Guard", "Stops HDR from raising brightness", Integer.valueOf(UI.ROSE), textView);
                    view2.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.BrightGuard.1.1
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view3) {
                            BrightGuard.pick(activity, textView);
                        }
                    });
                    ViewGroup viewGroup = (ViewGroup) view.getParent();
                    viewGroup.addView(view2, viewGroup.indexOfChild(view) + 1, (LinearLayout.LayoutParams) BrightGuard.call(activity, "lp", new Class[]{cls, cls, cls, cls, cls, cls}, -1, -2, 0, 0, 0, 8));
                } catch (Throwable th) {
                    Toast.makeText(activity, "Brightness Guard: " + th, 1).show();
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void pick(Activity activity, TextView textView) {
        new AlertDialog.Builder(activity, android.R.style.Theme.DeviceDefault.Dialog.Alert).setTitle("Brightness Guard").setItems(new String[]{"Off", "On (all apps, incl. Facebook / TikTok)", "Auto (only while boost is on)"}, new AnonymousClass2(activity, textView)).show();
    }

    /* JADX INFO: renamed from: com.x4d.magisk.BrightGuard$2, reason: invalid class name */
    class AnonymousClass2 implements DialogInterface.OnClickListener {
        final /* synthetic */ Activity val$a;
        final /* synthetic */ TextView val$value;

        AnonymousClass2(Activity activity, TextView textView) {
            this.val$a = activity;
            this.val$value = textView;
        }

        /* JADX WARN: Type inference failed for: r0v2, types: [com.x4d.magisk.BrightGuard$2$1] */
        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            Prefs.setNum(this.val$a, "hdrGuard", i);
            this.val$value.setText(BrightGuard.NAMES[i] + "  ›");
            new Thread() { // from class: com.x4d.magisk.BrightGuard.2.1
                @Override // java.lang.Thread, java.lang.Runnable
                public void run() {
                    final boolean zUpdate = BrightGuard.update(AnonymousClass2.this.val$a);
                    AnonymousClass2.this.val$a.runOnUiThread(new Runnable() { // from class: com.x4d.magisk.BrightGuard.2.1.1
                        @Override // java.lang.Runnable
                        public void run() {
                            Toast.makeText(AnonymousClass2.this.val$a, zUpdate ? "Saved. Close and reopen your video apps." : "Connect LADB or Shizuku first", 1).show();
                        }
                    });
                }
            }.start();
        }
    }
}
