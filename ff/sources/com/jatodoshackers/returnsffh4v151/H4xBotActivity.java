package com.jatodoshackers.returnsffh4v151;

import android.animation.ObjectAnimator;
import android.app.Activity;
import android.app.AlertDialog;
import android.app.Dialog;
import android.app.ProgressDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.res.AssetManager;
import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.util.SparseBooleanArray;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewPropertyAnimator;
import android.view.animation.AlphaAnimation;
import android.view.animation.AnimationSet;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.LinearInterpolator;
import android.view.animation.OvershootInterpolator;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;
import androidx.constraintlayout.motion.widget.Key;
import androidx.fragment.app.DialogFragment;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentTransaction;
import com.google.android.material.floatingactionbutton.FloatingActionButton;
import com.google.firebase.FirebaseApp;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Random;
import java.util.Timer;
import java.util.TimerTask;

/* JADX INFO: loaded from: classes88.dex */
public class H4xBotActivity extends AppCompatActivity {
    private FloatingActionButton _fab;
    private ImageView imageview1;
    private ImageView imageview2;
    private AlertDialog.Builder jro;
    private LinearLayout linear1;
    private LinearLayout linear3;
    private LinearLayout linear4;
    private LinearLayout linear5;
    private LinearLayout linear7;
    private LinearLayout linear_desc;
    private SharedPreferences pp;
    private ProgressDialog prog;
    private TextView text1;
    private TextView text2;
    private EditText text3;
    private CheckBox text4;
    private Button text5;
    private TextView text6;
    private TextView textview3;
    private TextView textview7;
    private TextView textview8;
    private TimerTask tif;
    private ScrollView vscroll1;
    private Timer _timer = new Timer();
    private HashMap<String, Object> maplist2 = new HashMap<>();
    private ArrayList<HashMap<String, Object>> listmap_jato2 = new ArrayList<>();
    private Intent fwp = new Intent();

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.h4x_bot);
        initialize(bundle);
        FirebaseApp.initializeApp(this);
        initializeLogic();
    }

    private void initialize(Bundle bundle) {
        this._fab = (FloatingActionButton) findViewById(R.id._fab);
        this.linear1 = (LinearLayout) findViewById(R.id.linear1);
        this.linear3 = (LinearLayout) findViewById(R.id.linear3);
        this.vscroll1 = (ScrollView) findViewById(R.id.vscroll1);
        this.linear4 = (LinearLayout) findViewById(R.id.linear4);
        this.text1 = (TextView) findViewById(R.id.text1);
        this.text2 = (TextView) findViewById(R.id.text2);
        this.imageview1 = (ImageView) findViewById(R.id.imageview1);
        this.text3 = (EditText) findViewById(R.id.text3);
        this.text4 = (CheckBox) findViewById(R.id.text4);
        this.text5 = (Button) findViewById(R.id.text5);
        this.linear5 = (LinearLayout) findViewById(R.id.linear5);
        this.linear7 = (LinearLayout) findViewById(R.id.linear7);
        this.linear_desc = (LinearLayout) findViewById(R.id.linear_desc);
        this.textview3 = (TextView) findViewById(R.id.textview3);
        this.text6 = (TextView) findViewById(R.id.text6);
        this.textview7 = (TextView) findViewById(R.id.textview7);
        this.imageview2 = (ImageView) findViewById(R.id.imageview2);
        this.textview8 = (TextView) findViewById(R.id.textview8);
        this.jro = new AlertDialog.Builder(this);
        this.pp = getSharedPreferences("pp", 0);
        this.text6.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.H4xBotActivity.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                H4xBotActivity.this.fwp.setAction("android.intent.action.VIEW");
                H4xBotActivity.this.fwp.setData(Uri.parse("https://jatodosmods.com/mods/codigo-h4xbot/"));
                H4xBotActivity.this.startActivity(H4xBotActivity.this.fwp);
            }
        });
        this._fab.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.H4xBotActivity.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (SketchwareUtil.isConnected(H4xBotActivity.this.getApplicationContext())) {
                    H4xBotActivity.this._aProGress(true);
                } else {
                    SketchwareUtil.showMessage(H4xBotActivity.this.getApplicationContext(), "Ligue sua internet");
                }
            }
        });
    }

    private void initializeLogic() {
        final float f = getResources().getDisplayMetrics().density;
        int color = Color.parseColor("#070C16");
        Color.parseColor("#0A1220");
        final int color2 = Color.parseColor("#0E192B");
        Color.parseColor("#13223A");
        final int color3 = Color.parseColor("#168EFF");
        final int color4 = Color.parseColor("#55BCFF");
        Color.parseColor("#0B63C9");
        final int color5 = Color.parseColor("#F5F9FF");
        final int color6 = Color.parseColor("#92A6C1");
        int color7 = Color.parseColor("#60738C");
        final int color8 = Color.parseColor("#FF4E62");
        Color.parseColor("#42DDA8");
        if (Build.VERSION.SDK_INT >= 21) {
            getWindow().setStatusBarColor(color);
            getWindow().setNavigationBarColor(color);
        }
        final SharedPreferences sharedPreferences = getSharedPreferences("H4XBOT_LOGIN", 0);
        FrameLayout frameLayout = new FrameLayout(this);
        frameLayout.setBackgroundColor(color);
        View view = new View(this);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(1);
        gradientDrawable.setColor(Color.parseColor("#273A8EFF"));
        view.setBackground(gradientDrawable);
        view.setAlpha(0.13f);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams((int) (280.0f * f), (int) (280.0f * f));
        layoutParams.gravity = 53;
        layoutParams.rightMargin = (int) ((-130.0f) * f);
        layoutParams.topMargin = (int) (20.0f * f);
        frameLayout.addView(view, layoutParams);
        View view2 = new View(this);
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setShape(1);
        gradientDrawable2.setColor(Color.parseColor("#20206CFF"));
        view2.setBackground(gradientDrawable2);
        view2.setAlpha(0.11f);
        FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams((int) (330.0f * f), (int) (330.0f * f));
        layoutParams2.gravity = 83;
        layoutParams2.leftMargin = (int) ((-170.0f) * f);
        layoutParams2.bottomMargin = (int) ((-30.0f) * f);
        frameLayout.addView(view2, layoutParams2);
        for (int i = 0; i < 7; i++) {
            View view3 = new View(this);
            GradientDrawable gradientDrawable3 = new GradientDrawable();
            gradientDrawable3.setShape(1);
            gradientDrawable3.setColor(color3);
            view3.setBackground(gradientDrawable3);
            view3.setAlpha(0.05f + (i * 0.012f));
            int i2 = (int) (((i % 3) + 3) * f);
            FrameLayout.LayoutParams layoutParams3 = new FrameLayout.LayoutParams(i2, i2);
            layoutParams3.gravity = 53;
            layoutParams3.rightMargin = (int) (((i * 31) + 30) * f);
            layoutParams3.topMargin = (int) ((((i % 4) * 55) + 150) * f);
            frameLayout.addView(view3, layoutParams3);
        }
        ScrollView scrollView = new ScrollView(this);
        scrollView.setFillViewport(true);
        scrollView.setVerticalScrollBarEnabled(false);
        scrollView.setClipToPadding(false);
        frameLayout.addView(scrollView, new FrameLayout.LayoutParams(-1, -1));
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(1);
        linearLayout.setPadding((int) (22.0f * f), (int) (42.0f * f), (int) (22.0f * f), (int) (130.0f * f));
        scrollView.addView(linearLayout, new FrameLayout.LayoutParams(-1, -2));
        TextView textView = new TextView(this);
        textView.setText("SECURE ACCESS");
        textView.setTextColor(color4);
        textView.setTextSize(10.0f);
        textView.setGravity(17);
        textView.setTypeface(Typeface.DEFAULT, 1);
        if (Build.VERSION.SDK_INT >= 21) {
            textView.setLetterSpacing(0.15f);
        }
        GradientDrawable gradientDrawable4 = new GradientDrawable();
        gradientDrawable4.setColor(Color.parseColor("#111D31"));
        gradientDrawable4.setCornerRadius(100.0f * f);
        gradientDrawable4.setStroke((int) (1.0f * f), Color.parseColor("#354F94D5"));
        textView.setBackground(gradientDrawable4);
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams((int) (125.0f * f), (int) (31.0f * f));
        layoutParams4.bottomMargin = (int) (14.0f * f);
        linearLayout.addView(textView, layoutParams4);
        TextView textView2 = new TextView(this);
        textView2.setText("H4XBot Pro!");
        textView2.setTextColor(color4);
        textView2.setTextSize(31.0f);
        textView2.setGravity(17);
        textView2.setTypeface(Typeface.DEFAULT, 1);
        linearLayout.addView(textView2, new LinearLayout.LayoutParams(-1, -2));
        TextView textView3 = new TextView(this);
        textView3.setText("Faça login para acessar o bot.");
        textView3.setTextColor(color6);
        textView3.setTextSize(16.0f);
        textView3.setGravity(17);
        textView3.setPadding(0, (int) (5.0f * f), 0, 0);
        linearLayout.addView(textView3, new LinearLayout.LayoutParams(-1, -2));
        View view4 = new View(this) { // from class: com.jatodoshackers.returnsffh4v151.H4xBotActivity.3
            Paint p = new Paint(1);

            @Override // android.view.View
            protected void onDraw(Canvas canvas) {
                super.onDraw(canvas);
                float width = getWidth() / 2.0f;
                float height = getHeight() / 2.0f;
                this.p.setStyle(Paint.Style.FILL);
                this.p.setColor(Color.parseColor("#112B73AD"));
                canvas.drawCircle(width, height, 44.0f * f, this.p);
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(3.0f * f);
                this.p.setStrokeCap(Paint.Cap.ROUND);
                this.p.setStrokeJoin(Paint.Join.ROUND);
                this.p.setColor(color4);
                canvas.drawRoundRect(new RectF(width - (f * 29.0f), height - (17.0f * f), (f * 29.0f) + width, (21.0f * f) + height), 11.0f * f, 11.0f * f, this.p);
                canvas.drawLine(width, height - (17.0f * f), width, height - (31.0f * f), this.p);
                this.p.setStyle(Paint.Style.FILL);
                canvas.drawCircle(width, height - (35.0f * f), 4.5f * f, this.p);
                canvas.drawCircle(width - (f * 12.0f), height, f * 4.0f, this.p);
                canvas.drawCircle((f * 12.0f) + width, height, f * 4.0f, this.p);
                this.p.setStyle(Paint.Style.STROKE);
                canvas.drawLine(width - (f * 29.0f), height, width - (38.0f * f), height, this.p);
                canvas.drawLine(width + (f * 29.0f), height, width + (38.0f * f), height, this.p);
                canvas.drawLine(width - (f * 10.0f), height + (f * 12.0f), width + (f * 10.0f), height + (f * 12.0f), this.p);
            }
        };
        LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, (int) (112.0f * f));
        layoutParams5.topMargin = (int) (7.0f * f);
        layoutParams5.bottomMargin = (int) (2.0f * f);
        linearLayout.addView(view4, layoutParams5);
        TextView textView4 = new TextView(this);
        textView4.setText("CÓDIGO DE ACESSO");
        textView4.setTextColor(color4);
        textView4.setTextSize(10.0f);
        textView4.setTypeface(Typeface.DEFAULT, 1);
        if (Build.VERSION.SDK_INT >= 21) {
            textView4.setLetterSpacing(0.13f);
        }
        LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams6.bottomMargin = (int) (7.0f * f);
        linearLayout.addView(textView4, layoutParams6);
        final LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.setPadding((int) (16.0f * f), 0, (int) (10.0f * f), 0);
        GradientDrawable gradientDrawable5 = new GradientDrawable();
        gradientDrawable5.setColor(color2);
        gradientDrawable5.setCornerRadius(14.0f * f);
        gradientDrawable5.setStroke((int) (1.3f * f), Color.parseColor("#486CAAE1"));
        linearLayout2.setBackground(gradientDrawable5);
        if (Build.VERSION.SDK_INT >= 21) {
            linearLayout2.setElevation(2.0f * f);
        }
        LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(-1, (int) (64.0f * f));
        layoutParams7.bottomMargin = (int) (10.0f * f);
        linearLayout.addView(linearLayout2, layoutParams7);
        final EditText editText = new EditText(this);
        editText.setHint("Código de acesso");
        editText.setHintTextColor(Color.parseColor("#677A94"));
        editText.setTextColor(color5);
        editText.setTextSize(17.0f);
        editText.setSingleLine(true);
        editText.setBackgroundColor(0);
        editText.setPadding(0, 0, (int) (6.0f * f), 0);
        editText.setInputType(FragmentTransaction.TRANSIT_FRAGMENT_OPEN);
        linearLayout2.addView(editText, new LinearLayout.LayoutParams(0, -1, 1.0f));
        linearLayout2.addView(new View(this) { // from class: com.jatodoshackers.returnsffh4v151.H4xBotActivity.4
            Paint p = new Paint(1);

            @Override // android.view.View
            protected void onDraw(Canvas canvas) {
                super.onDraw(canvas);
                float width = getWidth() / 2.0f;
                float height = getHeight() / 2.0f;
                this.p.setColor(color4);
                this.p.setStrokeWidth(2.2f * f);
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeCap(Paint.Cap.ROUND);
                canvas.drawArc(new RectF(width - (f * 8.0f), height - (14.0f * f), (f * 8.0f) + width, (3.0f * f) + height), 180.0f, -180.0f, false, this.p);
                canvas.drawRoundRect(new RectF(width - (f * 12.0f), height - (4.0f * f), (f * 12.0f) + width, (17.0f * f) + height), f * 5.0f, f * 5.0f, this.p);
                this.p.setStyle(Paint.Style.FILL);
                canvas.drawCircle(width, (f * 5.0f) + height, f * 2.0f, this.p);
                canvas.drawRoundRect(new RectF(width - (f * 1.0f), (f * 5.0f) + height, (f * 1.0f) + width, (11.0f * f) + height), f, f, this.p);
            }
        }, new LinearLayout.LayoutParams((int) (44.0f * f), -1));
        final CheckBox checkBox = new CheckBox(this);
        checkBox.setText("  Lembrar-se");
        checkBox.setTextColor(color5);
        checkBox.setTextSize(15.0f);
        checkBox.setGravity(16);
        if (Build.VERSION.SDK_INT >= 21) {
            checkBox.setButtonTintList(new ColorStateList(new int[][]{new int[]{android.R.attr.state_checked}, new int[]{-16842912}}, new int[]{color3, Color.parseColor("#64758D")}));
        }
        LinearLayout.LayoutParams layoutParams8 = new LinearLayout.LayoutParams(-1, (int) (49.0f * f));
        layoutParams8.bottomMargin = (int) (14.0f * f);
        linearLayout.addView(checkBox, layoutParams8);
        final TextView textView5 = new TextView(this);
        textView5.setText("ACESSAR");
        textView5.setTextColor(-1);
        textView5.setTextSize(15.0f);
        textView5.setTypeface(Typeface.DEFAULT, 1);
        textView5.setGravity(17);
        if (Build.VERSION.SDK_INT >= 21) {
            textView5.setLetterSpacing(0.09f);
        }
        GradientDrawable gradientDrawable6 = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{Color.parseColor("#116ED8"), Color.parseColor("#169DFF"), Color.parseColor("#35B7FF")});
        gradientDrawable6.setCornerRadius(14.0f * f);
        textView5.setBackground(gradientDrawable6);
        if (Build.VERSION.SDK_INT >= 21) {
            textView5.setElevation(7.0f * f);
        }
        LinearLayout.LayoutParams layoutParams9 = new LinearLayout.LayoutParams(-1, (int) (59.0f * f));
        layoutParams9.bottomMargin = (int) (18.0f * f);
        linearLayout.addView(textView5, layoutParams9);
        LinearLayout linearLayout3 = new LinearLayout(this);
        linearLayout3.setOrientation(0);
        linearLayout3.setGravity(17);
        TextView textView6 = new TextView(this);
        textView6.setText("Não tem o código? ");
        textView6.setTextColor(color6);
        textView6.setTextSize(14.0f);
        linearLayout3.addView(textView6);
        TextView textView7 = new TextView(this);
        textView7.setText("Clique aqui");
        textView7.setTextColor(color4);
        textView7.setTextSize(14.0f);
        textView7.setTypeface(Typeface.DEFAULT, 1);
        linearLayout3.addView(textView7);
        linearLayout.addView(linearLayout3, new LinearLayout.LayoutParams(-1, (int) (45.0f * f)));
        TextView textView8 = new TextView(this);
        textView8.setText("CONEXÃO PROTEGIDA");
        textView8.setTextColor(color7);
        textView8.setTextSize(9.0f);
        textView8.setGravity(17);
        textView8.setTypeface(Typeface.DEFAULT, 1);
        if (Build.VERSION.SDK_INT >= 21) {
            textView8.setLetterSpacing(0.15f);
        }
        LinearLayout.LayoutParams layoutParams10 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams10.topMargin = (int) (20.0f * f);
        linearLayout.addView(textView8, layoutParams10);
        final View view5 = new View(this) { // from class: com.jatodoshackers.returnsffh4v151.H4xBotActivity.5
            Paint p = new Paint(1);
            Path path = new Path();

            @Override // android.view.View
            protected void onDraw(Canvas canvas) {
                super.onDraw(canvas);
                float width = getWidth() / 2.0f;
                float height = getHeight() / 2.0f;
                this.p.setStyle(Paint.Style.FILL);
                this.p.setColor(Color.parseColor("#102541"));
                canvas.drawCircle(width, height, 27.0f * f, this.p);
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(1.2f * f);
                this.p.setColor(Color.parseColor("#3E73B7E8"));
                canvas.drawCircle(width, height, 26.0f * f, this.p);
                this.p.setStrokeWidth(3.0f * f);
                this.p.setStrokeCap(Paint.Cap.ROUND);
                this.p.setColor(color4);
                canvas.drawArc(new RectF(width - (f * 12.0f), height - (f * 12.0f), (f * 12.0f) + width, (f * 12.0f) + height), -42.0f, 282.0f, false, this.p);
                this.p.setStyle(Paint.Style.FILL);
                this.path.reset();
                this.path.moveTo((13.0f * f) + width, height - (11.0f * f));
                this.path.lineTo((14.0f * f) + width, height - (1.0f * f));
                this.path.lineTo((5.0f * f) + width, height - (6.0f * f));
                this.path.close();
                canvas.drawPath(this.path, this.p);
            }
        };
        GradientDrawable gradientDrawable7 = new GradientDrawable();
        gradientDrawable7.setShape(1);
        gradientDrawable7.setColor(Color.parseColor("#101A2C"));
        gradientDrawable7.setStroke((int) (1.0f * f), Color.parseColor("#4A218EE8"));
        view5.setBackground(gradientDrawable7);
        if (Build.VERSION.SDK_INT >= 21) {
            view5.setElevation(15.0f * f);
        }
        FrameLayout.LayoutParams layoutParams11 = new FrameLayout.LayoutParams((int) (66.0f * f), (int) (66.0f * f));
        layoutParams11.gravity = 85;
        layoutParams11.rightMargin = (int) (20.0f * f);
        layoutParams11.bottomMargin = (int) (24.0f * f);
        frameLayout.addView(view5, layoutParams11);
        setContentView(frameLayout);
        boolean z = sharedPreferences.getBoolean("remember", false);
        checkBox.setChecked(z);
        if (z) {
            editText.setText(sharedPreferences.getString("code", ""));
        }
        linearLayout.setAlpha(0.0f);
        linearLayout.setTranslationY(28.0f * f);
        linearLayout.animate().alpha(1.0f).translationY(0.0f).setDuration(650L).setInterpolator(new DecelerateInterpolator()).start();
        ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(view4, "scaleX", 1.0f, 1.06f);
        objectAnimatorOfFloat.setDuration(1350L);
        objectAnimatorOfFloat.setRepeatCount(-1);
        objectAnimatorOfFloat.setRepeatMode(2);
        objectAnimatorOfFloat.start();
        ObjectAnimator objectAnimatorOfFloat2 = ObjectAnimator.ofFloat(view4, "scaleY", 1.0f, 1.06f);
        objectAnimatorOfFloat2.setDuration(1350L);
        objectAnimatorOfFloat2.setRepeatCount(-1);
        objectAnimatorOfFloat2.setRepeatMode(2);
        objectAnimatorOfFloat2.start();
        ObjectAnimator objectAnimatorOfFloat3 = ObjectAnimator.ofFloat(view, "alpha", 0.08f, 0.18f);
        objectAnimatorOfFloat3.setDuration(2400L);
        objectAnimatorOfFloat3.setRepeatCount(-1);
        objectAnimatorOfFloat3.setRepeatMode(2);
        objectAnimatorOfFloat3.start();
        ObjectAnimator objectAnimatorOfFloat4 = ObjectAnimator.ofFloat(view2, "alpha", 0.06f, 0.15f);
        objectAnimatorOfFloat4.setDuration(2900L);
        objectAnimatorOfFloat4.setRepeatCount(-1);
        objectAnimatorOfFloat4.setRepeatMode(2);
        objectAnimatorOfFloat4.start();
        ObjectAnimator objectAnimatorOfFloat5 = ObjectAnimator.ofFloat(view5, "alpha", 0.78f, 1.0f);
        objectAnimatorOfFloat5.setDuration(1600L);
        objectAnimatorOfFloat5.setRepeatCount(-1);
        objectAnimatorOfFloat5.setRepeatMode(2);
        objectAnimatorOfFloat5.start();
        editText.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.H4xBotActivity.6
            @Override // android.view.View.OnFocusChangeListener
            public void onFocusChange(View view6, boolean z2) {
                GradientDrawable gradientDrawable8 = new GradientDrawable();
                gradientDrawable8.setColor(color2);
                gradientDrawable8.setCornerRadius(14.0f * f);
                if (z2) {
                    gradientDrawable8.setStroke((int) (1.7f * f), color3);
                } else {
                    gradientDrawable8.setStroke((int) (1.2f * f), Color.parseColor("#486CAAE1"));
                }
                linearLayout2.setBackground(gradientDrawable8);
            }
        });
        final View.OnClickListener onClickListener = new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.H4xBotActivity.7
            @Override // android.view.View.OnClickListener
            public void onClick(View view6) {
                try {
                    this.startActivity(new Intent("android.intent.action.VIEW", Uri.parse("https://jatodosmods.com/h4x-bot/")));
                } catch (Exception e) {
                    Toast.makeText(this, "Não foi possível abrir a página.", 0).show();
                }
            }
        };
        textView7.setOnClickListener(onClickListener);
        view5.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.H4xBotActivity.8
            @Override // android.view.View.OnClickListener
            public void onClick(View view6) {
                if (view5.isEnabled()) {
                    view5.setEnabled(false);
                    ViewPropertyAnimator duration = view5.animate().scaleX(0.86f).scaleY(0.86f).setDuration(90L);
                    final View view7 = view5;
                    duration.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.H4xBotActivity.8.1
                        @Override // java.lang.Runnable
                        public void run() {
                            view7.animate().scaleX(1.0f).scaleY(1.0f).setDuration(190L).setInterpolator(new OvershootInterpolator(1.3f)).start();
                        }
                    }).start();
                    ObjectAnimator objectAnimatorOfFloat6 = ObjectAnimator.ofFloat(view5, Key.ROTATION, view5.getRotation(), view5.getRotation() + 720.0f);
                    objectAnimatorOfFloat6.setDuration(1000L);
                    objectAnimatorOfFloat6.setInterpolator(new DecelerateInterpolator());
                    objectAnimatorOfFloat6.start();
                    Handler handler = new Handler(Looper.getMainLooper());
                    final EditText editText2 = editText;
                    final float f2 = f;
                    handler.postDelayed(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.H4xBotActivity.8.2
                        @Override // java.lang.Runnable
                        public void run() {
                            ViewPropertyAnimator duration2 = editText2.animate().alpha(0.0f).translationX(20.0f * f2).setDuration(150L);
                            final EditText editText3 = editText2;
                            final float f3 = f2;
                            duration2.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.H4xBotActivity.8.2.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    editText3.setText("");
                                    editText3.setTranslationX((-20.0f) * f3);
                                    editText3.animate().alpha(1.0f).translationX(0.0f).setDuration(250L).setInterpolator(new DecelerateInterpolator()).start();
                                    editText3.requestFocus();
                                }
                            }).start();
                        }
                    }, 280L);
                    Handler handler2 = new Handler(Looper.getMainLooper());
                    final View view8 = view5;
                    handler2.postDelayed(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.H4xBotActivity.8.3
                        @Override // java.lang.Runnable
                        public void run() {
                            view8.setEnabled(true);
                        }
                    }, 1100L);
                }
            }
        });
        textView5.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.H4xBotActivity.9
            @Override // android.view.View.OnClickListener
            public void onClick(View view6) {
                String strTrim = editText.getText().toString().trim();
                if (strTrim.length() == 0) {
                    ObjectAnimator objectAnimatorOfFloat6 = ObjectAnimator.ofFloat(linearLayout2, "translationX", 0.0f, (-10.0f) * f, 10.0f * f, (-7.0f) * f, 7.0f * f, (-3.0f) * f, 3.0f * f, 0.0f);
                    objectAnimatorOfFloat6.setDuration(430L);
                    objectAnimatorOfFloat6.start();
                    editText.requestFocus();
                    Toast.makeText(this, "Coloque o código bot para continuar.", 0).show();
                    return;
                }
                if (checkBox.isChecked()) {
                    sharedPreferences.edit().putBoolean("remember", true).putString("code", strTrim).apply();
                } else {
                    sharedPreferences.edit().putBoolean("remember", false).remove("code").apply();
                }
                ViewPropertyAnimator duration = textView5.animate().scaleX(0.97f).scaleY(0.97f).setDuration(80L);
                final TextView textView9 = textView5;
                duration.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.H4xBotActivity.9.1
                    @Override // java.lang.Runnable
                    public void run() {
                        textView9.animate().scaleX(1.0f).scaleY(1.0f).setDuration(130L).start();
                    }
                }).start();
                final Dialog dialog = new Dialog(this);
                dialog.requestWindowFeature(1);
                dialog.setCancelable(false);
                LinearLayout linearLayout4 = new LinearLayout(this);
                linearLayout4.setOrientation(1);
                linearLayout4.setGravity(17);
                linearLayout4.setPadding((int) (25.0f * f), (int) (28.0f * f), (int) (25.0f * f), (int) (25.0f * f));
                GradientDrawable gradientDrawable8 = new GradientDrawable();
                gradientDrawable8.setColor(color2);
                gradientDrawable8.setCornerRadius(22.0f * f);
                gradientDrawable8.setStroke((int) (1.3f * f), Color.parseColor("#7355B8FF"));
                linearLayout4.setBackground(gradientDrawable8);
                FrameLayout frameLayout2 = new FrameLayout(this);
                LinearLayout.LayoutParams layoutParams12 = new LinearLayout.LayoutParams((int) (78.0f * f), (int) (78.0f * f));
                layoutParams12.bottomMargin = (int) (17.0f * f);
                linearLayout4.addView(frameLayout2, layoutParams12);
                View view7 = new View(this);
                GradientDrawable gradientDrawable9 = new GradientDrawable();
                gradientDrawable9.setShape(1);
                gradientDrawable9.setColor(Color.parseColor("#142846"));
                gradientDrawable9.setStroke((int) (f * 1.0f), Color.parseColor("#45469FE9"));
                view7.setBackground(gradientDrawable9);
                frameLayout2.addView(view7, new FrameLayout.LayoutParams(-1, -1));
                ProgressBar progressBar = new ProgressBar(this);
                progressBar.setIndeterminate(true);
                if (Build.VERSION.SDK_INT >= 21) {
                    progressBar.setIndeterminateTintList(ColorStateList.valueOf(color4));
                }
                FrameLayout.LayoutParams layoutParams13 = new FrameLayout.LayoutParams((int) (55.0f * f), (int) (55.0f * f));
                layoutParams13.gravity = 17;
                frameLayout2.addView(progressBar, layoutParams13);
                TextView textView10 = new TextView(this);
                textView10.setText("VALIDANDO CÓDIGO");
                textView10.setTextColor(color5);
                textView10.setTextSize(15.0f);
                textView10.setGravity(17);
                textView10.setTypeface(Typeface.DEFAULT, 1);
                if (Build.VERSION.SDK_INT >= 21) {
                    textView10.setLetterSpacing(0.08f);
                }
                linearLayout4.addView(textView10);
                TextView textView11 = new TextView(this);
                textView11.setText("Verificando seu acesso com segurança");
                textView11.setTextColor(color6);
                textView11.setTextSize(12.0f);
                textView11.setGravity(17);
                textView11.setPadding(0, (int) (7.0f * f), 0, 0);
                linearLayout4.addView(textView11);
                View view8 = new View(this);
                view8.setBackground(new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{0, color3, color4, 0}));
                LinearLayout.LayoutParams layoutParams14 = new LinearLayout.LayoutParams(-1, (int) (2.0f * f));
                layoutParams14.topMargin = (int) (22.0f * f);
                linearLayout4.addView(view8, layoutParams14);
                dialog.setContentView(linearLayout4);
                dialog.show();
                if (dialog.getWindow() != null) {
                    dialog.getWindow().setBackgroundDrawable(new ColorDrawable(0));
                    dialog.getWindow().addFlags(2);
                    dialog.getWindow().setDimAmount(0.85f);
                    dialog.getWindow().setLayout((int) (320.0f * f), -2);
                }
                linearLayout4.setScaleX(0.88f);
                linearLayout4.setScaleY(0.88f);
                linearLayout4.setAlpha(0.0f);
                linearLayout4.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).setDuration(280L).setInterpolator(new DecelerateInterpolator()).start();
                final ObjectAnimator objectAnimatorOfFloat7 = ObjectAnimator.ofFloat(textView10, "alpha", 0.48f, 1.0f);
                objectAnimatorOfFloat7.setDuration(620L);
                objectAnimatorOfFloat7.setRepeatCount(-1);
                objectAnimatorOfFloat7.setRepeatMode(2);
                objectAnimatorOfFloat7.start();
                view8.setScaleX(0.0f);
                view8.setPivotX(0.0f);
                view8.animate().scaleX(1.0f).setDuration(7000L).setInterpolator(new LinearInterpolator()).start();
                Handler handler = new Handler(Looper.getMainLooper());
                final Activity activity = this;
                final float f2 = f;
                final int i3 = color2;
                final int i4 = color5;
                final int i5 = color6;
                final View.OnClickListener onClickListener2 = onClickListener;
                final int i6 = color8;
                handler.postDelayed(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.H4xBotActivity.9.2
                    @Override // java.lang.Runnable
                    public void run() {
                        try {
                            objectAnimatorOfFloat7.cancel();
                        } catch (Exception e) {
                        }
                        try {
                            dialog.dismiss();
                        } catch (Exception e2) {
                        }
                        final Dialog dialog2 = new Dialog(activity);
                        dialog2.requestWindowFeature(1);
                        dialog2.setCancelable(true);
                        LinearLayout linearLayout5 = new LinearLayout(activity);
                        linearLayout5.setOrientation(1);
                        linearLayout5.setGravity(1);
                        linearLayout5.setPadding((int) (f2 * 25.0f), (int) (f2 * 25.0f), (int) (f2 * 25.0f), (int) (18.0f * f2));
                        GradientDrawable gradientDrawable10 = new GradientDrawable();
                        gradientDrawable10.setColor(i3);
                        gradientDrawable10.setCornerRadius(22.0f * f2);
                        gradientDrawable10.setStroke((int) (1.2f * f2), Color.parseColor("#6BFF4E62"));
                        linearLayout5.setBackground(gradientDrawable10);
                        Activity activity2 = activity;
                        final float f3 = f2;
                        final int i7 = i6;
                        View view9 = new View(activity2) { // from class: com.jatodoshackers.returnsffh4v151.H4xBotActivity.9.2.1
                            Paint p = new Paint(1);
                            Path shield = new Path();

                            @Override // android.view.View
                            protected void onDraw(Canvas canvas) {
                                super.onDraw(canvas);
                                float width = getWidth() / 2.0f;
                                float height = getHeight() / 2.0f;
                                this.p.setStyle(Paint.Style.FILL);
                                this.p.setColor(Color.parseColor("#1CFF4E62"));
                                canvas.drawCircle(width, height, 34.0f * f3, this.p);
                                this.p.setColor(i7);
                                this.p.setStyle(Paint.Style.STROKE);
                                this.p.setStrokeWidth(2.8f * f3);
                                this.p.setStrokeCap(Paint.Cap.ROUND);
                                this.p.setStrokeJoin(Paint.Join.ROUND);
                                this.shield.reset();
                                this.shield.moveTo(width, height - (23.0f * f3));
                                this.shield.lineTo((20.0f * f3) + width, height - (15.0f * f3));
                                this.shield.lineTo((17.0f * f3) + width, (f3 * 8.0f) + height);
                                this.shield.quadTo((f3 * 11.0f) + width, (22.0f * f3) + height, width, (28.0f * f3) + height);
                                this.shield.quadTo(width - (f3 * 11.0f), (22.0f * f3) + height, width - (17.0f * f3), (f3 * 8.0f) + height);
                                this.shield.lineTo(width - (20.0f * f3), height - (15.0f * f3));
                                this.shield.close();
                                canvas.drawPath(this.shield, this.p);
                                canvas.drawLine(width - (f3 * 7.0f), height - (f3 * 3.0f), width + (f3 * 7.0f), height + (f3 * 11.0f), this.p);
                                canvas.drawLine(width + (f3 * 7.0f), height - (f3 * 3.0f), width - (f3 * 7.0f), height + (f3 * 11.0f), this.p);
                            }
                        };
                        LinearLayout.LayoutParams layoutParams15 = new LinearLayout.LayoutParams((int) (78.0f * f2), (int) (78.0f * f2));
                        layoutParams15.bottomMargin = (int) (8.0f * f2);
                        linearLayout5.addView(view9, layoutParams15);
                        TextView textView12 = new TextView(activity);
                        textView12.setText("CÓDIGO INVÁLIDO");
                        textView12.setTextColor(i4);
                        textView12.setTextSize(20.0f);
                        textView12.setGravity(17);
                        textView12.setTypeface(Typeface.DEFAULT, 1);
                        linearLayout5.addView(textView12);
                        TextView textView13 = new TextView(activity);
                        textView13.setText("Este código não é válido ou não foi encontrado.\n\nPara comprar um Código Bot válido, acesse nossa página oficial.");
                        textView13.setTextColor(i5);
                        textView13.setTextSize(13.0f);
                        textView13.setGravity(17);
                        textView13.setLineSpacing(2.0f * f2, 1.05f);
                        textView13.setPadding(0, (int) (9.0f * f2), 0, (int) (19.0f * f2));
                        linearLayout5.addView(textView13);
                        TextView textView14 = new TextView(activity);
                        textView14.setText("COMPRAR CÓDIGO");
                        textView14.setTextColor(-1);
                        textView14.setTextSize(14.0f);
                        textView14.setGravity(17);
                        textView14.setTypeface(Typeface.DEFAULT, 1);
                        GradientDrawable gradientDrawable11 = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{Color.parseColor("#126FD8"), Color.parseColor("#169FFF"), Color.parseColor("#3AB9FF")});
                        gradientDrawable11.setCornerRadius(13.0f * f2);
                        textView14.setBackground(gradientDrawable11);
                        if (Build.VERSION.SDK_INT >= 21) {
                            textView14.setElevation(5.0f * f2);
                        }
                        linearLayout5.addView(textView14, new LinearLayout.LayoutParams(-1, (int) (54.0f * f2)));
                        TextView textView15 = new TextView(activity);
                        textView15.setText("FECHAR");
                        textView15.setTextColor(i5);
                        textView15.setTextSize(12.0f);
                        textView15.setGravity(17);
                        textView15.setTypeface(Typeface.DEFAULT, 1);
                        LinearLayout.LayoutParams layoutParams16 = new LinearLayout.LayoutParams(-1, (int) (45.0f * f2));
                        layoutParams16.topMargin = (int) (4.0f * f2);
                        linearLayout5.addView(textView15, layoutParams16);
                        dialog2.setContentView(linearLayout5);
                        textView14.setOnClickListener(onClickListener2);
                        textView15.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.H4xBotActivity.9.2.2
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view10) {
                                dialog2.dismiss();
                            }
                        });
                        dialog2.show();
                        if (dialog2.getWindow() != null) {
                            dialog2.getWindow().setBackgroundDrawable(new ColorDrawable(0));
                            dialog2.getWindow().addFlags(2);
                            dialog2.getWindow().setDimAmount(0.85f);
                            dialog2.getWindow().setLayout((int) (330.0f * f2), -2);
                        }
                        linearLayout5.setAlpha(0.0f);
                        linearLayout5.setScaleX(0.86f);
                        linearLayout5.setScaleY(0.86f);
                        linearLayout5.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).setDuration(320L).setInterpolator(new OvershootInterpolator(0.8f)).start();
                        view9.setScaleX(0.5f);
                        view9.setScaleY(0.5f);
                        view9.setAlpha(0.0f);
                        view9.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).setStartDelay(120L).setDuration(350L).setInterpolator(new OvershootInterpolator(1.2f)).start();
                    }
                }, 7000L);
            }
        });
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onStart() {
        super.onStart();
        this.text3.setText(this.pp.getString("senha", ""));
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onStop() {
        super.onStop();
        this.pp.edit().putString("senha", this.text3.getText().toString()).commit();
    }

    public void _aProGress(boolean z) {
        if (z) {
            if (this.prog == null) {
                this.prog = new ProgressDialog(this);
                this.prog.setCancelable(false);
                this.prog.setCanceledOnTouchOutside(false);
                this.prog.requestWindowFeature(1);
            }
            this.prog.setMessage(null);
            this.prog.show();
            this.prog.setContentView(R.layout.cus);
            return;
        }
        if (this.prog != null) {
            this.prog.dismiss();
        }
    }

    public void _Botoestodos() {
        this.text1.setText(this.listmap_jato2.get(0).get("tx1").toString());
        this.text2.setText(this.listmap_jato2.get(0).get("tx2").toString());
        this.text4.setText(this.listmap_jato2.get(0).get("tx4").toString());
        this.text5.setText(this.listmap_jato2.get(0).get("tx5").toString());
        this.text6.setText(this.listmap_jato2.get(0).get("tx6").toString());
        if (this.listmap_jato2.get(0).get("visiblepeste").toString().equals("sim")) {
            this.linear_desc.setVisibility(0);
            this.linear7.setVisibility(0);
            _ViewFadeIn(this.linear7, 555.0d);
            _ViewFadeIn(this.linear_desc, 999.0d);
        } else {
            this.linear_desc.setVisibility(8);
            this.linear7.setVisibility(8);
            _ViewFadeIn(this.linear_desc, 999.0d);
        }
        this.text5.setOnClickListener(new AnonymousClass10());
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.H4xBotActivity$10, reason: invalid class name */
    class AnonymousClass10 implements View.OnClickListener {
        AnonymousClass10() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (H4xBotActivity.this.text3.getText().toString().equals("")) {
                SketchwareUtil.showMessage(H4xBotActivity.this.getApplicationContext(), ((HashMap) H4xBotActivity.this.listmap_jato2.get(0)).get("tx7").toString());
                return;
            }
            if (H4xBotActivity.this.text3.getText().toString().equals(((HashMap) H4xBotActivity.this.listmap_jato2.get(0)).get("tx11").toString())) {
                if (!SketchwareUtil.isConnected(H4xBotActivity.this.getApplicationContext())) {
                    SketchwareUtil.showMessage(H4xBotActivity.this.getApplicationContext(), ((HashMap) H4xBotActivity.this.listmap_jato2.get(0)).get("tx9").toString());
                    return;
                }
                final ProgressDialog progressDialog = new ProgressDialog(H4xBotActivity.this);
                progressDialog.setMessage("Verificando código de acesso...");
                progressDialog.setIndeterminate(true);
                progressDialog.setCancelable(false);
                progressDialog.show();
                H4xBotActivity.this.tif = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.H4xBotActivity.10.1
                    @Override // java.util.TimerTask, java.lang.Runnable
                    public void run() {
                        H4xBotActivity h4xBotActivity = H4xBotActivity.this;
                        final ProgressDialog progressDialog2 = progressDialog;
                        h4xBotActivity.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.H4xBotActivity.10.1.1
                            @Override // java.lang.Runnable
                            public void run() {
                                progressDialog2.hide();
                                SketchwareUtil.showMessage(H4xBotActivity.this.getApplicationContext(), ((HashMap) H4xBotActivity.this.listmap_jato2.get(0)).get("tx8").toString());
                            }
                        });
                    }
                };
                H4xBotActivity.this._timer.schedule(H4xBotActivity.this.tif, 5500L);
                return;
            }
            if (!SketchwareUtil.isConnected(H4xBotActivity.this.getApplicationContext())) {
                SketchwareUtil.showMessage(H4xBotActivity.this.getApplicationContext(), ((HashMap) H4xBotActivity.this.listmap_jato2.get(0)).get("tx9").toString());
                return;
            }
            final ProgressDialog progressDialog2 = new ProgressDialog(H4xBotActivity.this);
            progressDialog2.setMessage("Verificando código vip...");
            progressDialog2.setIndeterminate(true);
            progressDialog2.setCancelable(false);
            progressDialog2.show();
            H4xBotActivity.this.tif = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.H4xBotActivity.10.2
                @Override // java.util.TimerTask, java.lang.Runnable
                public void run() {
                    H4xBotActivity h4xBotActivity = H4xBotActivity.this;
                    final ProgressDialog progressDialog3 = progressDialog2;
                    h4xBotActivity.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.H4xBotActivity.10.2.1
                        @Override // java.lang.Runnable
                        public void run() {
                            progressDialog3.hide();
                            H4xBotActivity.this.jro.setTitle("Informações");
                            H4xBotActivity.this.jro.setMessage(((HashMap) H4xBotActivity.this.listmap_jato2.get(0)).get("tx10").toString());
                            H4xBotActivity.this.jro.setPositiveButton("Ok", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.H4xBotActivity.10.2.1.1
                                @Override // android.content.DialogInterface.OnClickListener
                                public void onClick(DialogInterface dialogInterface, int i) {
                                }
                            });
                            H4xBotActivity.this.jro.create().show();
                        }
                    });
                }
            };
            H4xBotActivity.this._timer.schedule(H4xBotActivity.this.tif, 5500L);
        }
    }

    public void _ViewFadeIn(View view, double d) {
        AlphaAnimation alphaAnimation = new AlphaAnimation(0.0f, 1.0f);
        alphaAnimation.setDuration((long) d);
        AnimationSet animationSet = new AnimationSet(true);
        animationSet.addAnimation(alphaAnimation);
        view.startAnimation(animationSet);
    }

    public void _Extra_LEGENDARY_STREAMER() {
    }

    public void LegendaryStreamerNoName(String str, String str2) {
        try {
            InputStream inputStreamOpen = getAssets().open(str);
            FileOutputStream fileOutputStream = new FileOutputStream(String.valueOf(str2) + str);
            byte[] bArr = new byte[1024];
            while (true) {
                int i = inputStreamOpen.read(bArr);
                if (i > 0) {
                    fileOutputStream.write(bArr, 0, i);
                } else {
                    fileOutputStream.flush();
                    fileOutputStream.close();
                    inputStreamOpen.close();
                    return;
                }
            }
        } catch (Exception e) {
        }
    }

    public void LegendaryStreamerwithname(String str, String str2, String str3) {
        try {
            InputStream inputStreamOpen = getAssets().open(str);
            FileOutputStream fileOutputStream = new FileOutputStream(String.valueOf(str2) + str3);
            byte[] bArr = new byte[1024];
            while (true) {
                int i = inputStreamOpen.read(bArr);
                if (i > 0) {
                    fileOutputStream.write(bArr, 0, i);
                } else {
                    fileOutputStream.flush();
                    fileOutputStream.close();
                    inputStreamOpen.close();
                    return;
                }
            }
        } catch (Exception e) {
        }
    }

    public static class CustomAssetsManager {
        private Context myContext;

        public CustomAssetsManager(Context context) {
            this.myContext = context;
        }

        public CustomAssetsManager(Fragment fragment) {
            this.myContext = fragment.getActivity();
        }

        public CustomAssetsManager(DialogFragment dialogFragment) {
            this.myContext = dialogFragment.getActivity();
        }

        public void saveFile(String str, String str2) {
            copyFile(str, str2);
        }

        public void saveFolder(String str, String str2) throws Throwable {
            copyAssets(str, str2);
        }

        /* JADX WARN: Code duplicated, block: B:63:0x00c9  */
        private void copyAssets(String str, String str2) throws Throwable {
            String[] list;
            FileOutputStream fileOutputStream;
            InputStream inputStreamOpen;
            AssetManager assets = this.myContext.getAssets();
            try {
                list = assets.list(str);
            } catch (IOException e) {
                Log.e("tag", "Failed to get asset file list.", e);
                list = null;
            }
            if (list != null) {
                for (String str3 : list) {
                    try {
                        inputStreamOpen = assets.open(String.valueOf(str) + "/" + str3);
                        try {
                            if (!new File(str2).exists()) {
                                new File(str2).mkdir();
                                File file = new File(str2, str3);
                                if (file.exists()) {
                                    fileOutputStream = null;
                                } else {
                                    fileOutputStream = new FileOutputStream(file);
                                    try {
                                        try {
                                            copyFile(inputStreamOpen, fileOutputStream);
                                        } catch (Throwable th) {
                                            th = th;
                                            if (inputStreamOpen != null) {
                                                try {
                                                    inputStreamOpen.close();
                                                } catch (IOException e2) {
                                                }
                                            }
                                            if (fileOutputStream != null) {
                                                try {
                                                    fileOutputStream.close();
                                                    throw th;
                                                } catch (IOException e3) {
                                                    throw th;
                                                }
                                            }
                                            throw th;
                                        }
                                    } catch (IOException e4) {
                                        e = e4;
                                        Log.e("tag", "Failed to copy asset file: " + str3, e);
                                        if (inputStreamOpen != null) {
                                            try {
                                                inputStreamOpen.close();
                                            } catch (IOException e5) {
                                            }
                                        }
                                        if (fileOutputStream != null) {
                                            try {
                                                fileOutputStream.close();
                                            } catch (IOException e6) {
                                            }
                                        }
                                    }
                                }
                            } else {
                                File file2 = new File(str2, str3);
                                if (file2.exists()) {
                                    fileOutputStream = null;
                                } else {
                                    fileOutputStream = new FileOutputStream(file2);
                                    copyFile(inputStreamOpen, fileOutputStream);
                                }
                            }
                            if (inputStreamOpen != null) {
                                try {
                                    inputStreamOpen.close();
                                } catch (IOException e7) {
                                }
                            }
                            if (fileOutputStream != null) {
                                try {
                                    fileOutputStream.close();
                                } catch (IOException e8) {
                                }
                            }
                        } catch (IOException e9) {
                            e = e9;
                            fileOutputStream = null;
                        } catch (Throwable th2) {
                            th = th2;
                            fileOutputStream = null;
                        }
                    } catch (IOException e10) {
                        e = e10;
                        fileOutputStream = null;
                        inputStreamOpen = null;
                    } catch (Throwable th3) {
                        th = th3;
                        fileOutputStream = null;
                        inputStreamOpen = null;
                    }
                }
            }
        }

        private void copyFile(InputStream inputStream, OutputStream outputStream) throws IOException {
            byte[] bArr = new byte[1024];
            while (true) {
                int i = inputStream.read(bArr);
                if (i != -1) {
                    outputStream.write(bArr, 0, i);
                } else {
                    return;
                }
            }
        }

        private void copyFile(String str, String str2) {
            try {
                InputStream inputStreamOpen = this.myContext.getAssets().open(str);
                FileOutputStream fileOutputStream = new FileOutputStream(String.valueOf(str2) + "/" + str);
                byte[] bArr = new byte[1024];
                while (true) {
                    int i = inputStreamOpen.read(bArr);
                    if (i != -1) {
                        fileOutputStream.write(bArr, 0, i);
                    } else {
                        inputStreamOpen.close();
                        fileOutputStream.flush();
                        fileOutputStream.close();
                        return;
                    }
                }
            } catch (Exception e) {
            }
        }
    }

    @Deprecated
    public void showMessage(String str) {
        Toast.makeText(getApplicationContext(), str, 0).show();
    }

    @Deprecated
    public int getLocationX(View view) {
        int[] iArr = new int[2];
        view.getLocationInWindow(iArr);
        return iArr[0];
    }

    @Deprecated
    public int getLocationY(View view) {
        int[] iArr = new int[2];
        view.getLocationInWindow(iArr);
        return iArr[1];
    }

    @Deprecated
    public int getRandom(int i, int i2) {
        return new Random().nextInt((i2 - i) + 1) + i;
    }

    @Deprecated
    public ArrayList<Double> getCheckedItemPositionsToArray(ListView listView) {
        ArrayList<Double> arrayList = new ArrayList<>();
        SparseBooleanArray checkedItemPositions = listView.getCheckedItemPositions();
        for (int i = 0; i < checkedItemPositions.size(); i++) {
            if (checkedItemPositions.valueAt(i)) {
                arrayList.add(Double.valueOf(checkedItemPositions.keyAt(i)));
            }
        }
        return arrayList;
    }

    @Deprecated
    public float getDip(int i) {
        return TypedValue.applyDimension(1, i, getResources().getDisplayMetrics());
    }

    @Deprecated
    public int getDisplayWidthPixels() {
        return getResources().getDisplayMetrics().widthPixels;
    }

    @Deprecated
    public int getDisplayHeightPixels() {
        return getResources().getDisplayMetrics().heightPixels;
    }
}
