package com.x4d.magisk;

import android.animation.ValueAnimator;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.LruCache;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOverlay;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.LinearInterpolator;
import android.widget.AbsListView;
import android.widget.BaseAdapter;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.ScrollView;
import android.widget.TextView;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/* JADX INFO: loaded from: classes.dex */
public class MainActivity extends Activity {
    private static final int ACCENT = -11337776;
    private BaseAdapter adapter;
    private Toggle allToggle;
    private TextView autoDesc;
    private LiquidBackground bg;
    private GlassLayout boostBtn;
    private TextView boostLabel;
    private TextView gamesSub;
    private ListView list;
    private TextView logView;
    private GlassLayout masterBtn;
    private TextView masterLabel;
    private ModuleScreen moduleScreen;
    private TextView msg;
    private NavBar nav;
    private OrbView orb;
    private TextView orbSub;
    private TextView orbTitle;
    private FrameLayout pages;
    private FrameLayout root;
    private TextView saVal;
    private GlassLayout setupBtn;
    private TextView setupLabel;
    private FrameLayout sheetLayer;
    private TextView shzVal;
    private SignerScreen signerScreen;
    private TextView statView;
    private Toggle tAdaptive;
    private Toggle tAuto;
    private Toggle tBatt;
    private Toggle tBoot;
    private Toggle tFrame;
    private Toggle tOvl;
    private Toggle tPerf;
    private Toggle tRam;
    private Toggle tSaver;
    private ValueAnimator titleAnim;
    private TextView vDns;
    private TextView vDriver;
    private TextView vFps;
    private TextView vKeep;
    private TextView vMod;
    private TextView vOvlApps;
    private TextView vOvlMode;
    private TextView vOvlPos;
    private TextView vOvlTarget;
    private TextView vRamMode;
    private TextView vRamWatch;
    private TextView vRefresh;
    private TextView vSaverLvl;
    private TextView vTheme;
    private TextView vThermal;
    private TextView vTouch;
    private static final String[] RAM_WATCH = {"Off", "Adaptive", "Every 5 minutes"};
    private static final String[] OVL_TARGET = {"Current app", "Selected apps", "My games"};
    private static final String[] OVL_MODE = {"Choose", "Choose", "Choose"};
    private static final String[] OVL_POS = {"Top left", "Top right", "Bottom left", "Bottom right"};
    private static final String[] THERMAL = {"Daily", "Performance", "Gaming"};
    private static final String[] THERMAL_SUB = {"No forced boost, for everyday use", "Performance game mode and top refresh rate", "Everything on, plus fixed performance mode"};
    private static final int[] FPS = {0, 30, 45, 60, 90, 120, 144};
    private static final String[] DRIVER = {"Default", "Game driver", "System driver"};
    private static final String[] DRIVER_SUB = {"Let the phone decide", "Use the updatable game driver for the boosted game", "Force the stock system driver for the boosted game"};
    private static final String[] TOUCH = {"Default", "Responsive", "Max response"};
    private static final String[] TOUCH_SUB = {"System tap and long-press timing", "Shorter long-press and tap timing", "Fastest long-press and tap timing"};
    private final Handler ui = new Handler(Looper.getMainLooper());
    private final View[] page = new View[4];
    private final LinearLayout[] cols = new LinearLayout[4];
    private int cur = 0;
    private boolean settingUp = false;
    private long lastKick = 0;
    private boolean showAll = false;
    private final ArrayList<Games.App> apps = new ArrayList<>();
    private Set<String> picked = new HashSet();
    private final HashSet<Integer> animatedRows = new HashSet<>();
    private final ExecutorService pool = Executors.newFixedThreadPool(2);
    private final LruCache<String, Drawable> icons = new LruCache<>(150);
    private final Runnable tick = new Runnable() { // from class: com.x4d.magisk.MainActivity.1
        @Override // java.lang.Runnable
        public void run() {
            MainActivity.this.refresh();
            MainActivity.this.ui.postDelayed(this, 1000L);
        }
    };
    private boolean cleaning = false;

    private interface Pick {
        void onPick(int i);
    }

    public void pickDns() {
        RishPanel.show(this);
    }

    public void pickOvlMode() {
        StatsInfo.pick(this);
    }

    public void pickRefresh() {
        GameTune.pickRefresh(this);
    }

