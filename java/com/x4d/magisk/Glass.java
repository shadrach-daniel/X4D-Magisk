package com.x4d.magisk;

import android.app.Activity;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

/* JADX INFO: loaded from: classes5.dex */
final class Glass {
    Glass() {
    }

    static LinearLayout screen(Activity activity) {
        FrameLayout frameLayout = new FrameLayout(activity);
        frameLayout.addView(new LiquidBackground(activity), new FrameLayout.LayoutParams(-1, -1));
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(1);
        int iDp = UI.dp(activity, 18.0f);
        linearLayout.setPadding(iDp, iDp * 3, iDp, iDp);
        ScrollView scrollView = new ScrollView(activity);
        scrollView.addView(linearLayout);
        frameLayout.addView(scrollView, new FrameLayout.LayoutParams(-1, -1));
        activity.setContentView(frameLayout);
        return linearLayout;
    }

    static GlassLayout card(Activity activity, LinearLayout linearLayout, int i) {
        GlassLayout glassLayout = new GlassLayout(activity, 20.0f, i);
        glassLayout.setCalm(true);
        int iDp = UI.dp(activity, 15.0f);
        glassLayout.setPadding(iDp, iDp, iDp, iDp);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = UI.dp(activity, 10.0f);
        linearLayout.addView(glassLayout, layoutParams);
        return glassLayout;
    }

    static TextView button(Activity activity, LinearLayout linearLayout, String str, View.OnClickListener onClickListener) {
        GlassLayout glassLayoutCard = card(activity, linearLayout, UI.CYAN);
        glassLayoutCard.setRipple(true);
        glassLayoutCard.setClickable(true);
        glassLayoutCard.setOnClickListener(onClickListener);
        TextView textView = new TextView(activity);
        textView.setText(str);
        textView.setTextColor(-1);
        textView.setTextSize(16.0f);
        textView.setGravity(17);
        glassLayoutCard.addView(textView, new LinearLayout.LayoutParams(-1, -2));
        return textView;
    }
}
