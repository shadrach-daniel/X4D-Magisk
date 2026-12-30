package com.x4d.magisk;

import android.content.Context;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;

/* JADX INFO: loaded from: classes.dex */
public final class ModuleManager {
    public static final String BASE = "/data/adb/modules";
    private static final String BUILTIN = "x4d_watchdog";
    private static final int MAX_BYTES = 67108864;
    private static final Set<String> ROOT_FILES = new HashSet(Arrays.asList("service.sh", "post-fs-data.sh", "uninstall.sh", "module.prop", "system.prop"));

    public static final class Mod {
        public String author;
        public String desc;
        public boolean disabled;
        public String id;
        public String name;
        public boolean removing;
        public String version;
    }

    public static final class Picked {
        public byte[] data;
        public String name;
    }

    private ModuleManager() {
    }

    public static boolean ok(String str) {
        return str != null && str.length() > 0 && str.length() <= 64 && str.matches("[A-Za-z0-9._-]+") && !str.startsWith(".");
    }

    public static boolean root() {
        return RootShell.ready() || RootShell.probeBlocking();
    }

    public static List<Mod> list() throws Exception {
        String strRun = RootShell.run("for d in /data/adb/modules/*/; do [ -d \"$d\" ] || continue; i=${d%/}; i=${i##*/}; p=\"$d/module.prop\"; g() { grep -m1 \"^$1=\" \"$p\" 2>/dev/null | cut -d= -f2- | tr -d '\\r'; }; o=0; [ -f \"$d/disable\" ] && o=1; r=0; [ -f \"$d/remove\" ] && r=1; echo \"$i|$(g name)|$(g version)|$(g author)|$o|$r|$(g description)\"; done");
        ArrayList arrayList = new ArrayList();
        for (String str : strRun.split("\n")) {
            String[] strArrSplit = str.split("\\|", 7);
            if (strArrSplit.length >= 7 && ok(strArrSplit[0]) && !BUILTIN.equals(strArrSplit[0])) {
                Mod mod = new Mod();
                mod.id = strArrSplit[0];
                mod.name = strArrSplit[1].trim().length() > 0 ? strArrSplit[1].trim() : strArrSplit[0];
                mod.version = strArrSplit[2].trim();
                mod.author = strArrSplit[3].trim();
                mod.disabled = "1".equals(strArrSplit[4]);
                mod.removing = "1".equals(strArrSplit[5]);
                mod.desc = strArrSplit[6].trim();
                arrayList.add(mod);
            }
        }
        Collections.sort(arrayList, new Comparator<Mod>() { // from class: com.x4d.magisk.ModuleManager.1
            @Override // java.util.Comparator
            public int compare(Mod mod2, Mod mod3) {
                return mod2.name.compareToIgnoreCase(mod3.name);
            }
        });
        return arrayList;
    }

    private static String head(String str) {
        return "B=/data/adb/modules; I=" + str + "; D=$B/$I; [ -d \"$D\" ] || { echo missing; exit 1; }; ";
    }

    public static String setEnabled(String str, boolean z) throws Exception {
        String str2;
        if (!ok(str)) {
            return "Bad module id.";
        }
        String strHead = head(str);
        if (z) {
            str2 = strHead + "rm -f \"$D/disable\"; if ! pgrep -f \"$D/\" >/dev/null 2>&1; then [ -f \"$D/service.sh\" ] && (nohup sh \"$D/service.sh\" >/dev/null 2>&1 </dev/null &); fi; echo ok";
        } else {
            str2 = strHead + "touch \"$D/disable\"; pkill -f \"$D/\" >/dev/null 2>&1; echo ok";
        }
        if (RootShell.run(str2).contains("ok")) {
            return z ? "Module on and started. Reboot if it changes system files." : "Module off and stopped. It stays off after a reboot.";
        }
        return "Couldn't change that module.";
    }

    public static String remove(String str, boolean z) throws Exception {
        String str2;
        if (!ok(str)) {
            return "Bad module id.";
        }
        String strHead = head(str);
        if (z) {
            str2 = strHead + "rm -f \"$D/remove\"; echo ok";
        } else {
            str2 = strHead + "touch \"$D/remove\"; touch \"$D/disable\"; pkill -f \"$D/\" >/dev/null 2>&1; echo ok";
        }
        if (RootShell.run(str2).contains("ok")) {
            return z ? "Kept. Switch it on when you want it." : "Stopped. It is deleted on the next reboot.";
        }
        return "Couldn't change that module.";
    }

