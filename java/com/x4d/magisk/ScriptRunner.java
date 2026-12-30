package com.x4d.magisk;

import android.content.Context;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Locale;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class ScriptRunner {
    static final String DIR = "/storage/emulated/0/mtcapsule-watchdog-module";
    private static final Set<String> HIDDEN = new HashSet(Arrays.asList("customize.sh", "service.sh", "post-fs-data.sh", "uninstall.sh"));

    private ScriptRunner() {
    }

    public static void resumeEnabled(Context context) {
        ScriptKeeper.resume(context);
    }

    static String start(String str, String str2) throws Exception {
        return ScriptKeeper.start(str, str2);
    }

    static String stop(String str, String str2) throws Exception {
        return ScriptKeeper.stop(str, str2);
    }

    static boolean safeName(String str) {
        return str != null && str.length() > 3 && str.length() <= 80 && str.matches("[A-Za-z0-9._-]+") && !str.startsWith(".") && str.toLowerCase(Locale.US).endsWith(".sh");
    }

    static boolean visible(String str) {
        return safeName(str) && !HIDDEN.contains(str.toLowerCase(Locale.US));
    }

    static String key(String str) {
        return "mf_on_" + str;
    }

    static Set<String> runningPaths() {
        return ScriptKeeper.runningSet();
    }
}
