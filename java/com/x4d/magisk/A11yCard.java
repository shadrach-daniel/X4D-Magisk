package com.x4d.magisk;

import android.accessibilityservice.AccessibilityServiceInfo;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.pm.ServiceInfo;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.text.Editable;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityManager;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import java.io.BufferedReader;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes4.dex */
public final class A11yCard {
    private static final int AMBER = -14249;
    private static final int BLUE = -12615733;
    private static final int CARD = -15263977;
    private static final int DIM = -1711276033;
    static final String DIR = "/storage/emulated/0/mtcapsule-watchdog-module";
    private static final String LOGF = "/storage/emulated/0/mtcapsule-watchdog-module/a11y-watchdog.log";
    static final String NAME = "accessibility-watchdog.sh";
    private static final int PANEL = -14671840;
    private static final String WATCH = "/storage/emulated/0/mtcapsule-watchdog-module/a11y-watch.txt";
    private static final int WHITE = -419430401;
    static final String WHY = "Why this exists: apps that rely on an accessibility service (auto clickers, key mappers, island / notch tools, screen helpers) silently stop working when Android crashes that service, leaves it stuck on \"connecting\", or a battery saver / game booster kills the app. Settings still shows it as ON, so you only notice when it is already dead, and you have to switch it off and on by hand.\n\nWhat it does: it checks the apps you pick every few seconds. If one is crashed, stuck or gone, it switches that app's accessibility service off and on again, confirms it came back and stops retrying once it is healthy. After 4 failed tries it logs it, waits 5 minutes and tries again, so it never gives up silently. If a watched app's accessibility is OFF, it switches it back ON right away. To keep an app off, remove it from Choose apps. Healthy apps are left alone. Needs Shizuku (or root), same as the other scripts.";
    private final Activity act;
    private volatile boolean busy;
    private TextView summary;
    private Toggle toggle;
    private final Handler ui = new Handler(Looper.getMainLooper());
    private static final Object LOCK = new Object();
    private static final Pattern TOK = Pattern.compile("[A-Za-z0-9][A-Za-z0-9._$/]*");

    private A11yCard(Activity activity) {
        this.act = activity;
    }

    public static boolean visible(String str) {
        return !NAME.equals(str) && ScriptRunner.visible(str);
    }

