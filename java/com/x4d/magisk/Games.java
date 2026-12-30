package com.x4d.magisk;

import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class Games {
    private static final String[] KNOWN = {"com.tencent.ig", "com.tencent.tmgp.", "com.tencent.lolm", "com.tencent.iglite", "com.tencent.KiHan", "com.activision.", "com.miHoYo.", "com.HoYoverse.", "com.hoyoverse.", "com.supercell.", "com.mobile.legends", "com.moonton.", "com.dts.freefire", "com.garena.", "com.pubg.", "com.levelinfinite.", "com.ea.game", "com.gameloft.", "com.netease.", "com.riotgames.", "com.epicgames.", "com.roblox.", "com.mojang.", "com.king.", "com.innersloth.", "com.kiloo.", "com.nianticlabs.", "com.proximabeta.", "com.krafton.", "com.hypergryph.", "com.kurogame.", "com.sunborn.", "com.firsttouchgames.", "com.rovio.", "com.ubisoft.", "com.bandainamcoent.", "com.square_enix.", "com.sega.", "com.nexon.", "com.com2us.", "com.lilithgames.", "com.yostar.", "com.playrix.", "com.miniclip.", "com.zynga.", "com.outfit7.", "com.imangi.", "com.halfbrick.", "com.devsisters.", "com.wb.goog.", "com.fungames.", "com.igg."};

    public static final class App {
        public boolean game;
        public String label;
        public String pkg;
    }

    private Games() {
    }

    private static boolean looksLikeGame(ApplicationInfo applicationInfo) {
        if (applicationInfo.category == 0 || (applicationInfo.flags & 33554432) != 0) {
            return true;
        }
        for (String str : KNOWN) {
            if (applicationInfo.packageName.startsWith(str)) {
                return true;
            }
        }
        return false;
    }

    public static List<App> scan(Context context, boolean z) {
        PackageManager packageManager = context.getPackageManager();
        final Set<String> setGames = Prefs.games(context);
        ArrayList arrayList = new ArrayList();
        for (ApplicationInfo applicationInfo : packageManager.getInstalledApplications(0)) {
            String str = applicationInfo.packageName;
            if (!str.equals(context.getPackageName()) && packageManager.getLaunchIntentForPackage(str) != null) {
                boolean z2 = (applicationInfo.flags & 1) != 0;
                boolean z3 = (applicationInfo.flags & 128) != 0;
                if (!z2 || z3) {
                    boolean zLooksLikeGame = looksLikeGame(applicationInfo);
                    if (zLooksLikeGame || z) {
                        App app = new App();
                        app.pkg = str;
                        app.game = zLooksLikeGame;
                        app.label = String.valueOf(packageManager.getApplicationLabel(applicationInfo));
                        arrayList.add(app);
                    }
                }
            }
        }
        Collections.sort(arrayList, new Comparator<App>() { // from class: com.x4d.magisk.Games.1
            @Override // java.util.Comparator
            public int compare(App app2, App app3) {
                boolean zContains = setGames.contains(app2.pkg);
                if (zContains != setGames.contains(app3.pkg)) {
                    return zContains ? -1 : 1;
                }
                if (app2.game != app3.game) {
                    return !app2.game ? 1 : -1;
                }
                return app2.label.compareToIgnoreCase(app3.label);
            }
        });
        return arrayList;
    }
}
