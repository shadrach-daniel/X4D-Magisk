package com.x4d.magisk;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.net.ConnectivityManager;
import android.net.Uri;
import android.provider.Settings;
import android.view.ContextThemeWrapper;
import android.view.View;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import java.net.InetAddress;
import rikka.shizuku.ShizukuApiConstants;

/* JADX INFO: loaded from: classes18.dex */
public final class RishPanel {
    private static final String[] TITLES = {"Ad blocker (Private DNS)", "Animation speed", "Data saver", "Wi-Fi and Bluetooth scanning", "Mobile data always active", "Dark mode", "Clear app caches", "Optimise apps"};
    private static final String[] HINTS = {"Block many ads and trackers", "Faster or no animations", "Limit background data", "Stop scans while switched off", "Turn off to save battery on Wi-Fi", "System theme", "Free up storage", "Can take several minutes"};

    private static ContextThemeWrapper theme(Activity activity) {
        return new ContextThemeWrapper(activity, android.R.style.Theme.DeviceDefault.Dialog.Alert);
    }

    public static void show(final Activity activity) {
        ContextThemeWrapper contextThemeWrapperTheme = theme(activity);
        float f = activity.getResources().getDisplayMetrics().density;
        LinearLayout linearLayout = new LinearLayout(contextThemeWrapperTheme);
        linearLayout.setOrientation(1);
        for (final int i = 0; i < TITLES.length; i++) {
            LinearLayout linearLayout2 = new LinearLayout(contextThemeWrapperTheme);
            linearLayout2.setOrientation(1);
            linearLayout2.setPadding((int) (24.0f * f), (int) (8.0f * f), (int) (24.0f * f), (int) (8.0f * f));
            TextView textView = new TextView(contextThemeWrapperTheme);
            textView.setText(TITLES[i] + "  ›");
            textView.setTextSize(16.0f);
            textView.setTextColor(-1);
            TextView textView2 = new TextView(contextThemeWrapperTheme);
            textView2.setText(HINTS[i]);
            textView2.setTextSize(12.0f);
            textView2.setTextColor(-1711276033);
            linearLayout2.addView(textView);
            linearLayout2.addView(textView2);
            linearLayout2.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.RishPanel.1
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    RishPanel.open(activity, i);
                }
            });
            linearLayout.addView(linearLayout2);
        }
        ScrollView scrollView = new ScrollView(contextThemeWrapperTheme);
        scrollView.addView(linearLayout);
        new AlertDialog.Builder(contextThemeWrapperTheme).setTitle("Rish tweaks").setView(scrollView).setNegativeButton("Close", (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void open(Activity activity, int i) {
        switch (i == 0 ? 0 : i + 1) {
            case 0:
                ads(activity);
                break;
            case 1:
            default:
                choose(activity, i, new String[]{"Run now"}, new String[]{"cmd package bg-dexopt-job"});
                break;
            case 2:
                String[] strArr = {"0", "0.25", "0.5", "0.75", "1", "1.25", "1.5", "1.75", "2"};
                String[] strArr2 = new String[strArr.length];
                String[] strArr3 = new String[strArr.length];
                for (int i2 = 0; i2 < strArr.length; i2++) {
                    strArr2[i2] = i2 == 0 ? "Off" : strArr[i2] + "x" + (strArr[i2].equals("1") ? " (normal)" : "");
                    strArr3[i2] = anim(strArr[i2]);
                }
                choose(activity, i, strArr2, strArr3);
                break;
            case 3:
                choose(activity, i, new String[]{"On", "Off"}, new String[]{"cmd netpolicy set restrict-background true", "cmd netpolicy set restrict-background false"});
                break;
            case 4:
                choose(activity, i, new String[]{"Disable scanning", "Allow scanning"}, new String[]{scan("0"), scan("1")});
                break;
            case 5:
                choose(activity, i, new String[]{"Off (saves battery)", "On"}, new String[]{"settings put global mobile_data_always_on 0", "settings put global mobile_data_always_on 1"});
                break;
            case ShizukuApiConstants.SERVER_PATCH_VERSION /* 6 */:
                choose(activity, i, new String[]{"On", "Off"}, new String[]{"cmd uimode night yes", "cmd uimode night no"});
                break;
            case 7:
                choose(activity, i, new String[]{"Clear now"}, new String[]{"pm trim-caches 999G"});
                break;
        }
    }

    private static String anim(String str) {
        return "settings put global window_animation_scale " + str + " && settings put global transition_animation_scale " + str + " && settings put global animator_duration_scale " + str;
    }

    private static String scan(String str) {
        return "settings put global wifi_scan_always_enabled " + str + " && settings put global ble_scan_always_enabled " + str;
    }

    private static void choose(final Activity activity, int i, String[] strArr, final String[] strArr2) {
        new AlertDialog.Builder(theme(activity)).setTitle(TITLES[i]).setItems(strArr, new DialogInterface.OnClickListener() { // from class: com.x4d.magisk.RishPanel.2
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i2) {
                RishPanel.run(activity, strArr2[i2]);
            }
        }).show();
    }

    private static String dns(String str) {
        return "settings put global private_dns_specifier " + str + " && settings put global private_dns_mode hostname";
    }

    private static void ads(final Activity activity) {
        String str = "hostname".equals(Settings.Global.getString(activity.getContentResolver(), "private_dns_mode")) ? "Active: " + Settings.Global.getString(activity.getContentResolver(), "private_dns_specifier") : "Not active";
        if (vpnOn(activity)) {
            str = str + "\nA VPN is on and may bypass this";
        }
        new AlertDialog.Builder(theme(activity)).setTitle(str).setItems(new String[]{"Choose what to block", "Test if it's blocking", "Other blocklists", "Turn blocking off"}, new DialogInterface.OnClickListener() { // from class: com.x4d.magisk.RishPanel.3
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                if (i == 0) {
                    RishPanel.checklist(activity);
                    return;
                }
                if (i == 1) {
                    RishPanel.test(activity);
                } else if (i == 2) {
                    RishPanel.lists(activity);
                } else {
                    RishPanel.run(activity, "settings put global private_dns_mode opportunistic");
                }
            }
        }).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void checklist(final Activity activity) {
        String[] strArr = {"Ads and trackers", "Malware and phishing", "Adult content", "Social media", "Gambling sites", "Extra tracking (strict)"};
        final boolean[] zArr = new boolean[strArr.length];
        int i = 0;
        while (i < zArr.length) {
            zArr[i] = activity.getSharedPreferences("rish", 0).getBoolean("b" + i, i < 2);
            i++;
        }
        new AlertDialog.Builder(theme(activity)).setTitle("Block").setMultiChoiceItems(strArr, zArr, new DialogInterface.OnMultiChoiceClickListener() { // from class: com.x4d.magisk.RishPanel.5
            @Override // android.content.DialogInterface.OnMultiChoiceClickListener
            public void onClick(DialogInterface dialogInterface, int i2, boolean z) {
                zArr[i2] = z;
            }
        }).setNegativeButton("Cancel", (DialogInterface.OnClickListener) null).setPositiveButton("Apply", new DialogInterface.OnClickListener() { // from class: com.x4d.magisk.RishPanel.4
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i2) {
                boolean z = zArr[0];
                boolean z2 = zArr[1];
                boolean z3 = zArr[2];
                boolean z4 = zArr[3];
                boolean z5 = zArr[4];
                boolean z6 = zArr[5];
                String str = null;
                boolean z7 = (z || z2 || z3 || z4 || z5 || z6) ? false : true;
                if ((z4 && (z3 || z5 || z6)) || (z6 && (z3 || z5))) {
                    RishPanel.combine(activity);
                    RishPanel.toast(activity, "No ready preset has that mix. Build your own.");
                    return;
                }
                if (z5) {
                    str = "family.dns.hostux.net";
                } else if (z6) {
                    str = "strict.dns.hostux.net";
                } else if (z4) {
                    str = "p3.freedns.controld.com";
                } else if (z3 && z) {
                    str = "family.freedns.controld.com";
                } else if (z3) {
                    str = "family.cloudflare-dns.com";
                } else if (z) {
                    str = "p2.freedns.controld.com";
                } else if (z2) {
                    str = "p1.freedns.controld.com";
                }
                SharedPreferences.Editor editorEdit = activity.getSharedPreferences("rish", 0).edit();
                for (int i3 = 0; i3 < zArr.length; i3++) {
                    editorEdit.putBoolean("b" + i3, zArr[i3]);
                }
                editorEdit.apply();
                if (z7) {
                    RishPanel.run(activity, "settings put global private_dns_mode opportunistic");
                } else {
                    RishPanel.applyDns(activity, str);
                }
            }
        }).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String covers(String str) {
        if (str.equals("family.dns.hostux.net")) {
            return "ads, common trackers, adult content, gambling";
        }
        if (str.equals("strict.dns.hostux.net")) {
            return "ads, trackers, extra tracking, threats";
        }
        if (str.equals("p3.freedns.controld.com")) {
            return "social media, ads, trackers, malware";
        }
        if (str.equals("family.freedns.controld.com")) {
            return "adult content, ads, trackers, malware";
        }
        if (str.equals("family.cloudflare-dns.com")) {
            return "adult content, malware";
        }
        if (str.equals("p2.freedns.controld.com")) {
            return "ads, trackers, malware";
        }
        if (str.equals("p1.freedns.controld.com")) {
            return "malware";
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void lists(final Activity activity) {
        final String[] strArr = {"dns.adguard-dns.com", "x-hagezi-light.freedns.controld.com", "x-hagezi-pro.freedns.controld.com", "x-hagezi-ultimate.freedns.controld.com", "x-oisd.freedns.controld.com", "x-stevenblack.freedns.controld.com", "x-goodbyeads.freedns.controld.com", "nextdns", null};
        new AlertDialog.Builder(theme(activity)).setTitle("Blocklists (one at a time)").setItems(new String[]{"AdGuard", "HaGeZi Light", "HaGeZi Pro", "HaGeZi Ultimate (strict)", "OISD Full", "StevenBlack", "GoodbyeAds", "Combine several lists", "Custom hostname…"}, new DialogInterface.OnClickListener() { // from class: com.x4d.magisk.RishPanel.6
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                if (strArr[i] == null) {
                    RishPanel.custom(activity);
                } else if (strArr[i].equals("nextdns")) {
                    RishPanel.combine(activity);
                } else {
                    RishPanel.applyDns(activity, strArr[i]);
                }
            }
        }).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void combine(final Activity activity) {
        new AlertDialog.Builder(theme(activity)).setTitle("Tick your lists, copy the DoT hostname").setItems(new String[]{"Build on HostuxDNS (30 lists, gambling, no account)", "Build on NextDNS (also social media, needs account)", "Enter my hostname"}, new DialogInterface.OnClickListener() { // from class: com.x4d.magisk.RishPanel.7
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                if (i == 2) {
                    RishPanel.custom(activity);
                    return;
                }
                try {
                    activity.startActivity(new Intent("android.intent.action.VIEW", Uri.parse(i == 0 ? "https://dns.hostux.net/en/profiles.html#profile-sources" : "https://my.nextdns.io")));
                } catch (Throwable th) {
                    RishPanel.toast(activity, "Couldn't open the browser");
                }
            }
        }).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void custom(final Activity activity) {
        final EditText editText = new EditText(theme(activity));
        editText.setSingleLine(true);
        editText.setHint("abc123.dns.nextdns.io");
        new AlertDialog.Builder(theme(activity)).setTitle("Private DNS hostname").setView(editText).setPositiveButton("Apply", new DialogInterface.OnClickListener() { // from class: com.x4d.magisk.RishPanel.8
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                String strTrim = editText.getText().toString().trim();
                if (strTrim.matches("[A-Za-z0-9-]+(\\.[A-Za-z0-9-]+)+")) {
                    RishPanel.applyDns(activity, strTrim);
                } else {
                    RishPanel.toast(activity, "That isn't a valid hostname");
                }
            }
        }).setNegativeButton("Cancel", (DialogInterface.OnClickListener) null).show();
    }

    private static boolean vpnOn(Activity activity) {
        try {
            ConnectivityManager connectivityManager = (ConnectivityManager) activity.getSystemService("connectivity");
            return connectivityManager.getNetworkCapabilities(connectivityManager.getActiveNetwork()).hasTransport(4);
        } catch (Throwable th) {
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean resolves(String str) {
        try {
            InetAddress byName = InetAddress.getByName(str);
            return (byName.isAnyLocalAddress() || byName.isLoopbackAddress()) ? false : true;
        } catch (Throwable th) {
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void sleep(long j) {
        try {
            Thread.sleep(j);
        } catch (InterruptedException e) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void applyDns(final Activity activity, final String str) {
        Prefs.setNum(activity, "dns", 0);
        toast(activity, "Applying…");
        final String string = Settings.Global.getString(activity.getContentResolver(), "private_dns_mode");
        final String string2 = Settings.Global.getString(activity.getContentResolver(), "private_dns_specifier");
        new Thread(new Runnable() { // from class: com.x4d.magisk.RishPanel.9
            @Override // java.lang.Runnable
            public void run() {
                final String str2;
                try {
                    if (ShizukuHelper.state() == 2) {
                        boolean zResolves = RishPanel.resolves("example.com");
                        ShizukuHelper.exec("settings put global private_dns_specifier " + str + " && settings put global private_dns_mode hostname");
                        RishPanel.sleep(4000L);
                        if (!str.equals(Settings.Global.getString(activity.getContentResolver(), "private_dns_specifier"))) {
                            str2 = "Not applied. Android didn't save the setting.";
                        } else if (!zResolves || RishPanel.resolves("example.org") || RishPanel.resolves("wikipedia.org")) {
                            str2 = "Active: " + str + (RishPanel.covers(str) == null ? "" : "\nBlocks: " + RishPanel.covers(str));
                        } else {
                            String str3 = ("hostname".equals(string) && string2 != null && string2.matches("[A-Za-z0-9.-]+")) ? "settings put global private_dns_specifier " + string2 : "";
                            ShizukuHelper.exec((str3.length() > 0 ? str3 + " && " : "") + "settings put global private_dns_mode " + (("off".equals(string) || "hostname".equals(string)) ? string : "opportunistic"));
                            str2 = str + " didn't respond, so your old setting was restored.";
                        }
                    } else {
                        str2 = "Not applied. Start Shizuku or LADB first.";
                    }
                } catch (Throwable th) {
                    str2 = "Failed: " + th.getMessage();
                }
                activity.runOnUiThread(new Runnable() { // from class: com.x4d.magisk.RishPanel.9.1
                    @Override // java.lang.Runnable
                    public void run() {
                        RishPanel.info(activity, str2);
                    }
                });
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void test(final Activity activity) {
        toast(activity, "Testing…");
        new Thread(new Runnable() { // from class: com.x4d.magisk.RishPanel.10
            @Override // java.lang.Runnable
            public void run() {
                final String str;
                if (!RishPanel.resolves("example.com")) {
                    str = "No internet or DNS isn't responding.";
                } else {
                    String[] strArr = {"ad.doubleclick.net", "pagead2.googlesyndication.com", "googleads.g.doubleclick.net"};
                    int i = 0;
                    for (String str2 : strArr) {
                        if (!RishPanel.resolves(str2)) {
                            i++;
                        }
                    }
                    str = i + " of " + strArr.length + " test ad domains blocked.\nGambling test (bet365.com): " + (RishPanel.resolves("bet365.com") ? "not blocked" : "blocked");
                }
                activity.runOnUiThread(new Runnable() { // from class: com.x4d.magisk.RishPanel.10.1
                    @Override // java.lang.Runnable
                    public void run() {
                        RishPanel.info(activity, str);
                    }
                });
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void info(Activity activity, String str) {
        if (!activity.isFinishing()) {
            new AlertDialog.Builder(theme(activity)).setMessage(str).setPositiveButton("OK", (DialogInterface.OnClickListener) null).show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void toast(Activity activity, String str) {
        Toast.makeText(activity, str, 1).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void run(final Activity activity, final String str) {
        toast(activity, "Running…");
        new Thread(new Runnable() { // from class: com.x4d.magisk.RishPanel.11
            @Override // java.lang.Runnable
            public void run() {
                final String str2;
                try {
                    if (ShizukuHelper.state() != 2) {
                        str2 = "Start Shizuku or LADB first";
                    } else {
                        String strTrim = ShizukuHelper.exec("{ " + str + "; } 2>&1; echo rc=$?").trim();
                        str2 = strTrim.endsWith("rc=0") ? "Applied" : "Failed: " + strTrim;
                    }
                } catch (Throwable th) {
                    str2 = "Failed: " + th.getMessage();
                }
                activity.runOnUiThread(new Runnable() { // from class: com.x4d.magisk.RishPanel.11.1
                    @Override // java.lang.Runnable
                    public void run() {
                        RishPanel.toast(activity, str2);
                    }
                });
            }
        }).start();
    }
}
