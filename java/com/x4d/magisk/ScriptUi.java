package com.x4d.magisk;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import java.io.File;
import java.io.RandomAccessFile;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes10.dex */
public final class ScriptUi {
    private static final String DIR = "/storage/emulated/0/mtcapsule-watchdog-module";
    private static final String HIDDEN = "x4d_removed_items";

    /* JADX INFO: Access modifiers changed from: private */
    public static Object get(Object obj, String str) {
        try {
            Field declaredField = obj.getClass().getDeclaredField(str);
            declaredField.setAccessible(true);
            return declaredField.get(obj);
        } catch (Throwable th) {
            return null;
        }
    }

    public static void filter(Object obj, List list) {
        try {
            SharedPreferences sharedPreferences = ((Activity) get(obj, "act")).getSharedPreferences(HIDDEN, 0);
            Iterator it = list.iterator();
            while (it.hasNext()) {
                String str = (String) get(it.next(), "name");
                if (sharedPreferences.getLong(str, -1L) == new File(DIR, str).lastModified()) {
                    it.remove();
                } else if (sharedPreferences.contains(str)) {
                    sharedPreferences.edit().remove(str).apply();
                }
            }
        } catch (Throwable th) {
        }
    }

    public static void addLog(Object obj, LinearLayout linearLayout, Object obj2) {
        final Activity activity = (Activity) get(obj, "act");
        final String str = (String) get(obj2, "name");
        if (activity != null && str != null) {
            float f = activity.getResources().getDisplayMetrics().density;
            TextView textView = new TextView(activity);
            textView.setText("Log");
            textView.setTextSize(13.0f);
            textView.setTextColor(-12615729);
            textView.setTypeface(Typeface.DEFAULT_BOLD);
            textView.setPadding((int) (16.0f * f), (int) (7.0f * f), (int) (16.0f * f), (int) (7.0f * f));
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setCornerRadius(10.0f * f);
            gradientDrawable.setColor(0);
            gradientDrawable.setStroke(Math.max(1, (int) f), -12615729);
            textView.setBackground(gradientDrawable);
            textView.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.ScriptUi.1
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    ScriptUi.showLog(activity, str);
                }
            });
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
            layoutParams.gravity = 16;
            layoutParams.setMargins(0, 0, (int) (10.0f * f), 0);
            linearLayout.addView(textView, layoutParams);
        }
    }

    private static String tail(File file, String str) {
        try {
            RandomAccessFile randomAccessFile = new RandomAccessFile(file, "r");
            try {
                long length = randomAccessFile.length();
                long jMax = Math.max(0L, length - ((long) (str == null ? 16000 : 64000)));
                randomAccessFile.seek(jMax);
                byte[] bArr = new byte[(int) (length - jMax)];
                randomAccessFile.readFully(bArr);
                randomAccessFile.close();
                String str2 = new String(bArr, "UTF-8");
                if (str == null) {
                    return str2.trim();
                }
                StringBuilder sb = new StringBuilder();
                for (String str3 : str2.split("\n")) {
                    if (str3.indexOf(str) >= 0) {
                        sb.append(str3).append('\n');
                    }
                }
                return sb.toString().trim();
            } catch (Throwable th) {
                randomAccessFile.close();
                throw th;
            }
        } catch (Throwable th2) {
            return "";
        }
    }

    private static void section(StringBuilder sb, String str, String str2) {
        if (str2.length() > 0) {
            sb.append("— ").append(str).append(" —\n").append(str2).append("\n\n");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void showLog(final Activity activity, final String str) {
        File file = null;
        try {
            File[] externalMediaDirs = activity.getExternalMediaDirs();
            if (externalMediaDirs != null && externalMediaDirs.length > 0) {
                file = externalMediaDirs[0];
            }
            if (file == null) {
                file = new File("/storage/emulated/0/Android/media/com.x4d.magisk");
            }
            String strSubstring = str.substring(0, str.length() - 3);
            StringBuilder sb = new StringBuilder();
            section(sb, "Start / stop history", tail(new File(file, "keeper.log"), "[" + str + "]"));
            section(sb, "Script output", tail(new File(file, str + ".out.log"), null));
            section(sb, strSubstring + ".log", tail(new File(DIR, strSubstring + ".log"), null));
            if (str.startsWith("accessibility-watchdog")) {
                section(sb, "a11y-watchdog.log", tail(new File(DIR, "a11y-watchdog.log"), null));
            }
            if (sb.length() == 0) {
                sb.append("No log yet. Switch the script on to start one.");
            }
            float f = activity.getResources().getDisplayMetrics().density;
            TextView textView = new TextView(activity);
            textView.setText(sb.toString());
            textView.setTextSize(11.0f);
            textView.setTypeface(Typeface.MONOSPACE);
            textView.setTextIsSelectable(true);
            textView.setPadding((int) (16.0f * f), (int) (8.0f * f), (int) (16.0f * f), (int) (f * 8.0f));
            ScrollView scrollView = new ScrollView(activity);
            scrollView.addView(textView);
            new AlertDialog.Builder(activity, android.R.style.Theme.DeviceDefault.Dialog.Alert).setTitle(str).setView(scrollView).setPositiveButton("Close", (DialogInterface.OnClickListener) null).setNeutralButton("Refresh", new DialogInterface.OnClickListener() { // from class: com.x4d.magisk.ScriptUi.2
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i) {
                    ScriptUi.showLog(activity, str);
                }
            }).show();
        } catch (Throwable th) {
        }
    }

    public static final class Remove implements DialogInterface.OnClickListener {
        private final Object screen;
        private final Object script;

        public Remove(Object obj, Object obj2) {
            this.screen = obj;
            this.script = obj2;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            final Activity activity = (Activity) ScriptUi.get(this.screen, "act");
            final String str = (String) ScriptUi.get(this.script, "name");
            final String str2 = (String) ScriptUi.get(this.script, "path");
            final boolean zEquals = Boolean.TRUE.equals(ScriptUi.get(this.script, "running"));
            final Context applicationContext = activity.getApplicationContext();
            new Thread(new Runnable() { // from class: com.x4d.magisk.ScriptUi.Remove.1
                @Override // java.lang.Runnable
                public void run() {
                    final String message;
                    try {
                        try {
                            ScriptRunner.stop(str2, str);
                        } catch (Throwable th) {
                            if (zEquals) {
                                throw th;
                            }
                        }
                        Prefs.setBool(applicationContext, ScriptRunner.key(str), false);
                        applicationContext.getSharedPreferences(ScriptUi.HIDDEN, 0).edit().putLong(str, new File(str2).lastModified()).commit();
                        message = str + " removed from the list. The file is still there.";
                    } catch (Throwable th2) {
                        message = th2.getMessage() != null ? th2.getMessage() : "Couldn't remove it.";
                    }
                    activity.runOnUiThread(new Runnable() { // from class: com.x4d.magisk.ScriptUi.Remove.1.1
                        @Override // java.lang.Runnable
                        public void run() {
                            Toast.makeText(activity, message, 1).show();
                            try {
                                Method declaredMethod = Remove.this.screen.getClass().getDeclaredMethod("load", new Class[0]);
                                declaredMethod.setAccessible(true);
                                declaredMethod.invoke(Remove.this.screen, new Object[0]);
                            } catch (Throwable th3) {
                            }
                        }
                    });
                }
            }).start();
        }
    }
}
