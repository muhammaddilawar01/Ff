package com.jatodoshackers.returnsffh4v151;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.app.Activity;
import android.app.ActivityOptions;
import android.content.Intent;
import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.text.TextUtils;
import android.text.util.Linkify;
import android.util.SparseBooleanArray;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;
import androidx.core.view.accessibility.AccessibilityEventCompat;
import com.bumptech.glide.Glide;
import com.google.firebase.FirebaseApp;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Random;

/* JADX INFO: loaded from: classes88.dex */
public class InfoAppActivity extends AppCompatActivity {
    private static final int MAX_SCRIM_ALPHA = 80;
    private static final int SCRIM_COLOR = -16777216;
    private float MIN_DISTANCE;
    private TextView about_app;
    private Method convertFromTranslucent;
    private Method convertToTranslucent;
    private float downX;
    private float downY;
    private Method getActivityOptions;
    private ImageView imageview4;
    private LinearLayout linear1;
    private LinearLayout linear10;
    private LinearLayout linear13;
    private LinearLayout linear14;
    private LinearLayout linear15;
    private LinearLayout linear16;
    private LinearLayout linear17;
    private LinearLayout linear18;
    private LinearLayout linear19;
    private LinearLayout linear20;
    private LinearLayout linear6;
    private LinearLayout linear7;
    private LinearLayout linear8;
    private LinearLayout linear9;
    private int maxAlpha;
    private TextView more_info;
    private Object options;
    private ViewGroup rootView;
    private TextView textApp;
    private TextView textAtualizado;
    private TextView textLancado;
    private TextView textSobre;
    private TextView textview11;
    private TextView textview13;
    private TextView textview14;
    private TextView textview15;
    private TextView textview16;
    private TextView textview17;
    private LinearLayout toolbar;
    private ScrollView vscroll1;
    private TextView whats_new;
    private static final int SCRIM_R = Color.red(-16777216);
    private static final int SCRIM_G = Color.green(-16777216);
    private static final int SCRIM_B = Color.blue(-16777216);
    private Intent sobre = new Intent();
    private boolean enableSwipe = false;
    private boolean lockSwipe = false;

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.info_app);
        initialize(bundle);
        FirebaseApp.initializeApp(this);
        initializeLogic();
    }

    private void initialize(Bundle bundle) {
        this.linear19 = (LinearLayout) findViewById(R.id.linear19);
        this.toolbar = (LinearLayout) findViewById(R.id.toolbar);
        this.vscroll1 = (ScrollView) findViewById(R.id.vscroll1);
        this.imageview4 = (ImageView) findViewById(R.id.imageview4);
        this.linear20 = (LinearLayout) findViewById(R.id.linear20);
        this.textview16 = (TextView) findViewById(R.id.textview16);
        this.textview17 = (TextView) findViewById(R.id.textview17);
        this.linear1 = (LinearLayout) findViewById(R.id.linear1);
        this.linear6 = (LinearLayout) findViewById(R.id.linear6);
        this.linear7 = (LinearLayout) findViewById(R.id.linear7);
        this.linear8 = (LinearLayout) findViewById(R.id.linear8);
        this.linear9 = (LinearLayout) findViewById(R.id.linear9);
        this.linear10 = (LinearLayout) findViewById(R.id.linear10);
        this.linear13 = (LinearLayout) findViewById(R.id.linear13);
        this.linear15 = (LinearLayout) findViewById(R.id.linear15);
        this.linear17 = (LinearLayout) findViewById(R.id.linear17);
        this.whats_new = (TextView) findViewById(R.id.whats_new);
        this.textSobre = (TextView) findViewById(R.id.textSobre);
        this.about_app = (TextView) findViewById(R.id.about_app);
        this.textApp = (TextView) findViewById(R.id.textApp);
        this.more_info = (TextView) findViewById(R.id.more_info);
        this.textview11 = (TextView) findViewById(R.id.textview11);
        this.linear14 = (LinearLayout) findViewById(R.id.linear14);
        this.textAtualizado = (TextView) findViewById(R.id.textAtualizado);
        this.textview13 = (TextView) findViewById(R.id.textview13);
        this.linear16 = (LinearLayout) findViewById(R.id.linear16);
        this.textview14 = (TextView) findViewById(R.id.textview14);
        this.textview15 = (TextView) findViewById(R.id.textview15);
        this.linear18 = (LinearLayout) findViewById(R.id.linear18);
        this.textLancado = (TextView) findViewById(R.id.textLancado);
        this.imageview4.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.InfoAppActivity.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                InfoAppActivity.this.finish();
            }
        });
    }

    private void initializeLogic() {
        _initSlideActivity();
        if (Build.VERSION.SDK_INT > 19) {
            Window window = getWindow();
            window.clearFlags(AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL);
            window.addFlags(Integer.MIN_VALUE);
            window.setStatusBarColor(-14079944);
        }
        this.toolbar.setElevation(11.0f);
        float f = getResources().getDisplayMetrics().density;
        if (Build.VERSION.SDK_INT >= 21) {
            getWindow().setStatusBarColor(-16446956);
            getWindow().setNavigationBarColor(-16446956);
        }
        final C1JatoInfoTheme c1JatoInfoTheme = new C1JatoInfoTheme(f);
        try {
            ViewGroup viewGroup = (ViewGroup) findViewById(android.R.id.content);
            View childAt = viewGroup.getChildAt(0);
            if (childAt != null && !"JATO_INFO_ROOT".equals(String.valueOf(childAt.getTag()))) {
                viewGroup.removeView(childAt);
                FrameLayout frameLayout = new FrameLayout(this);
                frameLayout.setTag("JATO_INFO_ROOT");
                frameLayout.setBackground(new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{-16446956, -16117728, -15656921}));
                frameLayout.addView(new View(this) { // from class: com.jatodoshackers.returnsffh4v151.InfoAppActivity.1JatoParticlesView
                    float[] ss;
                    float[] xs;
                    float[] ys;
                    Paint p = new Paint(1);
                    Random r = new Random();
                    int total = 85;

                    @Override // android.view.View
                    protected void onSizeChanged(int i, int i2, int i3, int i4) {
                        this.xs = new float[this.total];
                        this.ys = new float[this.total];
                        this.ss = new float[this.total];
                        for (int i5 = 0; i5 < this.total; i5++) {
                            this.xs[i5] = this.r.nextInt(Math.max(1, i));
                            this.ys[i5] = this.r.nextInt(Math.max(1, i2));
                            this.ss[i5] = this.r.nextInt(4) + 1;
                        }
                    }

                    @Override // android.view.View
                    protected void onDraw(Canvas canvas) {
                        super.onDraw(canvas);
                        if (this.xs != null) {
                            for (int i = 0; i < this.total; i++) {
                                if (i % 4 == 0) {
                                    this.p.setColor(2013208109);
                                } else {
                                    this.p.setColor(872415231);
                                }
                                canvas.drawCircle(this.xs[i], this.ys[i], this.ss[i], this.p);
                                float[] fArr = this.ys;
                                fArr[i] = fArr[i] + (this.ss[i] * 1.1f);
                                float[] fArr2 = this.xs;
                                fArr2[i] = fArr2[i] + (((float) Math.sin(this.ys[i] / 32.0f)) * 0.7f);
                                if (this.ys[i] > getHeight()) {
                                    this.ys[i] = -12.0f;
                                    this.xs[i] = this.r.nextInt(Math.max(1, getWidth()));
                                }
                            }
                        }
                        postInvalidateDelayed(28L);
                    }
                }, new FrameLayout.LayoutParams(-1, -1));
                childAt.setBackgroundColor(0);
                frameLayout.addView(childAt, new FrameLayout.LayoutParams(-1, -1));
                viewGroup.addView(frameLayout, new ViewGroup.LayoutParams(-1, -1));
            }
        } catch (Exception e) {
        }
        try {
            this.linear19.setBackgroundColor(0);
            this.vscroll1.setBackgroundColor(0);
            this.linear1.setBackgroundColor(0);
            this.vscroll1.setFillViewport(true);
            this.vscroll1.setOverScrollMode(2);
            this.linear1.setPadding(c1JatoInfoTheme.dp(8.0f), c1JatoInfoTheme.dp(12.0f), c1JatoInfoTheme.dp(8.0f), c1JatoInfoTheme.dp(24.0f));
        } catch (Exception e2) {
        }
        try {
            this.toolbar.setBackgroundColor(-234550764);
            this.toolbar.setPadding(c1JatoInfoTheme.dp(12.0f), c1JatoInfoTheme.dp(8.0f), c1JatoInfoTheme.dp(12.0f), c1JatoInfoTheme.dp(8.0f));
            if (Build.VERSION.SDK_INT >= 21) {
                this.toolbar.setElevation(c1JatoInfoTheme.dp(5.0f));
            }
            this.imageview4.setBackground(c1JatoInfoTheme.oval(-12974837, -57811, 1.5f));
            this.imageview4.setPadding(c1JatoInfoTheme.dp(2.0f), c1JatoInfoTheme.dp(2.0f), c1JatoInfoTheme.dp(2.0f), c1JatoInfoTheme.dp(2.0f));
            c1JatoInfoTheme.load("https://jatodosmods.com/wp-content/uploads/2024/01/cropped-Logo-Jato.png", this.imageview4);
            this.linear20.setGravity(16);
            this.linear20.setPadding(c1JatoInfoTheme.dp(4.0f), 0, 0, 0);
            c1JatoInfoTheme.text(this.textview16, -1, 17.0f, 1);
            this.textview16.setSingleLine(true);
            this.textview16.setEllipsize(TextUtils.TruncateAt.END);
            c1JatoInfoTheme.text(this.textview17, -4669226, 11.0f, 1);
            this.textview17.setText("Informações do aplicativo");
            this.textview17.setSingleLine(true);
            this.textview17.setEllipsize(TextUtils.TruncateAt.END);
        } catch (Exception e3) {
        }
        try {
            c1JatoInfoTheme.card(this.linear6);
            c1JatoInfoTheme.card(this.linear8);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.setMargins(c1JatoInfoTheme.dp(8.0f), c1JatoInfoTheme.dp(8.0f), c1JatoInfoTheme.dp(8.0f), c1JatoInfoTheme.dp(10.0f));
            this.linear6.setLayoutParams(layoutParams);
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams2.setMargins(c1JatoInfoTheme.dp(8.0f), c1JatoInfoTheme.dp(10.0f), c1JatoInfoTheme.dp(8.0f), c1JatoInfoTheme.dp(10.0f));
            this.linear8.setLayoutParams(layoutParams2);
            c1JatoInfoTheme.text(this.whats_new, -1, 16.0f, 1);
            this.whats_new.setText("Descrição");
            this.whats_new.setPadding(c1JatoInfoTheme.dp(4.0f), c1JatoInfoTheme.dp(2.0f), c1JatoInfoTheme.dp(4.0f), c1JatoInfoTheme.dp(6.0f));
            c1JatoInfoTheme.text(this.textSobre, -4669226, 13.0f, 0);
            this.textSobre.setPadding(c1JatoInfoTheme.dp(4.0f), c1JatoInfoTheme.dp(4.0f), c1JatoInfoTheme.dp(4.0f), c1JatoInfoTheme.dp(4.0f));
            this.textSobre.setLineSpacing(c1JatoInfoTheme.dp(3.0f), 1.0f);
            c1JatoInfoTheme.text(this.about_app, -1, 16.0f, 1);
            this.about_app.setText("Sobre este aplicativo");
            this.about_app.setPadding(c1JatoInfoTheme.dp(4.0f), c1JatoInfoTheme.dp(2.0f), c1JatoInfoTheme.dp(4.0f), c1JatoInfoTheme.dp(6.0f));
            c1JatoInfoTheme.text(this.textApp, -4669226, 13.0f, 0);
            this.textApp.setPadding(c1JatoInfoTheme.dp(4.0f), c1JatoInfoTheme.dp(4.0f), c1JatoInfoTheme.dp(4.0f), c1JatoInfoTheme.dp(4.0f));
            this.textApp.setLineSpacing(c1JatoInfoTheme.dp(3.0f), 1.0f);
        } catch (Exception e4) {
        }
        try {
            c1JatoInfoTheme.redLine(this.linear7);
            c1JatoInfoTheme.redLine(this.linear9);
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, c1JatoInfoTheme.dp(1.0f));
            layoutParams3.setMargins(c1JatoInfoTheme.dp(20.0f), 0, c1JatoInfoTheme.dp(20.0f), 0);
            this.linear7.setLayoutParams(layoutParams3);
            LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, c1JatoInfoTheme.dp(1.0f));
            layoutParams4.setMargins(c1JatoInfoTheme.dp(20.0f), 0, c1JatoInfoTheme.dp(20.0f), 0);
            this.linear9.setLayoutParams(layoutParams4);
        } catch (Exception e5) {
        }
        try {
            this.linear10.setBackgroundColor(0);
            this.linear10.setPadding(c1JatoInfoTheme.dp(8.0f), c1JatoInfoTheme.dp(12.0f), c1JatoInfoTheme.dp(8.0f), c1JatoInfoTheme.dp(4.0f));
            c1JatoInfoTheme.text(this.more_info, -1, 17.0f, 1);
            this.more_info.setText("Informações");
            this.more_info.setPadding(c1JatoInfoTheme.dp(8.0f), c1JatoInfoTheme.dp(6.0f), c1JatoInfoTheme.dp(8.0f), c1JatoInfoTheme.dp(6.0f));
            try {
                View view = new View(this);
                view.setBackgroundColor(-57811);
                if (!"JATO_MORE_LINE".equals(String.valueOf(this.linear10.getTag()))) {
                    this.linear10.setTag("JATO_MORE_LINE");
                    LinearLayout linearLayout = new LinearLayout(this);
                    linearLayout.setOrientation(1);
                    linearLayout.setGravity(16);
                    LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-2, -1);
                    layoutParams5.setMargins(0, 0, c1JatoInfoTheme.dp(4.0f), 0);
                    this.linear10.addView(linearLayout, 0, layoutParams5);
                    linearLayout.addView(view, new LinearLayout.LayoutParams(c1JatoInfoTheme.dp(4.0f), c1JatoInfoTheme.dp(28.0f)));
                }
            } catch (Exception e6) {
            }
        } catch (Exception e7) {
        }
        try {
            c1JatoInfoTheme.row(this.linear13);
            c1JatoInfoTheme.row(this.linear15);
            c1JatoInfoTheme.row(this.linear17);
            LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams6.setMargins(c1JatoInfoTheme.dp(8.0f), c1JatoInfoTheme.dp(4.0f), c1JatoInfoTheme.dp(8.0f), c1JatoInfoTheme.dp(7.0f));
            this.linear13.setLayoutParams(layoutParams6);
            LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams7.setMargins(c1JatoInfoTheme.dp(8.0f), c1JatoInfoTheme.dp(4.0f), c1JatoInfoTheme.dp(8.0f), c1JatoInfoTheme.dp(7.0f));
            this.linear15.setLayoutParams(layoutParams7);
            LinearLayout.LayoutParams layoutParams8 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams8.setMargins(c1JatoInfoTheme.dp(8.0f), c1JatoInfoTheme.dp(4.0f), c1JatoInfoTheme.dp(8.0f), c1JatoInfoTheme.dp(10.0f));
            this.linear17.setLayoutParams(layoutParams8);
            this.linear14.setGravity(21);
            this.linear16.setGravity(21);
            this.linear18.setGravity(21);
            c1JatoInfoTheme.text(this.textview11, -4669226, 13.0f, 1);
            this.textview11.setText("Atualizado em");
            c1JatoInfoTheme.text(this.textAtualizado, -1, 13.0f, 1);
            c1JatoInfoTheme.text(this.textview13, -4669226, 13.0f, 1);
            this.textview13.setText("Enviado por");
            c1JatoInfoTheme.text(this.textview14, -57811, 13.0f, 1);
            this.textview14.setText("@JatoDosMods");
            c1JatoInfoTheme.text(this.textview15, -4669226, 13.0f, 1);
            this.textview15.setText("Lançado em");
            c1JatoInfoTheme.text(this.textLancado, -1, 13.0f, 1);
        } catch (Exception e8) {
        }
        try {
            LinearLayout linearLayout2 = new LinearLayout(this);
            linearLayout2.setOrientation(0);
            linearLayout2.setGravity(16);
            linearLayout2.setPadding(c1JatoInfoTheme.dp(12.0f), c1JatoInfoTheme.dp(10.0f), c1JatoInfoTheme.dp(12.0f), c1JatoInfoTheme.dp(10.0f));
            linearLayout2.setBackground(c1JatoInfoTheme.stroke(-586082265, 18.0f, 1157570093, 1.0f));
            TextView textView = new TextView(this);
            textView.setText("●");
            textView.setTextColor(-8978685);
            textView.setTextSize(14.0f);
            textView.setGravity(17);
            linearLayout2.addView(textView, new LinearLayout.LayoutParams(c1JatoInfoTheme.dp(28.0f), -2));
            LinearLayout linearLayout3 = new LinearLayout(this);
            linearLayout3.setOrientation(1);
            linearLayout3.setGravity(16);
            linearLayout2.addView(linearLayout3, new LinearLayout.LayoutParams(0, -2, 1.0f));
            TextView textView2 = new TextView(this);
            textView2.setText("Aplicativo verificado");
            textView2.setTextColor(-1);
            textView2.setTextSize(13.0f);
            textView2.setTypeface(Typeface.create("sans", 1));
            linearLayout3.addView(textView2);
            TextView textView3 = new TextView(this);
            textView3.setText("Informações carregadas com segurança.");
            textView3.setTextColor(-4669226);
            textView3.setTextSize(11.0f);
            linearLayout3.addView(textView3);
            if (!"JATO_STATUS_CARD".equals(String.valueOf(this.linear1.getTag()))) {
                this.linear1.setTag("JATO_STATUS_CARD");
                LinearLayout.LayoutParams layoutParams9 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams9.setMargins(c1JatoInfoTheme.dp(8.0f), c1JatoInfoTheme.dp(8.0f), c1JatoInfoTheme.dp(8.0f), c1JatoInfoTheme.dp(10.0f));
                this.linear1.addView(linearLayout2, 0, layoutParams9);
            }
            linearLayout2.setOnTouchListener(new View.OnTouchListener() { // from class: com.jatodoshackers.returnsffh4v151.InfoAppActivity.1JatoPressTouch
                @Override // android.view.View.OnTouchListener
                public boolean onTouch(View view2, MotionEvent motionEvent) {
                    if (motionEvent.getAction() == 0) {
                        view2.animate().scaleX(0.975f).scaleY(0.975f).alpha(0.88f).setDuration(80L).start();
                        return false;
                    }
                    if (motionEvent.getAction() == 1 || motionEvent.getAction() == 3) {
                        view2.animate().scaleX(1.0f).scaleY(1.0f).alpha(1.0f).setDuration(130L).start();
                        return false;
                    }
                    return false;
                }
            });
        } catch (Exception e9) {
        }
        try {
            View[] viewArr = {this.linear6, this.linear8, this.linear10, this.linear13, this.linear15, this.linear17};
            for (int i = 0; i < viewArr.length; i++) {
                View view2 = viewArr[i];
                view2.setAlpha(0.0f);
                view2.setTranslationY(c1JatoInfoTheme.dp(14.0f));
                view2.animate().alpha(1.0f).translationY(0.0f).setStartDelay(i * 70).setDuration(260L).start();
            }
        } catch (Exception e10) {
        }
        final Handler handler = new Handler();
        final int[] iArr = new int[1];
        handler.postDelayed(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.InfoAppActivity.2
            @Override // java.lang.Runnable
            public void run() {
                try {
                    int i2 = iArr[0] % 4;
                    if (i2 == 0) {
                        InfoAppActivity.this.textview16.setShadowLayer(c1JatoInfoTheme.dp(2.0f), 0.0f, 0.0f, -1711333843);
                    } else if (i2 == 1) {
                        InfoAppActivity.this.textview16.setShadowLayer(c1JatoInfoTheme.dp(4.0f), 0.0f, 0.0f, -1140908499);
                    } else if (i2 == 2) {
                        InfoAppActivity.this.textview16.setShadowLayer(c1JatoInfoTheme.dp(2.0f), 0.0f, 0.0f, 2004287235);
                    } else {
                        InfoAppActivity.this.textview16.setShadowLayer(0.0f, 0.0f, 0.0f, 0);
                    }
                    int[] iArr2 = iArr;
                    iArr2[0] = iArr2[0] + 1;
                    handler.postDelayed(this, 700L);
                } catch (Exception e11) {
                }
            }
        }, 350L);
        if (Double.parseDouble(Build.VERSION.SDK) > 25.0d) {
            this.imageview4.setTooltipText("Voltar");
        } else {
            this.imageview4.setOnLongClickListener(new View.OnLongClickListener() { // from class: com.jatodoshackers.returnsffh4v151.InfoAppActivity.3
                @Override // android.view.View.OnLongClickListener
                public boolean onLongClick(View view3) {
                    SketchwareUtil.showMessage(InfoAppActivity.this.getApplicationContext(), "Voltar");
                    return true;
                }
            });
        }
        getWindow().getDecorView().setBackgroundColor(-14079944);
        _Ripple_Drawable(this.imageview4, "#FFFFFF");
        this.textSobre.setText(getIntent().getStringExtra("novidades"));
        this.textSobre.setTextIsSelectable(true);
        this.textview16.setText(getIntent().getStringExtra("appnome"));
        this.textApp.setText("•".concat(getIntent().getStringExtra("appnome")));
        this.textAtualizado.setText(getIntent().getStringExtra("atualizado"));
        this.textLancado.setText(getIntent().getStringExtra("lancamento"));
        _Linkify(this.textSobre, "#FF0000");
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.InfoAppActivity$1JatoInfoTheme, reason: invalid class name */
    class C1JatoInfoTheme {
        private final /* synthetic */ float val$jatoDen;

        C1JatoInfoTheme(float f) {
            this.val$jatoDen = f;
        }

        int dp(float f) {
            return (int) ((this.val$jatoDen * f) + 0.5f);
        }

        GradientDrawable bg(int i, float f) {
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setColor(i);
            gradientDrawable.setCornerRadius(dp(f));
            return gradientDrawable;
        }

        GradientDrawable stroke(int i, float f, int i2, float f2) {
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setColor(i);
            gradientDrawable.setCornerRadius(dp(f));
            gradientDrawable.setStroke(dp(f2), i2);
            return gradientDrawable;
        }

        GradientDrawable oval(int i, int i2, float f) {
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setShape(1);
            gradientDrawable.setColor(i);
            gradientDrawable.setStroke(dp(f), i2);
            return gradientDrawable;
        }

        void text(TextView textView, int i, float f, int i2) {
            try {
                textView.setTextColor(i);
                textView.setTextSize(f);
                textView.setTypeface(Typeface.create("sans", i2));
                textView.setIncludeFontPadding(true);
            } catch (Exception e) {
            }
        }

        void card(View view) {
            try {
                view.setBackground(stroke(-586082265, 18.0f, 1157570093, 1.0f));
                view.setPadding(dp(12.0f), dp(12.0f), dp(12.0f), dp(12.0f));
                if (Build.VERSION.SDK_INT >= 21) {
                    view.setElevation(dp(2.0f));
                }
            } catch (Exception e) {
            }
        }

        void row(View view) {
            try {
                view.setBackground(stroke(-1726932953, 14.0f, 574243670, 1.0f));
                view.setPadding(dp(8.0f), dp(6.0f), dp(8.0f), dp(6.0f));
            } catch (Exception e) {
            }
        }

        void redLine(View view) {
            try {
                view.setBackgroundColor(1442782765);
            } catch (Exception e) {
            }
        }

        void load(String str, ImageView imageView) {
            try {
                Glide.with(InfoAppActivity.this.getApplicationContext()).load(Uri.parse(str)).into(imageView);
            } catch (Exception e) {
            }
        }
    }

    public void _initSlideActivity() {
        int i = 0;
        getWindow().getDecorView().setBackgroundResource(android.R.color.transparent);
        this.MIN_DISTANCE = ViewConfiguration.get(this).getScaledTouchSlop();
        this.rootView = (ViewGroup) getWindow().findViewById(android.R.id.content);
        this.maxAlpha = 180;
        try {
            this.convertFromTranslucent = Activity.class.getDeclaredMethod("convertFromTranslucent", new Class[0]);
            this.convertFromTranslucent.setAccessible(true);
            Method declaredMethod = Activity.class.getDeclaredMethod("getActivityOptions", new Class[0]);
            declaredMethod.setAccessible(true);
            this.options = declaredMethod.invoke(this, new Object[0]);
            Class<?>[] declaredClasses = Activity.class.getDeclaredClasses();
            Class<?> cls = null;
            int length = declaredClasses.length;
            while (i < length) {
                Class<?> cls2 = declaredClasses[i];
                if (!cls2.getSimpleName().contains("TranslucentConversionListener")) {
                    cls2 = cls;
                }
                i++;
                cls = cls2;
            }
            this.convertToTranslucent = Activity.class.getDeclaredMethod("convertToTranslucent", cls, ActivityOptions.class);
            this.convertToTranslucent.setAccessible(true);
        } catch (Exception e) {
            showMessage(e.toString());
        }
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        switch (motionEvent.getAction()) {
            case 0:
                this.downX = motionEvent.getRawX();
                this.downY = motionEvent.getRawY();
                this.enableSwipe = false;
                this.lockSwipe = false;
                try {
                    this.convertToTranslucent.invoke(this, null, this.options);
                } catch (Throwable th) {
                }
                break;
            case 1:
                if (this.rootView.getTranslationX() > this.rootView.getWidth() / 5) {
                    this.rootView.animate().translationX(this.rootView.getWidth()).setListener(new AnimatorListenerAdapter() { // from class: com.jatodoshackers.returnsffh4v151.InfoAppActivity.4
                        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                        public void onAnimationEnd(Animator animator) {
                            super.onAnimationEnd(animator);
                            InfoAppActivity.this.finish();
                            InfoAppActivity.this.overridePendingTransition(0, 0);
                        }
                    });
                } else {
                    this.rootView.animate().translationX(0.0f).setListener(new AnimatorListenerAdapter() { // from class: com.jatodoshackers.returnsffh4v151.InfoAppActivity.5
                        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                        public void onAnimationEnd(Animator animator) {
                            super.onAnimationEnd(animator);
                            try {
                                InfoAppActivity.this.convertFromTranslucent.invoke(this, new Object[0]);
                            } catch (Throwable th2) {
                            }
                        }
                    });
                    this.enableSwipe = false;
                    this.lockSwipe = false;
                }
                break;
            case 2:
                if (!this.lockSwipe) {
                    if (this.enableSwipe) {
                        float rawX = (motionEvent.getRawX() - this.downX) - this.MIN_DISTANCE;
                        if (rawX >= this.rootView.getWidth() || rawX <= 0.0f) {
                            this.rootView.setTranslationX(0.0f);
                        } else {
                            this.rootView.setTranslationX(rawX);
                            getWindow().setBackgroundDrawable(new ColorDrawable(Color.argb(this.maxAlpha - ((int) (((double) ((int) ((((double) rawX) / ((double) this.rootView.getWidth())) * 100.0d))) * (((double) this.maxAlpha) / 100.0d))), SCRIM_R, SCRIM_G, SCRIM_B)));
                        }
                    } else if (Math.abs(motionEvent.getRawY() - this.downY) >= this.MIN_DISTANCE) {
                        this.enableSwipe = false;
                        this.lockSwipe = true;
                    } else {
                        this.enableSwipe = motionEvent.getRawX() - this.downX >= this.MIN_DISTANCE;
                    }
                }
                break;
            default:
                this.enableSwipe = false;
                this.lockSwipe = false;
                break;
        }
        if (this.enableSwipe) {
            motionEvent.setAction(3);
        }
        return super.dispatchTouchEvent(motionEvent);
    }

    public void _Ripple_Drawable(View view, String str) {
        view.setBackground(new RippleDrawable(new ColorStateList(new int[][]{new int[0]}, new int[]{Color.parseColor(str)}), null, null));
    }

    public void _Linkify(TextView textView, String str) {
        textView.setClickable(true);
        Linkify.addLinks(textView, 1);
        textView.setLinkTextColor(Color.parseColor("#" + str.replace("#", "")));
        textView.setLinksClickable(true);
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
