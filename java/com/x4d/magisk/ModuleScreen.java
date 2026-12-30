package com.x4d.magisk;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.database.Cursor;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.Date;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/* JADX INFO: loaded from: classes.dex */
public class ModuleScreen extends FrameLayout {
    private static final int AMBER = -14249;
    private static final int BAR = -14671840;
    private static final int BG = -15790321;
    private static final int BLUE = -12615733;
    private static final int CARD = -15263977;
    static final String DIR = "/storage/emulated/0/mtcapsule-watchdog-module";
    private static final int FAB = -13948117;
    private static final int MAX_BYTES = 4194304;
    public static final int PICK = 4242;
    private final Activity act;
    private boolean busy;
    private boolean closed;
    private final LinearLayout list;
    private boolean needAccess;
    private final Runnable onClose;
    private final ExecutorService pool;
    private List<Script> scripts;
    private final Handler ui;

    private interface Task {
        String run() throws Exception;
    }

    private static final class Script {
        String name;
        String path;
        boolean running;
        long size;
        long time;

        private Script() {
        }
    }

    public ModuleScreen(Activity activity, Runnable runnable) {
        super(activity);
        this.ui = new Handler(Looper.getMainLooper());
        this.pool = Executors.newFixedThreadPool(2);
        this.closed = false;
        this.busy = false;
        this.needAccess = false;
        this.scripts = new ArrayList();
        this.act = activity;
        this.onClose = runnable;
        setClickable(true);
        setBackgroundColor(BG);
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(1);
        addView(linearLayout, new FrameLayout.LayoutParams(-1, -1));
        LinearLayout linearLayout2 = new LinearLayout(activity);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.setBackgroundColor(BAR);
        linearLayout2.setPadding(dp(8.0f), dp(4.0f), dp(8.0f), dp(4.0f));
        Icon icon = new Icon(activity, 0, -419430401);
        icon.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.ModuleScreen.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ModuleScreen.this.close();
            }
        });
        linearLayout2.addView(icon, new LinearLayout.LayoutParams(dp(48.0f), dp(48.0f)));
        TextView textView = new TextView(activity);
        textView.setText("Manager Files");
        textView.setTextSize(20.0f);
        textView.setTextColor(-419430401);
        textView.setTypeface(Typeface.DEFAULT_BOLD);
        textView.setGravity(16);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams.setMargins(dp(6.0f), 0, 0, 0);
        linearLayout2.addView(textView, layoutParams);
        Icon icon2 = new Icon(activity, 1, -419430401);
        icon2.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.ModuleScreen.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ModuleScreen.this.askDeleteAll();
            }
        });
        linearLayout2.addView(icon2, new LinearLayout.LayoutParams(dp(44.0f), dp(44.0f)));
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(-1, dp(58.0f)));
        ScrollView scrollView = new ScrollView(activity);
        scrollView.setVerticalScrollBarEnabled(false);
        scrollView.setOverScrollMode(2);
        LinearLayout linearLayout3 = new LinearLayout(activity);
        this.list = linearLayout3;
        linearLayout3.setOrientation(1);
        linearLayout3.setPadding(dp(13.0f), dp(12.0f), dp(13.0f), dp(120.0f));
        scrollView.addView(linearLayout3, new FrameLayout.LayoutParams(-1, -2));
        linearLayout.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        Icon icon3 = new Icon(activity, 2, -1);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(dp(16.0f));
        gradientDrawable.setColor(FAB);
        icon3.setBackground(gradientDrawable);
        icon3.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.ModuleScreen.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ModuleScreen.this.startPick();
            }
        });
        FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(dp(56.0f), dp(56.0f), 83);
        layoutParams2.setMargins(dp(22.0f), 0, 0, dp(36.0f));
        addView(icon3, layoutParams2);
        setAlpha(0.0f);
        setTranslationY(dp(40.0f));
        animate().alpha(1.0f).translationY(0.0f).setDuration(420L).setInterpolator(UI.SPRING).start();
        load();
    }

    private int dp(float f) {
        return UI.dp(this.act, f);
    }

    public boolean isClosed() {
        return this.closed;
    }

    public void close() {
        if (this.closed) {
            return;
        }
        this.closed = true;
        this.pool.shutdownNow();
        animate().alpha(0.0f).translationY(dp(40.0f)).setDuration(240L).withEndAction(new Runnable() { // from class: com.x4d.magisk.ModuleScreen.4
            @Override // java.lang.Runnable
            public void run() {
                if (ModuleScreen.this.onClose != null) {
                    ModuleScreen.this.onClose.run();
                }
            }
        }).start();
    }

    @Override // android.view.View
    public void onWindowFocusChanged(boolean z) {
        super.onWindowFocusChanged(z);
        if (!z || !this.needAccess || this.closed || this.busy) {
            return;
        }
        load();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void toast(String str) {
        Toast.makeText(this.act, str, 1).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public TextView info(String str) {
        TextView textView = new TextView(this.act);
        textView.setText(str);
        textView.setTextColor(-1711276033);
        textView.setTextSize(14.0f);
        textView.setLineSpacing(dp(2.0f), 1.0f);
        textView.setPadding(dp(8.0f), dp(20.0f), dp(8.0f), 0);
        return textView;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void load() {
        if (this.closed) {
            return;
        }
        this.list.removeAllViews();
        this.list.addView(info("Loading…"));
        try {
            this.pool.execute(new Runnable() { // from class: com.x4d.magisk.ModuleScreen.5
                @Override // java.lang.Runnable
                public void run() {
                    final String str;
                    final ArrayList arrayList = new ArrayList();
                    final boolean z = true;
                    try {
                        if (Build.VERSION.SDK_INT < 30 || Environment.isExternalStorageManager()) {
                            ModuleScreen.this.scan(arrayList);
                        } else {
                            z = false;
                        }
                        str = null;
                    } catch (Throwable unused) {
                        str = "Couldn't read /storage/emulated/0/mtcapsule-watchdog-module.";
                    }
                    if (!arrayList.isEmpty()) {
                        ModuleScreen.this.markRunning(arrayList);
                    }
                    ModuleScreen.this.ui.post(new Runnable() { // from class: com.x4d.magisk.ModuleScreen.5.1
                        @Override // java.lang.Runnable
                        public void run() {
                            if (ModuleScreen.this.closed) {
                                return;
                            }
                            ModuleScreen.this.needAccess = !z;
                            ModuleScreen.this.scripts = arrayList;
                            ModuleScreen.this.list.removeAllViews();
                            if (!z) {
                                ModuleScreen.this.showAccessPrompt();
                            } else if (str != null) {
                                ModuleScreen.this.list.addView(ModuleScreen.this.info(str));
                            } else {
                                ModuleScreen.this.fill();
                            }
                        }
                    });
                }
            });
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean safeName(String str) {
        return str != null && str.length() > 3 && str.length() <= 80 && str.matches("[A-Za-z0-9._-]+") && !str.startsWith(".") && str.toLowerCase(Locale.US).endsWith(".sh");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void scan(List<Script> list) throws Exception {
        File file = new File(DIR);
        if (!file.exists()) {
            file.mkdirs();
        }
        File[] fileArrListFiles = file.listFiles();
        if (fileArrListFiles == null) {
            throw new Exception("no access");
        }
        Arrays.sort(fileArrListFiles, new Comparator<File>() { // from class: com.x4d.magisk.ModuleScreen.6
            @Override // java.util.Comparator
            public int compare(File file2, File file3) {
                return file2.getName().compareToIgnoreCase(file3.getName());
            }
        });
        for (File file2 : fileArrListFiles) {
            if (file2.isFile() && A11yCard.visible(file2.getName())) {
                Script script = new Script();
                script.name = file2.getName();
                script.path = file2.getAbsolutePath();
                script.size = file2.length();
                script.time = file2.lastModified();
                list.add(script);
            }
        }
        ScriptUi.filter(this, list);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void markRunning(List<Script> list) {
        Set<String> setRunningPaths = ScriptRunner.runningPaths();
        for (Script script : list) {
            script.running = setRunningPaths.contains(script.path);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showAccessPrompt() {
        TextView textViewInfo = info("X4D needs \"All files access\" to read and save scripts in /storage/emulated/0/mtcapsule-watchdog-module/.\n\nTap here to allow it, then come back.");
        textViewInfo.setTextColor(-14249);
        textViewInfo.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.ModuleScreen.7
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                try {
                    try {
                        ModuleScreen.this.act.startActivity(new Intent("android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION", Uri.parse("package:" + ModuleScreen.this.act.getPackageName())));
                    } catch (Throwable unused) {
                        ModuleScreen.this.act.startActivity(new Intent("android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"));
                    }
                } catch (Throwable unused2) {
                    ModuleScreen.this.toast("Open Settings > Apps > X4D > Permissions and allow All files access.");
                }
            }
        });
        this.list.addView(textViewInfo);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void fill() {
        A11yCard.add(this.act, this.list);
        if (this.scripts.isEmpty()) {
            this.list.addView(info("No scripts yet.\nTap the button at the bottom to add a .sh file."));
            return;
        }
        for (Script script : this.scripts) {
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.setMargins(0, 0, 0, dp(8.0f));
            this.list.addView(makeRow(script), layoutParams);
        }
    }

    private static String fmtSize(long j) {
        if (j < 1024) {
            return j + " B";
        }
        double d = j / 1024.0d;
        if (d < 1024.0d) {
            return String.format(Locale.US, "%.1f KB", Double.valueOf(d));
        }
        return String.format(Locale.US, "%.1f MB", Double.valueOf(d / 1024.0d));
    }

    private static String fmtTime(long j) {
        return "🕒 " + new SimpleDateFormat("dd-MMM-yyyy • HH:mm:ss", Locale.US).format(new Date(j));
    }

    private LinearLayout kv(String str, String str2) {
        LinearLayout linearLayout = new LinearLayout(this.act);
        linearLayout.setOrientation(0);
        TextView textView = new TextView(this.act);
        textView.setText(str);
        textView.setTextSize(11.0f);
        textView.setTextColor(-1711276033);
        linearLayout.addView(textView, new LinearLayout.LayoutParams(-2, -2));
        TextView textView2 = new TextView(this.act);
        textView2.setText(str2);
        textView2.setTextSize(11.0f);
        textView2.setTextColor(-1711276033);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.setMargins(dp(6.0f), 0, 0, 0);
        linearLayout.addView(textView2, layoutParams);
        return linearLayout;
    }

    private View makeRow(final Script script) {
        LinearLayout linearLayout = new LinearLayout(this.act);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(13.0f), dp(12.0f), dp(8.0f), dp(6.0f));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(dp(8.0f));
        gradientDrawable.setColor(CARD);
        linearLayout.setBackground(gradientDrawable);
        LinearLayout linearLayout2 = new LinearLayout(this.act);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        TextView textView = new TextView(this.act);
        textView.setText(script.name);
        textView.setTextSize(14.0f);
        textView.setTextColor(-419430401);
        textView.setTypeface(Typeface.DEFAULT_BOLD);
        textView.setSingleLine(true);
        textView.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout2.addView(textView, new LinearLayout.LayoutParams(0, -2, 1.0f));
        final Toggle toggle = new Toggle(this.act, BLUE);
        toggle.setChecked(script.running, false);
        toggle.setListener(new Toggle.Listener() { // from class: com.x4d.magisk.ModuleScreen.8
            @Override // com.x4d.magisk.Toggle.Listener
            public void onChanged(boolean z) {
                ModuleScreen.this.onSwitch(script, toggle, z);
            }
        });
        linearLayout2.addView(toggle, new LinearLayout.LayoutParams(-2, -2));
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(-1, -2));
        linearLayout.addView(kv("Size", fmtSize(script.size)));
        linearLayout.addView(kv("Patch", "/storage/emulated/0/mtcapsule-watchdog-module/"));
        linearLayout.addView(kv("Time Installed", fmtTime(script.time)));
        View view = new View(this.act);
        view.setBackgroundColor(352321535);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, Math.max(1, dp(1.0f)));
        layoutParams.setMargins(0, dp(10.0f), dp(5.0f), 0);
        linearLayout.addView(view, layoutParams);
        LinearLayout linearLayout3 = new LinearLayout(this.act);
        linearLayout3.setOrientation(0);
        linearLayout3.setGravity(5);
        ScriptUi.addLog(this, linearLayout3, script);
        Icon icon = new Icon(this.act, 1, BLUE);
        icon.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.ModuleScreen.9
            @Override // android.view.View.OnClickListener
            public void onClick(View view2) {
                ModuleScreen.this.askDelete(script);
            }
        });
        linearLayout3.addView(icon, new LinearLayout.LayoutParams(dp(44.0f), dp(44.0f)));
        linearLayout.addView(linearLayout3, new LinearLayout.LayoutParams(-1, -2));
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onSwitch(final Script script, Toggle toggle, final boolean z) {
        if (this.busy) {
            toggle.setChecked(!z, true);
            toast("One moment…");
        } else {
            Prefs.setBool(this.act.getApplicationContext(), ScriptRunner.key(script.name), z);
            runTask(new Task() { // from class: com.x4d.magisk.ModuleScreen.10
                @Override // com.x4d.magisk.ModuleScreen.Task
                public String run() throws Exception {
                    return z ? ScriptRunner.start(script.path, script.name) : ScriptRunner.stop(script.path, script.name);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void deleteOne(Script script) throws Exception {
        try {
            ScriptRunner.stop(script.path, script.name);
        } catch (Throwable unused) {
        }
        File file = new File(script.path);
        file.delete();
        Prefs.setBool(this.act.getApplicationContext(), ScriptRunner.key(script.name), false);
        if (file.exists()) {
            throw new Exception("Couldn't delete " + script.name + ".");
        }
    }

    private AlertDialog.Builder dialog() {
        return new AlertDialog.Builder(this.act, android.R.style.Theme.DeviceDefault.Dialog.Alert);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void askDelete(final Script script) {
        AlertDialog.Builder message = dialog().setTitle("Remove " + script.name + "?").setMessage("Remove item: stops it and takes it off this list. The file stays.\n\nDelete file too: stops it and deletes the file from /storage/emulated/0/mtcapsule-watchdog-module/.");
        message.setNeutralButton("Remove item", new ScriptUi.Remove(this, script));
        message.setPositiveButton("Delete file too", new DialogInterface.OnClickListener() { // from class: com.x4d.magisk.ModuleScreen.11
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                ModuleScreen.this.runTask(new Task() { // from class: com.x4d.magisk.ModuleScreen.11.1
                    @Override // com.x4d.magisk.ModuleScreen.Task
                    public String run() throws Exception {
                        ModuleScreen.this.deleteOne(script);
                        return script.name + " deleted.";
                    }
                });
            }
        }).setNegativeButton("Cancel", (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void askDeleteAll() {
        if (this.scripts.isEmpty()) {
            toast("Nothing to delete.");
        } else {
            final ArrayList arrayList = new ArrayList(this.scripts);
            dialog().setTitle("Delete all " + arrayList.size() + " scripts?").setMessage("Running ones are stopped first. This can't be undone.").setPositiveButton("Delete all", new DialogInterface.OnClickListener() { // from class: com.x4d.magisk.ModuleScreen.12
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i) {
                    ModuleScreen.this.runTask(new Task() { // from class: com.x4d.magisk.ModuleScreen.12.1
                        @Override // com.x4d.magisk.ModuleScreen.Task
                        public String run() throws Exception {
                            Iterator it = arrayList.iterator();
                            int i2 = 0;
                            while (it.hasNext()) {
                                ModuleScreen.this.deleteOne((Script) it.next());
                                i2++;
                            }
                            return i2 + " deleted.";
                        }
                    });
                }
            }).setNegativeButton("Cancel", (DialogInterface.OnClickListener) null).show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void runTask(final Task task) {
        if (this.busy || this.closed) {
            return;
        }
        this.busy = true;
        try {
            this.pool.execute(new Runnable() { // from class: com.x4d.magisk.ModuleScreen.13
                @Override // java.lang.Runnable
                public void run() {
                    final String message;
                    try {
                        message = task.run();
                    } catch (Throwable th) {
                        message = th.getMessage() != null ? th.getMessage() : "Something went wrong.";
                    }
                    ModuleScreen.this.ui.post(new Runnable() { // from class: com.x4d.magisk.ModuleScreen.13.1
                        @Override // java.lang.Runnable
                        public void run() {
                            ModuleScreen.this.busy = false;
                            if (ModuleScreen.this.closed) {
                                return;
                            }
                            ModuleScreen.this.toast(message);
                            ModuleScreen.this.load();
                        }
                    });
                }
            });
        } catch (Throwable unused) {
            this.busy = false;
        }
    }

    public void startPick() {
        if (this.needAccess) {
            toast("Allow All files access first.");
            return;
        }
        Intent intent = new Intent("android.intent.action.OPEN_DOCUMENT");
        intent.addCategory("android.intent.category.OPENABLE");
        intent.setType("*/*");
        intent.putExtra("android.intent.extra.ALLOW_MULTIPLE", true);
        try {
            this.act.startActivityForResult(intent, PICK);
        } catch (Throwable unused) {
            toast("No file picker found on this phone.");
        }
    }

    public void onPicked(final List<Uri> list) {
        if (list == null || list.isEmpty() || this.busy || this.closed) {
            return;
        }
        final Context applicationContext = this.act.getApplicationContext();
        runTask(new Task() { // from class: com.x4d.magisk.ModuleScreen.14
            @Override // com.x4d.magisk.ModuleScreen.Task
            public String run() throws Exception {
                File file = new File(ModuleScreen.DIR);
                if (!file.exists()) {
                    file.mkdirs();
                }
                int i = 0;
                int i2 = 0;
                for (Uri uri : list) {
                    String strClean = ModuleScreen.clean(ModuleScreen.nameOf(applicationContext, uri));
                    if (ModuleScreen.safeName(strClean)) {
                        String strReplace = new String(ModuleScreen.readAll(applicationContext, uri), "UTF-8").replace("\r\n", "\n").replace("\r", "\n");
                        FileOutputStream fileOutputStream = new FileOutputStream(new File(file, strClean));
                        fileOutputStream.write(strReplace.getBytes("UTF-8"));
                        fileOutputStream.close();
                        i++;
                    } else {
                        i2++;
                    }
                }
                if (i == 0) {
                    return "Only .sh scripts can be added.";
                }
                return "Added " + i + (i == 1 ? " script." : " scripts.") + (i2 > 0 ? " Skipped " + i2 + " that weren't .sh." : "");
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String clean(String str) {
        if (str == null) {
            return "script.sh";
        }
        int iMax = Math.max(str.lastIndexOf(47), str.lastIndexOf(92));
        if (iMax >= 0) {
            str = str.substring(iMax + 1);
        }
        String strReplaceAll = str.replaceAll("[^A-Za-z0-9._-]", "_");
        while (strReplaceAll.startsWith(".")) {
            strReplaceAll = strReplaceAll.substring(1);
        }
        return strReplaceAll.length() == 0 ? "script.sh" : strReplaceAll;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:17:0x002f A[PHI: r0
      0x002f: PHI (r0v2 android.database.Cursor) = (r0v1 android.database.Cursor), (r0v3 android.database.Cursor) binds: [B:16:0x002d, B:14:0x002a] A[DONT_GENERATE, DONT_INLINE]] */
    public static String nameOf(Context context, Uri uri) {
        int columnIndex;
        String string;
        Cursor cursorQuery = null;
        try {
            cursorQuery = context.getContentResolver().query(uri, null, null, null, null);
            if (cursorQuery != null && cursorQuery.moveToFirst() && (columnIndex = cursorQuery.getColumnIndex("_display_name")) >= 0 && (string = cursorQuery.getString(columnIndex)) != null) {
                if (cursorQuery != null) {
                    cursorQuery.close();
                }
                return string;
            }
            if (cursorQuery != null) {
                cursorQuery.close();
            }
            String lastPathSegment = uri.getLastPathSegment();
            return lastPathSegment != null ? lastPathSegment : "script.sh";
        } catch (Throwable unused) {
            if (cursorQuery != null) {
                cursorQuery.close();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static byte[] readAll(Context context, Uri uri) throws Exception {
        InputStream inputStreamOpenInputStream = context.getContentResolver().openInputStream(uri);
        if (inputStreamOpenInputStream == null) {
            throw new Exception("Couldn't open one of the files.");
        }
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        byte[] bArr = new byte[16384];
        int i = 0;
        while (true) {
            int i2 = inputStreamOpenInputStream.read(bArr);
            if (i2 <= 0) {
                inputStreamOpenInputStream.close();
                return byteArrayOutputStream.toByteArray();
            }
            i += i2;
            if (i > MAX_BYTES) {
                inputStreamOpenInputStream.close();
                throw new Exception("That file is too big for a script.");
            }
            byteArrayOutputStream.write(bArr, 0, i2);
        }
    }

    static final class Icon extends View {
        static final int BACK = 0;
        static final int FILE_PLUS = 2;
        static final int TRASH = 1;
        private final Paint p;
        private final Path path;
        private final int type;

        Icon(Context context, int i, int i2) {
            super(context);
            Paint paint = new Paint(1);
            this.p = paint;
            this.path = new Path();
            this.type = i;
            paint.setColor(i2);
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeCap(Paint.Cap.ROUND);
            paint.setStrokeJoin(Paint.Join.ROUND);
            setClickable(true);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            float fMin = Math.min(width, height);
            float f = width / 2.0f;
            float f2 = height / 2.0f;
            this.p.setStrokeWidth(Math.max(2.0f, 0.07f * fMin));
            this.path.reset();
            int i = this.type;
            if (i == 0) {
                float f3 = 0.3f * fMin;
                float f4 = f - f3;
                canvas.drawLine(f + f3, f2, f4, f2, this.p);
                float f5 = f - (0.05f * f3);
                float f6 = f3 * 0.95f;
                this.path.moveTo(f5, f2 - f6);
                this.path.lineTo(f4, f2);
                this.path.lineTo(f5, f2 + f6);
                canvas.drawPath(this.path, this.p);
                return;
            }
            if (i == 1) {
                float f7 = fMin * 0.3f;
                float f8 = f7 * 1.1f;
                float f9 = f7 * 0.65f;
                float f10 = f2 - f9;
                canvas.drawLine(f - f8, f10, f + f8, f10, this.p);
                float f11 = 0.4f * f7;
                float f12 = f - f11;
                this.path.moveTo(f12, f10);
                float f13 = f2 - f8;
                this.path.lineTo(f12, f13);
                float f14 = f11 + f;
                this.path.lineTo(f14, f13);
                this.path.lineTo(f14, f10);
                canvas.drawPath(this.path, this.p);
                this.path.reset();
                float f15 = 0.8f * f7;
                this.path.moveTo(f - f15, f10);
                float f16 = f8 + f2;
                this.path.lineTo(f - f9, f16);
                this.path.lineTo(f9 + f, f16);
                this.path.lineTo(f15 + f, f10);
                canvas.drawPath(this.path, this.p);
                float f17 = 0.3f * f7;
                float f18 = f - f17;
                float f19 = f2 - (0.15f * f7);
                float f20 = f2 + (f7 * 0.7f);
                canvas.drawLine(f18, f19, f18, f20, this.p);
                float f21 = f + f17;
                canvas.drawLine(f21, f19, f21, f20, this.p);
                return;
            }
            float f22 = fMin * 0.3f;
            float f23 = f - (0.75f * f22);
            float f24 = 1.1f * f22;
            float f25 = f2 - f24;
            this.path.moveTo(f23, f25);
            float f26 = (0.25f * f22) + f;
            this.path.lineTo(f26, f25);
            float f27 = (0.85f * f22) + f;
            float f28 = f2 - (0.5f * f22);
            this.path.lineTo(f27, f28);
            float f29 = f24 + f2;
            this.path.lineTo(f27, f29);
            this.path.lineTo(f23, f29);
            this.path.close();
            canvas.drawPath(this.path, this.p);
            this.path.reset();
            this.path.moveTo(f26, f25);
            this.path.lineTo(f26, f28);
            this.path.lineTo(f27, f28);
            canvas.drawPath(this.path, this.p);
            float f30 = f + (0.05f * f22);
            float f31 = f2 + (0.4f * f22);
            float f32 = f22 * 0.45f;
            canvas.drawLine(f30, f31 - f32, f30, f31 + f32, this.p);
            canvas.drawLine(f30 - f32, f31, f30 + f32, f31, this.p);
        }
    }
}
