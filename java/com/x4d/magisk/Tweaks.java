package com.x4d.magisk;

import android.content.ContentResolver;
import android.content.Context;
import android.provider.Settings;

/* JADX INFO: loaded from: classes.dex */
public final class Tweaks {
    private static final String NIL = "\u0001";

    private Tweaks() {
    }

    public static String get(Context context, String str, String str2) {
        String string;
        try {
            ContentResolver contentResolver = context.getContentResolver();
            if (str.equals("global")) {
                string = Settings.Global.getString(contentResolver, str2);
            } else {
                string = str.equals("secure") ? Settings.Secure.getString(contentResolver, str2) : Settings.System.getString(contentResolver, str2);
            }
            return string;
        } catch (Throwable th) {
            return null;
        }
    }

    private static boolean safe(String str) {
        return str != null && str.matches("[A-Za-z0-9._,:-]*");
    }

    private static boolean write(Context context, String str, String str2, String str3) {
        boolean zPutString;
        String str4;
        boolean zEquals;
        boolean z = ShizukuHelper.state() == 2;
        boolean z2 = str2.matches("[A-Za-z0-9_.]+") && (str3 == null || safe(str3));
        if (z && z2) {
            try {
                if (str3 == null) {
                    str4 = "settings delete " + str + " " + str2 + " 2>/dev/null";
                } else {
                    str4 = "settings put " + str + " " + str2 + " " + (str3.length() == 0 ? "''" : str3) + " 2>/dev/null";
                }
                ShizukuHelper.exec(str4);
                String str5 = get(context, str, str2);
                if (str3 == null) {
                    zEquals = str5 == null;
                } else {
                    zEquals = str3.equals(str5);
                }
                if (zEquals) {
                    return true;
                }
                Boost.log(str2 + " didn't stick (system overrides it)");
                return true;
            } catch (Throwable th) {
            }
        }
        try {
            ContentResolver contentResolver = context.getContentResolver();
            if (str.equals("global")) {
                zPutString = Settings.Global.putString(contentResolver, str2, str3);
            } else if (str.equals("secure")) {
                zPutString = Settings.Secure.putString(contentResolver, str2, str3);
            } else {
                zPutString = Settings.System.putString(contentResolver, str2, str3);
            }
            if (zPutString) {
                return true;
            }
        } catch (Throwable th2) {
        }
        return false;
    }

    private static void remember(Context context, String str, String str2) {
        String str3 = Prefs.str(context, "snap", "");
        String str4 = str + "\t" + str2 + "\t";
        for (String str5 : str3.split("\n")) {
            if (str5.startsWith(str4)) {
                return;
            }
        }
        String str6 = get(context, str, str2);
        if (str6 == null || (str6.indexOf(10) < 0 && str6.indexOf(9) < 0)) {
            StringBuilder sbAppend = new StringBuilder().append(str3).append(str4);
            if (str6 == null) {
                str6 = NIL;
            }
            Prefs.setStr(context, "snap", sbAppend.append(str6).append("\n").toString());
        }
    }

    public static boolean raw(Context context, String str, String str2, String str3) {
        return write(context, str, str2, str3);
    }

    public static boolean put(Context context, String str, String str2, String str3) {
        remember(context, str, str2);
        boolean zWrite = write(context, str, str2, str3);
        if (!zWrite) {
            forget(context, str, str2);
        }
        return zWrite;
    }

    private static void forget(Context context, String str, String str2) {
        String str3 = str + "\t" + str2 + "\t";
        StringBuilder sb = new StringBuilder();
        for (String str4 : Prefs.str(context, "snap", "").split("\n")) {
            if (str4.length() > 0 && !str4.startsWith(str3)) {
                sb.append(str4).append('\n');
            }
        }
        Prefs.setStr(context, "snap", sb.toString());
    }

    public static boolean restoreAll(Context context) {
        String str = Prefs.str(context, "snap", "");
        StringBuilder sb = new StringBuilder();
        for (String str2 : str.split("\n")) {
            if (str2.length() != 0) {
                String[] strArrSplit = str2.split("\t", 3);
                if (strArrSplit.length >= 3) {
                    if (!write(context, strArrSplit[0], strArrSplit[1], strArrSplit[2].equals(NIL) ? null : strArrSplit[2])) {
                        sb.append(str2).append('\n');
                    }
                }
            }
        }
        Prefs.setStr(context, "snap", sb.toString());
        return sb.length() == 0;
    }

    public static boolean pendingRestore(Context context) {
        return Prefs.str(context, "snap", "").length() > 0;
    }
}
