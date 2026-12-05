package com.jato.adb;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.Application;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.res.ColorStateList;
import android.graphics.BitmapFactory;
import android.graphics.Insets;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Build;
import android.os.Bundle;
import android.os.Looper;
import android.text.InputFilter;
import android.text.method.DigitsKeyListener;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.view.inputmethod.InputMethodManager;
import android.widget.Button;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import java.io.InputStream;

/* JADX INFO: loaded from: classes84.dex */
public final class JatoAdbScreen implements Application.ActivityLifecycleCallbacks, AdbSession.Listener {
    private static final int AMBER = -1391762;
    private static final int BG = -16052976;
    private static final int GREEN = -12922490;
    private static final int LINE = -14078153;
    private static final int MUTED = -7498077;
    private static final int PANEL = -15592166;
    private static final int RED = -1430977;
    private static final int TEXT = -723208;
    private final Activity activity;
    private Button cancel;
    private EditText code;
    private Button connect;
    private TextView description;
    private TextView logs;
    private boolean pendingSettings;
    private ProgressBar progress;
    private TextView proof;
    private Button reconnect;
    private boolean resumed;
    private final AdbSession session;
    private Button settings;
    private TextView state;
    private TextView statusDot;
    private boolean wasConnected;

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityCreated(Activity activity, Bundle bundle) {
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

    private JatoAdbScreen(Activity activity) {
        this.activity = activity;
        this.session = AdbSession.get(activity);
    }

    public static void open(Activity activity) throws Throwable {
        if (activity == null) {
            throw new IllegalArgumentException("Activity ausente");
        }
        if (Looper.myLooper() != Looper.getMainLooper()) {
            throw new IllegalStateException("Chame open no onCreate");
        }
        if (JatoAdb.isConnected(activity)) {
            JatoAdb.openMenu(activity);
            return;
        }
        ViewGroup viewGroup = (ViewGroup) activity.findViewById(android.R.id.content);
        if (viewGroup == null || viewGroup.getChildCount() <= 0 || !(viewGroup.getChildAt(0).getTag() instanceof JatoAdbScreen)) {
            new JatoAdbScreen(activity).build();
        }
    }

    public static void onRequestPermissionsResult(Activity activity, int i) {
        ViewGroup viewGroup;
        if (i != 6102 || (viewGroup = (ViewGroup) activity.findViewById(android.R.id.content)) == null || viewGroup.getChildCount() == 0) {
            return;
        }
        Object tag = viewGroup.getChildAt(0).getTag();
        if (tag instanceof JatoAdbScreen) {
            JatoAdbScreen jatoAdbScreen = (JatoAdbScreen) tag;
            if (jatoAdbScreen.pendingSettings) {
                jatoAdbScreen.launchSettings();
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:28:0x0450  */
    /* JADX WARN: Code duplicated, block: B:41:? A[RETURN, SYNTHETIC] */
    private void build() throws Throwable {
        Throwable th;
        Throwable th2;
        this.activity.getWindow().setSoftInputMode(19);
        this.activity.getWindow().setStatusBarColor(BG);
        this.activity.getWindow().setNavigationBarColor(BG);
        this.activity.getWindow().getDecorView().setSystemUiVisibility(0);
        if (this.activity.getActionBar() != null) {
            this.activity.getActionBar().hide();
        }
        ScrollView scrollView = new ScrollView(this.activity);
        scrollView.setTag(this);
        scrollView.setFillViewport(true);
        scrollView.setBackgroundColor(BG);
        scrollView.setClipToPadding(false);
        scrollView.setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() { // from class: com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda2
            @Override // android.view.View.OnApplyWindowInsetsListener
            public final WindowInsets onApplyWindowInsets(View view, WindowInsets windowInsets) {
                return JatoAdbScreen.lambda$0(view, windowInsets);
            }
        });
        LinearLayout linearLayoutColumn = column();
        linearLayoutColumn.setGravity(1);
        linearLayoutColumn.setPadding(dp(18), dp(22), dp(18), dp(24));
        linearLayoutColumn.setFocusableInTouchMode(true);
        scrollView.addView(linearLayoutColumn, new FrameLayout.LayoutParams(-1, -2));
        this.activity.setContentView(scrollView);
        scrollView.requestApplyInsets();
        linearLayoutColumn.requestFocus();
        LinearLayout linearLayout = new LinearLayout(this.activity);
        linearLayout.setGravity(16);
        linearLayout.setPadding(dp(6), dp(6), dp(14), dp(6));
        linearLayout.setBackground(shape(PANEL, LINE, 14));
        ImageView imageView = new ImageView(this.activity);
        imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
        imageView.setContentDescription("Jato Mod");
        imageView.setBackground(shape(RED, RED, 10));
        imageView.setClipToOutline(true);
        try {
            InputStream inputStreamOpen = this.activity.getAssets().open("jato_adb/jatomod-logo.png");
            try {
                BitmapFactory.Options options = new BitmapFactory.Options();
                options.inSampleSize = 4;
                imageView.setImageBitmap(BitmapFactory.decodeStream(inputStreamOpen, null, options));
                if (inputStreamOpen != null) {
                    inputStreamOpen.close();
                }
                linearLayout.addView(imageView, new LinearLayout.LayoutParams(dp(40), dp(40)));
                LinearLayout linearLayoutColumn2 = column();
                linearLayoutColumn2.setPadding(dp(10), 0, 0, 0);
                text(linearLayoutColumn2, "JATO MOD", 14, TEXT, true, 0);
                text(linearLayoutColumn2, "CONEXÃO SEM FIO", 9, MUTED, true, 3).setLetterSpacing(0.12f);
                linearLayout.addView(linearLayoutColumn2);
                linearLayoutColumn.addView(linearLayout);
                TextView textViewText = text(linearLayoutColumn, "Seu celular conectado.", 29, TEXT, true, 24);
                textViewText.setGravity(17);
                textViewText.setLetterSpacing(-0.035f);
                text(linearLayoutColumn, "Digite o código. O resto é automático.", 14, MUTED, false, 8).setGravity(17);
                LinearLayout linearLayoutCard = card(linearLayoutColumn, 24);
                text(linearLayoutCard, "PAREAMENTO ANDROID", 10, RED, true, 0).setLetterSpacing(0.12f);
                text(linearLayoutCard, "Código de 6 dígitos", 20, TEXT, true, 9);
                text(linearLayoutCard, "Use o código exibido em Depuração sem fio.", 13, MUTED, false, 6);
                EditText editText = new EditText(this.activity);
                this.code = editText;
                editText.setSingleLine(true);
                this.code.setGravity(17);
                this.code.setTextSize(30.0f);
                this.code.setTypeface(Typeface.create("sans-serif-medium", 0));
                this.code.setLetterSpacing(0.22f);
                this.code.setHint("000000");
                this.code.setTextColor(TEXT);
                this.code.setHintTextColor(-11840672);
                this.code.setInputType(2);
                this.code.setKeyListener(DigitsKeyListener.getInstance("0123456789"));
                this.code.setFilters(new InputFilter[]{new InputFilter.LengthFilter(6)});
                this.code.setContentDescription("Código de pareamento de seis dígitos");
                this.code.setSaveEnabled(false);
                this.code.setImportantForAutofill(2);
                this.code.setImeOptions(16777222);
                this.code.setPadding(dp(12), dp(14), dp(12), dp(14));
                this.code.setBackground(shape(-15921132, LINE, 13));
                this.code.setMinimumHeight(dp(70));
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
                layoutParams.topMargin = dp(18);
                linearLayoutCard.addView(this.code, layoutParams);
                this.code.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda3
                    @Override // android.view.View.OnFocusChangeListener
                    public final void onFocusChange(View view, boolean z) {
                        this.f$0.m270lambda$1$comjatoadbJatoAdbScreen(view, z);
                    }
                });
                this.connect = button(linearLayoutCard, "CONECTAR", true, new Runnable() { // from class: com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda4
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.submit();
                    }
                }, 14);
                this.code.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda5
                    @Override // android.widget.TextView.OnEditorActionListener
                    public final boolean onEditorAction(TextView textView, int i, KeyEvent keyEvent) {
                        return this.f$0.m271lambda$3$comjatoadbJatoAdbScreen(textView, i, keyEvent);
                    }
                });
                this.settings = button(linearLayoutCard, "Abrir pareamento no Android", false, new Runnable() { // from class: com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda6
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.prepareSettings();
                    }
                }, 10);
                LinearLayout linearLayoutCard2 = card(linearLayoutColumn, 14);
                LinearLayout linearLayout2 = new LinearLayout(this.activity);
                linearLayout2.setGravity(16);
                TextView textView = new TextView(this.activity);
                this.statusDot = textView;
                textView.setText("●");
                this.statusDot.setTextSize(14.0f);
                this.statusDot.setPadding(0, 0, dp(10), 0);
                linearLayout2.addView(this.statusDot);
                TextView textView2 = new TextView(this.activity);
                this.state = textView2;
                textView2.setTextSize(16.0f);
                this.state.setTypeface(Typeface.DEFAULT, 1);
                linearLayout2.addView(this.state, new LinearLayout.LayoutParams(0, -2, 1.0f));
                linearLayoutCard2.addView(linearLayout2);
                this.description = text(linearLayoutCard2, "", 13, MUTED, false, 7);
                ProgressBar progressBar = new ProgressBar(this.activity, null, android.R.attr.progressBarStyleHorizontal);
                this.progress = progressBar;
                progressBar.setIndeterminate(true);
                this.progress.setIndeterminateTintList(ColorStateList.valueOf(RED));
                LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, dp(4));
                layoutParams2.topMargin = dp(12);
                linearLayoutCard2.addView(this.progress, layoutParams2);
                this.proof = text(linearLayoutCard2, "", 12, MUTED, false, 8);
                this.reconnect = button(linearLayoutCard2, "Reconectar", false, new Runnable() { // from class: com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda7
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m272lambda$5$comjatoadbJatoAdbScreen();
                    }
                }, 10);
                this.cancel = button(linearLayoutCard2, "Cancelar", false, new Runnable() { // from class: com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda8
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m273lambda$6$comjatoadbJatoAdbScreen();
                    }
                }, 8);
                button(linearLayoutColumn, "Como obter o código?", false, new Runnable() { // from class: com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda9
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.help();
                    }
                }, 16).setTextColor(MUTED);
                final LinearLayout linearLayoutColumn3 = column();
                linearLayoutColumn3.setVisibility(8);
                button(linearLayoutColumn, "Ver registro da conexão", false, new Runnable() { // from class: com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda10
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m274lambda$8$comjatoadbJatoAdbScreen(linearLayoutColumn3);
                    }
                }, 8).setTextColor(MUTED);
                TextView textViewText2 = text(linearLayoutColumn3, "", 11, MUTED, false, 8);
                this.logs = textViewText2;
                textViewText2.setTypeface(Typeface.MONOSPACE);
                this.logs.setTextIsSelectable(true);
                button(linearLayoutColumn3, "Copiar registro", false, new Runnable() { // from class: com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda11
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m275lambda$9$comjatoadbJatoAdbScreen();
                    }
                }, 8);
                linearLayoutColumn.addView(linearLayoutColumn3, new LinearLayout.LayoutParams(-1, -2));
                TextView textViewText3 = text(linearLayoutColumn, "JATO MOD  ·  ANDROID 11+  ·  SEM ROOT", 9, MUTED, true, 22);
                textViewText3.setGravity(17);
                textViewText3.setLetterSpacing(0.05f);
                this.activity.getApplication().registerActivityLifecycleCallbacks(this);
                this.session.addListener(this);
                if (this.session.state() == AdbSession.State.IDLE) {
                    this.session.search();
                }
            } catch (Throwable th3) {
                if (inputStreamOpen == null) {
                    throw th3;
                }
                try {
                    inputStreamOpen.close();
                    throw th3;
                } catch (Throwable th4) {
                    th = th4;
                    th2 = th3;
                    if (th2 == null) {
                        throw th;
                    }
                    if (th2 == th) {
                        throw th2;
                    }
                    try {
                        th2.addSuppressed(th);
                        throw th2;
                    } catch (Exception unused) {
                        imageView.setImageResource(android.R.drawable.ic_lock_lock);
                    }
                    imageView.setImageResource(android.R.drawable.ic_lock_lock);
                    linearLayout.addView(imageView, new LinearLayout.LayoutParams(dp(40), dp(40)));
                    LinearLayout linearLayoutColumn4 = column();
                    linearLayoutColumn4.setPadding(dp(10), 0, 0, 0);
                    text(linearLayoutColumn4, "JATO MOD", 14, TEXT, true, 0);
                    text(linearLayoutColumn4, "CONEXÃO SEM FIO", 9, MUTED, true, 3).setLetterSpacing(0.12f);
                    linearLayout.addView(linearLayoutColumn4);
                    linearLayoutColumn.addView(linearLayout);
                    TextView textViewText4 = text(linearLayoutColumn, "Seu celular conectado.", 29, TEXT, true, 24);
                    textViewText4.setGravity(17);
                    textViewText4.setLetterSpacing(-0.035f);
                    text(linearLayoutColumn, "Digite o código. O resto é automático.", 14, MUTED, false, 8).setGravity(17);
                    LinearLayout linearLayoutCard3 = card(linearLayoutColumn, 24);
                    text(linearLayoutCard3, "PAREAMENTO ANDROID", 10, RED, true, 0).setLetterSpacing(0.12f);
                    text(linearLayoutCard3, "Código de 6 dígitos", 20, TEXT, true, 9);
                    text(linearLayoutCard3, "Use o código exibido em Depuração sem fio.", 13, MUTED, false, 6);
                    EditText editText2 = new EditText(this.activity);
                    this.code = editText2;
                    editText2.setSingleLine(true);
                    this.code.setGravity(17);
                    this.code.setTextSize(30.0f);
                    this.code.setTypeface(Typeface.create("sans-serif-medium", 0));
                    this.code.setLetterSpacing(0.22f);
                    this.code.setHint("000000");
                    this.code.setTextColor(TEXT);
                    this.code.setHintTextColor(-11840672);
                    this.code.setInputType(2);
                    this.code.setKeyListener(DigitsKeyListener.getInstance("0123456789"));
                    this.code.setFilters(new InputFilter[]{new InputFilter.LengthFilter(6)});
                    this.code.setContentDescription("Código de pareamento de seis dígitos");
                    this.code.setSaveEnabled(false);
                    this.code.setImportantForAutofill(2);
                    this.code.setImeOptions(16777222);
                    this.code.setPadding(dp(12), dp(14), dp(12), dp(14));
                    this.code.setBackground(shape(-15921132, LINE, 13));
                    this.code.setMinimumHeight(dp(70));
                    LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams3.topMargin = dp(18);
                    linearLayoutCard3.addView(this.code, layoutParams3);
                    this.code.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda3
                        @Override // android.view.View.OnFocusChangeListener
                        public final void onFocusChange(View view, boolean z) {
                            this.f$0.m270lambda$1$comjatoadbJatoAdbScreen(view, z);
                        }
                    });
                    this.connect = button(linearLayoutCard3, "CONECTAR", true, new Runnable() { // from class: com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda4
                        @Override // java.lang.Runnable
                        public final void run() {
                            this.f$0.submit();
                        }
                    }, 14);
                    this.code.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda5
                        @Override // android.widget.TextView.OnEditorActionListener
                        public final boolean onEditorAction(TextView textView3, int i, KeyEvent keyEvent) {
                            return this.f$0.m271lambda$3$comjatoadbJatoAdbScreen(textView3, i, keyEvent);
                        }
                    });
                    this.settings = button(linearLayoutCard3, "Abrir pareamento no Android", false, new Runnable() { // from class: com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda6
                        @Override // java.lang.Runnable
                        public final void run() {
                            this.f$0.prepareSettings();
                        }
                    }, 10);
                    LinearLayout linearLayoutCard4 = card(linearLayoutColumn, 14);
                    LinearLayout linearLayout3 = new LinearLayout(this.activity);
                    linearLayout3.setGravity(16);
                    TextView textView3 = new TextView(this.activity);
                    this.statusDot = textView3;
                    textView3.setText("●");
                    this.statusDot.setTextSize(14.0f);
                    this.statusDot.setPadding(0, 0, dp(10), 0);
                    linearLayout3.addView(this.statusDot);
                    TextView textView4 = new TextView(this.activity);
                    this.state = textView4;
                    textView4.setTextSize(16.0f);
                    this.state.setTypeface(Typeface.DEFAULT, 1);
                    linearLayout3.addView(this.state, new LinearLayout.LayoutParams(0, -2, 1.0f));
                    linearLayoutCard4.addView(linearLayout3);
                    this.description = text(linearLayoutCard4, "", 13, MUTED, false, 7);
                    ProgressBar progressBar2 = new ProgressBar(this.activity, null, android.R.attr.progressBarStyleHorizontal);
                    this.progress = progressBar2;
                    progressBar2.setIndeterminate(true);
                    this.progress.setIndeterminateTintList(ColorStateList.valueOf(RED));
                    LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, dp(4));
                    layoutParams4.topMargin = dp(12);
                    linearLayoutCard4.addView(this.progress, layoutParams4);
                    this.proof = text(linearLayoutCard4, "", 12, MUTED, false, 8);
                    this.reconnect = button(linearLayoutCard4, "Reconectar", false, new Runnable() { // from class: com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda7
                        @Override // java.lang.Runnable
                        public final void run() {
                            this.f$0.m272lambda$5$comjatoadbJatoAdbScreen();
                        }
                    }, 10);
                    this.cancel = button(linearLayoutCard4, "Cancelar", false, new Runnable() { // from class: com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda8
                        @Override // java.lang.Runnable
                        public final void run() {
                            this.f$0.m273lambda$6$comjatoadbJatoAdbScreen();
                        }
                    }, 8);
                    button(linearLayoutColumn, "Como obter o código?", false, new Runnable() { // from class: com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda9
                        @Override // java.lang.Runnable
                        public final void run() {
                            this.f$0.help();
                        }
                    }, 16).setTextColor(MUTED);
                    final LinearLayout linearLayoutColumn5 = column();
                    linearLayoutColumn5.setVisibility(8);
                    button(linearLayoutColumn, "Ver registro da conexão", false, new Runnable() { // from class: com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda10
                        @Override // java.lang.Runnable
                        public final void run() {
                            this.f$0.m274lambda$8$comjatoadbJatoAdbScreen(linearLayoutColumn5);
                        }
                    }, 8).setTextColor(MUTED);
                    TextView textViewText5 = text(linearLayoutColumn5, "", 11, MUTED, false, 8);
                    this.logs = textViewText5;
                    textViewText5.setTypeface(Typeface.MONOSPACE);
                    this.logs.setTextIsSelectable(true);
                    button(linearLayoutColumn5, "Copiar registro", false, new Runnable() { // from class: com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda11
                        @Override // java.lang.Runnable
                        public final void run() {
                            this.f$0.m275lambda$9$comjatoadbJatoAdbScreen();
                        }
                    }, 8);
                    linearLayoutColumn.addView(linearLayoutColumn5, new LinearLayout.LayoutParams(-1, -2));
                    TextView textViewText6 = text(linearLayoutColumn, "JATO MOD  ·  ANDROID 11+  ·  SEM ROOT", 9, MUTED, true, 22);
                    textViewText6.setGravity(17);
                    textViewText6.setLetterSpacing(0.05f);
                    this.activity.getApplication().registerActivityLifecycleCallbacks(this);
                    this.session.addListener(this);
                    if (this.session.state() == AdbSession.State.IDLE) {
                        this.session.search();
                    }
                }
            }
        } catch (Throwable th5) {
            th = th5;
            th2 = null;
        }
    }

    static /* synthetic */ WindowInsets lambda$0(View view, WindowInsets windowInsets) {
        Insets insets = windowInsets.getInsets(WindowInsets.Type.systemBars() | WindowInsets.Type.ime());
        view.setPadding(insets.left, insets.top, insets.right, insets.bottom);
        return windowInsets;
    }

    /* JADX INFO: renamed from: lambda$1$com-jato-adb-JatoAdbScreen, reason: not valid java name */
    /* synthetic */ void m270lambda$1$comjatoadbJatoAdbScreen(View view, boolean z) {
        this.code.setBackground(shape(-15921132, z ? RED : LINE, 13));
    }

    /* JADX INFO: renamed from: lambda$3$com-jato-adb-JatoAdbScreen, reason: not valid java name */
    /* synthetic */ boolean m271lambda$3$comjatoadbJatoAdbScreen(TextView textView, int i, KeyEvent keyEvent) {
        if (i != 6) {
            return false;
        }
        submit();
        return true;
    }

    /* JADX INFO: renamed from: lambda$5$com-jato-adb-JatoAdbScreen, reason: not valid java name */
    /* synthetic */ void m272lambda$5$comjatoadbJatoAdbScreen() {
        startService();
        this.session.reconnect();
    }

    /* JADX INFO: renamed from: lambda$6$com-jato-adb-JatoAdbScreen, reason: not valid java name */
    /* synthetic */ void m273lambda$6$comjatoadbJatoAdbScreen() {
        this.session.disconnect();
        this.activity.stopService(new Intent(this.activity, (Class<?>) PairingService.class));
    }

    /* JADX INFO: renamed from: lambda$8$com-jato-adb-JatoAdbScreen, reason: not valid java name */
    /* synthetic */ void m274lambda$8$comjatoadbJatoAdbScreen(LinearLayout linearLayout) {
        linearLayout.setVisibility(linearLayout.getVisibility() == 0 ? 8 : 0);
        this.logs.setText(this.session.log());
    }

    /* JADX INFO: renamed from: lambda$9$com-jato-adb-JatoAdbScreen, reason: not valid java name */
    /* synthetic */ void m275lambda$9$comjatoadbJatoAdbScreen() {
        ((ClipboardManager) this.activity.getSystemService("clipboard")).setPrimaryClip(ClipData.newPlainText("Registro Jato Mod", this.session.log()));
        Toast.makeText(this.activity, "Registro copiado", 0).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void submit() {
        if (this.session.acceptsCode()) {
            String string = this.code.getText().toString();
            if (AdbSession.normalizeCode(string) == null) {
                this.code.setError("Digite os 6 dígitos do Android");
                return;
            }
            this.code.setError(null);
            this.code.setText("");
            this.code.clearFocus();
            InputMethodManager inputMethodManager = (InputMethodManager) this.activity.getSystemService("input_method");
            if (inputMethodManager != null) {
                inputMethodManager.hideSoftInputFromWindow(this.code.getWindowToken(), 0);
            }
            startService();
            this.session.submit(string);
        }
    }

    private void startService() {
        PairingService.start(this.activity);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void prepareSettings() {
        if (this.session.busy() || this.session.connected()) {
            return;
        }
        if (Build.VERSION.SDK_INT >= 33 && this.activity.checkSelfPermission("android.permission.POST_NOTIFICATIONS") != 0) {
            this.pendingSettings = true;
            this.activity.requestPermissions(new String[]{"android.permission.POST_NOTIFICATIONS"}, 6102);
        } else {
            launchSettings();
        }
    }

    private void launchSettings() {
        this.pendingSettings = false;
        startService();
        this.session.search();
        if (!PairingService.notificationsAllowed(this.activity)) {
            dialog("Digite em tela dividida", "As notificações estão desativadas. Mantenha este app e as Configurações em tela dividida para digitar o código sem fechar a janela do Android.", new Runnable() { // from class: com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.openSettings();
                }
            });
        } else {
            openSettings();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void openSettings() {
        try {
            this.activity.startActivity(new Intent("android.settings.APPLICATION_DEVELOPMENT_SETTINGS"));
        } catch (RuntimeException unused) {
            Toast.makeText(this.activity, "Abra Configurações > Opções do desenvolvedor.", 1).show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void help() {
        dialog("Conectar em poucos passos", "1. Conecte o celular ao Wi-Fi e toque em Abrir pareamento no Android.\n\n2. Ative Depuração sem fio e toque em Parear dispositivo com código.\n\n3. Mantenha essa janela aberta, puxe as notificações e toque em DIGITAR CÓDIGO na notificação JATO MOD.\n\n4. Envie os 6 dígitos. O app encontra a conexão e verifica a resposta automaticamente.\n\nVocê também pode digitar aqui usando a tela dividida.", null);
    }

    private void dialog(String str, String str2, final Runnable runnable) {
        AlertDialog alertDialogCreate = new AlertDialog.Builder(this.activity, android.R.style.Theme.Material.Dialog.Alert).setTitle(str).setMessage(str2).setPositiveButton(runnable == null ? "Entendi" : "Abrir configurações", new DialogInterface.OnClickListener() { // from class: com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda12
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                JatoAdbScreen.lambda$11(runnable, dialogInterface, i);
            }
        }).create();
        alertDialogCreate.show();
        if (alertDialogCreate.getWindow() != null) {
            alertDialogCreate.getWindow().setBackgroundDrawable(shape(PANEL, LINE, 18));
        }
        alertDialogCreate.getButton(-1).setTextColor(RED);
    }

    static /* synthetic */ void lambda$11(Runnable runnable, DialogInterface dialogInterface, int i) {
        if (runnable != null) {
            runnable.run();
        }
    }

    @Override // com.jato.adb.AdbSession.Listener
    public void changed(AdbSession adbSession) {
        int i;
        String str;
        if (adbSession.connected()) {
            i = GREEN;
        } else if (adbSession.state() == AdbSession.State.ERROR) {
            i = RED;
        } else {
            i = adbSession.state() == AdbSession.State.IDLE ? MUTED : AMBER;
        }
        this.state.setText(adbSession.title());
        this.state.setTextColor(i);
        this.statusDot.setTextColor(i);
        this.description.setText(adbSession.detail());
        this.proof.setText(adbSession.proof());
        this.proof.setVisibility(adbSession.connected() ? 0 : 8);
        this.progress.setVisibility((adbSession.busy() || adbSession.state() == AdbSession.State.SEARCHING) ? 0 : 8);
        this.code.setEnabled(adbSession.acceptsCode());
        this.connect.setEnabled(adbSession.acceptsCode());
        this.connect.setAlpha(adbSession.acceptsCode() ? 1.0f : 0.55f);
        Button button = this.connect;
        if (adbSession.connected()) {
            str = "CONECTADO";
        } else {
            str = adbSession.busy() ? "CONECTANDO…" : "CONECTAR";
        }
        button.setText(str);
        this.settings.setEnabled((adbSession.busy() || adbSession.connected()) ? false : true);
        this.reconnect.setVisibility((!adbSession.pairedBefore() || adbSession.connected() || adbSession.busy()) ? 8 : 0);
        this.cancel.setVisibility((adbSession.connected() || adbSession.busy()) ? 0 : 8);
        this.cancel.setEnabled(adbSession.state() != AdbSession.State.CLOSING);
        this.cancel.setText(adbSession.connected() ? "Desconectar" : "Cancelar");
        this.logs.setText(adbSession.log());
        if (adbSession.connected() && !this.wasConnected) {
            this.code.setText("");
        }
        this.wasConnected = adbSession.connected();
        if (adbSession.state() == AdbSession.State.ERROR) {
            this.code.setError(adbSession.detail());
        } else {
            this.code.setError(null);
        }
        if (adbSession.connected() && this.resumed) {
            JatoAdb.openMenu(this.activity);
        }
    }

    private int dp(int i) {
        return Math.round(i * this.activity.getResources().getDisplayMetrics().density);
    }

    private LinearLayout column() {
        LinearLayout linearLayout = new LinearLayout(this.activity);
        linearLayout.setOrientation(1);
        return linearLayout;
    }

    private GradientDrawable shape(int i, int i2, int i3) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(i);
        gradientDrawable.setCornerRadius(dp(i3));
        gradientDrawable.setStroke(dp(1), i2);
        return gradientDrawable;
    }

    private LinearLayout card(LinearLayout linearLayout, int i) {
        LinearLayout linearLayoutColumn = column();
        linearLayoutColumn.setPadding(dp(18), dp(18), dp(18), dp(18));
        linearLayoutColumn.setBackground(shape(PANEL, LINE, 20));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = dp(i);
        linearLayout.addView(linearLayoutColumn, layoutParams);
        return linearLayoutColumn;
    }

    private TextView text(LinearLayout linearLayout, String str, int i, int i2, boolean z, int i3) {
        TextView textView = new TextView(this.activity);
        textView.setText(str);
        textView.setTextSize(i);
        textView.setTextColor(i2);
        textView.setLineSpacing(dp(2), 1.0f);
        if (z) {
            textView.setTypeface(Typeface.create("sans-serif", 1));
        }
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = dp(i3);
        linearLayout.addView(textView, layoutParams);
        return textView;
    }

    private Button button(LinearLayout linearLayout, String str, boolean z, final Runnable runnable, int i) {
        Button button = new Button(this.activity);
        button.setText(str);
        button.setAllCaps(false);
        button.setTextColor(TEXT);
        button.setTextSize(13.0f);
        button.setTypeface(Typeface.DEFAULT, 1);
        button.setPadding(dp(10), dp(14), dp(10), dp(14));
        button.setMinimumHeight(dp(50));
        button.setMinHeight(dp(50));
        GradientDrawable gradientDrawable = z ? new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{-2547914, -1035448}) : shape(-15263201, LINE, 13);
        gradientDrawable.setCornerRadius(dp(13));
        button.setBackground(new RippleDrawable(ColorStateList.valueOf(822083583), gradientDrawable, null));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = dp(i);
        linearLayout.addView(button, layoutParams);
        button.setOnClickListener(new View.OnClickListener() { // from class: com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                runnable.run();
            }
        });
        return button;
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityResumed(Activity activity) {
        if (activity != this.activity) {
            return;
        }
        this.resumed = true;
        if (this.session.connected()) {
            JatoAdb.openMenu(this.activity);
        }
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityDestroyed(Activity activity) {
        if (activity != this.activity) {
            return;
        }
        this.session.removeListener(this);
        this.activity.getApplication().unregisterActivityLifecycleCallbacks(this);
        if (PairingService.running) {
            return;
        }
        this.session.disconnect();
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityPaused(Activity activity) {
        if (activity == this.activity) {
            this.resumed = false;
        }
    }
}