    public void pickTheme() {
        Theme.pick(this);
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        if (Prefs.num(this, "theme", 0) == 1) {
        }
        this.root = new FrameLayout(this);
        this.root.setBackgroundColor(UI.bgColor());
        this.bg = new LiquidBackground(this);
        this.root.addView(this.bg, new FrameLayout.LayoutParams(-1, -1));
        this.pages = new FrameLayout(this);
        this.root.addView(this.pages, new FrameLayout.LayoutParams(-1, -1));
        this.page[0] = buildHome();
        this.page[1] = buildGames();
        this.page[2] = buildConfig();
        this.page[3] = buildWatch();
        int i = 0;
        while (i < 4) {
            this.pages.addView(this.page[i], new FrameLayout.LayoutParams(-1, -1));
            this.page[i].setVisibility(i == 0 ? 0 : 8);
            i++;
        }
        this.nav = new NavBar(this);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -2, 80);
        layoutParams.setMargins(UI.dp(this, 14.0f), 0, UI.dp(this, 14.0f), UI.dp(this, 12.0f));
        this.root.addView(this.nav, layoutParams);
        this.nav.setListener(new NavBar.Listener() { // from class: com.x4d.magisk.MainActivity.2
            @Override // com.x4d.magisk.NavBar.Listener
            public void onSelect(int i2) {
                MainActivity.this.showTab(i2);
            }
        });
        setContentView(this.root);
        refreshConfig();
        refreshWatchToggles();
        enter(this.cols[0]);
        scanGames();
        AdbActivity.attach(this);
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        Perms.onResume(this);
        ScriptKeeper.resume(this);
        ModuleInstaller.refreshAsync(this, new Runnable() { // from class: com.x4d.magisk.MainActivity.3
            @Override // java.lang.Runnable
            public void run() {
                MainActivity.this.refreshWatchToggles();
            }
        });
        this.ui.post(this.tick);
        if (this.titleAnim != null) {
            this.titleAnim.start();
        }
        if (XiaomiPerf.on(this, "master", false) || Prefs.bool(this, "ovl", false)) {
            GuardService.start(this);
        }
    }

    @Override // android.app.Activity
    protected void onPause() {
        super.onPause();
        this.ui.removeCallbacks(this.tick);
        if (this.titleAnim != null) {
            this.titleAnim.cancel();
        }
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        this.pool.shutdownNow();
        super.onDestroy();
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        if (this.moduleScreen != null) {
            this.moduleScreen.close();
            return;
        }
        if (this.signerScreen != null) {
            this.signerScreen.close();
            return;
        }
        if (this.sheetLayer == null) {
            if (this.cur == 0) {
                super.onBackPressed();
                return;
            } else {
                showTab(0);
                return;
            }
        }
        dismissSheet();
    }

    private TextView text(String str, float f, int i) {
        TextView textView = new TextView(this);
        textView.setText(str);
        textView.setTextSize(f);
        textView.setTextColor(i);
        return textView;
    }

    private TextView medium(String str, float f, int i) {
        TextView textViewText = text(str, f, i);
        textViewText.setTypeface(Typeface.create("sans-serif-medium", 0));
        return textViewText;
    }

    private LinearLayout.LayoutParams lp(int i, int i2, int i3, int i4, int i5, int i6) {
        return lp(i, i2, i3, i4, i5, i6, 0.0f);
    }

    private LinearLayout.LayoutParams lp(int i, int i2, int i3, int i4, int i5, int i6, float f) {
        if (i > 0) {
            i = UI.dp(this, i);
        }
        if (i2 > 0) {
            i2 = UI.dp(this, i2);
        }
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(i, i2, f);
        layoutParams.setMargins(UI.dp(this, i3), UI.dp(this, i4), UI.dp(this, i5), UI.dp(this, i6));
        return layoutParams;
    }

    private int dp(float f) {
        return UI.dp(this, f);
    }

    private void squish(View view, final float f, final float f2) {
        view.setOnTouchListener(new View.OnTouchListener() { // from class: com.x4d.magisk.MainActivity.4
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view2, MotionEvent motionEvent) {
                int action = motionEvent.getAction();
                if (action == 0) {
                    view2.animate().scaleX(f).scaleY(f2).setDuration(130L).setInterpolator(new DecelerateInterpolator()).start();
                    return false;
                }
                if (action == 1 || action == 3) {
                    view2.animate().scaleX(1.0f).scaleY(1.0f).setDuration(850L).setInterpolator(UI.SPRING).start();
                    return false;
                }
                return false;
            }
        });
    }

    private GlassLayout button(String str, int i) {
        GlassLayout glassLayout = new GlassLayout(this, 32.0f, i);
        glassLayout.setGravity(17);
        TextView textViewMedium = medium(str, 17.0f, -1);
        textViewMedium.setGravity(17);
        glassLayout.addView(textViewMedium);
        glassLayout.setClickable(true);
        glassLayout.setRipple(true);
        squish(glassLayout, 0.95f, 0.9f);
        return glassLayout;
    }

    private void setLabel(GlassLayout glassLayout, String str) {
        ((TextView) glassLayout.getChildAt(0)).setText(str);
    }

    private GlassLayout row(String str, String str2, int i, View view) {
        GlassLayout glassLayout = new GlassLayout(this, 20.0f, i);
        glassLayout.setCalm(true);
        glassLayout.setOrientation(0);
        glassLayout.setGravity(16);
        glassLayout.setPadding(dp(16.0f), dp(14.0f), dp(14.0f), dp(14.0f));
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.addView(medium(str, 16.0f, -1));
        if (str2 != null) {
            TextView textViewText = text(str2, 12.0f, -1711276033);
            textViewText.setPadding(0, dp(2.0f), 0, 0);
            linearLayout.addView(textViewText);
        }
        glassLayout.addView(linearLayout, lp(0, -2, 0, 0, 0, 0, 1.0f));
        if (view != null) {
            glassLayout.addView(view, lp(-2, -2, 10, 0, 0, 0));
        }
        glassLayout.setClickable(true);
        glassLayout.setRipple(true);
        squish(glassLayout, 0.975f, 0.96f);
        return glassLayout;
    }

    private TextView value(int i) {
        TextView textViewMedium = medium("", 13.0f, i);
        textViewMedium.setGravity(16);
        return textViewMedium;
    }

    private TextView section(String str) {
        TextView textViewMedium = medium(str, 18.0f, ACCENT);
        textViewMedium.setPadding(dp(4.0f), 0, 0, 0);
        return textViewMedium;
    }

    private ScrollView scroller(LinearLayout linearLayout) {
        ScrollView scrollView = new ScrollView(this);
        scrollView.setVerticalScrollBarEnabled(false);
        scrollView.setOverScrollMode(2);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(18.0f), dp(16.0f), dp(18.0f), dp(110.0f));
        scrollView.addView(linearLayout, new FrameLayout.LayoutParams(-1, -2));
        scrollView.setOnScrollChangeListener(new View.OnScrollChangeListener() { // from class: com.x4d.magisk.MainActivity.5
            @Override // android.view.View.OnScrollChangeListener
            public void onScrollChange(View view, int i, int i2, int i3, int i4) {
                MainActivity.this.bg.setScroll(i2);
            }
        });
        return scrollView;
    }

    private void pageTitle(LinearLayout linearLayout, String str, String str2) {
        linearLayout.addView(medium(str, 28.0f, -1), lp(-2, -2, 2, 0, 0, 2));
        linearLayout.addView(text(str2, 13.0f, -1711276033), lp(-2, -2, 3, 0, 0, 14));
    }

    public void say(String str) {
        this.msg.setText(str);
        this.msg.setAlpha(0.0f);
        this.msg.animate().alpha(1.0f).setDuration(450L).start();
    }

    private void enter(LinearLayout linearLayout) {
        if (linearLayout != null) {
            for (int i = 0; i < linearLayout.getChildCount(); i++) {
                View childAt = linearLayout.getChildAt(i);
                childAt.animate().cancel();
                childAt.setAlpha(0.0f);
                childAt.setTranslationY(dp(46.0f));
                childAt.setScaleX(0.95f);
                childAt.setScaleY(0.92f);
                childAt.animate().alpha(1.0f).translationY(0.0f).scaleX(1.0f).scaleY(1.0f).setStartDelay(50 + (((long) i) * 65)).setDuration(950L).setInterpolator(UI.SPRING).start();
            }
        }
    }

    public void showTab(int i) {
        if (i != this.cur) {
            final View view = this.page[this.cur];
            View view2 = this.page[i];
            boolean z = i > this.cur;
            this.cur = i;
            this.nav.select(i, false);
            view.animate().cancel();
            view2.animate().cancel();
            view.animate().alpha(0.0f).translationX(dp(z ? -36.0f : 36.0f)).setDuration(180L).withEndAction(new Runnable() { // from class: com.x4d.magisk.MainActivity.6
                @Override // java.lang.Runnable
                public void run() {
                    if (MainActivity.this.page[MainActivity.this.cur] != view) {
                        view.setVisibility(8);
                    }
                }
            }).start();
            view2.setVisibility(0);
            view2.setAlpha(0.0f);
            view2.setTranslationX(dp(z ? 56.0f : -56.0f));
            view2.animate().alpha(1.0f).translationX(0.0f).setDuration(560L).setInterpolator(UI.SPRING).start();
            enter(this.cols[i]);
            if (i == 1) {
                scanGames();
            }
            if (i == 2) {
                refreshConfig();
            }
            if (i == 3) {
                refreshWatchToggles();
            }
            refresh();
        }
    }

    private void sheet(String str, String[] strArr, String[] strArr2, int i, final Pick pick) {
        if (this.sheetLayer == null) {
            FrameLayout frameLayout = new FrameLayout(this);
            frameLayout.setClickable(true);
            View view = new View(this);
            view.setBackgroundColor(-1342177280);
            view.setAlpha(0.0f);
            view.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.MainActivity.7
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    MainActivity.this.dismissSheet();
                }
            });
            frameLayout.addView(view, new FrameLayout.LayoutParams(-1, -1));
            GlassLayout glassLayout = new GlassLayout(this, 28.0f, ACCENT);
            glassLayout.setPadding(dp(18.0f), dp(18.0f), dp(18.0f), dp(14.0f));
            glassLayout.addView(medium(str, 19.0f, -1), lp(-2, -2, 4, 0, 0, 10));
            LinearLayout linearLayout = new LinearLayout(this);
            linearLayout.setOrientation(1);
            int i2 = 0;
            while (true) {
                final int i3 = i2;
                if (i3 < strArr.length) {
                    LinearLayout linearLayout2 = new LinearLayout(this);
                    linearLayout2.setOrientation(0);
                    linearLayout2.setGravity(16);
                    linearLayout2.setPadding(dp(8.0f), dp(12.0f), dp(8.0f), dp(12.0f));
                    boolean z = i3 == i;
                    linearLayout2.addView(medium(z ? "●" : "○", 16.0f, z ? ACCENT : -2130706433), lp(-2, -2, 0, 0, 12, 0));
                    LinearLayout linearLayout3 = new LinearLayout(this);
                    linearLayout3.setOrientation(1);
                    linearLayout3.addView(z ? medium(strArr[i3], 16.0f, ACCENT) : text(strArr[i3], 16.0f, -1));
                    if (strArr2 != null && strArr2[i3] != null) {
                        linearLayout3.addView(text(strArr2[i3], 12.0f, -1996488705));
                    }
                    linearLayout2.addView(linearLayout3, lp(0, -2, 0, 0, 0, 0, 1.0f));
                    linearLayout2.setClickable(true);
                    linearLayout2.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.MainActivity.8
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view2) {
                            MainActivity.this.dismissSheet();
                            pick.onPick(i3);
                        }
                    });
                    linearLayout.addView(linearLayout2);
                    i2 = i3 + 1;
                } else {
                    final int i4 = (int) (getResources().getDisplayMetrics().heightPixels * 0.55f);
                    ScrollView scrollView = new ScrollView(this) { // from class: com.x4d.magisk.MainActivity.9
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

                        @Override // android.widget.ScrollView, android.widget.FrameLayout, android.view.View
                        protected void onMeasure(int i5, int i6) {
                            super.onMeasure(i5, View.MeasureSpec.makeMeasureSpec(i4, Integer.MIN_VALUE));
                        }
                    };
                    scrollView.setVerticalScrollBarEnabled(false);
                    scrollView.addView(linearLayout, new FrameLayout.LayoutParams(-1, -2));
                    glassLayout.addView(scrollView, new LinearLayout.LayoutParams(-1, -2));
                    FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -2, 80);
                    layoutParams.setMargins(dp(12.0f), 0, dp(12.0f), dp(12.0f));
                    frameLayout.addView(glassLayout, layoutParams);
                    this.root.addView(frameLayout, new FrameLayout.LayoutParams(-1, -1));
                    this.sheetLayer = frameLayout;
                    view.animate().alpha(1.0f).setDuration(240L).start();
                    glassLayout.setTranslationY(dp(520.0f));
                    glassLayout.animate().translationY(0.0f).setDuration(650L).setInterpolator(UI.SPRING).start();
                    return;
                }
            }
        }
    }

    public void dismissSheet() {
        final FrameLayout frameLayout = this.sheetLayer;
        if (frameLayout != null) {
            this.sheetLayer = null;
            frameLayout.getChildAt(1).animate().translationY(dp(600.0f)).setDuration(260L).start();
            frameLayout.getChildAt(0).animate().alpha(0.0f).setDuration(260L).withEndAction(new Runnable() { // from class: com.x4d.magisk.MainActivity.10
                @Override // java.lang.Runnable
                public void run() {
                    MainActivity.this.root.removeView(frameLayout);
                }
            }).start();
        }
    }

    private View buildHome() {
        LinearLayout linearLayout = new LinearLayout(this);
        this.cols[0] = linearLayout;
        final TextView textViewMedium = medium("X4D Magisk", 34.0f, -1);
        textViewMedium.setLetterSpacing(0.02f);
        final float fDp = dp(260.0f);
        final LinearGradient linearGradient = new LinearGradient(0.0f, 0.0f, fDp, 0.0f, new int[]{ACCENT, UI.CYAN, UI.VIOLET, ACCENT}, (float[]) null, Shader.TileMode.MIRROR);
        textViewMedium.getPaint().setShader(linearGradient);
        linearLayout.addView(textViewMedium, lp(-2, -2, 2, 0, 0, 2));
        this.titleAnim = ValueAnimator.ofFloat(0.0f, 1.0f);
        this.titleAnim.setDuration(6000L);
        this.titleAnim.setRepeatCount(-1);
        this.titleAnim.setInterpolator(new LinearInterpolator());
        final Matrix matrix = new Matrix();
        this.titleAnim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.x4d.magisk.MainActivity.11
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator) {
                matrix.setTranslate(((Float) valueAnimator.getAnimatedValue()).floatValue() * fDp * 2.0f, 0.0f);
                linearGradient.setLocalMatrix(matrix);
                textViewMedium.invalidate();
            }
        });
        TextView textViewMedium2 = medium("DEVELOPED BY X4D DEVS", 11.0f, -1711276033);
        textViewMedium2.setLetterSpacing(0.28f);
        linearLayout.addView(textViewMedium2, lp(-2, -2, 3, 0, 0, 14));
        GlassLayout glassLayout = new GlassLayout(this, 30.0f, ACCENT);
        glassLayout.setGravity(1);
        glassLayout.setPadding(dp(16.0f), dp(8.0f), dp(16.0f), dp(18.0f));
        this.orb = new OrbView(this);
        glassLayout.addView(this.orb, lp(-1, -2, 0, 0, 0, 0));
        this.orbTitle = medium("", 20.0f, -1);
        this.orbTitle.setGravity(17);
        glassLayout.addView(this.orbTitle, lp(-1, -2, 0, 0, 0, 4));
        this.orbSub = text("", 13.0f, -1426063361);
        this.orbSub.setGravity(17);
        glassLayout.addView(this.orbSub, lp(-1, -2, 8, 0, 8, 0));
        linearLayout.addView(glassLayout, lp(-1, -2, 0, 0, 0, 14));
        ConnCard.add(this, linearLayout);
        this.masterBtn = button("Watchdog: OFF", ACCENT);
        this.masterLabel = (TextView) this.masterBtn.getChildAt(0);
        this.masterBtn.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.MainActivity.12
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.toggleMaster();
            }
        });
        linearLayout.addView(this.masterBtn, lp(-1, 64, 0, 0, 0, 10));
        this.boostBtn = button("Boost now", UI.VIOLET);
        this.boostLabel = (TextView) this.boostBtn.getChildAt(0);
        this.boostBtn.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.MainActivity.13
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.toggleBoost();
            }
        });
        linearLayout.addView(this.boostBtn, lp(-1, 64, 0, 0, 0, 14));
        GlassLayout glassLayout2 = new GlassLayout(this, 24.0f, UI.CYAN);
        glassLayout2.setCalm(true);
        glassLayout2.setPadding(dp(18.0f), dp(16.0f), dp(18.0f), dp(16.0f));
        this.shzVal = medium("", 14.0f, -1);
        this.saVal = medium("", 14.0f, -1);
        capLine("Shizuku", this.shzVal);
        lp(-1, -2, 0, 0, 0, 8);
        glassLayout2.addView(capLine("Works without Shizuku", this.saVal), lp(-1, -2, 0, 0, 0, 14));
        this.setupBtn = button("Review permissions", UI.CYAN);
        this.setupLabel = (TextView) this.setupBtn.getChildAt(0);
        this.setupBtn.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.MainActivity.14
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PermsModal.show(MainActivity.this);
            }
        });
        glassLayout2.addView(this.setupBtn, lp(-1, 56, 0, 0, 0, 0));
        linearLayout.addView(glassLayout2, lp(-1, -2, 0, 0, 0, 12));
        linearLayout.addView(section("Clean"), lp(-2, -2, 2, 4, 0, 8));
        GlassLayout glassLayoutButton = button("Clean RAM", UI.CYAN);
        glassLayoutButton.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.MainActivity.15
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.runCleanRam();
            }
        });
        linearLayout.addView(glassLayoutButton, lp(-1, 56, 0, 0, 0, 8));
        GlassLayout glassLayoutButton2 = button("Deep clean", UI.VIOLET);
        glassLayoutButton2.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.MainActivity.16
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.runDeepClean();
            }
        });
        linearLayout.addView(glassLayoutButton2, lp(-1, 56, 0, 0, 0, 8));
        GlassLayout glassLayoutButton3 = button("Clean junk files", UI.AMBER);
        glassLayoutButton3.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.MainActivity.17
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.runJunkClean();
            }
        });
        linearLayout.addView(glassLayoutButton3, lp(-1, 56, 0, 0, 0, 12));
        this.msg = text("", 13.0f, -855638017);
        this.msg.setGravity(17);
        linearLayout.addView(this.msg, lp(-1, -2, 8, 4, 8, 0));
        Bomm.addRow(this, linearLayout);
        return scroller(linearLayout);
    }

    private LinearLayout capLine(String str, TextView textView) {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setGravity(16);
        linearLayout.addView(text(str, 14.0f, -855638017), lp(0, -2, 0, 0, 0, 0, 1.0f));
        linearLayout.addView(textView);
        return linearLayout;
    }

    public void toggleMaster() {
        boolean z = !Prefs.bool(this, "master", false);
        Prefs.setBool(this, "master", z);
        if (z) {
            askNotifications();
            GuardService.start(this);
            askBattery();
            if (!Caps.usage(this) && ShizukuHelper.state() != 2) {
                say("Auto-detect needs Usage access or Shizuku. Tap Review permissions.");
            } else {
                say("Watchdog on. Open a selected game and it boosts automatically.");
            }
        } else {
            if (XiaomiPerf.keep(this, "ovl", false)) {
                GuardService.start(this);
            } else {
                GuardService.stop(this);
            }
            say("Watchdog off. Everything was restored.");
        }
        refresh();
    }

    public void toggleBoost() {
        boolean z = !Prefs.bool(this, "manual", false);
        Prefs.setBool(this, "manual", z);
        if (z && !Prefs.bool(this, "master", false)) {
            askNotifications();
        }
        GuardService.start(this);
        say(z ? "Manual boost on until you switch it off." : "Manual boost off.");
        refresh();
    }

    private void askBattery() {
        if (!Caps.battery(this)) {
            if (ShizukuHelper.state() == 2) {
                final Context applicationContext = getApplicationContext();
                new Thread(new Runnable() { // from class: com.x4d.magisk.MainActivity.18
                    @Override // java.lang.Runnable
                    public void run() {
                        try {
                            Caps.exemptBattery(applicationContext);
                        } catch (Throwable th) {
                        }
                    }
                }).start();
            } else {
                try {
                    startActivity(new Intent("android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS", Uri.parse("package:" + getPackageName())));
                } catch (Throwable th) {
                    try {
                        startActivity(new Intent("android.settings.IGNORE_BATTERY_OPTIMIZATION_SETTINGS"));
                    } catch (Throwable th2) {
                    }
                }
            }
        }
    }

    public void overlayToggled(boolean z) {
        Prefs.setBool(this, "ovl", z);
        if (!z) {
            GuardService.start(this);
            say("Stats overlay off.");
            return;
        }
        askNotifications();
        if (Caps.overlay(this)) {
            startOverlay();
        } else if (ShizukuHelper.state() == 2) {
            final Context applicationContext = getApplicationContext();
            new Thread(new Runnable() { // from class: com.x4d.magisk.MainActivity.19
                @Override // java.lang.Runnable
                public void run() {
                    final boolean zGrantOverlay = false;
                    try {
                        zGrantOverlay = Caps.grantOverlay(applicationContext);
                    } catch (Throwable th) {
                    }
                    MainActivity.this.ui.post(new Runnable() { // from class: com.x4d.magisk.MainActivity.19.1
                        @Override // java.lang.Runnable
                        public void run() {
                            if (zGrantOverlay) {
                                MainActivity.this.startOverlay();
                            } else {
                                MainActivity.this.overlayDenied();
                            }
                        }
                    });
                }
            }).start();
        } else {
            overlayDenied();
        }
    }

    public void startOverlay() {
        GuardService.start(this);
        final Context applicationContext = getApplicationContext();
        if (ShizukuHelper.state() == 2) {
            new Thread(new Runnable() { // from class: com.x4d.magisk.MainActivity.20
                @Override // java.lang.Runnable
                public void run() {
                    LocalShell.grantDump(applicationContext);
                }
            }).start();
            say("Stats overlay on. Once granted, it also works with Shizuku off.");
        } else if (LocalShell.dumpGranted(this)) {
            say("Stats overlay on. Reading FPS on its own, no Shizuku needed.");
        } else {
            say("Overlay on. Display rate works now. Run Review permissions once with Shizuku to read app FPS without it.");
        }
    }

    public void overlayDenied() {
        Prefs.setBool(this, "ovl", false);
        this.tOvl.setChecked(false, true);
        try {
            startActivity(new Intent("android.settings.action.MANAGE_OVERLAY_PERMISSION", Uri.parse("package:" + getPackageName())));
        } catch (Throwable th) {
        }
        say("Allow 'Display over other apps', then switch the overlay on again.");
    }

    private boolean startClean(String str) {
        if (this.cleaning) {
            say("Already cleaning…");
            return false;
        }
        this.cleaning = true;
        say(str);
        return true;
    }

    public void finishClean(final String str) {
        this.ui.post(new Runnable() { // from class: com.x4d.magisk.MainActivity.21
            @Override // java.lang.Runnable
            public void run() {
                MainActivity.this.cleaning = false;
                MainActivity.this.say(str);
            }
        });
    }

    public void runCleanRam() {
        if (startClean("Cleaning RAM…")) {
            final Context applicationContext = getApplicationContext();
            new Thread(new Runnable() { // from class: com.x4d.magisk.MainActivity.22
                @Override // java.lang.Runnable
                public void run() {
                    long jCleanRam = Cleaner.cleanRam(applicationContext);
                    Boost.log("Clean RAM · freed " + UI.fmt(jCleanRam));
                    MainActivity.this.finishClean("RAM cleaned · freed " + UI.fmt(jCleanRam));
                }
            }).start();
        }
    }

    public void runDeepClean() {
        if (this.cleaning) {
            say("Already cleaning…");
        } else if (!Prefs.bool(this, "deepOk", false)) {
            new AlertDialog.Builder(this, android.R.style.Theme.DeviceDefault.Dialog.Alert).setTitle("Deep clean").setMessage("Cleans background apps and caches, and removes old temp files, thumbnails, trash and empty folders from your storage. Your photos, videos and documents are never touched.").setPositiveButton("Deep clean", new DialogInterface.OnClickListener() { // from class: com.x4d.magisk.MainActivity.23
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i) {
                    Prefs.setBool(MainActivity.this, "deepOk", true);
                    MainActivity.this.doDeepClean();
                }
            }).setNegativeButton("Cancel", (DialogInterface.OnClickListener) null).show();
        } else {
            doDeepClean();
        }
    }

    public void doDeepClean() {
        if (startClean("Deep cleaning… this takes a few seconds.")) {
            final Context applicationContext = getApplicationContext();
            new Thread(new Runnable() { // from class: com.x4d.magisk.MainActivity.24
                @Override // java.lang.Runnable
                public void run() {
                    Cleaner.Deep deepDeepClean = Cleaner.deepClean(applicationContext);
                    StringBuilder sb = new StringBuilder("Deep clean done · RAM +" + UI.fmt(deepDeepClean.ram) + " · storage +" + UI.fmt(deepDeepClean.disk));
                    if (deepDeepClean.shell && deepDeepClean.stopped > 0) {
                        sb.append(" · ").append(deepDeepClean.stopped).append(" apps force-stopped");
                    }
                    if (!deepDeepClean.junk) {
                        sb.append(". Allow All files access to also clean junk files.");
                    } else if (!deepDeepClean.shell) {
                        sb.append(". Other apps' caches need Shizuku or root at that moment.");
                    }
                    Boost.log("Deep clean · RAM +" + UI.fmt(deepDeepClean.ram) + " · storage +" + UI.fmt(deepDeepClean.disk));
                    MainActivity.this.finishClean(sb.toString());
                }
            }).start();
        }
    }

    public void runJunkClean() {
        if (this.cleaning) {
            say("Already cleaning…");
            return;
        }
        final Context applicationContext = getApplicationContext();
        if (!Cleaner.hasStorage(applicationContext)) {
            if (ShizukuHelper.state() == 2) {
                startClean("Granting storage access…");
                new Thread(new Runnable() { // from class: com.x4d.magisk.MainActivity.25
                    @Override // java.lang.Runnable
                    public void run() {
                        final boolean zGrantStorage = Cleaner.grantStorage(applicationContext);
                        MainActivity.this.ui.post(new Runnable() { // from class: com.x4d.magisk.MainActivity.25.1
                            @Override // java.lang.Runnable
                            public void run() {
                                MainActivity.this.cleaning = false;
                                if (!zGrantStorage) {
                                    MainActivity.this.askAllFiles();
                                } else {
                                    MainActivity.this.runJunkClean();
                                }
                            }
                        });
                    }
                }).start();
                return;
            } else {
                askAllFiles();
                return;
            }
        }
        startClean("Scanning storage…");
        new Thread(new Runnable() { // from class: com.x4d.magisk.MainActivity.26
            @Override // java.lang.Runnable
            public void run() {
                final Cleaner.Scan scanScanJunk = Cleaner.scanJunk();
                MainActivity.this.ui.post(new Runnable() { // from class: com.x4d.magisk.MainActivity.26.1
                    @Override // java.lang.Runnable
                    public void run() {
                        MainActivity.this.cleaning = false;
                        MainActivity.this.junkDialog(scanScanJunk);
                    }
                });
            }
        }).start();
    }

    public void askAllFiles() {
        try {
            if (Build.VERSION.SDK_INT >= 30) {
                startActivity(new Intent("android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION", Uri.parse("package:" + getPackageName())));
            } else {
                requestPermissions(new String[]{"android.permission.WRITE_EXTERNAL_STORAGE"}, 7);
            }
        } catch (Throwable th) {
            try {
                startActivity(new Intent("android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"));
            } catch (Throwable th2) {
            }
        }
        say("Allow 'All files access' for X4D Magisk, then tap Clean junk files again. With Shizuku you only need to do this once from Review permissions.");
    }

    public void junkDialog(final Cleaner.Scan scan) {
        final Intent intentSystemCacheIntent;
        String[] strArr = new String[Cleaner.CATS.length];
        final boolean[] zArr = new boolean[Cleaner.CATS.length];
        long jBytes = 0;
        int i = 0;
        while (i < strArr.length) {
            strArr[i] = Cleaner.CATS[i] + "  ·  " + scan.describe(i);
            zArr[i] = i != 4;
            if (zArr[i]) {
                jBytes += scan.bytes(i);
            }
            i++;
        }
        AlertDialog.Builder negativeButton = new AlertDialog.Builder(this, android.R.style.Theme.DeviceDefault.Dialog.Alert).setTitle("Junk found · " + UI.fmt(jBytes)).setMultiChoiceItems(strArr, zArr, new DialogInterface.OnMultiChoiceClickListener() { // from class: com.x4d.magisk.MainActivity.28
            @Override // android.content.DialogInterface.OnMultiChoiceClickListener
            public void onClick(DialogInterface dialogInterface, int i2, boolean z) {
                zArr[i2] = z;
            }
        }).setPositiveButton("Clean", new DialogInterface.OnClickListener() { // from class: com.x4d.magisk.MainActivity.27
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i2) {
                MainActivity.this.doJunkDelete(scan, zArr);
            }
        }).setNegativeButton("Cancel", (DialogInterface.OnClickListener) null);
        if (ShizukuHelper.state() != 2 && (intentSystemCacheIntent = Cleaner.systemCacheIntent(this)) != null) {
            negativeButton.setNeutralButton("App caches", new DialogInterface.OnClickListener() { // from class: com.x4d.magisk.MainActivity.29
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i2) {
                    try {
                        MainActivity.this.startActivity(intentSystemCacheIntent);
                    } catch (Throwable th) {
                    }
                }
            });
        }
        negativeButton.show();
    }

    public void doJunkDelete(final Cleaner.Scan scan, final boolean[] zArr) {
        if (startClean("Cleaning junk…")) {
            final Context applicationContext = getApplicationContext();
            new Thread(new Runnable() { // from class: com.x4d.magisk.MainActivity.30
                @Override // java.lang.Runnable
                public void run() {
                    long jDeleteJunk = Cleaner.deleteJunk(scan, zArr);
                    long jCleanCaches = 0;
                    boolean z = ShizukuHelper.state() == 2;
                    if (z) {
                        jCleanCaches = Cleaner.cleanCaches(applicationContext);
                    }
                    Boost.log("Junk clean · freed " + UI.fmt(jDeleteJunk + jCleanCaches));
                    MainActivity.this.finishClean("Junk cleaned · freed " + UI.fmt(jDeleteJunk) + (z ? " + " + UI.fmt(jCleanCaches) + " of app caches" : ". App caches need Shizuku or root at that moment."));
                }
            }).start();
        }
    }

    public void pickRamWatch() {
        sheet("RAM watchdog", RAM_WATCH, new String[]{"No automatic cleaning outside games", "Adaptive: cleans background apps when free RAM runs low, sooner while you scroll or watch in heavy apps like TikTok, even if they are not selected as games", "Cleans background apps every 5 minutes while the screen is on"}, Prefs.num(this, "ramWatch", Prefs.bool(this, "ramAlways", false) ? 2 : 1), new Pick() { // from class: com.x4d.magisk.MainActivity.31
            @Override // com.x4d.magisk.MainActivity.Pick
            public void onPick(int i) {
                Prefs.setNum(MainActivity.this, "ramWatch", i);
                MainActivity.this.refreshWatchToggles();
            }
        });
    }

    public void pickKeep() {
        final int[] iArr = {0, 5, 15, 30};
        int iNum = Prefs.num(this, "keepMin", 15);
        int i = 2;
        for (int i2 = 0; i2 < iArr.length; i2++) {
            if (iArr[i2] == iNum) {
                i = i2;
            }
        }
        sheet("Protect recent apps", new String[]{"Off", "Last 5 min", "Last 15 min", "Last 30 min"}, new String[]{"Only the app on screen is protected", "Apps used in the last 5 minutes stay open", "Apps used in the last 15 minutes stay open", "Apps used in the last 30 minutes stay open"}, i, new Pick() { // from class: com.x4d.magisk.MainActivity.32
            @Override // com.x4d.magisk.MainActivity.Pick
            public void onPick(int i3) {
                Prefs.setNum(MainActivity.this, "keepMin", iArr[i3]);
                MainActivity.this.refreshWatchToggles();
            }
        });
        if (!Caps.usage(this)) {
            say("Recent-app protection needs Usage access. Run Review permissions.");
        }
    }

    public void saverApply(final String str) {
        final Context applicationContext = getApplicationContext();
        new Thread(new Runnable() { // from class: com.x4d.magisk.MainActivity.33
            @Override // java.lang.Runnable
            public void run() {
                final boolean zApply = Saver.apply(applicationContext);
                MainActivity.this.ui.post(new Runnable() { // from class: com.x4d.magisk.MainActivity.33.1
                    @Override // java.lang.Runnable
                    public void run() {
                        MainActivity.this.say(zApply ? str : "Couldn't change it. Run Review permissions first.");
                    }
                });
            }
        }).start();
    }

    public void saverToggled(boolean z) {
        Prefs.setBool(this, "saver", z);
        Prefs.setBool(this, "saverTouched", true);
        if (z && Saver.gamingBlocksSaver(this)) {
            say("Battery saver will turn on when the game ends.");
        } else {
            saverApply(z ? "Battery saver on." : "Battery saver off.");
        }
    }

    public void pickSaverLvl() {
        final int[] iArr = {0, 15, 20, 30, 50};
        int iNum = Prefs.num(this, "saverLvl", 0);
        int i = 0;
        for (int i2 = 0; i2 < iArr.length; i2++) {
            if (iArr[i2] == iNum) {
                i = i2;
            }
        }
        sheet("Auto-start at", new String[]{"System default", "15%", "20%", "30%", "50%"}, new String[]{"Keep the phone's own setting", "Start the saver at 15% battery", "Start the saver at 20% battery", "Start the saver at 30% battery", "Start the saver at 50% battery"}, i, new Pick() { // from class: com.x4d.magisk.MainActivity.34
            @Override // com.x4d.magisk.MainActivity.Pick
            public void onPick(int i3) {
                Prefs.setNum(MainActivity.this, "saverLvl", iArr[i3]);
                MainActivity.this.refreshWatchToggles();
                MainActivity.this.saverApply(iArr[i3] == 0 ? "Back to the system's own level." : "Battery saver will start at " + iArr[i3] + "%.");
            }
        });
    }

    public void adaptiveToggled(boolean z) {
        Prefs.setBool(this, "adaptive", z);
        Prefs.setBool(this, "adaptiveTouched", true);
        saverApply(z ? "Adaptive battery on." : "Adaptive battery off.");
    }

    @Override // android.app.Activity
    protected void onActivityResult(int i, int i2, Intent intent) {
        super.onActivityResult(i, i2, intent);
        Handover.onResult(this, i, i2);
        if (i == 4242 && i2 == -1 && intent != null && this.moduleScreen != null) {
            ArrayList arrayList = new ArrayList();
            if (intent.getClipData() != null) {
                for (int i3 = 0; i3 < intent.getClipData().getItemCount(); i3++) {
                    arrayList.add(intent.getClipData().getItemAt(i3).getUri());
                }
            } else if (intent.getData() != null) {
                arrayList.add(intent.getData());
            }
            this.moduleScreen.onPicked(arrayList);
        }
    }

    public void openModules() {
        if (this.moduleScreen == null) {
            this.moduleScreen = new ModuleScreen(this, new Runnable() { // from class: com.x4d.magisk.MainActivity.35
                @Override // java.lang.Runnable
                public void run() {
                    if (MainActivity.this.moduleScreen != null) {
                        MainActivity.this.root.removeView(MainActivity.this.moduleScreen);
                        MainActivity.this.moduleScreen = null;
                    }
                }
            });
            this.root.addView(this.moduleScreen, new FrameLayout.LayoutParams(-1, -1));
        }
    }

    public void runSigner() {
        if (this.signerScreen == null) {
            if (!Prefs.bool(this, "signerOk", false)) {
                new AlertDialog.Builder(this, android.R.style.Theme.DeviceDefault.Dialog.Alert).setTitle("Shizuku Signer").setMessage("This gives each app you switch on the system permissions it asks for, for good. They keep working with Shizuku off and after a restart. Only sign apps you trust. Switch an app off to take them back.").setPositiveButton("Continue", new DialogInterface.OnClickListener() { // from class: com.x4d.magisk.MainActivity.36
                    @Override // android.content.DialogInterface.OnClickListener
                    public void onClick(DialogInterface dialogInterface, int i) {
                        Prefs.setBool(MainActivity.this, "signerOk", true);
                        MainActivity.this.runSigner();
                    }
                }).setNegativeButton("Cancel", (DialogInterface.OnClickListener) null).show();
                return;
            }
            SignerScreen signerScreen = new SignerScreen(this, new Runnable() { // from class: com.x4d.magisk.MainActivity.37
                @Override // java.lang.Runnable
                public void run() {
                    if (MainActivity.this.signerScreen != null) {
                        MainActivity.this.root.removeView(MainActivity.this.signerScreen);
                        MainActivity.this.signerScreen = null;
                    }
                }
            });
            this.signerScreen = signerScreen;
            this.root.addView(signerScreen, new FrameLayout.LayoutParams(-1, -1));
        }
    }

    public void pickOvlTarget() {
        sheet("Track", OVL_TARGET, new String[]{"Whatever app is on screen right now", "Only the apps you pick below", "Only apps in your watchdog game list"}, Prefs.num(this, "ovlTarget", 0), new Pick() { // from class: com.x4d.magisk.MainActivity.38
            @Override // com.x4d.magisk.MainActivity.Pick
            public void onPick(int i) {
                Prefs.setNum(MainActivity.this, "ovlTarget", i);
                MainActivity.this.refreshWatchToggles();
                if (i == 1 && Prefs.str(MainActivity.this, "ovlPkgs", "").length() == 0) {
                    MainActivity.this.pickOvlApps();
                }
            }
        });
    }

    public void pickOvlApps() {
        say("Loading apps…");
        new Thread(new Runnable() { // from class: com.x4d.magisk.MainActivity.39
            @Override // java.lang.Runnable
            public void run() {
                final List<Games.App> listScan = Games.scan(MainActivity.this, true);
                MainActivity.this.ui.post(new Runnable() { // from class: com.x4d.magisk.MainActivity.39.1
                    @Override // java.lang.Runnable
                    public void run() {
                        MainActivity.this.showAppDialog(listScan);
                    }
                });
            }
        }).start();
    }

    public void showAppDialog(final List<Games.App> list) {
        int i = 0;
        final LinkedHashSet linkedHashSet = new LinkedHashSet();
        for (String str : Prefs.str(this, "ovlPkgs", "").split("\n")) {
            if (str.length() > 0) {
                linkedHashSet.add(str);
            }
        }
        String[] strArr = new String[list.size()];
        boolean[] zArr = new boolean[list.size()];
        while (true) {
            int i2 = i;
            if (i2 < list.size()) {
                strArr[i2] = list.get(i2).label + "\n" + list.get(i2).pkg;
                zArr[i2] = linkedHashSet.contains(list.get(i2).pkg);
                i = i2 + 1;
            } else {
                new AlertDialog.Builder(this, android.R.style.Theme.DeviceDefault.Dialog.Alert).setTitle("Apps to track").setMultiChoiceItems(strArr, zArr, new DialogInterface.OnMultiChoiceClickListener() { // from class: com.x4d.magisk.MainActivity.41
                    @Override // android.content.DialogInterface.OnMultiChoiceClickListener
                    public void onClick(DialogInterface dialogInterface, int i3, boolean z) {
                        String str2 = ((Games.App) list.get(i3)).pkg;
                        if (z) {
                            linkedHashSet.add(str2);
                        } else {
                            linkedHashSet.remove(str2);
                        }
                    }
                }).setPositiveButton("Done", new DialogInterface.OnClickListener() { // from class: com.x4d.magisk.MainActivity.40
                    @Override // android.content.DialogInterface.OnClickListener
                    public void onClick(DialogInterface dialogInterface, int i3) {
                        StringBuilder sb = new StringBuilder();
                        Iterator it = linkedHashSet.iterator();
                        while (it.hasNext()) {
                            sb.append((String) it.next()).append('\n');
                        }
                        Prefs.setStr(MainActivity.this, "ovlPkgs", sb.toString());
                        if (!linkedHashSet.isEmpty()) {
                            Prefs.setNum(MainActivity.this, "ovlTarget", 1);
                        }
                        MainActivity.this.refreshWatchToggles();
                        MainActivity.this.say(linkedHashSet.isEmpty() ? "No apps selected." : "Tracking " + linkedHashSet.size() + " app(s).");
                    }
                }).setNegativeButton("Cancel", (DialogInterface.OnClickListener) null).show();
                return;
            }
        }
    }

    public void moduleMenu() {
        sheet("Boot module", new String[]{"Install / update", "Remove"}, new String[]{"Copies it into Magisk, KernelSU or APatch and starts it now. It also starts on every boot.", "Restores everything and deletes the module"}, -1, new Pick() { // from class: com.x4d.magisk.MainActivity.42
            @Override // com.x4d.magisk.MainActivity.Pick
            public void onPick(int i) {
                MainActivity.this.moduleDo(i == 0);
            }
        });
    }

    public void moduleDo(final boolean z) {
        final Context applicationContext = getApplicationContext();
        say(z ? "Installing… allow root if your manager asks." : "Removing…");
        new Thread(new Runnable() { // from class: com.x4d.magisk.MainActivity.43
            @Override // java.lang.Runnable
            public void run() {
                final String strInstall;
                try {
                    strInstall = z ? ModuleInstaller.install(applicationContext) : ModuleInstaller.remove(applicationContext);
                } catch (Throwable th) {
                    strInstall = "Failed: " + th.getMessage();
                }
                MainActivity.this.ui.post(new Runnable() { // from class: com.x4d.magisk.MainActivity.43.1
                    @Override // java.lang.Runnable
                    public void run() {
                        MainActivity.this.say(strInstall);
                        MainActivity.this.refreshWatchToggles();
                    }
                });
            }
        }).start();
    }

    /* JADX INFO: renamed from: com.x4d.magisk.MainActivity$44, reason: invalid class name */
    class AnonymousClass44 implements Pick {
        AnonymousClass44() {
        }

        @Override // com.x4d.magisk.MainActivity.Pick
        public void onPick(int i) {
            Prefs.setNum(MainActivity.this, "ovlMode", i);
            MainActivity.this.refreshWatchToggles();
        }
    }

    public void pickOvlPos() {
        sheet("Position", OVL_POS, new String[]{"Under the status bar, left", "Under the status bar, right", "Above the navigation bar, left", "Above the navigation bar, right"}, Prefs.num(this, "ovlPos", 0), new Pick() { // from class: com.x4d.magisk.MainActivity.45
            @Override // com.x4d.magisk.MainActivity.Pick
            public void onPick(int i) {
                Prefs.setNum(MainActivity.this, "ovlPos", i);
                MainActivity.this.refreshWatchToggles();
            }
        });
    }

    private void askNotifications() {
        if (Build.VERSION.SDK_INT >= 33 && checkSelfPermission("android.permission.POST_NOTIFICATIONS") != 0) {
            requestPermissions(new String[]{"android.permission.POST_NOTIFICATIONS"}, 7);
        }
    }

    public void setup() {
        if (Caps.standalone(this) && ShizukuHelper.state() != 2) {
            if (!Caps.battery(this)) {
                askBattery();
                say("Choose Allow so Android never restricts the watchdog.");
                return;
            } else {
                say("Already set up. The watchdog keeps working with Shizuku off.");
                return;
            }
        }
        int iState = ShizukuHelper.state();
        if (iState == 2) {
            this.settingUp = true;
            setLabel(this.setupBtn, "Setting up…");
            this.setupBtn.setBusy(true);
            new Thread(new Runnable() { // from class: com.x4d.magisk.MainActivity.46
                @Override // java.lang.Runnable
                public void run() {
                    final boolean upVar = false;
                    try {
                        upVar = Caps.setup(MainActivity.this.getApplicationContext());
                    } catch (Throwable th) {
                    }
                    MainActivity.this.ui.post(new Runnable() { // from class: com.x4d.magisk.MainActivity.46.1
                        @Override // java.lang.Runnable
                        public void run() {
                            MainActivity.this.settingUp = false;
                            MainActivity.this.setupBtn.setBusy(false);
                            MainActivity.this.refresh();
                            if (!upVar) {
                                MainActivity.this.say("Setup failed. Check that Shizuku is still running.");
                            } else if (Caps.standalone(MainActivity.this)) {
                                MainActivity.this.say("Done. The watchdog now works even when Shizuku is off.");
                            } else {
                                MainActivity.this.say("Granted what Shizuku allows. Usage access may still need turning on.");
                            }
                        }
                    });
                }
            }).start();
            return;
        }
        if (iState == 1) {
            ShizukuHelper.requestPermission();
            say("Allow X4D Magisk in the Shizuku popup.");
        } else if (!Caps.usage(this)) {
            say("Shizuku isn't running. Opening Usage access so games can still be detected.");
            try {
                startActivity(new Intent("android.settings.USAGE_ACCESS_SETTINGS"));
            } catch (Throwable th) {
            }
        } else if (ShizukuHelper.openShizuku(this)) {
            say("Start Shizuku, come back and tap again.");
        } else {
            say("Install and start Shizuku, then tap again.");
        }
    }

    private View buildGames() {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(dp(18.0f), dp(16.0f), dp(18.0f), dp(8.0f));
        this.cols[1] = linearLayout2;
        linearLayout2.addView(medium("Games", 28.0f, -1), lp(-2, -2, 2, 0, 0, 2));
        this.gamesSub = text("Scanning…", 13.0f, -1711276033);
        linearLayout2.addView(this.gamesSub, lp(-2, -2, 3, 0, 0, 12));
        this.allToggle = new Toggle(this, UI.VIOLET);
        this.allToggle.setListener(new Toggle.Listener() { // from class: com.x4d.magisk.MainActivity.47
            @Override // com.x4d.magisk.Toggle.Listener
            public void onChanged(boolean z) {
                MainActivity.this.showAll = z;
                MainActivity.this.animatedRows.clear();
                MainActivity.this.scanGames();
            }
        });
        GlassLayout glassLayoutRow = row("Show all apps", "Pick any app, not only detected games", UI.VIOLET, this.allToggle);
        glassLayoutRow.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.MainActivity.48
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.allToggle.flip();
            }
        });
        linearLayout2.addView(glassLayoutRow, lp(-1, -2, 0, 0, 0, 4));
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(-1, -2));
        this.list = new ListView(this);
        this.list.setDivider(new ColorDrawable(0));
        this.list.setDividerHeight(dp(8.0f));
        this.list.setSelector(new ColorDrawable(0));
        this.list.setCacheColorHint(0);
        this.list.setVerticalScrollBarEnabled(false);
        this.list.setOverScrollMode(2);
        this.list.setClipToPadding(false);
        this.list.setPadding(dp(18.0f), dp(6.0f), dp(18.0f), dp(110.0f));
        this.adapter = new BaseAdapter() { // from class: com.x4d.magisk.MainActivity.49
            @Override // android.widget.Adapter
            public int getCount() {
                return MainActivity.this.apps.size();
            }

            @Override // android.widget.Adapter
            public Object getItem(int i) {
                return MainActivity.this.apps.get(i);
            }

            @Override // android.widget.Adapter
            public long getItemId(int i) {
                return i;
            }

            @Override // android.widget.Adapter
            public View getView(int i, View view, ViewGroup viewGroup) {
                return MainActivity.this.bindRow(i, view);
            }
        };
        this.list.setAdapter((ListAdapter) this.adapter);
        linearLayout.addView(this.list, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        return linearLayout;
    }

    private static final class RowHolder {
        ImageView icon;
        TextView name;
        TextView pkg;
        Toggle tg;

        private RowHolder() {
        }
    }

    private View makeRow() {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(dp(12.0f), dp(10.0f), dp(14.0f), dp(10.0f));
        linearLayout.setBackground(UI.card(this, 18.0f, -1));
        linearLayout.setLayoutParams(new AbsListView.LayoutParams(-1, -2));
        RowHolder rowHolder = new RowHolder();
        rowHolder.icon = new ImageView(this);
        rowHolder.icon.setScaleType(ImageView.ScaleType.FIT_CENTER);
        linearLayout.addView(rowHolder.icon, lp(46, 46, 0, 0, 12, 0));
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(1);
        rowHolder.name = medium("", 16.0f, -1);
        rowHolder.name.setSingleLine(true);
        rowHolder.name.setEllipsize(TextUtils.TruncateAt.END);
        rowHolder.pkg = text("", 11.0f, -1996488705);
        rowHolder.pkg.setSingleLine(true);
        rowHolder.pkg.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout2.addView(rowHolder.name);
        linearLayout2.addView(rowHolder.pkg);
        linearLayout.addView(linearLayout2, lp(0, -2, 0, 0, 8, 0, 1.0f));
        rowHolder.tg = new Toggle(this, ACCENT);
        linearLayout.addView(rowHolder.tg);
        linearLayout.setTag(rowHolder);
        return linearLayout;
    }

    public View bindRow(int i, View view) {
        if (view == null) {
            view = makeRow();
        }
        final RowHolder rowHolder = (RowHolder) view.getTag();
        final Games.App app = this.apps.get(i);
        rowHolder.name.setText(app.label);
        rowHolder.pkg.setText(app.pkg);
        rowHolder.tg.setListener(null);
        rowHolder.tg.setChecked(this.picked.contains(app.pkg), false);
        rowHolder.tg.setListener(new Toggle.Listener() { // from class: com.x4d.magisk.MainActivity.50
            @Override // com.x4d.magisk.Toggle.Listener
            public void onChanged(boolean z) {
                MainActivity.this.pickGame(app.pkg, z);
            }
        });
        view.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.MainActivity.51
            @Override // android.view.View.OnClickListener
            public void onClick(View view2) {
                rowHolder.tg.flip();
            }
        });
        rowHolder.icon.setTag(app.pkg);
        Drawable drawable = this.icons.get(app.pkg);
        if (drawable != null) {
            rowHolder.icon.setImageDrawable(drawable);
        } else {
            rowHolder.icon.setImageDrawable(null);
            loadIcon(app.pkg, rowHolder.icon);
        }
        view.animate().cancel();
        view.setAlpha(1.0f);
        view.setTranslationY(0.0f);
        if (i < 14 && !this.animatedRows.contains(Integer.valueOf(i))) {
            this.animatedRows.add(Integer.valueOf(i));
            view.setAlpha(0.0f);
            view.setTranslationY(dp(34.0f));
            view.animate().alpha(1.0f).translationY(0.0f).setStartDelay(((long) i) * 50).setDuration(650L).setInterpolator(UI.SPRING).start();
        }
        return view;
    }

    private void loadIcon(final String str, final ImageView imageView) {
        try {
            this.pool.execute(new Runnable() { // from class: com.x4d.magisk.MainActivity.52
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        final Drawable applicationIcon = MainActivity.this.getPackageManager().getApplicationIcon(str);
                        MainActivity.this.icons.put(str, applicationIcon);
                        MainActivity.this.ui.post(new Runnable() { // from class: com.x4d.magisk.MainActivity.52.1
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
        } catch (Throwable th) {
        }
    }

    public void pickGame(String str, boolean z) {
        Prefs.setGame(this, str, z);
        if (z) {
            this.picked.add(str);
        } else {
            this.picked.remove(str);
        }
        updateGamesSub();
    }

    public void updateGamesSub() {
        int i;
        int i2 = 0;
        Iterator<Games.App> it = this.apps.iterator();
        while (true) {
            i = i2;
            if (!it.hasNext()) {
                break;
            } else {
                i2 = it.next().game ? i + 1 : i;
            }
        }
        this.gamesSub.setText((this.showAll ? this.apps.size() + " apps" : i + " games detected") + "  ·  " + this.picked.size() + " selected");
    }

    public void scanGames() {
        final boolean z = this.showAll;
        new Thread(new Runnable() { // from class: com.x4d.magisk.MainActivity.53
            @Override // java.lang.Runnable
            public void run() {
                final List<Games.App> listScan = Games.scan(MainActivity.this, z);
                MainActivity.this.ui.post(new Runnable() { // from class: com.x4d.magisk.MainActivity.53.1
                    @Override // java.lang.Runnable
                    public void run() {
                        MainActivity.this.apps.clear();
                        MainActivity.this.apps.addAll(listScan);
                        MainActivity.this.picked = Prefs.games(MainActivity.this);
                        MainActivity.this.animatedRows.clear();
                        MainActivity.this.adapter.notifyDataSetChanged();
                        MainActivity.this.updateGamesSub();
                    }
                });
            }
        }).start();
    }

    private View buildConfig() {
        LinearLayout linearLayout = new LinearLayout(this);
        this.cols[2] = linearLayout;
        pageTitle(linearLayout, "Configurations", "Applied automatically while a game runs");
        X4dShz.add(this, linearLayout);
        linearLayout.addView(section("Refresh Rate"), lp(-2, -2, 2, 6, 0, 8));
        this.vRefresh = value(UI.CYAN);
        GlassLayout glassLayoutRow = row("Adjust Refresh Rate", "Match the screen's smoothness to your game", UI.CYAN, this.vRefresh);
        glassLayoutRow.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.MainActivity.54
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.pickRefresh();
            }
        });
        linearLayout.addView(glassLayoutRow, lp(-1, -2, 0, 0, 0, 8));
        this.tFrame = new Toggle(this, UI.CYAN);
        this.tFrame.setListener(new Toggle.Listener() { // from class: com.x4d.magisk.MainActivity.55
            @Override // com.x4d.magisk.Toggle.Listener
            public void onChanged(boolean z) {
                Prefs.setBool(MainActivity.this, "frameCtl", z);
            }
        });
        GlassLayout glassLayoutRow2 = row("Frame Rate Control", "Cap the game's FPS to stabilize performance or save battery", UI.CYAN, this.tFrame);
        glassLayoutRow2.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.MainActivity.56
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.tFrame.flip();
            }
        });
        linearLayout.addView(glassLayoutRow2, lp(-1, -2, 0, 0, 0, 8));
        linearLayout.addView(section("Optimized Thermal"), lp(-2, -2, 2, 10, 0, 8));
        this.vThermal = value(UI.ROSE);
        GlassLayout glassLayoutRow3 = row("Thermal Config", "Three modes: Gaming, Performance and Daily", UI.ROSE, this.vThermal);
        glassLayoutRow3.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.MainActivity.57
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.pickThermal();
            }
        });
        linearLayout.addView(glassLayoutRow3, lp(-1, -2, 0, 0, 0, 8));
        this.tAuto = new Toggle(this, UI.ROSE);
        this.tAuto.setListener(new Toggle.Listener() { // from class: com.x4d.magisk.MainActivity.58
            @Override // com.x4d.magisk.Toggle.Listener
            public void onChanged(boolean z) {
                Prefs.setBool(MainActivity.this, "autoOpt", z);
            }
        });
        GlassLayout glassLayoutRow4 = row("Auto Optimize", "", UI.ROSE, this.tAuto);
        this.autoDesc = (TextView) ((LinearLayout) glassLayoutRow4.getChildAt(0)).getChildAt(1);
        glassLayoutRow4.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.MainActivity.59
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.tAuto.flip();
            }
        });
        BrightGuard.addRow(this, glassLayoutRow4);
        linearLayout.addView(glassLayoutRow4, lp(-1, -2, 0, 0, 0, 8));
        linearLayout.addView(section("Game Setting"), lp(-2, -2, 2, 10, 0, 8));
        GameTune.downscaleRow(this, linearLayout);
        this.vFps = value(UI.VIOLET);
        GlassLayout glassLayoutRow5 = row("Set Fps", "Frame rate target for the boosted game (Android 13+)", UI.VIOLET, this.vFps);
        glassLayoutRow5.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.MainActivity.60
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.pickFps();
            }
        });
        linearLayout.addView(glassLayoutRow5, lp(-1, -2, 0, 0, 0, 8));
        GameTune.renderRow(this, linearLayout);
        this.vDriver = value(UI.VIOLET);
        GlassLayout glassLayoutRow6 = row("Game driver mode", null, UI.VIOLET, this.vDriver);
        glassLayoutRow6.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.MainActivity.61
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.pickDriver();
            }
        });
        linearLayout.addView(glassLayoutRow6, lp(-1, -2, 0, 0, 0, 8));
        linearLayout.addView(section("Rish"), lp(-2, -2, 2, 10, 0, 8));
        this.vDns = value(ACCENT);
        GlassLayout glassLayoutRow7 = row("Rish tweaks", "Ad blocker, animations, data and more", ACCENT, this.vDns);
        glassLayoutRow7.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.MainActivity.62
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.pickDns();
            }
        });
        linearLayout.addView(glassLayoutRow7, lp(-1, -2, 0, 0, 0, 8));
        linearLayout.addView(section("Performance Settings"), lp(-2, -2, 2, 10, 0, 8));
        TextView textViewValue = value(UI.AMBER);
        textViewValue.setText("›");
        textViewValue.setTextSize(22.0f);
        GlassLayout glassLayoutRow8 = row("Manage Performance", "RAM isolation, battery optimization and high performance", UI.AMBER, textViewValue);
        glassLayoutRow8.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.MainActivity.63
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.showTab(3);
            }
        });
        linearLayout.addView(glassLayoutRow8, lp(-1, -2, 0, 0, 0, 8));
        linearLayout.addView(section("Touchscreen Optimized"), lp(-2, -2, 2, 10, 0, 8));
        this.vTouch = value(UI.CYAN);
        GlassLayout glassLayoutRow9 = row("Set Touchscreen Mode", "Tap and long-press timing while gaming", UI.CYAN, this.vTouch);
        glassLayoutRow9.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.MainActivity.64
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.pickTouch();
            }
        });
        linearLayout.addView(glassLayoutRow9, lp(-1, -2, 0, 0, 0, 8));
        return scroller(linearLayout);
    }

    public void refreshConfig() {
        int iNum = Prefs.num(this, "refresh", 0);
        this.vRefresh.setText((iNum == 0 ? "Auto" : iNum + " Hz") + "  ›");
        this.tFrame.setChecked(Prefs.bool(this, "frameCtl", false), false);
        int iMax = Math.max(0, Math.min(2, Prefs.num(this, "thermal", 1)));
        this.vThermal.setText(THERMAL[iMax] + "  ›");
        this.tAuto.setChecked(Prefs.bool(this, "autoOpt", false), false);
        this.autoDesc.setText("Eases off above " + Boost.THERMAL_LIMIT[iMax] + "°C and returns to full speed once cooled");
        int iNum2 = Prefs.num(this, "fps", 60);
        this.vFps.setText((iNum2 == 0 ? "Off" : iNum2 + " FPS") + "  ›");
        this.vDriver.setText(DRIVER[Math.max(0, Math.min(2, Prefs.num(this, "driver", 0)))] + "  ›");
        this.vDns.setText(Boost.DNS_LABEL[Math.max(0, Math.min(Boost.DNS_LABEL.length - 1, Prefs.num(this, "dns", 0)))] + "  ›");
        this.vTouch.setText(TOUCH[Math.max(0, Math.min(2, Prefs.num(this, "touch", 0)))] + "  ›");
    }

    /* JADX INFO: renamed from: com.x4d.magisk.MainActivity$65, reason: invalid class name */
    class AnonymousClass65 implements Pick {
        final /* synthetic */ List val$listRates;

        AnonymousClass65(List list) {
            this.val$listRates = list;
        }

        @Override // com.x4d.magisk.MainActivity.Pick
        public void onPick(int i) {
            Prefs.setNum(MainActivity.this, "refresh", i == 0 ? 0 : ((Integer) this.val$listRates.get(i - 1)).intValue());
            MainActivity.this.refreshConfig();
        }
    }

    public void pickThermal() {
        sheet("Thermal Config", THERMAL, THERMAL_SUB, Prefs.num(this, "thermal", 1), new Pick() { // from class: com.x4d.magisk.MainActivity.66
            @Override // com.x4d.magisk.MainActivity.Pick
            public void onPick(int i) {
                Prefs.setNum(MainActivity.this, "thermal", i);
                MainActivity.this.refreshConfig();
            }
        });
    }

    public void pickFps() {
        String[] strArr = new String[FPS.length];
        int iNum = Prefs.num(this, "fps", 60);
        int i = 0;
        for (int i2 = 0; i2 < FPS.length; i2++) {
            strArr[i2] = FPS[i2] == 0 ? "Off" : FPS[i2] + " FPS";
            if (FPS[i2] == iNum) {
                i = i2;
            }
        }
        sheet("Set Fps", strArr, null, i, new Pick() { // from class: com.x4d.magisk.MainActivity.67
            @Override // com.x4d.magisk.MainActivity.Pick
            public void onPick(int i3) {
                Prefs.setNum(MainActivity.this, "fps", MainActivity.FPS[i3]);
                MainActivity.this.refreshConfig();
            }
        });
    }

    public void pickDriver() {
        sheet("Game driver mode", DRIVER, DRIVER_SUB, Prefs.num(this, "driver", 0), new Pick() { // from class: com.x4d.magisk.MainActivity.68
            @Override // com.x4d.magisk.MainActivity.Pick
            public void onPick(int i) {
                Prefs.setNum(MainActivity.this, "driver", i);
                MainActivity.this.refreshConfig();
            }
        });
    }

    /* JADX INFO: renamed from: com.x4d.magisk.MainActivity$69, reason: invalid class name */
    class AnonymousClass69 implements Pick {
        AnonymousClass69() {
        }

        @Override // com.x4d.magisk.MainActivity.Pick
        public void onPick(int i) {
            Prefs.setNum(MainActivity.this, "dns", i);
            MainActivity.this.refreshConfig();
        }
    }

    public void pickTouch() {
        sheet("Touchscreen mode", TOUCH, TOUCH_SUB, Prefs.num(this, "touch", 0), new Pick() { // from class: com.x4d.magisk.MainActivity.70
            @Override // com.x4d.magisk.MainActivity.Pick
            public void onPick(int i) {
                Prefs.setNum(MainActivity.this, "touch", i);
                MainActivity.this.refreshConfig();
            }
        });
    }

    private Toggle switchRow(LinearLayout linearLayout, String str, String str2, int i, final String str3, boolean z) {
        final Toggle toggle = new Toggle(this, i);
        toggle.setListener(new Toggle.Listener() { // from class: com.x4d.magisk.MainActivity.71
            @Override // com.x4d.magisk.Toggle.Listener
            public void onChanged(boolean z2) {
                Prefs.setBool(MainActivity.this, str3, z2);
            }
        });
        GlassLayout glassLayoutRow = row(str, str2, i, toggle);
        glassLayoutRow.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.MainActivity.72
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                toggle.flip();
            }
        });
        linearLayout.addView(glassLayoutRow, lp(-1, -2, 0, 0, 0, 8));
        return toggle;
    }

    private View buildWatch() {
        LinearLayout linearLayout = new LinearLayout(this);
        this.cols[3] = linearLayout;
        pageTitle(linearLayout, "More", "Watchdog, Shizuku Signer and app settings");
        DevHome.addTo(this, linearLayout);
        linearLayout.addView(section("Watchdog supports"), lp(-2, -2, 2, 6, 0, 8));
        this.tRam = switchRow(linearLayout, "RAM isolation", "Frees RAM and closes background apps for your game", ACCENT, "ram", true);
        this.vRamMode = value(ACCENT);
        GlassLayout glassLayoutRow = row("Cleaning strength", "Standard cleans once, Strong repeats to catch apps that respawn. Never needs Shizuku", ACCENT, this.vRamMode);
        glassLayoutRow.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.MainActivity.73
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.pickRamMode();
            }
        });
        linearLayout.addView(glassLayoutRow, lp(-1, -2, 0, 0, 0, 8));
        this.vRamWatch = value(ACCENT);
        GlassLayout glassLayoutRow2 = row("RAM watchdog", "Cleans unneeded background apps on its own, even outside games", ACCENT, this.vRamWatch);
        glassLayoutRow2.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.MainActivity.74
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.pickRamWatch();
            }
        });
        linearLayout.addView(glassLayoutRow2, lp(-1, -2, 0, 0, 0, 8));
        this.vKeep = value(ACCENT);
        GlassLayout glassLayoutRow3 = row("Protect recent apps", "Apps you used recently are never closed, including the one you were in before the game", ACCENT, this.vKeep);
        glassLayoutRow3.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.MainActivity.75
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.pickKeep();
            }
        });
        linearLayout.addView(glassLayoutRow3, lp(-1, -2, 0, 0, 0, 8));
        this.tBatt = switchRow(linearLayout, "Battery optimization", "Restricts background apps during the session (needs Shizuku)", UI.AMBER, "batt", true);
        this.tPerf = switchRow(linearLayout, "High performance", "Battery saver off, performance game mode, top refresh rate", UI.ROSE, "perf", true);
        linearLayout.addView(section("Stats overlay"), lp(-2, -2, 2, 10, 0, 8));
        this.tOvl = new Toggle(this, UI.CYAN);
        this.tOvl.setListener(new Toggle.Listener() { // from class: com.x4d.magisk.MainActivity.76
            @Override // com.x4d.magisk.Toggle.Listener
            public void onChanged(boolean z) {
                MainActivity.this.overlayToggled(z);
            }
        });
        GlassLayout glassLayoutRow4 = row("Stats overlay", "FPS, temperature, watts and RAM, drawn over apps", UI.CYAN, this.tOvl);
        glassLayoutRow4.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.MainActivity.77
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.tOvl.flip();
            }
        });
        linearLayout.addView(glassLayoutRow4, lp(-1, -2, 0, 0, 0, 8));
        this.vOvlTarget = value(UI.CYAN);
        GlassLayout glassLayoutRow5 = row("Track", "Which app's FPS to read: the one you're using, apps you pick, or your game list", UI.CYAN, this.vOvlTarget);
        glassLayoutRow5.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.MainActivity.78
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.pickOvlTarget();
            }
        });
        linearLayout.addView(glassLayoutRow5, lp(-1, -2, 0, 0, 0, 8));
        this.vOvlApps = value(UI.CYAN);
        GlassLayout glassLayoutRow6 = row("Apps to track", "Pick the exact packages to measure", UI.CYAN, this.vOvlApps);
        glassLayoutRow6.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.MainActivity.79
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.pickOvlApps();
            }
        });
        linearLayout.addView(glassLayoutRow6, lp(-1, -2, 0, 0, 0, 8));
        this.vOvlMode = value(UI.CYAN);
        GlassLayout glassLayoutRow7 = row("Show", "Hz, FPS, temperature, watts and RAM", UI.CYAN, this.vOvlMode);
        glassLayoutRow7.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.MainActivity.80
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.pickOvlMode();
            }
        });
        linearLayout.addView(glassLayoutRow7, lp(-1, -2, 0, 0, 0, 8));
        this.vOvlPos = value(UI.CYAN);
        GlassLayout glassLayoutRow8 = row("Position", "Where the meter sits on screen", UI.CYAN, this.vOvlPos);
        glassLayoutRow8.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.MainActivity.81
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.pickOvlPos();
            }
        });
        linearLayout.addView(glassLayoutRow8, lp(-1, -2, 0, 0, 0, 8));
        linearLayout.addView(section("Boot module"), lp(-2, -2, 2, 10, 0, 8));
        this.vMod = value(UI.CYAN);
        GlassLayout glassLayoutRow9 = row("Boot module", "Root only. Keeps the watchdog working from boot even when this app isn't running", UI.CYAN, this.vMod);
        glassLayoutRow9.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.MainActivity.82
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.moduleMenu();
            }
        });
        linearLayout.addView(glassLayoutRow9, lp(-1, -2, 0, 0, 0, 8));
        linearLayout.addView(section("Battery saver"), lp(-2, -2, 2, 10, 0, 8));
        this.tSaver = new Toggle(this, UI.AMBER);
        this.tSaver.setListener(new Toggle.Listener() { // from class: com.x4d.magisk.MainActivity.83
            @Override // com.x4d.magisk.Toggle.Listener
            public void onChanged(boolean z) {
                MainActivity.this.saverToggled(z);
            }
        });
        GlassLayout glassLayoutRow10 = row("Battery saver", "Turns on your phone's own battery saver, including the maker's version when it has one", UI.AMBER, this.tSaver);
        glassLayoutRow10.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.MainActivity.84
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.tSaver.flip();
            }
        });
        linearLayout.addView(glassLayoutRow10, lp(-1, -2, 0, 0, 0, 8));
        this.vSaverLvl = value(UI.AMBER);
        GlassLayout glassLayoutRow11 = row("Auto-start at", "Turns the saver on by itself when the battery drops to this level", UI.AMBER, this.vSaverLvl);
        glassLayoutRow11.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.MainActivity.85
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.pickSaverLvl();
            }
        });
        linearLayout.addView(glassLayoutRow11, lp(-1, -2, 0, 0, 0, 8));
        this.tAdaptive = new Toggle(this, UI.AMBER);
        this.tAdaptive.setListener(new Toggle.Listener() { // from class: com.x4d.magisk.MainActivity.86
            @Override // com.x4d.magisk.Toggle.Listener
            public void onChanged(boolean z) {
                MainActivity.this.adaptiveToggled(z);
            }
        });
        GlassLayout glassLayoutRow12 = row("Adaptive battery", "Lets the system learn which apps to limit in the background", UI.AMBER, this.tAdaptive);
        glassLayoutRow12.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.MainActivity.87
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.tAdaptive.flip();
            }
        });
        linearLayout.addView(glassLayoutRow12, lp(-1, -2, 0, 0, 0, 8));
        linearLayout.addView(section("Modules"), lp(-2, -2, 2, 10, 0, 8));
        GlassLayout glassLayoutRow13 = row("Manager Files", "Add .sh scripts, switch them on or off, delete them. Runs through Shizuku, no root", ACCENT, value(ACCENT));
        glassLayoutRow13.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.MainActivity.88
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.openModules();
            }
        });
        linearLayout.addView(glassLayoutRow13, lp(-1, -2, 0, 0, 0, 8));
        linearLayout.addView(section("Shizuku Signer"), lp(-2, -2, 2, 10, 0, 8));
        GlassLayout glassLayoutRow14 = row("Shizuku Signer", "Finds apps that use Shizuku and gives them their permissions so they keep working with Shizuku off", UI.VIOLET, value(UI.VIOLET));
        glassLayoutRow14.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.MainActivity.89
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.runSigner();
            }
        });
        linearLayout.addView(glassLayoutRow14, lp(-1, -2, 0, 0, 0, 8));
        linearLayout.addView(section("General"), lp(-2, -2, 2, 10, 0, 8));
        this.vTheme = value(UI.CYAN);
        this.vTheme.setText(UI.dark ? "Dark" : "Light");
        GlassLayout glassLayoutRow15 = row("Appearance", "Light is the colourful glass look. Dark is a deep black look", UI.CYAN, this.vTheme);
        glassLayoutRow15.setOnClickListener(new View.OnClickListener() { // from class: com.x4d.magisk.MainActivity.90
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.pickTheme();
            }
        });
        linearLayout.addView(glassLayoutRow15, lp(-1, -2, 0, 0, 0, 8));
        this.tBoot = switchRow(linearLayout, "Start on boot", "Bring the watchdog back after a restart", UI.CYAN, "boot", true);
        linearLayout.addView(section("Activity"), lp(-2, -2, 2, 10, 0, 8));
        GlassLayout glassLayout = new GlassLayout(this, 22.0f, UI.VIOLET);
        glassLayout.setCalm(true);
        glassLayout.setPadding(dp(16.0f), dp(14.0f), dp(16.0f), dp(14.0f));
        this.statView = medium("", 14.0f, -1);
        glassLayout.addView(this.statView, lp(-1, -2, 0, 0, 0, 8));
        this.logView = text("", 12.0f, -1140850689);
        this.logView.setLineSpacing(dp(3.0f), 1.0f);
        glassLayout.addView(this.logView, lp(-1, -2, 0, 0, 0, 0));
        linearLayout.addView(glassLayout, lp(-1, -2, 0, 0, 0, 8));
        QuickSetup.addTo(this, linearLayout);
        return scroller(linearLayout);
    }

    public void refreshWatchToggles() {
        this.tRam.setChecked(Prefs.bool(this, "ram", true), false);
        this.tBatt.setChecked(Prefs.bool(this, "batt", true), false);
        this.tPerf.setChecked(Prefs.bool(this, "perf", true), false);
        this.tBoot.setChecked(Prefs.bool(this, "boot", true), false);
        this.tOvl.setChecked(Prefs.bool(this, "ovl", false), false);
        this.vOvlTarget.setText(OVL_TARGET[Math.max(0, Math.min(2, Prefs.num(this, "ovlTarget", 0)))] + "  ›");
        int i = 0;
        for (String str : Prefs.str(this, "ovlPkgs", "").split("\n")) {
            if (str.length() > 0) {
                i++;
            }
        }
        this.vOvlApps.setText((i == 0 ? "None" : i + " selected") + "  ›");
        this.vMod.setText(ModuleInstaller.label(this) + "  ›");
        this.vRamWatch.setText(RAM_WATCH[Math.max(0, Math.min(2, Prefs.num(this, "ramWatch", Prefs.bool(this, "ramAlways", false) ? 2 : 1)))] + "  ›");
        int iNum = Prefs.num(this, "keepMin", 15);
        this.vKeep.setText((iNum == 0 ? "Off" : "Last " + iNum + " min") + "  ›");
        this.tSaver.setChecked(Prefs.bool(this, "saver", false), false);
        int iNum2 = Prefs.num(this, "saverLvl", 0);
        this.vSaverLvl.setText((iNum2 == 0 ? "System default" : iNum2 + "%") + "  ›");
        this.tAdaptive.setChecked(Prefs.bool(this, "adaptive", false), false);
        this.vOvlMode.setText(OVL_MODE[Math.max(0, Math.min(2, Prefs.num(this, "ovlMode", 0)))] + "  ›");
        this.vOvlPos.setText(OVL_POS[Math.max(0, Math.min(3, Prefs.num(this, "ovlPos", 0)))] + "  ›");
        this.vRamMode.setText((Prefs.num(this, "ramMode", 1) == 1 ? "Strong" : "Standard") + "  ›");
    }

    /* JADX INFO: renamed from: com.x4d.magisk.MainActivity$91, reason: invalid class name */
    class AnonymousClass91 implements Pick {
        AnonymousClass91() {
        }

        @Override // com.x4d.magisk.MainActivity.Pick
        public void onPick(int i) {
            if (i != Prefs.num(MainActivity.this, "theme", 0)) {
                Prefs.setNum(MainActivity.this, "theme", i);
                MainActivity.this.recreate();
            }
        }
    }

    public void pickRamMode() {
        sheet("Cleaning strength", new String[]{"Standard", "Strong"}, new String[]{"One pass over background apps", "Two passes, so apps that restart right away are cleared too"}, Prefs.num(this, "ramMode", 1), new Pick() { // from class: com.x4d.magisk.MainActivity.92
            @Override // com.x4d.magisk.MainActivity.Pick
            public void onPick(int i) {
                Prefs.setNum(MainActivity.this, "ramMode", i);
                MainActivity.this.refreshWatchToggles();
            }
        });
    }

    public void refresh() {
        int i;
        String str;
        String str2;
        int i2;
        String str3;
        boolean zBool = Prefs.bool(this, "master", false);
        boolean zBool2 = Prefs.bool(this, "manual", false);
        String str4 = Boost.activePkg;
        if ((zBool || XiaomiPerf.keep(this, "ovl", false)) && !GuardService.running && System.currentTimeMillis() - this.lastKick > 8000) {
            this.lastKick = System.currentTimeMillis();
            GuardService.start(this);
        }
        if (zBool || str4 != null) {
            i = str4 != null ? 2 : 1;
        } else {
            i = 0;
        }
        this.orb.setState(i);
        if (i == 0) {
            this.orbTitle.setText("Watchdog is off");
            this.orbSub.setText("Turn it on, then pick your games");
        } else if (i == 1) {
            int size = Prefs.games(this).size();
            this.orbTitle.setText("Watching for your games");
            TextView textView = this.orbSub;
            if (size == 0) {
                str = "Pick games in the Games tab";
            } else {
                str = size + (size == 1 ? " game selected" : " games selected");
            }
            textView.setText(XiaomiPerf.sub(this, str));
        } else {
            this.orbTitle.setText("Boosting " + Boost.activeLabel);
            float fTemperature = Boost.temperature(this);
            String str5 = "RAM freed " + UI.fmt(Boost.freedBytes);
            if (Boost.stopped > 0) {
                str5 = str5 + "  ·  " + Boost.stopped + " apps stopped";
            }
            if (fTemperature > 0.0f) {
                str5 = str5 + "  ·  " + Math.round(fTemperature) + "°C";
            }
            if (Boost.cooling) {
                str5 = str5 + "  ·  cooling";
            }
            this.orbSub.setText(XiaomiPerf.sub(this, str5));
        }
        this.masterLabel.setText("Watchdog: " + (zBool ? "ON" : "OFF"));
        this.masterBtn.setActive(zBool);
        this.boostLabel.setText(zBool2 ? "Boost now: ON" : "Boost now");
        this.boostBtn.setActive(zBool2);
        int iState = ShizukuHelper.state();
        TextView textView2 = this.shzVal;
        if (iState == 2) {
            str2 = ShizukuHelper.viaRoot() ? "Root" : "Connected";
        } else {
            str2 = iState == 1 ? "Needs permission" : "Not running";
        }
        textView2.setText(str2);
        TextView textView3 = this.shzVal;
        if (iState == 2) {
            i2 = ACCENT;
        } else {
            i2 = iState == 1 ? -14249 : UI.ROSE;
        }
        textView3.setTextColor(i2);
        boolean zSecure = Caps.secure(this);
        boolean zUsage = Caps.usage(this);
        boolean zBattery = Caps.battery(this);
        if (zSecure && zUsage && !zBattery) {
            this.saVal.setText("Battery restricted");
            this.saVal.setTextColor(UI.AMBER);
        } else if (zSecure && zUsage) {
            this.saVal.setText("Ready");
            this.saVal.setTextColor(ACCENT);
        } else {
            if (zSecure || zUsage) {
                str3 = !zSecure ? "Needs secure settings" : "Needs usage access";
            } else {
                str3 = "Setup needed";
            }
            this.saVal.setText(str3);
            this.saVal.setTextColor(UI.AMBER);
        }
        if (!this.settingUp) {
            GlassLayout glassLayout = this.setupBtn;
            if (!zSecure || !zUsage || zBattery) {
            }
            setLabel(glassLayout, PermsModal.label(this));
        }
        this.setupBtn.setActive(zSecure && zUsage && zBattery);
        if (this.cur == 3) {
            int iNum = Prefs.num(this, "sessions", 0);
            String str6 = Prefs.str(this, "lastGame", "");
            this.statView.setText("Sessions: " + iNum + (str6.length() > 0 ? "\nLast: " + str6 + " · freed " + Prefs.num(this, "lastFreedMb", 0) + " MB" : ""));
            List<String> listRecent = Boost.recent(8);
            StringBuilder sb = new StringBuilder();
            Iterator<String> it = listRecent.iterator();
            while (it.hasNext()) {
                sb.append(it.next()).append('\n');
            }
            this.logView.setText(listRecent.isEmpty() ? "Nothing yet. Open a selected game." : sb.toString().trim());
        }
    }
}
