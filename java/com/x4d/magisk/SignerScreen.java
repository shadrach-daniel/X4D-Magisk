package com.x4d.magisk;

import android.app.Activity;
import android.content.Context;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.LruCache;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOverlay;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/* JADX INFO: loaded from: classes.dex */
public class SignerScreen extends FrameLayout {
    private final Activity act;
    private boolean closed;
    private int generation;
    private final LruCache<String, Drawable> icons;
    private final LinearLayout list;
    private final Runnable onClose;
    private final ExecutorService pool;
    private final TextView seeAll;
    private boolean showAll;
    private final TextView status;
    private final TextView title;
    private final Handler ui;

    @Override // android.widget.FrameLayout, android.view.ViewGroup
    protected /* bridge */ /* synthetic */ ViewGroup.LayoutParams generateDefaultLayoutParams() {
        return super.generateDefaultLayoutParams();
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup
    public /* bridge */ /* synthetic */ ViewGroup.LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        return super.generateLayoutParams(attributeSet);
    }

    @Override // android.view.ViewGroup, android.view.View
    public /* bridge */ /* synthetic */ ViewOverlay getOverlay() {
        return super.getOverlay();
    }

    public SignerScreen(Activity activity, Runnable runnable) {
        super(activity);
        this.ui = new Handler(Looper.getMainLooper());
        this.pool = Executors.newFixedThreadPool(2);
        this.icons = new LruCache<>(200);
        this.showAll = false;
        this.closed = false;
        this.generation = 0;
        this.act = activity;
        this.onClose = runnable;
        setClickable(true);
        setBackgroundColor(UI.bgColor());
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(1);
        addView(linearLayout, new FrameLayout.LayoutParams(-1, -1));
        LinearLayout linearLayout2 = new LinearLayout(activity);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.setPadding(dp(8.0f), dp(10.0f), dp(14.0f), dp(6.0f));
        TextView textView = new TextView(activity);
        textView.setText("←");
        textView.setTextSize(26.0f);
        textView.setTextColor(-1);
        textView.setGravity(17);
        textView.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.SignerScreen.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                SignerScreen.this.close();
            }
        });
        linearLayout2.addView(textView, new LinearLayout.LayoutParams(dp(48.0f), dp(48.0f)));
        this.title = new TextView(activity);
        this.title.setText("Shizuku Signer");
        this.title.setTextSize(22.0f);
        this.title.setTextColor(-1);
        this.title.setTypeface(Typeface.create("sans-serif-medium", 0));
        linearLayout2.addView(this.title, new LinearLayout.LayoutParams(0, -2, 1.0f));
        this.seeAll = new TextView(activity);
        this.seeAll.setTextSize(14.0f);
        this.seeAll.setTextColor(UI.VIOLET);
        this.seeAll.setTypeface(Typeface.create("sans-serif-medium", 0));
        this.seeAll.setPadding(dp(14.0f), dp(9.0f), dp(14.0f), dp(9.0f));
        this.seeAll.setBackground(chip());
        this.seeAll.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.SignerScreen.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                SignerScreen.this.showAll = !SignerScreen.this.showAll;
                SignerScreen.this.load();
            }
        });
        linearLayout2.addView(this.seeAll, new LinearLayout.LayoutParams(-2, -2));
        linearLayout.addView(linearLayout2);
        this.status = new TextView(activity);
        this.status.setTextSize(12.5f);
        this.status.setTextColor(-1711276033);
        this.status.setLineSpacing(dp(2.0f), 1.0f);
        this.status.setPadding(dp(20.0f), dp(2.0f), dp(20.0f), dp(10.0f));
        linearLayout.addView(this.status);
        ScrollView scrollView = new ScrollView(activity);
        scrollView.setVerticalScrollBarEnabled(false);
        scrollView.setOverScrollMode(2);
        this.list = new LinearLayout(activity);
        this.list.setOrientation(1);
        this.list.setPadding(dp(14.0f), dp(4.0f), dp(14.0f), dp(30.0f));
        scrollView.addView(this.list, new FrameLayout.LayoutParams(-1, -2));
        linearLayout.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        setAlpha(0.0f);
        setTranslationY(dp(40.0f));
        animate().alpha(1.0f).translationY(0.0f).setDuration(420L).setInterpolator(UI.SPRING).start();
        load();
    }

    private int dp(float f) {
        return UI.dp(this.act, f);
    }

    private GradientDrawable chip() {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(dp(18.0f));
        gradientDrawable.setColor(UI.alpha(UI.VIOLET, 40));
        gradientDrawable.setStroke(Math.max(1, dp(1.0f)), UI.alpha(UI.VIOLET, 120));
        return gradientDrawable;
    }

    private GradientDrawable rowBg() {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(dp(20.0f));
        gradientDrawable.setColor(UI.dark ? -15199213 : UI.alpha(UI.VIOLET, 22));
        gradientDrawable.setStroke(Math.max(1, dp(1.0f)), 536870911);
        return gradientDrawable;
    }

    public boolean isClosed() {
        return this.closed;
    }

    public void close() {
        if (!this.closed) {
            this.closed = true;
            this.pool.shutdownNow();
            animate().alpha(0.0f).translationY(dp(40.0f)).setDuration(240L).withEndAction(new Runnable() { // from class: com.x4d.magisk.SignerScreen.3
                @Override // java.lang.Runnable
                public void run() {
                    if (SignerScreen.this.onClose != null) {
                        SignerScreen.this.onClose.run();
                    }
                }
            }).start();
        }
    }

    private void updateHeader() {
        String str;
        this.seeAll.setText(this.showAll ? "Shizuku apps" : "See all apps");
        int iState = ShizukuHelper.state();
        if (iState == 2) {
            str = "Shizuku is running. Turn an app on to sign it for good.";
        } else if (iState == 1) {
            str = "Shizuku is running but this app has no access yet. Allow it in Shizuku to sign.";
        } else {
            str = "Shizuku is off. Signed apps keep working. Start Shizuku once to sign more.";
        }
        this.status.setText(str + "\nOn = permissions stay after Shizuku stops and after a restart.");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void load() {
        updateHeader();
        this.list.removeAllViews();
        TextView textView = new TextView(this.act);
        textView.setText("Loading apps…");
        textView.setTextColor(-1711276033);
        textView.setTextSize(14.0f);
        textView.setPadding(dp(8.0f), dp(20.0f), 0, 0);
        this.list.addView(textView);
        final int i = this.generation + 1;
        this.generation = i;
        final boolean z = this.showAll;
        final Context applicationContext = this.act.getApplicationContext();
        this.pool.execute(new Runnable() { // from class: com.x4d.magisk.SignerScreen.4
            @Override // java.lang.Runnable
            public void run() {
                final List<ShizukuSigner.App> listScan = ShizukuSigner.scan(applicationContext, z);
                SignerScreen.this.ui.post(new Runnable() { // from class: com.x4d.magisk.SignerScreen.4.1
                    @Override // java.lang.Runnable
                    public void run() {
                        if (!SignerScreen.this.closed && i == SignerScreen.this.generation) {
                            SignerScreen.this.fill(listScan);
                        }
                    }
                });
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void fill(List<ShizukuSigner.App> list) {
        this.list.removeAllViews();
        this.title.setText((this.showAll ? "All apps" : "Shizuku apps") + " · " + list.size());
        if (list.isEmpty()) {
            TextView textView = new TextView(this.act);
            textView.setText(this.showAll ? "No apps found." : "No app asks for Shizuku yet. Tap \"See all apps\" to pick any app.");
            textView.setTextColor(-1711276033);
            textView.setTextSize(14.0f);
            textView.setPadding(dp(8.0f), dp(20.0f), dp(8.0f), 0);
            this.list.addView(textView);
            return;
        }
        Iterator<ShizukuSigner.App> it = list.iterator();
        while (it.hasNext()) {
            this.list.addView(makeRow(it.next()), rowParams());
        }
    }

    private LinearLayout.LayoutParams rowParams() {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.setMargins(0, 0, 0, dp(8.0f));
        return layoutParams;
    }

    private View makeRow(final ShizukuSigner.App app) {
        LinearLayout linearLayout = new LinearLayout(this.act);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(dp(14.0f), dp(12.0f), dp(12.0f), dp(12.0f));
        linearLayout.setBackground(rowBg());
        ImageView imageView = new ImageView(this.act);
        imageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
        linearLayout.addView(imageView, new LinearLayout.LayoutParams(dp(44.0f), dp(44.0f)));
        loadIcon(app.pkg, imageView);
        LinearLayout linearLayout2 = new LinearLayout(this.act);
        linearLayout2.setOrientation(1);
        TextView textView = new TextView(this.act);
        textView.setText(app.label);
        textView.setTextSize(16.0f);
        textView.setTextColor(-1);
        textView.setSingleLine(true);
        textView.setEllipsize(TextUtils.TruncateAt.END);
        textView.setTypeface(Typeface.create("sans-serif-medium", 0));
        linearLayout2.addView(textView);
        TextView textView2 = new TextView(this.act);
        textView2.setText(app.pkg);
        textView2.setTextSize(12.0f);
        textView2.setTextColor(-1711276033);
        textView2.setSingleLine(true);
        textView2.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout2.addView(textView2);
        TextView textView3 = new TextView(this.act);
        textView3.setTextSize(11.0f);
        textView3.setPadding(0, dp(2.0f), 0, 0);
        if (app.canSign()) {
            textView3.setText(app.shortPerms());
            textView3.setTextColor(UI.alpha(UI.VIOLET, 230));
        } else {
            textView3.setText(app.usesShizuku ? "Talks to Shizuku itself, nothing to sign" : "Asks for no signable permission");
            textView3.setTextColor(-1996488705);
        }
        linearLayout2.addView(textView3);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams.setMargins(dp(12.0f), 0, dp(8.0f), 0);
        linearLayout.addView(linearLayout2, layoutParams);
        final Toggle toggle = new Toggle(this.act, UI.VIOLET);
        toggle.setChecked(app.signed, false);
        linearLayout.addView(toggle, new LinearLayout.LayoutParams(-2, -2));
        if (!app.canSign()) {
            toggle.setAlpha(0.3f);
            toggle.setLocked(true);
        } else {
            toggle.setListener(new Toggle.Listener() { // from class: com.x4d.magisk.SignerScreen.5
                @Override // com.x4d.magisk.Toggle.Listener
                public void onChanged(boolean z) {
                    SignerScreen.this.apply(app, toggle, z);
                }
            });
        }
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.SignerScreen.6
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (app.canSign()) {
                    toggle.flip();
                } else {
                    Toast.makeText(SignerScreen.this.act, app.usesShizuku ? app.label + " only uses Shizuku's service. It still needs Shizuku running when you use it." : app.label + " doesn't ask for any permission that can be signed.", 1).show();
                }
            }
        });
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void apply(final ShizukuSigner.App app, final Toggle toggle, final boolean z) {
        if (ShizukuHelper.state() != 2) {
            toggle.setChecked(!z, true);
            Toast.makeText(this.act, "Start Shizuku (or use root) and allow X4D, then try again. You only need it for this step.", 1).show();
            if (ShizukuHelper.state() == 1) {
                ShizukuHelper.requestPermission();
                return;
            }
            return;
        }
        final Context applicationContext = this.act.getApplicationContext();
        final ArrayList arrayList = new ArrayList(Collections.singletonList(app));
        this.pool.execute(new Runnable() { // from class: com.x4d.magisk.SignerScreen.7
            @Override // java.lang.Runnable
            public void run() {
                final String strRun = ShizukuSigner.run(applicationContext, arrayList, !z);
                SignerScreen.this.ui.post(new Runnable() { // from class: com.x4d.magisk.SignerScreen.7.1
                    @Override // java.lang.Runnable
                    public void run() {
                        if (!SignerScreen.this.closed) {
                            toggle.setChecked(app.signed, true);
                            Toast.makeText(SignerScreen.this.act, strRun, 1).show();
                        }
                    }
                });
            }
        });
    }

    private void loadIcon(final String str, final ImageView imageView) {
        Drawable drawable = this.icons.get(str);
        if (drawable != null) {
            imageView.setImageDrawable(drawable);
        } else {
            imageView.setTag(str);
            this.pool.execute(new Runnable() { // from class: com.x4d.magisk.SignerScreen.8
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        final Drawable applicationIcon = SignerScreen.this.act.getPackageManager().getApplicationIcon(str);
                        SignerScreen.this.icons.put(str, applicationIcon);
                        SignerScreen.this.ui.post(new Runnable() { // from class: com.x4d.magisk.SignerScreen.8.1
                            @Override // java.lang.Runnable
                            public void run() {
                                if (str.equals(imageView.getTag())) {
                                    imageView.setImageDrawable(applicationIcon);
                                }
                            }
                        });
                    } catch (Throwable th) {
                    }
                }
            });
        }
    }
}