    public static void add(Activity activity, LinearLayout linearLayout) {
        try {
            A11yCard a11yCard = new A11yCard(activity);
            linearLayout.addView(a11yCard.build(), 0, a11yCard.lp(8));
            a11yCard.loadState();
        } catch (Throwable th) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int dp(float f) {
        return (int) ((this.act.getResources().getDisplayMetrics().density * f) + 0.5f);
    }

    private LinearLayout.LayoutParams lp(int i) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.setMargins(0, 0, 0, dp(i));
        return layoutParams;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public TextView text(String str, float f, int i, boolean z) {
        TextView textView = new TextView(this.act);
        textView.setText(str);
        textView.setTextSize(f);
        textView.setTextColor(i);
        if (z) {
            textView.setTypeface(Typeface.DEFAULT_BOLD);
        }
        return textView;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void toast(final String str) {
        this.ui.post(new Runnable() { // from class: com.x4d.magisk.A11yCard.1
            @Override // java.lang.Runnable
            public void run() {
                Toast.makeText(A11yCard.this.act, str, 1).show();
            }
        });
    }

    private TextView button(String str, boolean z) {
        TextView textViewText = text(str, 13.0f, z ? -1 : BLUE, true);
        textViewText.setGravity(17);
        textViewText.setPadding(dp(16.0f), dp(9.0f), dp(16.0f), dp(9.0f));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(dp(10.0f));
        if (z) {
            gradientDrawable.setColor(BLUE);
        } else {
            gradientDrawable.setColor(0);
            gradientDrawable.setStroke(Math.max(1, dp(1.0f)), BLUE);
        }
        textViewText.setBackground(gradientDrawable);
        return textViewText;
    }

    private View build() {
        LinearLayout linearLayout = new LinearLayout(this.act);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(13.0f), dp(12.0f), dp(13.0f), dp(12.0f));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(dp(8.0f));
        gradientDrawable.setColor(CARD);
        linearLayout.setBackground(gradientDrawable);
        LinearLayout linearLayout2 = new LinearLayout(this.act);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        TextView textViewText = text("Accessibility Watchdog", 15.0f, WHITE, true);
        textViewText.setSingleLine(true);
        textViewText.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout2.addView(textViewText, new LinearLayout.LayoutParams(0, -2, 1.0f));
        this.toggle = new Toggle(this.act, BLUE);
        this.toggle.setListener(new Toggle.Listener() { // from class: com.x4d.magisk.A11yCard.2
            @Override // com.x4d.magisk.Toggle.Listener
            public void onChanged(boolean z) {
                A11yCard.this.onSwitch(z);
            }
        });
        linearLayout2.addView(this.toggle, new LinearLayout.LayoutParams(-2, -2));
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(-1, -2));
        TextView textViewText2 = text(WHY, 12.0f, DIM, false);
        textViewText2.setLineSpacing(dp(2.0f), 1.0f);
        textViewText2.setPadding(0, dp(6.0f), 0, dp(8.0f));
        linearLayout.addView(textViewText2, new LinearLayout.LayoutParams(-1, -2));
        this.summary = text("Watching: …", 12.0f, WHITE, true);
        this.summary.setPadding(0, 0, 0, dp(10.0f));
        linearLayout.addView(this.summary, new LinearLayout.LayoutParams(-1, -2));
        LinearLayout linearLayout3 = new LinearLayout(this.act);
        linearLayout3.setOrientation(0);
        linearLayout3.setGravity(5);
        TextView textViewButton = button("Log", false);
        textViewButton.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.A11yCard.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                A11yLogs.open(A11yCard.this.act);
            }
        });
        linearLayout3.addView(textViewButton, new LinearLayout.LayoutParams(-2, -2));
        TextView textViewButton2 = button("Choose apps", true);
        textViewButton2.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.A11yCard.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                new Picker().open();
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.setMargins(dp(8.0f), 0, 0, 0);
        linearLayout3.addView(textViewButton2, layoutParams);
        linearLayout.addView(linearLayout3, new LinearLayout.LayoutParams(-1, -2));
        return linearLayout;
    }

    private void loadState() {
        new Thread(new Runnable() { // from class: com.x4d.magisk.A11yCard.5
            @Override // java.lang.Runnable
            public void run() {
                A11yCard.seed(A11yCard.this.act);
                final boolean zContains = false;
                try {
                    zContains = ScriptRunner.runningPaths().contains("/storage/emulated/0/mtcapsule-watchdog-module/accessibility-watchdog.sh");
                } catch (Throwable th) {
                }
                A11yCard.this.ui.post(new Runnable() { // from class: com.x4d.magisk.A11yCard.5.1
                    @Override // java.lang.Runnable
                    public void run() {
                        A11yCard.this.toggle.setChecked(zContains, false);
                    }
                });
                A11yCard.this.refreshSummary();
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void refreshSummary() {
        final String string;
        boolean z = true;
        Set<String> setWatched = watched();
        if (setWatched.isEmpty()) {
            string = "Watching: nothing yet. Tap Choose apps.";
        } else {
            PackageManager packageManager = this.act.getPackageManager();
            StringBuilder sb = new StringBuilder("Watching " + setWatched.size() + (setWatched.size() == 1 ? " app: " : " apps: "));
            for (String str : setWatched) {
                if (!z) {
                    sb.append(", ");
                }
                z = false;
                sb.append(labelOf(packageManager, str));
            }
            string = sb.toString();
        }
        this.ui.post(new Runnable() { // from class: com.x4d.magisk.A11yCard.6
            @Override // java.lang.Runnable
            public void run() {
                A11yCard.this.summary.setText(string);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onSwitch(final boolean z) {
        if (this.busy) {
            this.toggle.setChecked(!z, true);
            toast("One moment…");
        } else {
            this.busy = true;
            Prefs.setBool(this.act.getApplicationContext(), ScriptRunner.key(NAME), z);
            new Thread(new Runnable() { // from class: com.x4d.magisk.A11yCard.7
                @Override // java.lang.Runnable
                public void run() {
                    String message;
                    boolean z2;
                    try {
                        A11yCard.seed(A11yCard.this.act);
                        if (z) {
                            message = ScriptRunner.start("/storage/emulated/0/mtcapsule-watchdog-module/accessibility-watchdog.sh", A11yCard.NAME);
                            if (A11yCard.watched().isEmpty()) {
                                message = message + " Now tap Choose apps to pick what to watch.";
                            }
                        } else {
                            message = ScriptRunner.stop("/storage/emulated/0/mtcapsule-watchdog-module/accessibility-watchdog.sh", A11yCard.NAME);
                        }
                        z2 = true;
                    } catch (Throwable th) {
                        message = th.getMessage() != null ? th.getMessage() : "Something went wrong.";
                        z2 = false;
                    }
                    A11yCard.this.busy = false;
                    if (!z2) {
                        Prefs.setBool(A11yCard.this.act.getApplicationContext(), ScriptRunner.key(A11yCard.NAME), z ? false : true);
                        A11yCard.this.ui.post(new Runnable() { // from class: com.x4d.magisk.A11yCard.7.1
                            @Override // java.lang.Runnable
                            public void run() {
                                A11yCard.this.toggle.setChecked(!z, true);
                            }
                        });
                    }
                    A11yCard.this.toast(message);
                }
            }).start();
        }
    }

    private static byte[] readAll(InputStream inputStream) throws Exception {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        byte[] bArr = new byte[4096];
        while (true) {
            int i = inputStream.read(bArr);
            if (i > 0) {
                byteArrayOutputStream.write(bArr, 0, i);
            } else {
                inputStream.close();
                return byteArrayOutputStream.toByteArray();
            }
        }
    }

    static void seed(Context context) {
        synchronized (LOCK) {
            try {
                File file = new File(DIR);
                file.mkdirs();
                byte[] all = readAll(context.getAssets().open(NAME));
                File file2 = new File(file, NAME);
                byte[] all2 = file2.isFile() ? readAll(new FileInputStream(file2)) : null;
                if (all2 == null || !Arrays.equals(all, all2)) {
                    FileOutputStream fileOutputStream = new FileOutputStream(file2);
                    fileOutputStream.write(all);
                    fileOutputStream.close();
                    file2.setReadable(true, false);
                }
                File file3 = new File(WATCH);
                if (!file3.isFile()) {
                    FileOutputStream fileOutputStream2 = new FileOutputStream(file3);
                    fileOutputStream2.write("# Accessibility Watchdog - apps to watch\n#\n# A line without # = watched. A line with # = not watched.\n# Easiest: use Manager Files > Accessibility Watchdog > Choose apps.\n# A plain package name (com.example.app) watches every accessibility service of it.\n# Changes apply within a few seconds. No restart needed.\n#\n# ---- apps ----\n".getBytes("UTF-8"));
                    fileOutputStream2.close();
                    file3.setReadable(true, false);
                    file3.setWritable(true, false);
                }
            } catch (Throwable th) {
            }
        }
    }

    private static List<String> readLines() {
        ArrayList arrayList = new ArrayList();
        try {
            File file = new File(WATCH);
            if (file.isFile()) {
                BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(new FileInputStream(file), "UTF-8"));
                while (true) {
                    String line = bufferedReader.readLine();
                    if (line == null) {
                        break;
                    }
                    arrayList.add(line.replace("\r", ""));
                }
                bufferedReader.close();
            }
        } catch (Throwable th) {
        }
        return arrayList;
    }

    private static String entry(String str) {
        String strTrim = str.trim();
        if (strTrim.startsWith("#")) {
            strTrim = strTrim.substring(1).trim();
        }
        int i = 0;
        while (i < strTrim.length() && !Character.isWhitespace(strTrim.charAt(i))) {
            i++;
        }
        String strSubstring = strTrim.substring(0, i);
        if (strSubstring.indexOf(46) <= 0 || !TOK.matcher(strSubstring).matches()) {
            return null;
        }
        return strSubstring;
    }

    private static String pkgOf(String str) {
        int iIndexOf = str.indexOf(47);
        return iIndexOf > 0 ? str.substring(0, iIndexOf) : str;
    }

    static Set<String> watched() {
        String strEntry;
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        synchronized (LOCK) {
            Iterator<String> it = readLines().iterator();
            while (it.hasNext()) {
                String strTrim = it.next().trim();
                if (!strTrim.startsWith("#") && (strEntry = entry(strTrim)) != null) {
                    linkedHashSet.add(pkgOf(strEntry));
                }
            }
        }
        return linkedHashSet;
    }

    static void setWatch(Context context, String str, boolean z) {
        boolean z2;
        synchronized (LOCK) {
            try {
                seed(context);
                List<String> lines = readLines();
                StringBuilder sb = new StringBuilder();
                boolean z3 = false;
                for (String str2 : lines) {
                    String strEntry = entry(str2);
                    String strTrim = str2.trim();
                    if (strEntry != null && pkgOf(strEntry).equals(str)) {
                        boolean z4 = !strTrim.startsWith("#");
                        if (z) {
                            if (!z4) {
                                strTrim = strTrim.substring(1).trim();
                            }
                            sb.append(strTrim);
                        } else {
                            sb.append(z4 ? "#" + strTrim : strTrim);
                        }
                        z2 = true;
                    } else {
                        sb.append(str2);
                        z2 = z3;
                    }
                    sb.append('\n');
                    z3 = z2;
                }
                if (!z3 && z) {
                    sb.append(str).append('\n');
                }
                FileOutputStream fileOutputStream = new FileOutputStream(new File(WATCH));
                fileOutputStream.write(sb.toString().getBytes("UTF-8"));
                fileOutputStream.close();
            } catch (Throwable th) {
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String labelOf(PackageManager packageManager, String str) {
        try {
            CharSequence applicationLabel = packageManager.getApplicationLabel(packageManager.getApplicationInfo(str, 0));
            if (applicationLabel != null && applicationLabel.length() > 0) {
                return applicationLabel.toString();
            }
            return str;
        } catch (Throwable th) {
            return str;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showLog() {
        new Thread(new Runnable() { // from class: com.x4d.magisk.A11yCard.8
            /* JADX WARN: Code duplicated, block: B:22:0x0078  */
            @Override // java.lang.Runnable
            public void run() {
                final String string;
                try {
                    File file = new File(A11yCard.LOGF);
                    if (!file.isFile()) {
                        string = "No log yet. It appears once the watchdog is switched on.";
                    } else {
                        ArrayList arrayList = new ArrayList();
                        BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(new FileInputStream(file), "UTF-8"));
                        while (true) {
                            String line = bufferedReader.readLine();
                            if (line == null) {
                                break;
                            } else {
                                arrayList.add(line);
                            }
                        }
                        bufferedReader.close();
                        int iMax = Math.max(0, arrayList.size() - 60);
                        StringBuilder sb = new StringBuilder();
                        for (int i = iMax; i < arrayList.size(); i++) {
                            sb.append((String) arrayList.get(i)).append('\n');
                        }
                        if (sb.length() <= 0) {
                            string = "No log yet. It appears once the watchdog is switched on.";
                        } else {
                            string = sb.toString();
                        }
                    }
                } catch (Throwable th) {
                    string = "No log yet. It appears once the watchdog is switched on.";
                }
                A11yCard.this.ui.post(new Runnable() { // from class: com.x4d.magisk.A11yCard.8.1
                    @Override // java.lang.Runnable
                    public void run() {
                        TextView textViewText = A11yCard.this.text(string, 11.0f, A11yCard.WHITE, false);
                        textViewText.setTypeface(Typeface.MONOSPACE);
                        textViewText.setPadding(A11yCard.this.dp(16.0f), A11yCard.this.dp(8.0f), A11yCard.this.dp(16.0f), A11yCard.this.dp(8.0f));
                        textViewText.setTextIsSelectable(true);
                        ScrollView scrollView = new ScrollView(A11yCard.this.act);
                        scrollView.addView(textViewText);
                        new AlertDialog.Builder(A11yCard.this.act, android.R.style.Theme.DeviceDefault.Dialog.Alert).setTitle("Accessibility Watchdog log").setView(scrollView).setPositiveButton("Close", (DialogInterface.OnClickListener) null).show();
                    }
                });
            }
        }).start();
    }

    private static final class Item {
        boolean a11yOn;
        boolean extra;
        Drawable icon;
        String label;
        String pkg;

        private Item() {
        }
    }

    private final class Picker {
        private AlertDialog dlg;
        private LinearLayout rows;

        private Picker() {
        }

        void open() {
            LinearLayout linearLayout = new LinearLayout(A11yCard.this.act);
            linearLayout.setOrientation(1);
            TextView textViewText = A11yCard.this.text("Switch on the apps to watch. These are the apps that have an accessibility service. Can't see yours? Tap \"Add app\".", 12.0f, A11yCard.DIM, false);
            textViewText.setPadding(A11yCard.this.dp(18.0f), A11yCard.this.dp(4.0f), A11yCard.this.dp(18.0f), A11yCard.this.dp(8.0f));
            linearLayout.addView(textViewText, new LinearLayout.LayoutParams(-1, -2));
            ScrollView scrollView = new ScrollView(A11yCard.this.act);
            this.rows = new LinearLayout(A11yCard.this.act);
            this.rows.setOrientation(1);
            this.rows.setPadding(A11yCard.this.dp(10.0f), 0, A11yCard.this.dp(10.0f), A11yCard.this.dp(4.0f));
            scrollView.addView(this.rows, new ViewGroup.LayoutParams(-1, -2));
            linearLayout.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
            this.dlg = new AlertDialog.Builder(A11yCard.this.act, android.R.style.Theme.DeviceDefault.Dialog.Alert).setTitle("Apps to watch").setView(linearLayout).setPositiveButton("Done", (DialogInterface.OnClickListener) null).setNeutralButton("Add app", (DialogInterface.OnClickListener) null).show();
            this.dlg.getButton(-3).setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.A11yCard.Picker.1
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    Picker.this.openAdd();
                }
            });
            refresh();
        }

        void refresh() {
            this.rows.removeAllViews();
            this.rows.addView(A11yCard.this.text("Loading…", 13.0f, A11yCard.DIM, false));
            new Thread(new Runnable() { // from class: com.x4d.magisk.A11yCard.Picker.2
                @Override // java.lang.Runnable
                public void run() {
                    final List<Item> listLoad = Picker.this.load();
                    final Set<String> setWatched = A11yCard.watched();
                    A11yCard.this.ui.post(new Runnable() { // from class: com.x4d.magisk.A11yCard.Picker.2.1
                        @Override // java.lang.Runnable
                        public void run() {
                            if (Picker.this.dlg != null && Picker.this.dlg.isShowing()) {
                                Picker.this.rows.removeAllViews();
                                if (listLoad.isEmpty()) {
                                    Picker.this.rows.addView(A11yCard.this.text("No accessibility apps found. Use Add app.", 13.0f, A11yCard.DIM, false));
                                }
                                for (Item item : listLoad) {
                                    Picker.this.rows.addView(Picker.this.row(item, setWatched.contains(item.pkg)));
                                }
                            }
                        }
                    });
                    A11yCard.this.refreshSummary();
                }
            }).start();
        }

        List<Item> load() {
            PackageManager packageManager = A11yCard.this.act.getPackageManager();
            LinkedHashMap linkedHashMap = new LinkedHashMap();
            String str = "";
            String string = Settings.Secure.getString(A11yCard.this.act.getContentResolver(), "enabled_accessibility_services");
            if (string == null) {
                string = "";
            }
            str = string;
            try {
                Iterator<AccessibilityServiceInfo> it = ((AccessibilityManager) A11yCard.this.act.getSystemService("accessibility")).getInstalledAccessibilityServiceList().iterator();
                while (it.hasNext()) {
                    ServiceInfo serviceInfo = it.next().getResolveInfo().serviceInfo;
                    Item item = (Item) linkedHashMap.get(serviceInfo.packageName);
                    if (item == null) {
                        item = new Item();
                        item.pkg = serviceInfo.packageName;
                        item.label = A11yCard.labelOf(packageManager, serviceInfo.packageName);
                        try {
                            item.icon = packageManager.getApplicationIcon(serviceInfo.packageName);
                        } catch (Throwable th) {
                        }
                        linkedHashMap.put(item.pkg, item);
                    }
                    if (str.contains(serviceInfo.packageName + "/")) {
                        item.a11yOn = true;
                    }
                }
            } catch (Throwable th2) {
            }
            for (String str2 : A11yCard.watched()) {
                if (!linkedHashMap.containsKey(str2)) {
                    Item item2 = new Item();
                    item2.pkg = str2;
                    item2.label = A11yCard.labelOf(packageManager, str2);
                    item2.extra = true;
                    try {
                        item2.icon = packageManager.getApplicationIcon(str2);
                    } catch (Throwable th3) {
                    }
                    linkedHashMap.put(str2, item2);
                }
            }
            ArrayList arrayList = new ArrayList(linkedHashMap.values());
            Collections.sort(arrayList, new Comparator<Item>() { // from class: com.x4d.magisk.A11yCard.Picker.3
                @Override // java.util.Comparator
                public int compare(Item item3, Item item4) {
                    if (item3.a11yOn != item4.a11yOn) {
                        return item3.a11yOn ? -1 : 1;
                    }
                    return item3.label.compareToIgnoreCase(item4.label);
                }
            });
            return arrayList;
        }

        View row(final Item item, boolean z) {
            String str;
            LinearLayout linearLayout = new LinearLayout(A11yCard.this.act);
            linearLayout.setOrientation(0);
            linearLayout.setGravity(16);
            linearLayout.setPadding(A11yCard.this.dp(8.0f), A11yCard.this.dp(8.0f), A11yCard.this.dp(8.0f), A11yCard.this.dp(8.0f));
            ImageView imageView = new ImageView(A11yCard.this.act);
            if (item.icon != null) {
                imageView.setImageDrawable(item.icon);
            }
            linearLayout.addView(imageView, new LinearLayout.LayoutParams(A11yCard.this.dp(36.0f), A11yCard.this.dp(36.0f)));
            LinearLayout linearLayout2 = new LinearLayout(A11yCard.this.act);
            linearLayout2.setOrientation(1);
            TextView textViewText = A11yCard.this.text(item.label, 14.0f, A11yCard.WHITE, true);
            textViewText.setSingleLine(true);
            textViewText.setEllipsize(TextUtils.TruncateAt.END);
            linearLayout2.addView(textViewText);
            StringBuilder sbAppend = new StringBuilder().append(item.pkg);
            if (item.a11yOn) {
                str = "  •  accessibility ON";
            } else {
                str = item.extra ? "  •  added by you" : "  •  accessibility off";
            }
            TextView textViewText2 = A11yCard.this.text(sbAppend.append(str).toString(), 11.0f, item.a11yOn ? A11yCard.BLUE : A11yCard.DIM, false);
            textViewText2.setSingleLine(true);
            textViewText2.setEllipsize(TextUtils.TruncateAt.END);
            linearLayout2.addView(textViewText2);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
            layoutParams.setMargins(A11yCard.this.dp(10.0f), 0, A11yCard.this.dp(8.0f), 0);
            linearLayout.addView(linearLayout2, layoutParams);
            final Toggle toggle = new Toggle(A11yCard.this.act, A11yCard.BLUE);
            toggle.setChecked(z, false);
            toggle.setListener(new Toggle.Listener() { // from class: com.x4d.magisk.A11yCard.Picker.4
                @Override // com.x4d.magisk.Toggle.Listener
                public void onChanged(final boolean z2) {
                    new Thread(new Runnable() { // from class: com.x4d.magisk.A11yCard.Picker.4.1
                        @Override // java.lang.Runnable
                        public void run() {
                            A11yCard.setWatch(A11yCard.this.act, item.pkg, z2);
                            A11yCard.this.refreshSummary();
                        }
                    }).start();
                }
            });
            linearLayout.addView(toggle, new LinearLayout.LayoutParams(-2, -2));
            linearLayout.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.A11yCard.Picker.5
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    toggle.flip();
                }
            });
            return linearLayout;
        }

        void openAdd() {
            LinearLayout linearLayout = new LinearLayout(A11yCard.this.act);
            linearLayout.setOrientation(1);
            EditText editText = new EditText(A11yCard.this.act);
            editText.setHint("Search app name or type a package name");
            editText.setSingleLine(true);
            editText.setTextColor(A11yCard.WHITE);
            editText.setHintTextColor(A11yCard.DIM);
            editText.setTextSize(14.0f);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.setMargins(A11yCard.this.dp(18.0f), 0, A11yCard.this.dp(18.0f), A11yCard.this.dp(6.0f));
            linearLayout.addView(editText, layoutParams);
            ScrollView scrollView = new ScrollView(A11yCard.this.act);
            final LinearLayout linearLayout2 = new LinearLayout(A11yCard.this.act);
            linearLayout2.setOrientation(1);
            linearLayout2.setPadding(A11yCard.this.dp(10.0f), 0, A11yCard.this.dp(10.0f), A11yCard.this.dp(4.0f));
            scrollView.addView(linearLayout2, new ViewGroup.LayoutParams(-1, -2));
            linearLayout.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
            final AlertDialog alertDialogShow = new AlertDialog.Builder(A11yCard.this.act, android.R.style.Theme.DeviceDefault.Dialog.Alert).setTitle("Add app").setView(linearLayout).setNegativeButton("Cancel", (DialogInterface.OnClickListener) null).show();
            linearLayout2.addView(A11yCard.this.text("Loading apps…", 13.0f, A11yCard.DIM, false));
            final ArrayList arrayList = new ArrayList();
            new Thread(new Runnable() { // from class: com.x4d.magisk.A11yCard.Picker.6
                @Override // java.lang.Runnable
                public void run() {
                    PackageManager packageManager = A11yCard.this.act.getPackageManager();
                    for (ApplicationInfo applicationInfo : packageManager.getInstalledApplications(0)) {
                        if (packageManager.getLaunchIntentForPackage(applicationInfo.packageName) != null) {
                            Item item = new Item();
                            item.pkg = applicationInfo.packageName;
                            item.label = String.valueOf(packageManager.getApplicationLabel(applicationInfo));
                            arrayList.add(item);
                        }
                    }
                    Collections.sort(arrayList, new Comparator<Item>() { // from class: com.x4d.magisk.A11yCard.Picker.6.1
                        @Override // java.util.Comparator
                        public int compare(Item item2, Item item3) {
                            return item2.label.compareToIgnoreCase(item3.label);
                        }
                    });
                    A11yCard.this.ui.post(new Runnable() { // from class: com.x4d.magisk.A11yCard.Picker.6.2
                        @Override // java.lang.Runnable
                        public void run() {
                            Picker.this.fillAdd(alertDialogShow, linearLayout2, arrayList, "");
                        }
                    });
                }
            }).start();
            editText.addTextChangedListener(new TextWatcher() { // from class: com.x4d.magisk.A11yCard.Picker.7
                @Override // android.text.TextWatcher
                public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
                }

                @Override // android.text.TextWatcher
                public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
                }

                @Override // android.text.TextWatcher
                public void afterTextChanged(Editable editable) {
                    Picker.this.fillAdd(alertDialogShow, linearLayout2, arrayList, editable.toString().trim());
                }
            });
        }

        void fillAdd(AlertDialog alertDialog, LinearLayout linearLayout, List<Item> list, String str) {
            int i;
            linearLayout.removeAllViews();
            String lowerCase = str.toLowerCase(Locale.US);
            if (lowerCase.indexOf(46) > 0 && A11yCard.TOK.matcher(str).matches()) {
                linearLayout.addView(addRow(alertDialog, "Use package name", str, str));
            }
            Set<String> setWatched = A11yCard.watched();
            Iterator<Item> it = list.iterator();
            int i2 = 0;
            while (true) {
                if (!it.hasNext()) {
                    i = i2;
                    break;
                }
                Item next = it.next();
                if (!setWatched.contains(next.pkg) && (lowerCase.length() <= 0 || next.label.toLowerCase(Locale.US).contains(lowerCase) || next.pkg.toLowerCase(Locale.US).contains(lowerCase))) {
                    linearLayout.addView(addRow(alertDialog, next.label, next.pkg, next.pkg));
                    i = i2 + 1;
                    if (i >= 150) {
                        break;
                    } else {
                        i2 = i;
                    }
                }
            }
            if (i == 0 && linearLayout.getChildCount() == 0) {
                linearLayout.addView(A11yCard.this.text("No app matches.", 13.0f, A11yCard.DIM, false));
            }
        }

        View addRow(AlertDialog alertDialog, String str, String str2, String str3) {
            LinearLayout linearLayout = new LinearLayout(A11yCard.this.act);
            linearLayout.setOrientation(1);
            linearLayout.setPadding(A11yCard.this.dp(8.0f), A11yCard.this.dp(9.0f), A11yCard.this.dp(8.0f), A11yCard.this.dp(9.0f));
            TextView textViewText = A11yCard.this.text(str, 14.0f, A11yCard.WHITE, true);
            textViewText.setSingleLine(true);
            textViewText.setEllipsize(TextUtils.TruncateAt.END);
            linearLayout.addView(textViewText);
            TextView textViewText2 = A11yCard.this.text(str2, 11.0f, A11yCard.DIM, false);
            textViewText2.setSingleLine(true);
            textViewText2.setEllipsize(TextUtils.TruncateAt.END);
            linearLayout.addView(textViewText2);
            linearLayout.setOnClickListener(new AnonymousClass8(alertDialog, str3));
            return linearLayout;
        }

        /* JADX INFO: renamed from: com.x4d.magisk.A11yCard$Picker$8, reason: invalid class name */
        class AnonymousClass8 implements View.OnClickListener {
            final /* synthetic */ AlertDialog val$add;
            final /* synthetic */ String val$pkg;

            AnonymousClass8(AlertDialog alertDialog, String str) {
                this.val$add = alertDialog;
                this.val$pkg = str;
            }

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                this.val$add.dismiss();
                new Thread(new Runnable() { // from class: com.x4d.magisk.A11yCard.Picker.8.1
                    @Override // java.lang.Runnable
                    public void run() {
                        A11yCard.setWatch(A11yCard.this.act, AnonymousClass8.this.val$pkg, true);
                        A11yCard.this.toast("Now watching " + A11yCard.labelOf(A11yCard.this.act.getPackageManager(), AnonymousClass8.this.val$pkg));
                        A11yCard.this.ui.post(new Runnable() { // from class: com.x4d.magisk.A11yCard.Picker.8.1.1
                            @Override // java.lang.Runnable
                            public void run() {
                                Picker.this.refresh();
                            }
                        });
                    }
                }).start();
            }
        }
    }
}
