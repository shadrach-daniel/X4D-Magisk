package com.x4d.magisk;

import android.content.ComponentName;
import android.content.Context;
import android.graphics.drawable.Icon;
import android.os.Build;
import android.service.quicksettings.Tile;
import android.service.quicksettings.TileService;

/* JADX INFO: loaded from: classes4.dex */
public abstract class QTile extends TileService {
    static final String[] TILES = {"TileMaster", "TileManual", "TileOvl", "TileSaver", "TileRam", "TileDeep", "TileJunk"};

    abstract String key();

    static void refreshAll(Context context) {
        for (String str : TILES) {
            try {
                TileService.requestListeningState(context, new ComponentName(context.getPackageName(), "com.x4d.magisk." + str));
            } catch (Throwable th) {
            }
        }
    }

    @Override // android.service.quicksettings.TileService
    public void onStartListening() {
        update();
    }

    @Override // android.service.quicksettings.TileService
    public void onTileAdded() {
        update();
    }

    @Override // android.service.quicksettings.TileService
    public void onClick() {
        String strKey = key();
        if (QuickActions.anyBusy()) {
            update();
        } else {
            QuickActions.runAsync(getApplicationContext(), strKey, null);
        }
    }

    void update() {
        String str;
        try {
            Tile qsTile = getQsTile();
            if (qsTile != null) {
                String strKey = key();
                boolean zIsToggle = QuickActions.isToggle(strKey);
                boolean zState = zIsToggle ? QuickActions.state(this, strKey) : QuickActions.busy(strKey);
                qsTile.setLabel(QuickActions.label(strKey));
                qsTile.setState(zState ? 2 : 1);
                int identifier = getResources().getIdentifier(QuickActions.icon(strKey), "drawable", getPackageName());
                if (identifier != 0) {
                    qsTile.setIcon(Icon.createWithResource(this, identifier));
                }
                if (Build.VERSION.SDK_INT >= 29) {
                    if (QuickActions.busy(strKey)) {
                        str = "Working…";
                    } else if (zIsToggle) {
                        str = zState ? "On" : "Off";
                    } else if ("ram".equals(strKey)) {
                        str = Boost.ramFreePct(this) + "% free";
                    } else {
                        str = "Tap to clean";
                    }
                    qsTile.setSubtitle(str);
                }
                qsTile.updateTile();
            }
        } catch (Throwable th) {
        }
    }
}
