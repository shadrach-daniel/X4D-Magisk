package com.x4d.magisk;

import android.app.Activity;
import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.widget.CompoundButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.SeekBar;
import android.widget.Switch;
import android.widget.TextView;
import android.widget.Toast;
import java.io.FileOutputStream;
import java.io.InputStream;

/* JADX INFO: loaded from: classes5.dex */
public class ThemeActivity extends Activity {
    private int adapt;
    private int alpha;
    private LinearLayout custom;
    private TextView label;
    private int mode;
    private final TextView[] opts = new TextView[5];
    private ImageView preview;

    /* JADX INFO: Access modifiers changed from: private */
    public void show() {
        int iAccent = Theme.accent(this);
        int i = 0;
        while (i < 5) {
            this.opts[i].setText((i == this.mode ? "●  " : "") + Theme.NAMES[i]);
            i++;
        }
        this.custom.setVisibility(this.mode >= 3 ? 0 : 8);
        this.label.setText("Wallpaper opacity: " + this.alpha + "%");
        this.label.setTextColor(iAccent);
        this.preview.setImageBitmap(Theme.load(this, 800));
        this.preview.setImageAlpha((this.alpha * 255) / 100);
        this.preview.setBackgroundColor(this.mode == 3 ? -1 : -15724524);
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.mode = bundle != null ? bundle.getInt("m") : Theme.mode(this);
        this.alpha = bundle != null ? bundle.getInt("a") : Prefs.num(this, "wallAlpha", 50);
        this.adapt = bundle != null ? bundle.getInt("c") : Prefs.num(this, "adapt", 1);
        LinearLayout linearLayoutScreen = Glass.screen(this);
        int iDp = UI.dp(this, 18.0f);
        for (final int i = 0; i < 5; i++) {
            this.opts[i] = Glass.button(this, linearLayoutScreen, Theme.NAMES[i], new View.OnClickListener() { // from class: com.x4d.magisk.ThemeActivity.1
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    ThemeActivity.this.mode = i;
                    ThemeActivity.this.show();
                }
            });
        }
        this.custom = new LinearLayout(this);
        this.custom.setOrientation(1);
        linearLayoutScreen.addView(this.custom);
        this.preview = new ImageView(this);
        this.preview.setScaleType(ImageView.ScaleType.CENTER_CROP);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, UI.dp(this, 220.0f));
        layoutParams.topMargin = iDp;
        this.custom.addView(this.preview, layoutParams);
        Glass.button(this, this.custom, "Choose wallpaper", new View.OnClickListener() { // from class: com.x4d.magisk.ThemeActivity.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ThemeActivity.this.startActivityForResult(new Intent("android.intent.action.OPEN_DOCUMENT").addCategory("android.intent.category.OPENABLE").setType("image/*"), 5);
            }
        });
        Switch r5 = new Switch(this);
        r5.setText("Match UI colors to wallpaper (off keeps stock colors)");
        r5.setTextColor(-1);
        r5.setChecked(this.adapt == 1);
        r5.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.x4d.magisk.ThemeActivity.3
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                ThemeActivity.this.adapt = z ? 1 : 0;
            }
        });
        Glass.card(this, this.custom, -11337776).addView(r5, new LinearLayout.LayoutParams(-1, -2));
        this.label = new TextView(this);
        this.label.setPadding(0, iDp / 2, 0, 0);
        this.custom.addView(this.label);
        SeekBar seekBar = new SeekBar(this);
        seekBar.setMax(100);
        seekBar.setProgress(this.alpha);
        seekBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: com.x4d.magisk.ThemeActivity.4
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar2, int i2, boolean z) {
                ThemeActivity.this.alpha = i2;
                ThemeActivity.this.label.setText("Wallpaper opacity: " + i2 + "%");
                ThemeActivity.this.preview.setImageAlpha((i2 * 255) / 100);
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar2) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar2) {
            }
        });
        this.custom.addView(seekBar, new LinearLayout.LayoutParams(-1, -2));
        Glass.button(this, linearLayoutScreen, "Apply", new View.OnClickListener() { // from class: com.x4d.magisk.ThemeActivity.5
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Prefs.setNum(ThemeActivity.this, "theme", ThemeActivity.this.mode);
                Prefs.setNum(ThemeActivity.this, "wallAlpha", ThemeActivity.this.alpha);
                Prefs.setNum(ThemeActivity.this, "adapt", ThemeActivity.this.adapt);
                ThemeActivity.this.startActivity(new Intent(ThemeActivity.this, (Class<?>) MainActivity.class).addFlags(268468224));
                ThemeActivity.this.finish();
            }
        });
        Theme.apply(this);
        show();
    }

    @Override // android.app.Activity
    protected void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        bundle.putInt("m", this.mode);
        bundle.putInt("a", this.alpha);
        bundle.putInt("c", this.adapt);
    }

    @Override // android.app.Activity
    protected void onActivityResult(int i, int i2, Intent intent) {
        if (i2 == -1 && intent != null) {
            try {
                InputStream inputStreamOpenInputStream = getContentResolver().openInputStream(intent.getData());
                FileOutputStream fileOutputStream = new FileOutputStream(Theme.wall(this));
                byte[] bArr = new byte[16384];
                while (true) {
                    int i3 = inputStreamOpenInputStream.read(bArr);
                    if (i3 <= 0) {
                        break;
                    } else {
                        fileOutputStream.write(bArr, 0, i3);
                    }
                }
                inputStreamOpenInputStream.close();
                fileOutputStream.close();
            } catch (Exception e) {
                Toast.makeText(this, "Could not load that image", 1).show();
            }
            show();
        }
    }
}
