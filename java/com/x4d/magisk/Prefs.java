package com.x4d.magisk;

import android.content.Context;
import android.content.SharedPreferences;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class Prefs {
    private Prefs() {
    }

    private static SharedPreferences sp(Context context) {
        return context.getApplicationContext().getSharedPreferences("x4d", 0);
    }

    public static boolean bool(Context context, String str, boolean z) {
        return sp(context).getBoolean(str, z);
    }

    public static void setBool(Context context, String str, boolean z) {
        sp(context).edit().putBoolean(str, z).apply();
        ScriptKeeper.onPref(context, str);
        if (ModuleLink.watches(str)) {
            ModuleLink.export(context);
        }
    }

    public static int num(Context context, String str, int i) {
        return sp(context).getInt(str, i);
    }

    public static void setNum(Context context, String str, int i) {
        sp(context).edit().putInt(str, i).apply();
        if (ModuleLink.watches(str)) {
            ModuleLink.export(context);
        }
    }

    public static String str(Context context, String str, String str2) {
        return sp(context).getString(str, str2);
    }

    public static void setStr(Context context, String str, String str2) {
        sp(context).edit().putString(str, str2).commit();
        if (ModuleLink.watches(str)) {
            ModuleLink.export(context);
        }
    }

    public static Set<String> games(Context context) {
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        for (String str : str(context, "games", "").split("\n")) {
            if (str.length() > 0) {
                linkedHashSet.add(str);
            }
        }
        return linkedHashSet;
    }

    public static void setGame(Context context, String str, boolean z) {
        Set<String> setGames = games(context);
        if (z) {
            setGames.add(str);
        } else {
            setGames.remove(str);
        }
        StringBuilder sb = new StringBuilder();
        Iterator<String> it = setGames.iterator();
        while (it.hasNext()) {
            sb.append(it.next()).append('\n');
        }
        setStr(context, "games", sb.toString());
    }
}
