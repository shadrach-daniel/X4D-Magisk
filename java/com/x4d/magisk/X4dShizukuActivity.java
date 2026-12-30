package com.x4d.magisk;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.database.Cursor;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.provider.DocumentsContract;
import android.view.View;
import android.widget.Button;
import android.widget.CompoundButton;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.Switch;
import android.widget.TextView;
import android.widget.Toast;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.ArrayList;
import moe.shizuku.server.IShizukuService;
import rikka.shizuku.Shizuku;

/* JADX INFO: loaded from: classes12.dex */
public class X4dShizukuActivity extends Activity {
    private static final int ALLOWED = 2;
    private static final int DENIED = 4;
    private static final int MASK = 6;
    private static final String PERMISSION = "moe.shizuku.manager.permission.API_V23";
    private static final int PICK = 7302;
    private LinearLayout apps;
    private volatile boolean busy;
    private TextView status;
    private boolean wasRunning;
    private final Handler ui = new Handler(Looper.getMainLooper());
    private final Runnable tick = new Runnable() { // from class: com.x4d.magisk.X4dShizukuActivity.1
        @Override // java.lang.Runnable
        public void run() {
            X4dShizukuActivity.this.refresh();
            X4dShizukuActivity.this.ui.postDelayed(this, 2000L);
        }
    };

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        int iDp = UI.dp(this, 20.0f);
        linearLayout.setPadding(iDp, iDp, iDp, iDp);
        linearLayout.addView(text("Shizuku (built in)", 22));
        TextView textViewText = text("Checking...", 14);
        this.status = textViewText;
        linearLayout.addView(textViewText);
        linearLayout.addView(button("Start", new View.OnClickListener() { // from class: com.x4d.magisk.X4dShizukuActivity.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                X4dShizukuActivity.this.start();
            }
        }));
        linearLayout.addView(button("Stop", new View.OnClickListener() { // from class: com.x4d.magisk.X4dShizukuActivity.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                X4dShizukuActivity.this.stop();
            }
        }));
        linearLayout.addView(button("Pair local ADB", new View.OnClickListener() { // from class: com.x4d.magisk.X4dShizukuActivity.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                X4dShizukuActivity.this.startActivity(new Intent(X4dShizukuActivity.this, (Class<?>) AdbActivity.class));
            }
        }));
        linearLayout.addView(button("Show log", new View.OnClickListener() { // from class: com.x4d.magisk.X4dShizukuActivity.5
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                X4dShizukuActivity.this.showLog();
            }
        }));
        linearLayout.addView(button("Export rish files", new View.OnClickListener() { // from class: com.x4d.magisk.X4dShizukuActivity.6
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                try {
                    X4dShizukuActivity.this.startActivityForResult(new Intent("android.intent.action.OPEN_DOCUMENT_TREE"), X4dShizukuActivity.PICK);
                } catch (Throwable unused) {
                    X4dShizukuActivity.this.toast("No folder picker on this phone.");
                }
            }
        }));
        X4dBridge.addRow(this, linearLayout);
        linearLayout.addView(text("rish: copy both files into your terminal app's home folder, then run  RISH_APPLICATION_ID=com.termux sh rish  (use your terminal's package name).", 12));
        linearLayout.addView(text("Allowed apps", 18));
        LinearLayout linearLayout2 = new LinearLayout(this);
        this.apps = linearLayout2;
        linearLayout2.setOrientation(1);
        linearLayout.addView(this.apps);
        ScrollView scrollView = new ScrollView(this);
        scrollView.setFitsSystemWindows(true);
        scrollView.setBackgroundColor(UI.DARK_BG);
        scrollView.addView(linearLayout);
        setContentView(scrollView);
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        this.wasRunning = false;
        this.ui.post(this.tick);
    }

    @Override // android.app.Activity
    protected void onPause() {
        this.ui.removeCallbacks(this.tick);
        super.onPause();
    }

    private TextView text(String str, int i) {
        TextView textView = new TextView(this);
        textView.setText(str);
        textView.setTextSize(i);
        textView.setTextColor(-1);
        textView.setPadding(0, UI.dp(this, 8.0f), 0, UI.dp(this, 8.0f));
        return textView;
    }

    private Button button(String str, View.OnClickListener onClickListener) {
        Button button = new Button(this);
        button.setText(str);
        button.setOnClickListener(onClickListener);
        return button;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void toast(String str) {
        Toast.makeText(this, str, 1).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public IShizukuService service() {
        return IShizukuService.Stub.asInterface(Shizuku.getBinder());
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r0v1, types: [java.lang.CharSequence] */
    /* JADX WARN: Type inference failed for: r0v6, types: [android.widget.TextView] */
    /* JADX WARN: Type inference failed for: r1v1, types: [android.widget.TextView] */
    /*  JADX ERROR: JadxRuntimeException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Can't find top splitter block for handler:B:24:0x0044
        	at jadx.core.utils.BlockUtils.getTopSplitterForHandler(BlockUtils.java:1478)
        	at jadx.core.dex.visitors.regions.maker.ExcHandlersRegionMaker.collectHandlerRegions(ExcHandlersRegionMaker.java:53)
        	at jadx.core.dex.visitors.regions.maker.ExcHandlersRegionMaker.process(ExcHandlersRegionMaker.java:38)
        	at jadx.core.dex.visitors.regions.RegionMakerVisitor.visit(RegionMakerVisitor.java:27)
        */
    public void refresh() {
        /*
            r8 = this;
            java.lang.String r0 = "Stopped"
            java.lang.String r1 = "Running ("
            r2 = 0
            boolean r3 = rikka.shizuku.Shizuku.pingBinder()     // Catch: java.lang.Throwable -> L43
            if (r3 == 0) goto L39
            android.widget.TextView r4 = r8.status     // Catch: java.lang.Throwable -> L44
            int r5 = rikka.shizuku.Shizuku.getUid()     // Catch: java.lang.Throwable -> L44
            if (r5 != 0) goto L16
            java.lang.String r5 = "root"
            goto L18
        L16:
            java.lang.String r5 = "ADB"
        L18:
            int r6 = rikka.shizuku.Shizuku.getVersion()     // Catch: java.lang.Throwable -> L44
            java.lang.StringBuilder r7 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> L44
            r7.<init>(r1)     // Catch: java.lang.Throwable -> L44
            r7.append(r5)     // Catch: java.lang.Throwable -> L44
            java.lang.String r1 = ", API "
            r7.append(r1)     // Catch: java.lang.Throwable -> L44
            r7.append(r6)     // Catch: java.lang.Throwable -> L44
            java.lang.String r1 = ")"
            r7.append(r1)     // Catch: java.lang.Throwable -> L44
            java.lang.String r1 = r7.toString()     // Catch: java.lang.Throwable -> L44
            r4.setText(r1)     // Catch: java.lang.Throwable -> L44
            goto L49
        L39:
            boolean r1 = r8.busy     // Catch: java.lang.Throwable -> L44
            if (r1 != 0) goto L49
            android.widget.TextView r1 = r8.status     // Catch: java.lang.Throwable -> L44
            r1.setText(r0)     // Catch: java.lang.Throwable -> L44
            goto L49
        L43:
            r3 = r2
        L44:
            android.widget.TextView r1 = r8.status
            r1.setText(r0)
        L49:
            android.content.pm.PackageManager r0 = r8.getPackageManager()     // Catch: android.content.pm.PackageManager.NameNotFoundException -> L59
            java.lang.String r1 = "moe.shizuku.privileged.api"
            com.x4d.magisk.X4dBridge.realShizuku(r0, r1, r2)     // Catch: android.content.pm.PackageManager.NameNotFoundException -> L59
            android.widget.TextView r0 = r8.status     // Catch: android.content.pm.PackageManager.NameNotFoundException -> L59
            java.lang.String r1 = "\nThe original Shizuku app is still installed. Uninstall it, then tap Start."
            r0.append(r1)     // Catch: android.content.pm.PackageManager.NameNotFoundException -> L59
        L59:
            boolean r0 = r8.wasRunning
            if (r3 != r0) goto L65
            android.widget.LinearLayout r0 = r8.apps
            int r0 = r0.getChildCount()
            if (r0 != 0) goto L6a
        L65:
            r8.wasRunning = r3
            r8.list(r3)
        L6a:
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: com.x4d.magisk.X4dShizukuActivity.refresh():void");
    }

    private void list(boolean z) {
        final int i;
        boolean zEquals;
        this.apps.removeAllViews();
        if (!z) {
            this.apps.addView(text("Start Shizuku to see and change allowed apps.", 13));
            return;
        }
        PackageManager packageManager = getPackageManager();
        ArrayList arrayList = new ArrayList();
        for (PackageInfo packageInfo : packageManager.getInstalledPackages(4096)) {
            if (packageInfo.applicationInfo != null && !packageInfo.packageName.equals(getPackageName()) && (i = packageInfo.applicationInfo.uid) >= 10000 && !arrayList.contains(Integer.valueOf(i))) {
                if (packageInfo.requestedPermissions != null) {
                    zEquals = false;
                    for (String str : packageInfo.requestedPermissions) {
                        zEquals |= "moe.shizuku.manager.permission.API_V23".equals(str);
                    }
                } else {
                    zEquals = false;
                }
                try {
                    int flagsForUid = service().getFlagsForUid(i, 6);
                    if (zEquals || flagsForUid != 0) {
                        arrayList.add(Integer.valueOf(i));
                        Switch r7 = new Switch(this);
                        r7.setText(String.valueOf(packageInfo.applicationInfo.loadLabel(packageManager)) + "\n" + packageInfo.packageName);
                        r7.setTextColor(-1);
                        r7.setPadding(0, UI.dp(this, 10.0f), 0, UI.dp(this, 10.0f));
                        r7.setChecked((flagsForUid & 2) != 0);
                        r7.setFilterTouchesWhenObscured(true);
                        r7.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.x4d.magisk.X4dShizukuActivity.7
                            @Override // android.widget.CompoundButton.OnCheckedChangeListener
                            public void onCheckedChanged(CompoundButton compoundButton, boolean z2) {
                                try {
                                    X4dShizukuActivity.this.service().updateFlagsForUid(i, 6, z2 ? 2 : 4);
                                } catch (Throwable th) {
                                    X4dShizukuActivity.this.toast("Could not change it: " + th.getMessage());
                                }
                            }
                        });
                        this.apps.addView(r7);
                    }
                } catch (Throwable unused) {
                }
            }
        }
        if (arrayList.isEmpty()) {
            this.apps.addView(text("No app has asked for Shizuku yet.", 13));
        }
    }

    private void prefOff(boolean z) {
        getSharedPreferences("ladb", 0).edit().putBoolean("shizukuOff", z).commit();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Type inference failed for: r0v4, types: [com.x4d.magisk.X4dShizukuActivity$8] */
    public void start() {
        if (this.busy) {
            return;
        }
        this.busy = true;
        prefOff(false);
        this.status.setText("Starting...");
        new Thread() { // from class: com.x4d.magisk.X4dShizukuActivity.8
            @Override // java.lang.Thread, java.lang.Runnable
            public void run() {
                final String str;
                try {
                    str = (Shizuku.pingBinder() || X4dShz.start(X4dShizukuActivity.this)) ? null : "Needs root or local ADB. Turn on Wireless debugging, then tap Pair local ADB.";
                } catch (Throwable th) {
                    str = "Start failed: " + th.getMessage();
                }
                X4dShizukuActivity.this.ui.post(new Runnable() { // from class: com.x4d.magisk.X4dShizukuActivity.8.1
                    @Override // java.lang.Runnable
                    public void run() {
                        X4dShizukuActivity.this.busy = false;
                        if (str != null) {
                            X4dShizukuActivity.this.toast(str);
                        }
                    }
                });
            }
        }.start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void stop() {
        prefOff(true);
        try {
            if (Shizuku.pingBinder()) {
                service().exit();
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Type inference failed for: r0v1, types: [com.x4d.magisk.X4dShizukuActivity$9] */
    public void showLog() {
        toast("Collecting...");
        new Thread() { // from class: com.x4d.magisk.X4dShizukuActivity.9
            @Override // java.lang.Thread, java.lang.Runnable
            public void run() {
                final String strReport = X4dShizukuActivity.this.report();
                X4dShizukuActivity.this.ui.post(new Runnable() { // from class: com.x4d.magisk.X4dShizukuActivity.9.1
                    @Override // java.lang.Runnable
                    public void run() {
                        X4dShizukuActivity.this.present(strReport);
                    }
                });
            }
        }.start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String report() {
        StringBuilder sb = new StringBuilder("Android ");
        sb.append(Build.VERSION.RELEASE);
        sb.append(" (API ");
        sb.append(Build.VERSION.SDK_INT);
        sb.append("), ");
        sb.append(Build.MANUFACTURER);
        sb.append(' ');
        sb.append(Build.MODEL);
        sb.append("\npaired=");
        boolean z = getSharedPreferences("ladb", 0).getBoolean("paired", false);
        sb.append(z);
        sb.append(" ladbOff=");
        sb.append(ConnCard.ladbOff());
        sb.append(" shizukuOff=");
        sb.append(X4dShz.off(this));
        sb.append('\n');
        try {
            sb.append("binder=");
            sb.append(Shizuku.pingBinder());
            sb.append('\n');
        } catch (Throwable th) {
            sb.append("binder error: ");
            sb.append(th);
            sb.append('\n');
        }
        sb.append("--- apps that ask for Shizuku\n");
        int i = 0;
        for (PackageInfo packageInfo : getPackageManager().getInstalledPackages(4096)) {
            if (packageInfo.requestedPermissions != null && !packageInfo.packageName.equals(getPackageName())) {
                for (String str : packageInfo.requestedPermissions) {
                    if ("moe.shizuku.manager.permission.API_V23".equals(str)) {
                        sb.append(packageInfo.packageName);
                        sb.append('\n');
                        i++;
                        break;
                    }
                }
            }
        }
        if (i == 0) {
            sb.append("(none)\n");
        }
        try {
            if (RootShell.probeBlocking()) {
                sb.append("via root\n");
                sb.append(RootShell.run("D=/data/local/tmp/x4d$(id -u); id; echo pid=$(pidof shizuku_server); ls -l $D; echo '--- server.log'; tail -n 60 $D/server.log; P=$(pidof shizuku_server); echo '--- server'; [ -n \"$P\" ] && logcat -d --pid=$P 2>/dev/null | tail -n 200; echo '--- clients'; logcat -d -t 4000 2>/dev/null | grep -E 'ShizukuProvider|ShizukuApplication|AndroidRuntime|X4dShizuku|ShizukuAsk|process is bad' | grep -v adbd | tail -n 60"));
            } else if (z && !ConnCard.ladbOff() && Adb.connect()) {
                sb.append("via local ADB\n");
                sb.append(Adb.shell("D=/data/local/tmp/x4d$(id -u); id; echo pid=$(pidof shizuku_server); ls -l $D; echo '--- server.log'; tail -n 60 $D/server.log; P=$(pidof shizuku_server); echo '--- server'; [ -n \"$P\" ] && logcat -d --pid=$P 2>/dev/null | tail -n 200; echo '--- clients'; logcat -d -t 4000 2>/dev/null | grep -E 'ShizukuProvider|ShizukuApplication|AndroidRuntime|X4dShizuku|ShizukuAsk|process is bad' | grep -v adbd | tail -n 60"));
            } else if (Shizuku.pingBinder()) {
                sb.append("via Shizuku\n");
                sb.append(ShizukuHelper.exec("D=/data/local/tmp/x4d$(id -u); id; echo pid=$(pidof shizuku_server); ls -l $D; echo '--- server.log'; tail -n 60 $D/server.log; P=$(pidof shizuku_server); echo '--- server'; [ -n \"$P\" ] && logcat -d --pid=$P 2>/dev/null | tail -n 200; echo '--- clients'; logcat -d -t 4000 2>/dev/null | grep -E 'ShizukuProvider|ShizukuApplication|AndroidRuntime|X4dShizuku|ShizukuAsk|process is bad' | grep -v adbd | tail -n 60"));
            } else {
                sb.append("No shell available: no root and local ADB is not connected.\nADB says: ");
                sb.append(Adb.last);
            }
        } catch (Throwable th2) {
            sb.append("Could not collect: ");
            sb.append(th2);
        }
        return sb.toString();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void present(final String str) {
        if (isFinishing() || isDestroyed()) {
            return;
        }
        TextView textView = new TextView(this);
        textView.setText(str);
        textView.setTextSize(11.0f);
        textView.setTextIsSelectable(true);
        int iDp = UI.dp(this, 16.0f);
        textView.setPadding(iDp, iDp, iDp, iDp);
        ScrollView scrollView = new ScrollView(this);
        scrollView.addView(textView);
        new AlertDialog.Builder(this).setTitle("Shizuku log").setView(scrollView).setPositiveButton("Copy", new DialogInterface.OnClickListener() { // from class: com.x4d.magisk.X4dShizukuActivity.10
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                ((ClipboardManager) X4dShizukuActivity.this.getSystemService("clipboard")).setPrimaryClip(ClipData.newPlainText("X4D Shizuku log", str));
                X4dShizukuActivity.this.toast("Copied");
            }
        }).setNegativeButton("Close", (DialogInterface.OnClickListener) null).show();
    }

    @Override // android.app.Activity
    protected void onActivityResult(int i, int i2, Intent intent) {
        if (i == PICK && i2 == -1 && intent != null) {
            Uri data = intent.getData();
            try {
                String treeDocumentId = DocumentsContract.getTreeDocumentId(data);
                Uri uriBuildDocumentUriUsingTree = DocumentsContract.buildDocumentUriUsingTree(data, treeDocumentId);
                Cursor cursorQuery = getContentResolver().query(DocumentsContract.buildChildDocumentsUriUsingTree(data, treeDocumentId), new String[]{"document_id", "_display_name"}, null, null, null);
                if (cursorQuery != null) {
                    while (cursorQuery.moveToNext()) {
                        String string = cursorQuery.getString(1);
                        if ("rish".equals(string) || "rish_shizuku.dex".equals(string)) {
                            DocumentsContract.deleteDocument(getContentResolver(), DocumentsContract.buildDocumentUriUsingTree(data, cursorQuery.getString(0)));
                        }
                    }
                    cursorQuery.close();
                }
                String[] strArr = {"rish", "rish_shizuku.dex"};
                for (int i3 = 0; i3 < 2; i3++) {
                    String str = strArr[i3];
                    Uri uriCreateDocument = DocumentsContract.createDocument(getContentResolver(), uriBuildDocumentUriUsingTree, "application/octet-stream", str);
                    InputStream inputStreamOpen = getAssets().open(str);
                    OutputStream outputStreamOpenOutputStream = getContentResolver().openOutputStream(uriCreateDocument);
                    byte[] bArr = new byte[65536];
                    while (true) {
                        int i4 = inputStreamOpen.read(bArr);
                        if (i4 > 0) {
                            outputStreamOpenOutputStream.write(bArr, 0, i4);
                        }
                    }
                    outputStreamOpenOutputStream.close();
                    inputStreamOpen.close();
                }
                toast("Exported rish and rish_shizuku.dex");
            } catch (Throwable th) {
                toast("Export failed: " + th.getMessage());
            }
        }
    }
}