    public static String importPicked(Context context, List<Picked> list) throws Exception {
        if (list.isEmpty()) {
            return "Nothing selected.";
        }
        if (!root()) {
            return "Root is needed to add modules.";
        }
        File file = new File(context.getCacheDir(), "mm_stage");
        deleteTree(file);
        file.mkdirs();
        String strStageZip = list.size() == 1 && (list.get(0).name.toLowerCase().endsWith(".zip") || isZip(list.get(0).data)) ? stageZip(list.get(0).data, file) : stageScripts(list, file);
        File file2 = new File(file, strStageZip);
        String str = new File(file2, "customize.sh").exists() ? " Its customize.sh was not run, so modules that rely on an install step may not work." : "";
        String absolutePath = file2.getAbsolutePath();
        if (!absolutePath.matches("[A-Za-z0-9._/-]+")) {
            throw new Exception("Unsafe cache path.");
        }
        String strRun = RootShell.run("B=/data/adb/modules; I=" + strStageZip + "; D=$B/$I; S=" + absolutePath + "; pkill -f \"$D/\" >/dev/null 2>&1; mkdir -p \"$B\" && rm -rf \"$D\" && mkdir -p \"$D\" && cp -r \"$S/.\" \"$D/\" || { echo fail; exit 1; }; chown -R 0:0 \"$D\" 2>/dev/null; find \"$D\" -type d -exec chmod 755 {} \\; ; find \"$D\" -type f -exec chmod 755 {} \\; ; chcon -R u:object_r:system_file:s0 \"$D\" 2>/dev/null; rm -f \"$D/disable\" \"$D/remove\"; [ -f \"$D/service.sh\" ] && (nohup sh \"$D/service.sh\" >/dev/null 2>&1 </dev/null &); echo ok");
        deleteTree(file);
        if (!strRun.contains("ok")) {
            return "Couldn't copy the module into /data/adb/modules.";
        }
        return "Added \"" + strStageZip + "\" and started it." + str;
    }

    private static boolean isZip(byte[] bArr) {
        return bArr != null && bArr.length > 4 && bArr[0] == 80 && bArr[1] == 75;
    }

