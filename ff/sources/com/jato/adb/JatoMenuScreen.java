package com.jato.adb;

import android.app.Activity;
import android.app.Application;
import android.content.res.ColorStateList;
import android.graphics.Insets;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.view.View;
import android.view.WindowInsets;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.TextView;

/* JADX INFO: loaded from: classes84.dex */
public final class JatoMenuScreen implements AdbSession.Listener, Application.ActivityLifecycleCallbacks {
    private static final int BG = -16052976;
    private static final int MUTED = -7498077;
    private static final int PANEL = -15592166;
    private static final int RED = -1430977;
    private static final int TEXT = -723208;
    private final Activity activity;
    private Button apply;
    private boolean applying;
    private final String asset;
    private TextView connection;
    private final String destination;
    private ProgressBar progress;
    private TextView result;
    private final AdbSession session;

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityCreated(Activity activity, Bundle bundle) {
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityPaused(Activity activity) {
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityResumed(Activity activity) {
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivitySaveInstanceState(Activity activity, Bundle bundle) {
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityStarted(Activity activity) {
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityStopped(Activity activity) {
    }

    private JatoMenuScreen(Activity activity, String str, String str2) {
        this.activity = activity;
        this.asset = str;
        this.destination = str2;
        this.session = AdbSession.get(activity);
    }

    public static void open(Activity activity) {
        open(activity, "V5", JatoBlocks.appFolder(activity), "LocalConfig.json");
    }

    public static void open(Activity activity, String str, String str2, String str3) {
        try {
            new JatoMenuScreen(activity, str, AssetTarget.join(str2, str3)).build();
        } catch (IllegalArgumentException e) {
            JatoBlocks.message(activity, e.getMessage());
        }
    }

    private void build() {
        this.activity.getWindow().setStatusBarColor(BG);
        this.activity.getWindow().setNavigationBarColor(BG);
        this.activity.getWindow().setSoftInputMode(3);
        if (this.activity.getActionBar() != null) {
            this.activity.getActionBar().hide();
        }
        ScrollView scrollView = new ScrollView(this.activity);
        scrollView.setBackgroundColor(BG);
        scrollView.setFillViewport(true);
        scrollView.setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() { // from class: com.jato.adb.JatoMenuScreen$$ExternalSyntheticLambda1
            @Override // android.view.View.OnApplyWindowInsetsListener
            public final WindowInsets onApplyWindowInsets(View view, WindowInsets windowInsets) {
                return JatoMenuScreen.lambda$0(view, windowInsets);
            }
        });
        LinearLayout linearLayoutColumn = column();
        linearLayoutColumn.setPadding(dp(20), dp(24), dp(20), dp(24));
        scrollView.addView(linearLayoutColumn, new FrameLayout.LayoutParams(-1, -2));
        this.activity.setContentView(scrollView);
        scrollView.requestApplyInsets();
        text(linearLayoutColumn, "JATO MOD", 13, RED, true, 0).setLetterSpacing(0.12f);
        text(linearLayoutColumn, "Tudo pronto.", 32, TEXT, true, 12);
        text(linearLayoutColumn, "Seu celular está conectado.", 15, MUTED, false, 6);
        LinearLayout linearLayoutCard = card(linearLayoutColumn);
        text(linearLayoutCard, "●  CONECTADO", 12, -12922490, true, 0);
        this.connection = text(linearLayoutCard, "", 13, MUTED, false, 10);
        LinearLayout linearLayoutCard2 = card(linearLayoutColumn);
        text(linearLayoutCard2, "Teste de arquivo", 22, TEXT, true, 0);
        text(linearLayoutCard2, "Aplique o arquivo dos assets e confira se ele chegou ao destino.", 14, MUTED, false, 8);
        StringBuilder sb = new StringBuilder(String.valueOf(this.asset));
        sb.append("  →  ");
        String str = this.destination;
        sb.append(str.substring(str.lastIndexOf(47) + 1));
        text(linearLayoutCard2, sb.toString(), 15, TEXT, true, 16);
        text(linearLayoutCard2, this.destination, 12, MUTED, false, 6).setTextIsSelectable(true);
        this.apply = button(linearLayoutCard2, "APLICAR " + this.asset, true, new Runnable() { // from class: com.jato.adb.JatoMenuScreen$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m276lambda$1$comjatoadbJatoMenuScreen();
            }
        });
        ProgressBar progressBar = new ProgressBar(this.activity, null, android.R.attr.progressBarStyleHorizontal);
        this.progress = progressBar;
        progressBar.setIndeterminate(true);
        this.progress.setIndeterminateTintList(ColorStateList.valueOf(RED));
        linearLayoutCard2.addView(this.progress, new LinearLayout.LayoutParams(-1, dp(4)));
        TextView textViewText = text(linearLayoutCard2, "Toque no botão para executar o teste.", 12, MUTED, false, 10);
        this.result = textViewText;
        textViewText.setTextIsSelectable(true);
        button(linearLayoutColumn, "Desconectar", false, new Runnable() { // from class: com.jato.adb.JatoMenuScreen$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m277lambda$2$comjatoadbJatoMenuScreen();
            }
        });
        text(linearLayoutColumn, "O menu fecha quando a perda de conexão é detectada.", 12, MUTED, false, 14);
        this.session.addListener(this);
        this.activity.getApplication().registerActivityLifecycleCallbacks(this);
    }

    static /* synthetic */ WindowInsets lambda$0(View view, WindowInsets windowInsets) {
        Insets insets = windowInsets.getInsets(WindowInsets.Type.systemBars());
        view.setPadding(insets.left, insets.top, insets.right, insets.bottom);
        return windowInsets;
    }

    /* JADX INFO: renamed from: lambda$1$com-jato-adb-JatoMenuScreen, reason: not valid java name */
    /* synthetic */ void m276lambda$1$comjatoadbJatoMenuScreen() {
        this.applying = true;
        this.result.setText("Enviando o arquivo e conferindo o conteúdo…");
        changed(this.session);
        JatoAdb.applyAsset(this.activity, this.asset, this.destination, new JatoAdb.AssetCallback() { // from class: com.jato.adb.JatoMenuScreen.1
            @Override // com.jato.adb.JatoAdb.AssetCallback
            public void onSuccess(String str, long j, String str2) {
                if (JatoMenuScreen.this.activity.isDestroyed()) {
                    return;
                }
                JatoMenuScreen.this.applying = false;
                JatoMenuScreen.this.result.setTextColor(-12922490);
                JatoMenuScreen.this.result.setText(String.valueOf(JatoMenuScreen.this.asset) + " aplicado e verificado.\n" + j + " bytes\nSHA-256: " + str2 + "\n\n" + str);
                JatoMenuScreen jatoMenuScreen = JatoMenuScreen.this;
                jatoMenuScreen.changed(jatoMenuScreen.session);
            }

            @Override // com.jato.adb.JatoAdb.AssetCallback
            public void onError(String str) {
                if (JatoMenuScreen.this.activity.isDestroyed()) {
                    return;
                }
                JatoMenuScreen.this.applying = false;
                JatoMenuScreen.this.result.setTextColor(JatoMenuScreen.RED);
                JatoMenuScreen.this.result.setText(str);
                JatoMenuScreen jatoMenuScreen = JatoMenuScreen.this;
                jatoMenuScreen.changed(jatoMenuScreen.session);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$2$com-jato-adb-JatoMenuScreen, reason: not valid java name */
    /* synthetic */ void m277lambda$2$comjatoadbJatoMenuScreen() {
        JatoAdb.disconnect(this.activity);
    }

    @Override // com.jato.adb.AdbSession.Listener
    public void changed(AdbSession adbSession) {
        String str;
        this.connection.setText(adbSession.proof());
        this.apply.setEnabled((!adbSession.connected() || adbSession.busy() || this.applying) ? false : true);
        Button button = this.apply;
        button.setAlpha(button.isEnabled() ? 1.0f : 0.5f);
        Button button2 = this.apply;
        if (this.applying) {
            str = "APLICANDO…";
        } else {
            str = "APLICAR " + this.asset;
        }
        button2.setText(str);
        this.progress.setVisibility(this.applying ? 0 : 8);
    }

    private int dp(int i) {
        return Math.round(i * this.activity.getResources().getDisplayMetrics().density);
    }

    private LinearLayout column() {
        LinearLayout linearLayout = new LinearLayout(this.activity);
        linearLayout.setOrientation(1);
        return linearLayout;
    }

    private GradientDrawable background(int i) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(i);
        gradientDrawable.setCornerRadius(dp(16));
        gradientDrawable.setStroke(dp(1), -14078153);
        return gradientDrawable;
    }

    private LinearLayout card(LinearLayout linearLayout) {
        LinearLayout linearLayoutColumn = column();
        linearLayoutColumn.setPadding(dp(18), dp(18), dp(18), dp(18));
        linearLayoutColumn.setBackground(background(PANEL));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = dp(20);
        linearLayout.addView(linearLayoutColumn, layoutParams);
        return linearLayoutColumn;
    }

    private TextView text(LinearLayout linearLayout, String str, int i, int i2, boolean z, int i3) {
        TextView textView = new TextView(this.activity);
        textView.setText(str);
        textView.setTextSize(i);
        textView.setTextColor(i2);
        textView.setLineSpacing(dp(3), 1.0f);
        if (z) {
            textView.setTypeface(Typeface.DEFAULT, 1);
        }
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = dp(i3);
        linearLayout.addView(textView, layoutParams);
        return textView;
    }

    private Button button(LinearLayout linearLayout, String str, boolean z, final Runnable runnable) {
        Button button = new Button(this.activity);
        button.setText(str);
        button.setAllCaps(false);
        button.setTextColor(TEXT);
        button.setTextSize(14.0f);
        button.setTypeface(Typeface.DEFAULT, 1);
        button.setPadding(dp(12), dp(14), dp(12), dp(14));
        button.setBackground(background(z ? RED : -15263201));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = dp(18);
        linearLayout.addView(button, layoutParams);
        button.setOnClickListener(new View.OnClickListener() { // from class: com.jato.adb.JatoMenuScreen$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                runnable.run();
            }
        });
        return button;
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityDestroyed(Activity activity) {
        if (activity == this.activity) {
            this.session.removeListener(this);
            this.activity.getApplication().unregisterActivityLifecycleCallbacks(this);
        }
    }
}