    private static String stageZip(byte[] bArr, File file) throws Exception {
        File file2;
        int i = 0;
        File file3 = new File(file, "_raw");
        file3.mkdirs();
        String canonicalPath = file3.getCanonicalPath();
        ZipInputStream zipInputStream = new ZipInputStream(new ByteArrayInputStream(bArr));
        long j = 0;
        byte[] bArr2 = new byte[16384];
        int i2 = 0;
        while (true) {
            ZipEntry nextEntry = zipInputStream.getNextEntry();
            if (nextEntry != null) {
                String name = nextEntry.getName();
                if (!name.startsWith("META-INF/") && !name.startsWith("/") && (i2 = i2 + 1) <= 5000) {
                    File file4 = new File(file3, name);
                    if (!file4.getCanonicalPath().startsWith(canonicalPath + File.separator)) {
                        continue;
                    } else if (nextEntry.isDirectory()) {
                        file4.mkdirs();
                    } else {
                        file4.getParentFile().mkdirs();
                        FileOutputStream fileOutputStream = new FileOutputStream(file4);
                        while (true) {
                            int i3 = zipInputStream.read(bArr2);
                            if (i3 > 0) {
                                j += (long) i3;
                                if (j > 67108864) {
                                    fileOutputStream.close();
                                    throw new Exception("Zip is too big.");
                                }
                                fileOutputStream.write(bArr2, 0, i3);
                            } else {
                                fileOutputStream.close();
                                break;
                            }
                        }
                    }
                }
            } else {
                zipInputStream.close();
                if (!new File(file3, "module.prop").exists()) {
                    File[] fileArrListFiles = file3.listFiles();
                    if (fileArrListFiles == null) {
                        file2 = null;
                        break;
                    }
                    int length = fileArrListFiles.length;
                    while (true) {
                        if (i >= length) {
                            file2 = null;
                            break;
                        }
                        file2 = fileArrListFiles[i];
                        if (file2.isDirectory() && new File(file2, "module.prop").exists()) {
                            break;
                        }
                        i++;
                    }
                } else {
                    file2 = file3;
                }
                if (file2 == null) {
                    throw new Exception("No module.prop in this zip, so it isn't a module.");
                }
                String strPropValue = propValue(readText(new File(file2, "module.prop")), "id");
                if (!ok(strPropValue)) {
                    throw new Exception("The module.prop has no valid id.");
                }
                if (!file2.renameTo(new File(file, strPropValue))) {
                    throw new Exception("Couldn't prepare the module.");
                }
                return strPropValue;
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:75:0x01c3  */
    private static String stageScripts(List<Picked> list, File file) throws Exception {
        String strBase;
        String strGroup;
        String str = null;
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        for (Picked picked : list) {
            String strClean = clean(picked.name);
            String strReplace = new String(picked.data, "UTF-8").replace("\r\n", "\n").replace("\r", "\n");
            arrayList.add(strClean);
            arrayList2.add(strReplace);
        }
        int iIndexOf = arrayList.indexOf("module.prop");
        String strPropValue = iIndexOf >= 0 ? propValue((String) arrayList2.get(iIndexOf), "id") : null;
        if (ok(strPropValue)) {
            str = strPropValue;
        } else {
            Pattern patternCompile = Pattern.compile("/data/adb/modules/([A-Za-z0-9._-]+)/");
            int i = 0;
            while (i < arrayList.size() && str == null) {
                if (ROOT_FILES.contains(arrayList.get(i))) {
                    Matcher matcher = patternCompile.matcher((CharSequence) arrayList2.get(i));
                    if (matcher.find()) {
                        strGroup = matcher.group(1);
                    } else {
                        strGroup = str;
                    }
                } else {
                    strGroup = str;
                }
                i++;
                str = strGroup;
            }
        }
        if (str != null) {
            strBase = str;
            break;
        }
        Iterator it = arrayList.iterator();
        while (true) {
            if (!it.hasNext()) {
                strBase = str;
                break;
            }
            String str2 = (String) it.next();
            if (!ROOT_FILES.contains(str2)) {
                strBase = base(str2);
                break;
            }
        }
        String str3 = strBase == null ? "custom_module" : strBase;
        if (!ok(str3) || BUILTIN.equals(str3)) {
            throw new Exception("Couldn't work out a safe module id.");
        }
        File file2 = new File(file, str3);
        File file3 = new File(file2, "service.d");
        file3.mkdirs();
        ArrayList arrayList3 = new ArrayList();
        int i2 = 0;
        boolean z = false;
        while (i2 < arrayList.size()) {
            String str4 = (String) arrayList.get(i2);
            boolean zContains = ROOT_FILES.contains(str4);
            writeText(new File(zContains ? file2 : file3, str4), (String) arrayList2.get(i2));
            boolean z2 = ("service.sh".equals(str4) || "post-fs-data.sh".equals(str4)) ? true : z;
            if (!zContains && str4.endsWith(".sh")) {
                arrayList3.add(str4);
            }
            i2++;
            z = z2;
        }
        if (!z) {
            if (arrayList3.isEmpty()) {
                throw new Exception("No script (.sh) found in what you picked.");
            }
            StringBuilder sb = new StringBuilder("#!/system/bin/sh\nMODDIR=${0%/*}\n");
            sb.append("until [ \"$(getprop sys.boot_completed)\" = \"1\" ]; do sleep 3; done\n");
            Iterator it2 = arrayList3.iterator();
            while (it2.hasNext()) {
                sb.append("sh \"$MODDIR/service.d/").append((String) it2.next()).append("\" &\n");
            }
            writeText(new File(file2, "service.sh"), sb.toString());
        }
        if (iIndexOf < 0) {
            writeText(new File(file2, "module.prop"), "id=" + str3 + "\nname=" + str3.replace('_', ' ') + "\nversion=v1\nversionCode=1\nauthor=You\ndescription=Added with X4D Module Manager.\n");
        }
        if (file3.list() != null && file3.list().length == 0) {
            file3.delete();
        }
        return str3;
    }

    private static String clean(String str) {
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

    private static String base(String str) {
        int iLastIndexOf = str.lastIndexOf(46);
        if (iLastIndexOf > 0) {
            str = str.substring(0, iLastIndexOf);
        }
        String strReplaceAll = str.toLowerCase().replaceAll("[^a-z0-9._-]", "_");
        return strReplaceAll.length() == 0 ? "custom_module" : strReplaceAll;
    }

    private static String propValue(String str, String str2) {
        for (String str3 : str.split("\n")) {
            String strTrim = str3.trim();
            if (strTrim.startsWith(str2 + "=")) {
                return strTrim.substring(str2.length() + 1).trim();
            }
        }
        return null;
    }

    private static String readText(File file) throws Exception {
        FileInputStream fileInputStream = new FileInputStream(file);
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        byte[] bArr = new byte[4096];
        while (true) {
            int i = fileInputStream.read(bArr);
            if (i > 0) {
                byteArrayOutputStream.write(bArr, 0, i);
            } else {
                fileInputStream.close();
                return new String(byteArrayOutputStream.toByteArray(), "UTF-8").replace("\r\n", "\n");
            }
        }
    }

    private static void writeText(File file, String str) throws Exception {
        file.getParentFile().mkdirs();
        FileOutputStream fileOutputStream = new FileOutputStream(file);
        fileOutputStream.write(str.getBytes("UTF-8"));
        fileOutputStream.close();
    }

    private static void deleteTree(File file) {
        if (file != null && file.exists()) {
            File[] fileArrListFiles = file.listFiles();
            if (fileArrListFiles != null) {
                for (File file2 : fileArrListFiles) {
                    deleteTree(file2);
                }
            }
            file.delete();
        }
    }
}
