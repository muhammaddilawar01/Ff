package com.jatodoshackers.returnsffh4v151;

import android.animation.ValueAnimator;
import android.app.AlertDialog;
import android.app.Dialog;
import android.content.ContentResolver;
import android.content.ContentUris;
import android.content.ContentValues;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.database.Cursor;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PathMeasure;
import android.graphics.PorterDuff;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.provider.MediaStore;
import android.text.format.Formatter;
import android.util.Log;
import android.util.SparseBooleanArray;
import android.util.TypedValue;
import android.view.KeyEvent;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.view.animation.AlphaAnimation;
import android.view.animation.LinearInterpolator;
import android.webkit.JavascriptInterface;
import android.webkit.URLUtil;
import android.webkit.ValueCallback;
import android.webkit.WebChromeClient;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.ProgressBar;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;
import androidx.appcompat.widget.Toolbar;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import com.google.android.material.appbar.AppBarLayout;
import com.google.firebase.FirebaseApp;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.InterruptedIOException;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLConnection;
import java.net.URLDecoder;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.Locale;
import java.util.Random;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.apache.http.client.methods.HttpHead;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes88.dex */
public class TutorialActivity extends AppCompatActivity {
    private AppBarLayout _app_bar;
    private CoordinatorLayout _coordinator;
    private Toolbar _toolbar;

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.tutorial);
        initialize(bundle);
        FirebaseApp.initializeApp(this);
        initializeLogic();
    }

    private void initialize(Bundle bundle) {
        this._app_bar = (AppBarLayout) findViewById(R.id._app_bar);
        this._coordinator = (CoordinatorLayout) findViewById(R.id._coordinator);
        this._toolbar = (Toolbar) findViewById(R.id._toolbar);
        setSupportActionBar(this._toolbar);
        getSupportActionBar().setDisplayHomeAsUpEnabled(true);
        getSupportActionBar().setHomeButtonEnabled(true);
        this._toolbar.setNavigationOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.TutorialActivity.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                TutorialActivity.this.onBackPressed();
            }
        });
    }

    private void initializeLogic() {
        setRequestedOrientation(1);
        getWindow().setStatusBarColor(Color.parseColor("#02050D"));
        getWindow().setNavigationBarColor(Color.parseColor("#02050D"));
        getWindow().addFlags(128);
        final int[] iArr = {getWindow().getDecorView().getSystemUiVisibility()};
        boolean[] zArr = new boolean[1];
        final WebView webView = new WebView(this);
        webView.setBackgroundColor(Color.parseColor("#02050D"));
        webView.setLayerType(2, null);
        webView.setFocusableInTouchMode(true);
        webView.setVerticalScrollBarEnabled(false);
        webView.setHorizontalScrollBarEnabled(false);
        webView.setOverScrollMode(2);
        setContentView(webView);
        webView.requestFocus();
        WebSettings settings = webView.getSettings();
        settings.setJavaScriptEnabled(true);
        settings.setDomStorageEnabled(true);
        settings.setLoadWithOverviewMode(true);
        settings.setUseWideViewPort(true);
        settings.setSupportZoom(false);
        settings.setBuiltInZoomControls(false);
        settings.setDisplayZoomControls(false);
        settings.setDefaultTextEncodingName("UTF-8");
        settings.setCacheMode(2);
        settings.setMediaPlaybackRequiresUserGesture(false);
        settings.setLoadsImagesAutomatically(true);
        if (Build.VERSION.SDK_INT >= 21) {
            settings.setMixedContentMode(2);
        }
        webView.setWebChromeClient(new WebChromeClient());
        webView.setWebViewClient(new WebViewClient() { // from class: com.jatodoshackers.returnsffh4v151.TutorialActivity.2
            @Override // android.webkit.WebViewClient
            public boolean shouldOverrideUrlLoading(WebView webView2, String str) {
                if (str != null && !str.trim().equals("")) {
                    try {
                        TutorialActivity.this.startActivity(new Intent("android.intent.action.VIEW", Uri.parse(str)));
                    } catch (Exception e) {
                        Toast.makeText(TutorialActivity.this, "Não foi possível abrir o endereço.", 0).show();
                    }
                }
                return true;
            }
        });
        webView.addJavascriptInterface(new AnonymousClass3(zArr, iArr, webView, runnableArr), "Aplicativo");
        webView.setOnKeyListener(new View.OnKeyListener() { // from class: com.jatodoshackers.returnsffh4v151.TutorialActivity.4
            @Override // android.view.View.OnKeyListener
            public boolean onKey(View view, int i, KeyEvent keyEvent) {
                if (i != 4 || keyEvent.getAction() != 1) {
                    return false;
                }
                WebView webView2 = webView;
                final int[] iArr2 = iArr;
                webView2.evaluateJavascript("(function(){if(window.JDMBack){window.JDMBack();return 'handled';}return 'close';})()", new ValueCallback<String>() { // from class: com.jatodoshackers.returnsffh4v151.TutorialActivity.4.1
                    @Override // android.webkit.ValueCallback
                    public void onReceiveValue(String str) {
                        if (str == null || str.contains("close")) {
                            TutorialActivity.this.getWindow().clearFlags(1024);
                            TutorialActivity.this.getWindow().getDecorView().setSystemUiVisibility(iArr2[0]);
                            TutorialActivity.this.finish();
                        }
                    }
                });
                return true;
            }
        });
        Runnable[] runnableArr = {new AnonymousClass5(webView)};
        runnableArr[0].run();
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.TutorialActivity$3, reason: invalid class name */
    class AnonymousClass3 {
        private final /* synthetic */ Runnable[] val$carregarTutorial;
        private final /* synthetic */ int[] val$interfaceOriginal;
        private final /* synthetic */ boolean[] val$playerEmTelaCheia;
        private final /* synthetic */ WebView val$web;
        private boolean downloadEmAndamento = false;
        private int downloadSessao = 0;
        private Dialog dialogDownloadAtivo = null;
        private Thread threadDownloadAtiva = null;
        private final Object travaDownload = new Object();

        AnonymousClass3(boolean[] zArr, int[] iArr, WebView webView, Runnable[] runnableArr) {
            this.val$playerEmTelaCheia = zArr;
            this.val$interfaceOriginal = iArr;
            this.val$web = webView;
            this.val$carregarTutorial = runnableArr;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void restaurarBarras() {
            this.val$playerEmTelaCheia[0] = false;
            TutorialActivity.this.getWindow().clearFlags(1024);
            TutorialActivity.this.getWindow().getDecorView().setSystemUiVisibility(this.val$interfaceOriginal[0]);
        }

        @JavascriptInterface
        public void fechar() {
            TutorialActivity tutorialActivity = TutorialActivity.this;
            final WebView webView = this.val$web;
            tutorialActivity.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.TutorialActivity.3.1
                @Override // java.lang.Runnable
                public void run() {
                    AnonymousClass3.this.restaurarBarras();
                    webView.onPause();
                    TutorialActivity.this.finish();
                }
            });
        }

        @JavascriptInterface
        public void recarregar() {
            TutorialActivity tutorialActivity = TutorialActivity.this;
            final WebView webView = this.val$web;
            final Runnable[] runnableArr = this.val$carregarTutorial;
            tutorialActivity.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.TutorialActivity.3.2
                @Override // java.lang.Runnable
                public void run() {
                    AnonymousClass3.this.restaurarBarras();
                    webView.stopLoading();
                    if (runnableArr[0] != null) {
                        runnableArr[0].run();
                    }
                }
            });
        }

        @JavascriptInterface
        public void abrirLink(final String str) {
            TutorialActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.TutorialActivity.3.3
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        TutorialActivity.this.startActivity(new Intent("android.intent.action.VIEW", Uri.parse(str)));
                    } catch (Exception e) {
                        Toast.makeText(TutorialActivity.this, "Não foi possível abrir o site.", 0).show();
                    }
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public String limparNomeArquivo(String str) {
            String strTrim;
            if (str == null) {
                return "";
            }
            try {
                str = URLDecoder.decode(str, "UTF-8");
                while (true) {
                    if (strTrim.endsWith(".") || strTrim.endsWith(" ")) {
                        strTrim = strTrim.substring(0, strTrim.length() - 1).trim();
                    } else {
                        return strTrim;
                    }
                }
            } catch (Exception e) {
            }
            String strTrim2 = str.trim();
            if (strTrim2.startsWith("\"") && strTrim2.endsWith("\"") && strTrim2.length() > 1) {
                strTrim2 = strTrim2.substring(1, strTrim2.length() - 1);
            }
            strTrim = strTrim2.replaceAll("[\\\\/:*?\"<>|]", "_").replaceAll("[\\r\\n\\t]", " ").trim();
        }

        private String nomePorContentDisposition(String str) {
            if (str == null || str.trim().equals("")) {
                return "";
            }
            try {
                Matcher matcher = Pattern.compile("(?i)filename\\*\\s*=\\s*UTF-8''([^;]+)").matcher(str);
                if (matcher.find()) {
                    String strTrim = matcher.group(1).trim();
                    try {
                        strTrim = URLDecoder.decode(strTrim, "UTF-8");
                    } catch (Exception e) {
                    }
                    return limparNomeArquivo(strTrim);
                }
            } catch (Exception e2) {
            }
            try {
                Matcher matcher2 = Pattern.compile("(?i)filename\\s*=\\s*\"([^\"]+)\"").matcher(str);
                if (matcher2.find()) {
                    return limparNomeArquivo(matcher2.group(1));
                }
            } catch (Exception e3) {
            }
            try {
                Matcher matcher3 = Pattern.compile("(?i)filename\\s*=\\s*([^;]+)").matcher(str);
                if (matcher3.find()) {
                    return limparNomeArquivo(matcher3.group(1));
                }
            } catch (Exception e4) {
            }
            return "";
        }

        private boolean nomeGenerico(String str) {
            if (str == null) {
                return true;
            }
            String lowerCase = str.trim().toLowerCase(Locale.US);
            return lowerCase.equals("") || lowerCase.equals("download") || lowerCase.equals("download.bin") || lowerCase.equals("file") || lowerCase.equals("file.bin") || lowerCase.equals("arquivo") || lowerCase.equals("arquivo.bin") || lowerCase.equals("index.html");
        }

        private String ultimoSegmentoUtil(String str) {
            if (str == null || str.trim().equals("")) {
                return "";
            }
            try {
                String strLimparNomeArquivo = limparNomeArquivo(Uri.parse(str).getLastPathSegment());
                return (strLimparNomeArquivo == null || strLimparNomeArquivo.equals("") || !strLimparNomeArquivo.contains(".") || strLimparNomeArquivo.endsWith(".")) ? "" : strLimparNomeArquivo;
            } catch (Exception e) {
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        /* JADX WARN: Code duplicated, block: B:115:0x0200 A[PHI: r2 r3 r4
          0x0200: PHI (r2v15 java.lang.String) = (r2v5 java.lang.String), (r2v8 java.lang.String), (r2v8 java.lang.String), (r2v2 java.lang.String) binds: [B:104:0x01eb, B:17:0x007c, B:114:0x01ff, B:11:0x0028] A[DONT_GENERATE, DONT_INLINE]
          0x0200: PHI (r3v10 java.lang.String) = (r3v6 java.lang.String), (r3v8 java.lang.String), (r3v8 java.lang.String), (r3v5 java.lang.String) binds: [B:104:0x01eb, B:17:0x007c, B:114:0x01ff, B:11:0x0028] A[DONT_GENERATE, DONT_INLINE]
          0x0200: PHI (r4v8 java.lang.String) = (r4v2 java.lang.String), (r4v5 java.lang.String), (r4v5 java.lang.String), (r4v2 java.lang.String) binds: [B:104:0x01eb, B:17:0x007c, B:114:0x01ff, B:11:0x0028] A[DONT_GENERATE, DONT_INLINE]] */
        /* JADX WARN: Code duplicated, block: B:118:0x020f  */
        /* JADX WARN: Code duplicated, block: B:123:0x0224  */
        /* JADX WARN: Code duplicated, block: B:128:0x023d A[Catch: Exception -> 0x024e, TRY_LEAVE, TryCatch #2 {Exception -> 0x024e, blocks: (B:126:0x022d, B:128:0x023d), top: B:153:0x022d }] */
        /* JADX WARN: Code duplicated, block: B:16:0x0074 A[Catch: all -> 0x0250, Exception -> 0x0253, TRY_LEAVE, TryCatch #19 {Exception -> 0x0253, all -> 0x0250, blocks: (B:14:0x0036, B:16:0x0074), top: B:183:0x0036 }] */
        /* JADX WARN: Code duplicated, block: B:171:0x007e A[EXC_TOP_SPLITTER, SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:181:0x002a A[EXC_TOP_SPLITTER, SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:22:0x008e  */
        public String detectarNomeRemoto(String str, String str2) throws Throwable {
            String contentType;
            String headerField;
            Throwable th;
            HttpURLConnection httpURLConnection;
            String str3;
            String strNomePorContentDisposition;
            String strUltimoSegmentoUtil;
            String strUltimoSegmentoUtil2;
            Throwable th2;
            HttpURLConnection httpURLConnection2;
            String string;
            HttpURLConnection httpURLConnection3 = null;
            String strLimparNomeArquivo = limparNomeArquivo(str2);
            if (!strLimparNomeArquivo.equals("")) {
                return strLimparNomeArquivo;
            }
            int i = 0;
            String string2 = str;
            String str4 = str;
            while (true) {
                try {
                    if (i < 8) {
                        try {
                            httpURLConnection2 = (HttpURLConnection) new URL(str4).openConnection();
                            try {
                                try {
                                    httpURLConnection2.setInstanceFollowRedirects(false);
                                    httpURLConnection2.setRequestMethod(HttpHead.METHOD_NAME);
                                    httpURLConnection2.setConnectTimeout(12000);
                                    httpURLConnection2.setReadTimeout(12000);
                                    httpURLConnection2.setUseCaches(false);
                                    httpURLConnection2.setRequestProperty("User-Agent", "JatoSystem-Download/3.0");
                                    httpURLConnection2.setRequestProperty("Accept", "*/*");
                                    int responseCode = httpURLConnection2.getResponseCode();
                                    if (responseCode == 301 || responseCode == 302 || responseCode == 303 || responseCode == 307 || responseCode == 308) {
                                        String headerField2 = httpURLConnection2.getHeaderField("Location");
                                        if (headerField2 != null && !headerField2.trim().equals("")) {
                                            string = new URL(new URL(str4), headerField2).toString();
                                            if (httpURLConnection2 != null) {
                                                try {
                                                    httpURLConnection2.disconnect();
                                                } catch (Exception e) {
                                                }
                                            }
                                            str4 = string;
                                            i++;
                                            string2 = string;
                                        } else if (httpURLConnection2 != null) {
                                            try {
                                                httpURLConnection2.disconnect();
                                                contentType = null;
                                                headerField = null;
                                            } catch (Exception e2) {
                                                contentType = null;
                                                headerField = null;
                                            }
                                        }
                                    } else {
                                        if (responseCode == 403 || responseCode == 405 || responseCode == 501) {
                                            try {
                                                httpURLConnection2.disconnect();
                                            } catch (Exception e3) {
                                            }
                                            httpURLConnection2 = (HttpURLConnection) new URL(str4).openConnection();
                                            httpURLConnection2.setInstanceFollowRedirects(false);
                                            httpURLConnection2.setRequestMethod("GET");
                                            httpURLConnection2.setConnectTimeout(12000);
                                            httpURLConnection2.setReadTimeout(12000);
                                            httpURLConnection2.setUseCaches(false);
                                            httpURLConnection2.setRequestProperty("User-Agent", "JatoSystem-Download/3.0");
                                            httpURLConnection2.setRequestProperty("Accept", "*/*");
                                            httpURLConnection2.setRequestProperty(AppsActivity.Constants.RANGE, "bytes=0-0");
                                            int responseCode2 = httpURLConnection2.getResponseCode();
                                            if (responseCode2 == 301 || responseCode2 == 302 || responseCode2 == 303 || responseCode2 == 307 || responseCode2 == 308) {
                                                String headerField3 = httpURLConnection2.getHeaderField("Location");
                                                if (headerField3 != null && !headerField3.trim().equals("")) {
                                                    string = new URL(new URL(str4), headerField3).toString();
                                                    if (httpURLConnection2 != null) {
                                                        try {
                                                            httpURLConnection2.disconnect();
                                                        } catch (Exception e4) {
                                                        }
                                                    }
                                                    str4 = string;
                                                    i++;
                                                    string2 = string;
                                                } else if (httpURLConnection2 != null) {
                                                    try {
                                                        httpURLConnection2.disconnect();
                                                        contentType = null;
                                                        headerField = null;
                                                    } catch (Exception e5) {
                                                        contentType = null;
                                                        headerField = null;
                                                    }
                                                }
                                            }
                                        }
                                        string2 = httpURLConnection2.getURL().toString();
                                        headerField = httpURLConnection2.getHeaderField("Content-Disposition");
                                        try {
                                            contentType = httpURLConnection2.getContentType();
                                            if (httpURLConnection2 != null) {
                                                try {
                                                    httpURLConnection2.disconnect();
                                                } catch (Exception e6) {
                                                }
                                            }
                                        } catch (Exception e7) {
                                            if (httpURLConnection2 != null) {
                                                try {
                                                    httpURLConnection2.disconnect();
                                                    contentType = null;
                                                } catch (Exception e8) {
                                                    contentType = null;
                                                }
                                            } else {
                                                contentType = null;
                                            }
                                        }
                                    }
                                } catch (Exception e9) {
                                    headerField = null;
                                }
                            } catch (Throwable th3) {
                                th2 = th3;
                                httpURLConnection3 = httpURLConnection2;
                                if (httpURLConnection3 == null) {
                                    throw th2;
                                }
                                try {
                                    httpURLConnection3.disconnect();
                                    throw th2;
                                } catch (Exception e10) {
                                    throw th2;
                                }
                            }
                        } catch (Exception e11) {
                            httpURLConnection2 = null;
                            headerField = null;
                        } catch (Throwable th4) {
                            th2 = th4;
                        }
                        if (headerField != null || headerField.trim().equals("")) {
                            try {
                                httpURLConnection = (HttpURLConnection) new URL(str).openConnection();
                                try {
                                    httpURLConnection.setInstanceFollowRedirects(true);
                                    httpURLConnection.setRequestMethod("GET");
                                    httpURLConnection.setConnectTimeout(12000);
                                    httpURLConnection.setReadTimeout(12000);
                                    httpURLConnection.setUseCaches(false);
                                    httpURLConnection.setRequestProperty("User-Agent", "JatoSystem-Download/3.0");
                                    httpURLConnection.setRequestProperty("Accept", "*/*");
                                    httpURLConnection.setRequestProperty(AppsActivity.Constants.RANGE, "bytes=0-0");
                                    httpURLConnection.getResponseCode();
                                    headerField = httpURLConnection.getHeaderField("Content-Disposition");
                                    contentType = httpURLConnection.getContentType();
                                    if (httpURLConnection.getURL() != null) {
                                        string2 = httpURLConnection.getURL().toString();
                                    }
                                    if (httpURLConnection != null) {
                                        try {
                                            httpURLConnection.disconnect();
                                            str3 = contentType;
                                        } catch (Exception e12) {
                                            str3 = contentType;
                                        }
                                    } else {
                                        str3 = contentType;
                                    }
                                } catch (Exception e13) {
                                    if (httpURLConnection != null) {
                                        try {
                                            httpURLConnection.disconnect();
                                            str3 = contentType;
                                        } catch (Exception e14) {
                                            str3 = contentType;
                                        }
                                    }
                                    strNomePorContentDisposition = nomePorContentDisposition(headerField);
                                    if (strNomePorContentDisposition.equals("")) {
                                    }
                                    strUltimoSegmentoUtil = ultimoSegmentoUtil(string2);
                                    if (strUltimoSegmentoUtil.equals("")) {
                                    }
                                    strUltimoSegmentoUtil2 = ultimoSegmentoUtil(str);
                                    if (strUltimoSegmentoUtil2.equals("")) {
                                    }
                                    String strLimparNomeArquivo2 = limparNomeArquivo(URLUtil.guessFileName(string2, headerField, str3));
                                    if (strLimparNomeArquivo2.equals("")) {
                                    }
                                } catch (Throwable th5) {
                                    th = th5;
                                    httpURLConnection3 = httpURLConnection;
                                    if (httpURLConnection3 == null) {
                                        throw th;
                                    }
                                    try {
                                        httpURLConnection3.disconnect();
                                        throw th;
                                    } catch (Exception e15) {
                                        throw th;
                                    }
                                }
                            } catch (Exception e16) {
                                httpURLConnection = null;
                            } catch (Throwable th6) {
                                th = th6;
                            }
                        } else {
                            str3 = contentType;
                        }
                        strNomePorContentDisposition = nomePorContentDisposition(headerField);
                        if (strNomePorContentDisposition.equals("") && !nomeGenerico(strNomePorContentDisposition)) {
                            return strNomePorContentDisposition;
                        }
                        strUltimoSegmentoUtil = ultimoSegmentoUtil(string2);
                        if (strUltimoSegmentoUtil.equals("") && !nomeGenerico(strUltimoSegmentoUtil)) {
                            return strUltimoSegmentoUtil;
                        }
                        strUltimoSegmentoUtil2 = ultimoSegmentoUtil(str);
                        if (strUltimoSegmentoUtil2.equals("") && !nomeGenerico(strUltimoSegmentoUtil2)) {
                            return strUltimoSegmentoUtil2;
                        }
                        String strLimparNomeArquivo3 = limparNomeArquivo(URLUtil.guessFileName(string2, headerField, str3));
                        return (!strLimparNomeArquivo3.equals("") || nomeGenerico(strLimparNomeArquivo3)) ? "arquivo.download" : strLimparNomeArquivo3;
                    }
                    String strLimparNomeArquivo4 = limparNomeArquivo(URLUtil.guessFileName(string2, headerField, str3));
                    if (strLimparNomeArquivo4.equals("")) {
                    }
                } catch (Exception e17) {
                }
                contentType = null;
                headerField = null;
                if (headerField != null) {
                    httpURLConnection = (HttpURLConnection) new URL(str).openConnection();
                    httpURLConnection.setInstanceFollowRedirects(true);
                    httpURLConnection.setRequestMethod("GET");
                    httpURLConnection.setConnectTimeout(12000);
                    httpURLConnection.setReadTimeout(12000);
                    httpURLConnection.setUseCaches(false);
                    httpURLConnection.setRequestProperty("User-Agent", "JatoSystem-Download/3.0");
                    httpURLConnection.setRequestProperty("Accept", "*/*");
                    httpURLConnection.setRequestProperty(AppsActivity.Constants.RANGE, "bytes=0-0");
                    httpURLConnection.getResponseCode();
                    headerField = httpURLConnection.getHeaderField("Content-Disposition");
                    contentType = httpURLConnection.getContentType();
                    if (httpURLConnection.getURL() != null) {
                        string2 = httpURLConnection.getURL().toString();
                    }
                    if (httpURLConnection != null) {
                        httpURLConnection.disconnect();
                        str3 = contentType;
                    } else {
                        str3 = contentType;
                    }
                } else {
                    httpURLConnection = (HttpURLConnection) new URL(str).openConnection();
                    httpURLConnection.setInstanceFollowRedirects(true);
                    httpURLConnection.setRequestMethod("GET");
                    httpURLConnection.setConnectTimeout(12000);
                    httpURLConnection.setReadTimeout(12000);
                    httpURLConnection.setUseCaches(false);
                    httpURLConnection.setRequestProperty("User-Agent", "JatoSystem-Download/3.0");
                    httpURLConnection.setRequestProperty("Accept", "*/*");
                    httpURLConnection.setRequestProperty(AppsActivity.Constants.RANGE, "bytes=0-0");
                    httpURLConnection.getResponseCode();
                    headerField = httpURLConnection.getHeaderField("Content-Disposition");
                    contentType = httpURLConnection.getContentType();
                    if (httpURLConnection.getURL() != null) {
                        string2 = httpURLConnection.getURL().toString();
                    }
                    if (httpURLConnection != null) {
                        httpURLConnection.disconnect();
                        str3 = contentType;
                    } else {
                        str3 = contentType;
                    }
                }
                strNomePorContentDisposition = nomePorContentDisposition(headerField);
                if (strNomePorContentDisposition.equals("")) {
                }
                strUltimoSegmentoUtil = ultimoSegmentoUtil(string2);
                if (strUltimoSegmentoUtil.equals("")) {
                }
                strUltimoSegmentoUtil2 = ultimoSegmentoUtil(str);
                if (strUltimoSegmentoUtil2.equals("")) {
                }
            }
        }

        private boolean nomeEhCopia(String str, String str2) {
            if (str == null || str2 == null) {
                return false;
            }
            if (str.equals(str2)) {
                return false;
            }
            int iLastIndexOf = str2.lastIndexOf(46);
            String strSubstring = iLastIndexOf > 0 ? str2.substring(0, iLastIndexOf) : str2;
            String strSubstring2 = iLastIndexOf > 0 ? str2.substring(iLastIndexOf) : "";
            String strQuote = Pattern.quote(strSubstring);
            String strQuote2 = Pattern.quote(strSubstring2);
            return str.matches(new StringBuilder(String.valueOf(strQuote)).append("\\s*\\(\\d+\\)").append(strQuote2).toString()) || str.matches(new StringBuilder(String.valueOf(strQuote)).append("[-_]\\d+").append(strQuote2).toString());
        }

        /* JADX INFO: Access modifiers changed from: private */
        public String mimePorNome(String str) {
            try {
                String strGuessContentTypeFromName = URLConnection.guessContentTypeFromName(str);
                return (strGuessContentTypeFromName == null || strGuessContentTypeFromName.trim().equals("")) ? "application/octet-stream" : strGuessContentTypeFromName;
            } catch (Exception e) {
            }
        }

        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.TutorialActivity$3$MolduraAnimada */
        final class MolduraAnimada extends FrameLayout {
            private ValueAnimator animator;
            private final Paint base;
            private final Paint brilho;
            private final Path caminho;
            private final float densidade;
            private float fase;
            private final Paint linha;
            private final PathMeasure medida;
            private final float raio;
            private final RectF rect;
            private final Path trecho;
            private final Path trechoExtra;

            public MolduraAnimada(Context context, float f) {
                super(context);
                this.base = new Paint(1);
                this.brilho = new Paint(1);
                this.linha = new Paint(1);
                this.rect = new RectF();
                this.caminho = new Path();
                this.trecho = new Path();
                this.trechoExtra = new Path();
                this.medida = new PathMeasure();
                this.fase = 0.0f;
                this.densidade = getResources().getDisplayMetrics().density;
                this.raio = this.densidade * f;
                setWillNotDraw(false);
                setClipChildren(false);
                setClipToPadding(false);
            }

            @Override // android.view.ViewGroup, android.view.View
            protected void dispatchDraw(Canvas canvas) {
                super.dispatchDraw(canvas);
                float width = getWidth();
                float height = getHeight();
                if (width > 0.0f && height > 0.0f) {
                    float f = 2.2f * this.densidade;
                    this.rect.set(f, f, width - f, height - f);
                    this.caminho.reset();
                    this.caminho.addRoundRect(this.rect, this.raio, this.raio, Path.Direction.CW);
                    this.base.setStyle(Paint.Style.STROKE);
                    this.base.setStrokeWidth(1.0f * this.densidade);
                    this.base.setStrokeCap(Paint.Cap.ROUND);
                    this.base.setColor(Color.parseColor("#294B60"));
                    canvas.drawPath(this.caminho, this.base);
                    this.medida.setPath(this.caminho, true);
                    float length = this.medida.getLength();
                    if (length > 0.0f) {
                        float f2 = this.fase * length;
                        float f3 = (0.16f * length) + f2;
                        this.trecho.reset();
                        this.trechoExtra.reset();
                        if (f3 <= length) {
                            this.medida.getSegment(f2, f3, this.trecho, true);
                        } else {
                            this.medida.getSegment(f2, length, this.trecho, true);
                            this.medida.getSegment(0.0f, f3 - length, this.trechoExtra, true);
                            this.trecho.addPath(this.trechoExtra);
                        }
                        this.brilho.setStyle(Paint.Style.STROKE);
                        this.brilho.setStrokeWidth(5.0f * this.densidade);
                        this.brilho.setStrokeCap(Paint.Cap.ROUND);
                        this.brilho.setColor(Color.parseColor("#2A00D8FF"));
                        canvas.drawPath(this.trecho, this.brilho);
                        this.linha.setStyle(Paint.Style.STROKE);
                        this.linha.setStrokeWidth(2.1f * this.densidade);
                        this.linha.setStrokeCap(Paint.Cap.ROUND);
                        this.linha.setShader(new LinearGradient(0.0f, 0.0f, width, height, new int[]{Color.parseColor("#00FFB3"), Color.parseColor("#00D8FF"), -1}, (float[]) null, Shader.TileMode.CLAMP));
                        canvas.drawPath(this.trecho, this.linha);
                        this.linha.setShader(null);
                    }
                }
            }

            public void iniciar() {
                parar();
                this.animator = ValueAnimator.ofFloat(0.0f, 1.0f);
                this.animator.setDuration(15000L);
                this.animator.setRepeatCount(-1);
                this.animator.setRepeatMode(1);
                this.animator.setInterpolator(new LinearInterpolator());
                this.animator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.jatodoshackers.returnsffh4v151.TutorialActivity.3.MolduraAnimada.1
                    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                    public void onAnimationUpdate(ValueAnimator valueAnimator) {
                        MolduraAnimada.this.fase = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                        MolduraAnimada.this.invalidate();
                    }
                });
                this.animator.start();
            }

            public void parar() {
                if (this.animator != null) {
                    try {
                        this.animator.cancel();
                    } catch (Exception e) {
                    }
                    this.animator = null;
                }
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void prepararJanelaCentral(Dialog dialog, float f) {
            Window window = dialog.getWindow();
            if (window != null) {
                window.setBackgroundDrawable(new ColorDrawable(0));
                window.addFlags(2);
                window.setGravity(17);
                WindowManager.LayoutParams attributes = window.getAttributes();
                attributes.width = -1;
                attributes.height = -1;
                attributes.gravity = 17;
                attributes.dimAmount = f;
                window.setAttributes(attributes);
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public TextView criarX(float f) {
            TextView textView = new TextView(TutorialActivity.this);
            textView.setText("×");
            textView.setTextColor(-1);
            textView.setTextSize(25.0f);
            textView.setGravity(17);
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setColor(Color.parseColor("#101D2B"));
            gradientDrawable.setCornerRadius(13.0f * f);
            gradientDrawable.setStroke((int) (1.0f * f), Color.parseColor("#29445B"));
            textView.setBackground(gradientDrawable);
            return textView;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void mostrarDialogFinalDownload(String str, String str2, boolean z, String str3) {
            int[] iArr;
            float f = TutorialActivity.this.getResources().getDisplayMetrics().density;
            int iMin = Math.min(TutorialActivity.this.getResources().getDisplayMetrics().widthPixels - ((int) (36.0f * f)), (int) (370.0f * f));
            final Dialog dialog = new Dialog(TutorialActivity.this);
            dialog.requestWindowFeature(1);
            dialog.setCancelable(true);
            dialog.setCanceledOnTouchOutside(true);
            FrameLayout frameLayout = new FrameLayout(TutorialActivity.this);
            frameLayout.setBackgroundColor(0);
            frameLayout.setPadding((int) (18.0f * f), (int) (18.0f * f), (int) (18.0f * f), (int) (18.0f * f));
            final MolduraAnimada molduraAnimada = new MolduraAnimada(TutorialActivity.this, 22.0f);
            molduraAnimada.setPadding((int) (3.0f * f), (int) (3.0f * f), (int) (3.0f * f), (int) (3.0f * f));
            LinearLayout linearLayout = new LinearLayout(TutorialActivity.this);
            linearLayout.setOrientation(1);
            linearLayout.setGravity(1);
            linearLayout.setPadding((int) (21.0f * f), (int) (18.0f * f), (int) (21.0f * f), (int) (22.0f * f));
            GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{Color.parseColor("#091725"), Color.parseColor("#040A12")});
            gradientDrawable.setCornerRadius(20.0f * f);
            linearLayout.setBackground(gradientDrawable);
            linearLayout.setElevation(16.0f * f);
            LinearLayout linearLayout2 = new LinearLayout(TutorialActivity.this);
            linearLayout2.setOrientation(0);
            linearLayout2.setGravity(16);
            TextView textView = new TextView(TutorialActivity.this);
            textView.setText(z ? "DOWNLOAD FINALIZADO" : "FALHA NO DOWNLOAD");
            textView.setTextColor(Color.parseColor(z ? "#00FFB3" : "#FF5C7A"));
            textView.setTextSize(10.0f);
            textView.setTypeface(Typeface.MONOSPACE, 1);
            linearLayout2.addView(textView, new LinearLayout.LayoutParams(0, -2, 1.0f));
            TextView textViewCriarX = criarX(f);
            linearLayout2.addView(textViewCriarX, new LinearLayout.LayoutParams((int) (42.0f * f), (int) (42.0f * f)));
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.bottomMargin = (int) (17.0f * f);
            linearLayout2.setLayoutParams(layoutParams);
            linearLayout.addView(linearLayout2);
            TextView textView2 = new TextView(TutorialActivity.this);
            textView2.setText(z ? "✓" : "!");
            textView2.setTextSize(30.0f);
            textView2.setTextColor(Color.parseColor(z ? "#03120E" : "#FFFFFF"));
            textView2.setGravity(17);
            textView2.setTypeface(Typeface.DEFAULT, 1);
            GradientDrawable.Orientation orientation = GradientDrawable.Orientation.TL_BR;
            if (z) {
                iArr = new int[]{Color.parseColor("#00FFB3"), Color.parseColor("#00D8FF")};
            } else {
                iArr = new int[]{Color.parseColor("#FF5C7A"), Color.parseColor("#A83352")};
            }
            GradientDrawable gradientDrawable2 = new GradientDrawable(orientation, iArr);
            gradientDrawable2.setShape(1);
            textView2.setBackground(gradientDrawable2);
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams((int) (70.0f * f), (int) (70.0f * f));
            layoutParams2.bottomMargin = (int) (15.0f * f);
            textView2.setLayoutParams(layoutParams2);
            linearLayout.addView(textView2);
            TextView textView3 = new TextView(TutorialActivity.this);
            textView3.setText(z ? "DOWNLOAD CONCLUÍDO" : "DOWNLOAD NÃO CONCLUÍDO");
            textView3.setTextColor(-1);
            textView3.setTextSize(20.0f);
            textView3.setGravity(17);
            textView3.setTypeface(Typeface.DEFAULT, 1);
            linearLayout.addView(textView3);
            TextView textView4 = new TextView(TutorialActivity.this);
            if (z) {
                str3 = "O arquivo foi baixado com sucesso e substituiu a cópia anterior.";
            } else if (str3 == null || str3.trim().equals("")) {
                str3 = "Não foi possível concluir o download.";
            }
            textView4.setText(str3);
            textView4.setTextColor(Color.parseColor("#9DB1C4"));
            textView4.setTextSize(13.0f);
            textView4.setGravity(17);
            textView4.setLineSpacing(0.0f, 1.15f);
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams3.topMargin = (int) (8.0f * f);
            layoutParams3.bottomMargin = (int) (14.0f * f);
            textView4.setLayoutParams(layoutParams3);
            linearLayout.addView(textView4);
            TextView textView5 = new TextView(TutorialActivity.this);
            textView5.setText(str);
            textView5.setTextColor(Color.parseColor("#DCEAF4"));
            textView5.setTextSize(12.0f);
            textView5.setGravity(17);
            textView5.setSingleLine(false);
            linearLayout.addView(textView5);
            if (z) {
                TextView textView6 = new TextView(TutorialActivity.this);
                textView6.setText("DOWNLOAD CRIADO EM:\n" + str2);
                textView6.setTextColor(Color.parseColor("#00FFB3"));
                textView6.setTextSize(11.0f);
                textView6.setGravity(17);
                textView6.setLineSpacing(0.0f, 1.1f);
                textView6.setPadding((int) (10.0f * f), (int) (10.0f * f), (int) (10.0f * f), (int) (10.0f * f));
                GradientDrawable gradientDrawable3 = new GradientDrawable();
                gradientDrawable3.setColor(Color.parseColor("#071C1C"));
                gradientDrawable3.setCornerRadius(12.0f * f);
                gradientDrawable3.setStroke((int) (1.0f * f), Color.parseColor("#246B61"));
                textView6.setBackground(gradientDrawable3);
                LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams4.topMargin = (int) (f * 14.0f);
                textView6.setLayoutParams(layoutParams4);
                linearLayout.addView(textView6);
            }
            molduraAnimada.addView(linearLayout, new FrameLayout.LayoutParams(-1, -2));
            frameLayout.addView(molduraAnimada, new FrameLayout.LayoutParams(iMin, -2, 17));
            dialog.setContentView(frameLayout);
            frameLayout.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.TutorialActivity.3.4
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    dialog.dismiss();
                }
            });
            molduraAnimada.setClickable(true);
            molduraAnimada.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.TutorialActivity.3.5
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                }
            });
            textViewCriarX.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.TutorialActivity.3.6
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    dialog.dismiss();
                }
            });
            dialog.setOnShowListener(new DialogInterface.OnShowListener() { // from class: com.jatodoshackers.returnsffh4v151.TutorialActivity.3.7
                @Override // android.content.DialogInterface.OnShowListener
                public void onShow(DialogInterface dialogInterface) {
                    molduraAnimada.iniciar();
                }
            });
            dialog.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: com.jatodoshackers.returnsffh4v151.TutorialActivity.3.8
                @Override // android.content.DialogInterface.OnDismissListener
                public void onDismiss(DialogInterface dialogInterface) {
                    molduraAnimada.parar();
                }
            });
            dialog.show();
            prepararJanelaCentral(dialog, 0.84f);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public Uri prepararDestinoMediaStore(String str, String str2) throws Exception {
            Cursor cursor;
            Uri uri;
            ContentResolver contentResolver = TutorialActivity.this.getContentResolver();
            Uri uri2 = MediaStore.Downloads.EXTERNAL_CONTENT_URI;
            String str3 = String.valueOf(Environment.DIRECTORY_DOWNLOADS) + "/JatoDesban/";
            ArrayList arrayList = new ArrayList();
            try {
                Cursor cursorQuery = contentResolver.query(uri2, new String[]{"_id", "_display_name", "relative_path"}, "relative_path=?", new String[]{str3}, null);
                if (cursorQuery != null) {
                    try {
                        int columnIndexOrThrow = cursorQuery.getColumnIndexOrThrow("_id");
                        int columnIndexOrThrow2 = cursorQuery.getColumnIndexOrThrow("_display_name");
                        uri = null;
                        while (cursorQuery.moveToNext()) {
                            long j = cursorQuery.getLong(columnIndexOrThrow);
                            String string = cursorQuery.getString(columnIndexOrThrow2);
                            Uri uriWithAppendedId = ContentUris.withAppendedId(uri2, j);
                            if (str.equals(string)) {
                                if (uri == null) {
                                    uri = uriWithAppendedId;
                                } else {
                                    arrayList.add(uriWithAppendedId);
                                }
                            } else if (nomeEhCopia(string, str)) {
                                arrayList.add(uriWithAppendedId);
                            }
                        }
                    } catch (Throwable th) {
                        th = th;
                        cursor = cursorQuery;
                        if (cursor != null) {
                            try {
                                cursor.close();
                            } catch (Exception e) {
                            }
                        }
                        throw th;
                    }
                } else {
                    uri = null;
                }
                if (cursorQuery != null) {
                    try {
                        cursorQuery.close();
                    } catch (Exception e2) {
                    }
                }
                Iterator it = arrayList.iterator();
                while (it.hasNext()) {
                    try {
                        contentResolver.delete((Uri) it.next(), null, null);
                    } catch (Exception e3) {
                    }
                }
                if (uri != null) {
                    ContentValues contentValues = new ContentValues();
                    contentValues.put("is_pending", (Integer) 1);
                    try {
                        contentResolver.update(uri, contentValues, null, null);
                    } catch (Exception e4) {
                    }
                    return uri;
                }
                ContentValues contentValues2 = new ContentValues();
                contentValues2.put("_display_name", str);
                contentValues2.put("mime_type", str2);
                contentValues2.put("relative_path", str3);
                contentValues2.put("is_pending", (Integer) 1);
                Uri uriInsert = contentResolver.insert(uri2, contentValues2);
                if (uriInsert == null) {
                    throw new IOException("Não foi possível criar o arquivo em Download/JatoDesban.");
                }
                return uriInsert;
            } catch (Throwable th2) {
                th = th2;
                cursor = null;
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public File prepararDestinoLegado(String str) throws Exception {
            File file = new File(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS), "JatoDesban");
            if (!file.exists() && !file.mkdirs()) {
                throw new IOException("Não foi possível criar a pasta JatoDesban.");
            }
            File[] fileArrListFiles = file.listFiles();
            if (fileArrListFiles != null) {
                for (File file2 : fileArrListFiles) {
                    if (file2 != null && nomeEhCopia(file2.getName(), str)) {
                        try {
                            file2.delete();
                        } catch (Exception e) {
                        }
                    }
                }
            }
            return new File(file, str);
        }

        @JavascriptInterface
        public void baixarArquivo(String str, String str2, String str3) {
            String strTrim = str == null ? "" : str.trim();
            if (strTrim.equals("") || (!strTrim.startsWith("http://") && !strTrim.startsWith("https://"))) {
                TutorialActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.TutorialActivity.3.9
                    @Override // java.lang.Runnable
                    public void run() {
                        AlertDialog alertDialogCreate = new AlertDialog.Builder(TutorialActivity.this).setTitle("DOWNLOAD INDISPONÍVEL").setMessage("O link de download ainda não foi configurado no GitHub.").setPositiveButton("FECHAR", (DialogInterface.OnClickListener) null).create();
                        alertDialogCreate.setCancelable(true);
                        alertDialogCreate.setCanceledOnTouchOutside(true);
                        alertDialogCreate.show();
                    }
                });
            } else {
                TutorialActivity.this.runOnUiThread(new AnonymousClass10(strTrim, str3));
            }
        }

        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.TutorialActivity$3$10, reason: invalid class name */
        class AnonymousClass10 implements Runnable {
            private final /* synthetic */ String val$nomeOnline;
            private final /* synthetic */ String val$urlDownload;

            AnonymousClass10(String str, String str2) {
                this.val$urlDownload = str;
                this.val$nomeOnline = str2;
            }

            @Override // java.lang.Runnable
            public void run() {
                if (!AnonymousClass3.this.downloadEmAndamento) {
                    AnonymousClass3.this.downloadEmAndamento = true;
                    AnonymousClass3.this.downloadSessao++;
                    final int i = AnonymousClass3.this.downloadSessao;
                    float f = TutorialActivity.this.getResources().getDisplayMetrics().density;
                    int iMin = Math.min(TutorialActivity.this.getResources().getDisplayMetrics().widthPixels - ((int) (36.0f * f)), (int) (370.0f * f));
                    final Dialog dialog = new Dialog(TutorialActivity.this);
                    dialog.requestWindowFeature(1);
                    dialog.setCancelable(true);
                    dialog.setCanceledOnTouchOutside(true);
                    AnonymousClass3.this.dialogDownloadAtivo = dialog;
                    FrameLayout frameLayout = new FrameLayout(TutorialActivity.this);
                    frameLayout.setBackgroundColor(0);
                    frameLayout.setPadding((int) (18.0f * f), (int) (18.0f * f), (int) (18.0f * f), (int) (18.0f * f));
                    final MolduraAnimada molduraAnimada = AnonymousClass3.this.new MolduraAnimada(TutorialActivity.this, 22.0f);
                    molduraAnimada.setPadding((int) (3.0f * f), (int) (3.0f * f), (int) (3.0f * f), (int) (3.0f * f));
                    LinearLayout linearLayout = new LinearLayout(TutorialActivity.this);
                    linearLayout.setOrientation(1);
                    linearLayout.setGravity(1);
                    linearLayout.setPadding((int) (21.0f * f), (int) (17.0f * f), (int) (21.0f * f), (int) (22.0f * f));
                    GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{Color.parseColor("#091725"), Color.parseColor("#040A12")});
                    gradientDrawable.setCornerRadius(20.0f * f);
                    linearLayout.setBackground(gradientDrawable);
                    linearLayout.setElevation(16.0f * f);
                    LinearLayout linearLayout2 = new LinearLayout(TutorialActivity.this);
                    linearLayout2.setOrientation(0);
                    linearLayout2.setGravity(16);
                    TextView textView = new TextView(TutorialActivity.this);
                    textView.setText("DOWNLOAD DIRETO");
                    textView.setTextColor(Color.parseColor("#00FFB3"));
                    textView.setTextSize(10.0f);
                    textView.setTypeface(Typeface.MONOSPACE, 1);
                    linearLayout2.addView(textView, new LinearLayout.LayoutParams(0, -2, 1.0f));
                    TextView textViewCriarX = AnonymousClass3.this.criarX(f);
                    linearLayout2.addView(textViewCriarX, new LinearLayout.LayoutParams((int) (42.0f * f), (int) (42.0f * f)));
                    LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams.bottomMargin = (int) (14.0f * f);
                    linearLayout2.setLayoutParams(layoutParams);
                    linearLayout.addView(linearLayout2);
                    TextView textView2 = new TextView(TutorialActivity.this);
                    textView2.setText("↓");
                    textView2.setTextSize(32.0f);
                    textView2.setTextColor(Color.parseColor("#03120E"));
                    textView2.setGravity(17);
                    textView2.setTypeface(Typeface.DEFAULT, 1);
                    GradientDrawable gradientDrawable2 = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{Color.parseColor("#00FFB3"), Color.parseColor("#00D8FF")});
                    gradientDrawable2.setShape(1);
                    textView2.setBackground(gradientDrawable2);
                    LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams((int) (68.0f * f), (int) (68.0f * f));
                    layoutParams2.bottomMargin = (int) (14.0f * f);
                    textView2.setLayoutParams(layoutParams2);
                    linearLayout.addView(textView2);
                    final TextView textView3 = new TextView(TutorialActivity.this);
                    textView3.setText("PREPARANDO DOWNLOAD");
                    textView3.setTextColor(-1);
                    textView3.setTextSize(20.0f);
                    textView3.setGravity(17);
                    textView3.setTypeface(Typeface.DEFAULT, 1);
                    linearLayout.addView(textView3);
                    final TextView textView4 = new TextView(TutorialActivity.this);
                    textView4.setText("Detectando nome original do arquivo...");
                    textView4.setTextColor(Color.parseColor("#DCEAF4"));
                    textView4.setTextSize(12.0f);
                    textView4.setGravity(17);
                    textView4.setSingleLine(false);
                    LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams3.topMargin = (int) (7.0f * f);
                    layoutParams3.bottomMargin = (int) (14.0f * f);
                    textView4.setLayoutParams(layoutParams3);
                    linearLayout.addView(textView4);
                    final TextView textView5 = new TextView(TutorialActivity.this);
                    textView5.setText("Destino:\n/Download/JatoDesban/");
                    textView5.setTextColor(Color.parseColor("#7FD9EE"));
                    textView5.setTextSize(11.0f);
                    textView5.setGravity(17);
                    textView5.setPadding((int) (10.0f * f), (int) (9.0f * f), (int) (10.0f * f), (int) (9.0f * f));
                    GradientDrawable gradientDrawable3 = new GradientDrawable();
                    gradientDrawable3.setColor(Color.parseColor("#071622"));
                    gradientDrawable3.setCornerRadius(12.0f * f);
                    gradientDrawable3.setStroke((int) (1.0f * f), Color.parseColor("#163D50"));
                    textView5.setBackground(gradientDrawable3);
                    LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams4.bottomMargin = (int) (16.0f * f);
                    textView5.setLayoutParams(layoutParams4);
                    linearLayout.addView(textView5);
                    final ProgressBar progressBar = new ProgressBar(TutorialActivity.this, null, android.R.attr.progressBarStyleHorizontal);
                    progressBar.setMax(1000);
                    progressBar.setProgress(0);
                    progressBar.setIndeterminate(true);
                    try {
                        progressBar.getIndeterminateDrawable().setColorFilter(Color.parseColor("#00FFB3"), PorterDuff.Mode.SRC_IN);
                        progressBar.getProgressDrawable().setColorFilter(Color.parseColor("#00FFB3"), PorterDuff.Mode.SRC_IN);
                    } catch (Exception e) {
                    }
                    LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, (int) (8.0f * f));
                    layoutParams5.bottomMargin = (int) (10.0f * f);
                    progressBar.setLayoutParams(layoutParams5);
                    linearLayout.addView(progressBar);
                    final TextView textView6 = new TextView(TutorialActivity.this);
                    textView6.setText("...");
                    textView6.setTextColor(Color.parseColor("#00FFB3"));
                    textView6.setTextSize(22.0f);
                    textView6.setGravity(17);
                    textView6.setTypeface(Typeface.MONOSPACE, 1);
                    linearLayout.addView(textView6);
                    final TextView textView7 = new TextView(TutorialActivity.this);
                    textView7.setText("Lendo informações do arquivo no servidor...");
                    textView7.setTextColor(Color.parseColor("#8FA5BA"));
                    textView7.setTextSize(11.0f);
                    textView7.setGravity(17);
                    LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams6.topMargin = (int) (f * 4.0f);
                    textView7.setLayoutParams(layoutParams6);
                    linearLayout.addView(textView7);
                    molduraAnimada.addView(linearLayout, new FrameLayout.LayoutParams(-1, -2));
                    frameLayout.addView(molduraAnimada, new FrameLayout.LayoutParams(iMin, -2, 17));
                    dialog.setContentView(frameLayout);
                    frameLayout.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.TutorialActivity.3.10.1
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            dialog.dismiss();
                        }
                    });
                    molduraAnimada.setClickable(true);
                    molduraAnimada.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.TutorialActivity.3.10.2
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                        }
                    });
                    textViewCriarX.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.TutorialActivity.3.10.3
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            dialog.dismiss();
                        }
                    });
                    dialog.setOnShowListener(new DialogInterface.OnShowListener() { // from class: com.jatodoshackers.returnsffh4v151.TutorialActivity.3.10.4
                        @Override // android.content.DialogInterface.OnShowListener
                        public void onShow(DialogInterface dialogInterface) {
                            molduraAnimada.iniciar();
                        }
                    });
                    dialog.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: com.jatodoshackers.returnsffh4v151.TutorialActivity.3.10.5
                        @Override // android.content.DialogInterface.OnDismissListener
                        public void onDismiss(DialogInterface dialogInterface) {
                            molduraAnimada.parar();
                        }
                    });
                    dialog.show();
                    AnonymousClass3.this.prepararJanelaCentral(dialog, 0.84f);
                    final Handler handler = new Handler(Looper.getMainLooper());
                    AnonymousClass3 anonymousClass3 = AnonymousClass3.this;
                    final String str = this.val$urlDownload;
                    final String str2 = this.val$nomeOnline;
                    anonymousClass3.threadDownloadAtiva = new Thread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.TutorialActivity.3.10.6
                        /* JADX WARN: Code duplicated, block: B:181:0x02ce A[EXC_TOP_SPLITTER, SYNTHETIC] */
                        /* JADX WARN: Code duplicated, block: B:183:0x02c9 A[EXC_TOP_SPLITTER, SYNTHETIC] */
                        /* JADX WARN: Code duplicated, block: B:185:0x02b8 A[EXC_TOP_SPLITTER, SYNTHETIC] */
                        /* JADX WARN: Code duplicated, block: B:187:0x02b3 A[EXC_TOP_SPLITTER, SYNTHETIC] */
                        /* JADX WARN: Code duplicated, block: B:193:0x02d3 A[EXC_TOP_SPLITTER, SYNTHETIC] */
                        /* JADX WARN: Code duplicated, block: B:195:0x00f0 A[EXC_TOP_SPLITTER, SYNTHETIC] */
                        /* JADX WARN: Code duplicated, block: B:206:0x00fa A[EXC_TOP_SPLITTER, SYNTHETIC] */
                        /* JADX WARN: Code duplicated, block: B:208:0x00f5 A[EXC_TOP_SPLITTER, SYNTHETIC] */
                        /* JADX WARN: Code duplicated, block: B:217:0x02bd A[EXC_TOP_SPLITTER, SYNTHETIC] */
                        /* JADX WARN: Code duplicated, block: B:237:? A[Catch: all -> 0x0100, SYNTHETIC, TRY_ENTER, TRY_LEAVE, TryCatch #22 {all -> 0x0100, blocks: (B:9:0x002b, B:11:0x0030, B:13:0x0035, B:14:0x0038, B:75:0x01f3, B:77:0x01f8, B:35:0x00fd, B:79:0x01fd, B:30:0x00f0, B:32:0x00f5, B:34:0x00fa, B:116:0x02c9, B:118:0x02ce, B:120:0x02d3, B:121:0x02d6, B:105:0x02b3, B:107:0x02b8, B:109:0x02bd), top: B:210:0x0017 }] */
                        @Override // java.lang.Runnable
                        public void run() {
                            final String str3;
                            boolean z;
                            Uri uri;
                            HttpURLConnection httpURLConnection;
                            OutputStream bufferedOutputStream;
                            BufferedInputStream bufferedInputStream;
                            Throwable th;
                            OutputStream fileOutputStream;
                            boolean z2;
                            Uri uri2;
                            synchronized (AnonymousClass3.this.travaDownload) {
                                BufferedInputStream bufferedInputStream2 = null;
                                OutputStream outputStream = null;
                                HttpURLConnection httpURLConnection2 = null;
                                final String strLimparNomeArquivo = "arquivo.download";
                                final String str4 = "/Download/JatoDesban/arquivo.download";
                                try {
                                    try {
                                        try {
                                            if (i != AnonymousClass3.this.downloadSessao) {
                                                if (0 != 0) {
                                                    try {
                                                        bufferedInputStream2.close();
                                                    } catch (Exception e2) {
                                                    }
                                                }
                                                if (0 != 0) {
                                                    try {
                                                        outputStream.close();
                                                    } catch (Exception e3) {
                                                    }
                                                }
                                                if (0 != 0) {
                                                    try {
                                                        httpURLConnection2.disconnect();
                                                    } catch (Exception e4) {
                                                    }
                                                }
                                                return;
                                            }
                                            strLimparNomeArquivo = AnonymousClass3.this.limparNomeArquivo(AnonymousClass3.this.detectarNomeRemoto(str, str2));
                                            if (strLimparNomeArquivo.equals("")) {
                                                strLimparNomeArquivo = "arquivo.download";
                                            }
                                            str4 = "/Download/JatoDesban/" + strLimparNomeArquivo;
                                            Handler handler2 = handler;
                                            final TextView textView8 = textView4;
                                            final TextView textView9 = textView5;
                                            final TextView textView10 = textView3;
                                            final TextView textView11 = textView7;
                                            handler2.post(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.TutorialActivity.3.10.6.1
                                                @Override // java.lang.Runnable
                                                public void run() {
                                                    textView8.setText(strLimparNomeArquivo);
                                                    textView9.setText("Será salvo em:\n" + str4);
                                                    textView10.setText("BAIXANDO ARQUIVO");
                                                    textView11.setText("Conectando ao servidor...");
                                                }
                                            });
                                            httpURLConnection = (HttpURLConnection) new URL(str).openConnection();
                                            try {
                                                try {
                                                    httpURLConnection.setInstanceFollowRedirects(true);
                                                    httpURLConnection.setConnectTimeout(20000);
                                                    httpURLConnection.setReadTimeout(35000);
                                                    httpURLConnection.setUseCaches(false);
                                                    httpURLConnection.setRequestProperty("User-Agent", "JatoSystem-Download/3.0");
                                                    httpURLConnection.setRequestProperty("Accept", "*/*");
                                                    httpURLConnection.connect();
                                                    int responseCode = httpURLConnection.getResponseCode();
                                                    if (responseCode < 200 || responseCode >= 300) {
                                                        throw new IOException("Servidor respondeu HTTP " + responseCode + ".");
                                                    }
                                                    final long contentLengthLong = -1;
                                                    try {
                                                        contentLengthLong = Build.VERSION.SDK_INT >= 24 ? httpURLConnection.getContentLengthLong() : httpURLConnection.getContentLength();
                                                    } catch (Exception e5) {
                                                    }
                                                    String contentType = httpURLConnection.getContentType();
                                                    if (contentType == null || contentType.trim().equals("")) {
                                                        contentType = AnonymousClass3.this.mimePorNome(strLimparNomeArquivo);
                                                    }
                                                    if (Build.VERSION.SDK_INT >= 29) {
                                                        Uri uriPrepararDestinoMediaStore = AnonymousClass3.this.prepararDestinoMediaStore(strLimparNomeArquivo, contentType);
                                                        z = true;
                                                        try {
                                                            bufferedOutputStream = TutorialActivity.this.getContentResolver().openOutputStream(uriPrepararDestinoMediaStore, "w");
                                                            if (bufferedOutputStream == null) {
                                                                try {
                                                                    throw new IOException("Não foi possível sobrescrever o arquivo existente.");
                                                                } catch (InterruptedIOException e6) {
                                                                    bufferedInputStream = null;
                                                                } catch (Exception e7) {
                                                                    e = e7;
                                                                    str3 = strLimparNomeArquivo;
                                                                    httpURLConnection2 = httpURLConnection;
                                                                    outputStream = bufferedOutputStream;
                                                                    uri = uriPrepararDestinoMediaStore;
                                                                    if (Build.VERSION.SDK_INT >= 29 && uri != null && z) {
                                                                        try {
                                                                            ContentValues contentValues = new ContentValues();
                                                                            contentValues.put("is_pending", (Integer) 0);
                                                                            TutorialActivity.this.getContentResolver().update(uri, contentValues, null, null);
                                                                        } catch (Exception e8) {
                                                                        }
                                                                    }
                                                                    Handler handler3 = handler;
                                                                    final int i2 = i;
                                                                    final Dialog dialog2 = dialog;
                                                                    handler3.post(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.TutorialActivity.3.10.6.4
                                                                        @Override // java.lang.Runnable
                                                                        public void run() {
                                                                            String message;
                                                                            if (i2 == AnonymousClass3.this.downloadSessao) {
                                                                                AnonymousClass3.this.downloadEmAndamento = false;
                                                                                AnonymousClass3.this.threadDownloadAtiva = null;
                                                                                try {
                                                                                    if (dialog2.isShowing()) {
                                                                                        dialog2.dismiss();
                                                                                    }
                                                                                } catch (Exception e9) {
                                                                                }
                                                                                AnonymousClass3.this.dialogDownloadAtivo = null;
                                                                                AnonymousClass3 anonymousClass4 = AnonymousClass3.this;
                                                                                String str5 = str3;
                                                                                String str6 = str4;
                                                                                if (e.getMessage() == null) {
                                                                                    message = "Não foi possível concluir o download.";
                                                                                } else {
                                                                                    message = e.getMessage();
                                                                                }
                                                                                anonymousClass4.mostrarDialogFinalDownload(str5, str6, false, message);
                                                                            }
                                                                        }
                                                                    });
                                                                    if (bufferedInputStream2 != null) {
                                                                        try {
                                                                            bufferedInputStream2.close();
                                                                        } catch (Exception e9) {
                                                                        }
                                                                    }
                                                                    if (outputStream != null) {
                                                                        try {
                                                                            outputStream.close();
                                                                        } catch (Exception e10) {
                                                                        }
                                                                    }
                                                                    if (httpURLConnection2 != null) {
                                                                        try {
                                                                            httpURLConnection2.disconnect();
                                                                        } catch (Exception e11) {
                                                                        }
                                                                    }
                                                                } catch (Throwable th2) {
                                                                    th = th2;
                                                                    httpURLConnection2 = httpURLConnection;
                                                                    outputStream = bufferedOutputStream;
                                                                    if (bufferedInputStream2 != null) {
                                                                        try {
                                                                            bufferedInputStream2.close();
                                                                        } catch (Exception e12) {
                                                                        }
                                                                    }
                                                                    if (outputStream != null) {
                                                                        try {
                                                                            outputStream.close();
                                                                        } catch (Exception e13) {
                                                                        }
                                                                    }
                                                                    if (httpURLConnection2 != null) {
                                                                        throw th;
                                                                    }
                                                                    try {
                                                                        httpURLConnection2.disconnect();
                                                                        throw th;
                                                                    } catch (Exception e14) {
                                                                        throw th;
                                                                    }
                                                                }
                                                            } else {
                                                                fileOutputStream = bufferedOutputStream;
                                                                z2 = true;
                                                                uri2 = uriPrepararDestinoMediaStore;
                                                            }
                                                        } catch (Exception e15) {
                                                            e = e15;
                                                            str3 = strLimparNomeArquivo;
                                                            httpURLConnection2 = httpURLConnection;
                                                            uri = uriPrepararDestinoMediaStore;
                                                        }
                                                    } else {
                                                        fileOutputStream = new FileOutputStream(AnonymousClass3.this.prepararDestinoLegado(strLimparNomeArquivo), false);
                                                        z2 = false;
                                                        uri2 = null;
                                                    }
                                                    try {
                                                        BufferedInputStream bufferedInputStream3 = new BufferedInputStream(httpURLConnection.getInputStream());
                                                        try {
                                                            bufferedOutputStream = new BufferedOutputStream(fileOutputStream);
                                                            try {
                                                                byte[] bArr = new byte[65536];
                                                                final long j = 0;
                                                                long j2 = 0;
                                                                while (true) {
                                                                    int i3 = bufferedInputStream3.read(bArr);
                                                                    if (i3 == -1) {
                                                                        bufferedOutputStream.flush();
                                                                        if (Build.VERSION.SDK_INT >= 29 && uri2 != null) {
                                                                            ContentValues contentValues2 = new ContentValues();
                                                                            contentValues2.put("is_pending", (Integer) 0);
                                                                            TutorialActivity.this.getContentResolver().update(uri2, contentValues2, null, null);
                                                                        }
                                                                        Handler handler4 = handler;
                                                                        final int i4 = i;
                                                                        final ProgressBar progressBar2 = progressBar;
                                                                        final TextView textView12 = textView6;
                                                                        final Dialog dialog3 = dialog;
                                                                        final String str5 = strLimparNomeArquivo;
                                                                        handler4.post(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.TutorialActivity.3.10.6.3
                                                                            @Override // java.lang.Runnable
                                                                            public void run() {
                                                                                if (i4 == AnonymousClass3.this.downloadSessao) {
                                                                                    AnonymousClass3.this.downloadEmAndamento = false;
                                                                                    AnonymousClass3.this.threadDownloadAtiva = null;
                                                                                    progressBar2.setIndeterminate(false);
                                                                                    progressBar2.setProgress(1000);
                                                                                    textView12.setText("100%");
                                                                                    try {
                                                                                        if (dialog3.isShowing()) {
                                                                                            dialog3.dismiss();
                                                                                        }
                                                                                    } catch (Exception e16) {
                                                                                    }
                                                                                    AnonymousClass3.this.dialogDownloadAtivo = null;
                                                                                    AnonymousClass3.this.mostrarDialogFinalDownload(str5, str4, true, "");
                                                                                }
                                                                            }
                                                                        });
                                                                        if (bufferedInputStream3 != null) {
                                                                            try {
                                                                                bufferedInputStream3.close();
                                                                            } catch (Exception e16) {
                                                                            }
                                                                        }
                                                                        if (bufferedOutputStream != null) {
                                                                            try {
                                                                                bufferedOutputStream.close();
                                                                            } catch (Exception e17) {
                                                                            }
                                                                        }
                                                                        if (httpURLConnection == null) {
                                                                            break;
                                                                        }
                                                                        try {
                                                                            httpURLConnection.disconnect();
                                                                            break;
                                                                        } catch (Exception e18) {
                                                                            break;
                                                                        }
                                                                    }
                                                                    if (i != AnonymousClass3.this.downloadSessao || Thread.currentThread().isInterrupted()) {
                                                                        throw new InterruptedIOException("Download substituído.");
                                                                    }
                                                                    bufferedOutputStream.write(bArr, 0, i3);
                                                                    j += (long) i3;
                                                                    long jUptimeMillis = SystemClock.uptimeMillis();
                                                                    if (jUptimeMillis - j2 >= 140) {
                                                                        Handler handler5 = handler;
                                                                        final int i5 = i;
                                                                        final ProgressBar progressBar3 = progressBar;
                                                                        final TextView textView13 = textView6;
                                                                        final TextView textView14 = textView7;
                                                                        handler5.post(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.TutorialActivity.3.10.6.2
                                                                            @Override // java.lang.Runnable
                                                                            public void run() {
                                                                                String str6;
                                                                                if (i5 == AnonymousClass3.this.downloadSessao) {
                                                                                    if (contentLengthLong > 0) {
                                                                                        int iMin2 = (int) Math.min(1000L, (j * 1000) / contentLengthLong);
                                                                                        progressBar3.setIndeterminate(false);
                                                                                        progressBar3.setProgress(iMin2);
                                                                                        textView13.setText(String.valueOf(iMin2 / 10) + "%");
                                                                                    } else {
                                                                                        progressBar3.setIndeterminate(true);
                                                                                        textView13.setText("...");
                                                                                    }
                                                                                    TextView textView15 = textView14;
                                                                                    StringBuilder sb = new StringBuilder(String.valueOf(Formatter.formatFileSize(TutorialActivity.this, j)));
                                                                                    if (contentLengthLong > 0) {
                                                                                        str6 = " / " + Formatter.formatFileSize(TutorialActivity.this, contentLengthLong);
                                                                                    } else {
                                                                                        str6 = "";
                                                                                    }
                                                                                    textView15.setText(sb.append(str6).toString());
                                                                                }
                                                                            }
                                                                        });
                                                                        j2 = jUptimeMillis;
                                                                    }
                                                                }
                                                            } catch (InterruptedIOException e19) {
                                                                bufferedInputStream = bufferedInputStream3;
                                                                if (bufferedInputStream != null) {
                                                                    try {
                                                                        bufferedInputStream.close();
                                                                    } catch (Exception e20) {
                                                                    }
                                                                }
                                                                if (bufferedOutputStream != null) {
                                                                    try {
                                                                        bufferedOutputStream.close();
                                                                    } catch (Exception e21) {
                                                                    }
                                                                }
                                                                if (httpURLConnection != null) {
                                                                    try {
                                                                        httpURLConnection.disconnect();
                                                                    } catch (Exception e22) {
                                                                    }
                                                                }
                                                            } catch (Exception e23) {
                                                                e = e23;
                                                                str3 = strLimparNomeArquivo;
                                                                httpURLConnection2 = httpURLConnection;
                                                                outputStream = bufferedOutputStream;
                                                                bufferedInputStream2 = bufferedInputStream3;
                                                                z = z2;
                                                                uri = uri2;
                                                                if (Build.VERSION.SDK_INT >= 29) {
                                                                    ContentValues contentValues3 = new ContentValues();
                                                                    contentValues3.put("is_pending", (Integer) 0);
                                                                    TutorialActivity.this.getContentResolver().update(uri, contentValues3, null, null);
                                                                }
                                                                Handler handler6 = handler;
                                                                final int i6 = i;
                                                                final Dialog dialog4 = dialog;
                                                                handler6.post(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.TutorialActivity.3.10.6.4
                                                                    @Override // java.lang.Runnable
                                                                    public void run() {
                                                                        String message;
                                                                        if (i6 == AnonymousClass3.this.downloadSessao) {
                                                                            AnonymousClass3.this.downloadEmAndamento = false;
                                                                            AnonymousClass3.this.threadDownloadAtiva = null;
                                                                            try {
                                                                                if (dialog4.isShowing()) {
                                                                                    dialog4.dismiss();
                                                                                }
                                                                            } catch (Exception e24) {
                                                                            }
                                                                            AnonymousClass3.this.dialogDownloadAtivo = null;
                                                                            AnonymousClass3 anonymousClass4 = AnonymousClass3.this;
                                                                            String str6 = str3;
                                                                            String str7 = str4;
                                                                            if (e.getMessage() == null) {
                                                                                message = "Não foi possível concluir o download.";
                                                                            } else {
                                                                                message = e.getMessage();
                                                                            }
                                                                            anonymousClass4.mostrarDialogFinalDownload(str6, str7, false, message);
                                                                        }
                                                                    }
                                                                });
                                                                if (bufferedInputStream2 != null) {
                                                                    bufferedInputStream2.close();
                                                                }
                                                                if (outputStream != null) {
                                                                    outputStream.close();
                                                                }
                                                                if (httpURLConnection2 != null) {
                                                                    httpURLConnection2.disconnect();
                                                                }
                                                            } catch (Throwable th3) {
                                                                th = th3;
                                                                httpURLConnection2 = httpURLConnection;
                                                                outputStream = bufferedOutputStream;
                                                                bufferedInputStream2 = bufferedInputStream3;
                                                                if (bufferedInputStream2 != null) {
                                                                    bufferedInputStream2.close();
                                                                }
                                                                if (outputStream != null) {
                                                                    outputStream.close();
                                                                }
                                                                if (httpURLConnection2 != null) {
                                                                    throw th;
                                                                }
                                                                httpURLConnection2.disconnect();
                                                                throw th;
                                                            }
                                                        } catch (InterruptedIOException e24) {
                                                            bufferedOutputStream = fileOutputStream;
                                                            bufferedInputStream = bufferedInputStream3;
                                                        } catch (Exception e25) {
                                                            e = e25;
                                                            str3 = strLimparNomeArquivo;
                                                            httpURLConnection2 = httpURLConnection;
                                                            outputStream = fileOutputStream;
                                                            bufferedInputStream2 = bufferedInputStream3;
                                                            z = z2;
                                                            uri = uri2;
                                                        } catch (Throwable th4) {
                                                            th = th4;
                                                            httpURLConnection2 = httpURLConnection;
                                                            outputStream = fileOutputStream;
                                                            bufferedInputStream2 = bufferedInputStream3;
                                                        }
                                                    } catch (InterruptedIOException e26) {
                                                        bufferedOutputStream = fileOutputStream;
                                                        bufferedInputStream = null;
                                                    } catch (Exception e27) {
                                                        e = e27;
                                                        str3 = strLimparNomeArquivo;
                                                        httpURLConnection2 = httpURLConnection;
                                                        outputStream = fileOutputStream;
                                                        z = z2;
                                                        uri = uri2;
                                                    } catch (Throwable th5) {
                                                        th = th5;
                                                        httpURLConnection2 = httpURLConnection;
                                                        outputStream = fileOutputStream;
                                                    }
                                                } catch (Exception e28) {
                                                    e = e28;
                                                    str3 = strLimparNomeArquivo;
                                                    httpURLConnection2 = httpURLConnection;
                                                    z = false;
                                                    uri = null;
                                                }
                                            } catch (InterruptedIOException e29) {
                                                bufferedOutputStream = null;
                                                bufferedInputStream = null;
                                            } catch (Throwable th6) {
                                                th = th6;
                                                httpURLConnection2 = httpURLConnection;
                                            }
                                        } catch (Throwable th7) {
                                            throw th7;
                                        }
                                    } catch (Throwable th8) {
                                        th = th8;
                                    }
                                } catch (InterruptedIOException e30) {
                                    httpURLConnection = null;
                                    bufferedOutputStream = null;
                                    bufferedInputStream = null;
                                } catch (Exception e31) {
                                    e = e31;
                                    str3 = strLimparNomeArquivo;
                                    z = false;
                                    uri = null;
                                }
                                if (bufferedInputStream != null) {
                                    bufferedInputStream.close();
                                }
                                if (bufferedOutputStream != null) {
                                    bufferedOutputStream.close();
                                }
                                if (httpURLConnection != null) {
                                    httpURLConnection.disconnect();
                                }
                            }
                        }
                    });
                    AnonymousClass3.this.threadDownloadAtiva.start();
                    return;
                }
                if (AnonymousClass3.this.dialogDownloadAtivo != null) {
                    try {
                        if (!AnonymousClass3.this.dialogDownloadAtivo.isShowing()) {
                            AnonymousClass3.this.dialogDownloadAtivo.show();
                            AnonymousClass3.this.prepararJanelaCentral(AnonymousClass3.this.dialogDownloadAtivo, 0.84f);
                        }
                    } catch (Exception e2) {
                    }
                }
                Toast.makeText(TutorialActivity.this, "Este arquivo já está sendo baixado.", 0).show();
            }
        }

        @JavascriptInterface
        public void entrarPlayer() {
            TutorialActivity tutorialActivity = TutorialActivity.this;
            final boolean[] zArr = this.val$playerEmTelaCheia;
            tutorialActivity.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.TutorialActivity.3.11
                @Override // java.lang.Runnable
                public void run() {
                    zArr[0] = true;
                    TutorialActivity.this.getWindow().addFlags(1024);
                    TutorialActivity.this.getWindow().getDecorView().setSystemUiVisibility(5894);
                }
            });
        }

        @JavascriptInterface
        public void sairPlayer() {
            TutorialActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.TutorialActivity.3.12
                @Override // java.lang.Runnable
                public void run() {
                    AnonymousClass3.this.restaurarBarras();
                }
            });
        }
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.TutorialActivity$5, reason: invalid class name */
    class AnonymousClass5 implements Runnable {
        private final /* synthetic */ WebView val$web;

        AnonymousClass5(WebView webView) {
            this.val$web = webView;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.val$web.loadDataWithBaseURL(null, "<!doctype html><html><head><meta name='viewport' content='width=device-width,initial-scale=1'><style>*{box-sizing:border-box}body{margin:0;min-height:100vh;display:flex;align-items:center;justify-content:center;background:#02050d;color:#fff;font-family:Arial;text-align:center;overflow:hidden}.grid{position:fixed;inset:0;background-image:linear-gradient(rgba(0,255,179,.05) 1px,transparent 1px),linear-gradient(90deg,rgba(0,216,255,.05) 1px,transparent 1px);background-size:28px 28px}.box{position:relative;z-index:2;padding:25px}.loader{width:62px;height:62px;margin:0 auto 22px;border:3px solid rgba(255,255,255,.12);border-top-color:#00ffb3;border-right-color:#00d8ff;border-radius:50%;animation:girar .75s linear infinite;box-shadow:0 0 30px rgba(0,255,179,.25)}@keyframes girar{to{transform:rotate(360deg)}}h2{margin:0 0 8px;font-size:21px;color:#00ffb3;letter-spacing:2px}p{margin:0;color:#8fa5ba;font-size:14px}</style></head><body><div class='grid'></div><div class='box'><div class='loader'></div><h2>JATO SYSTEM</h2><p>Conectando ao tutorial online...</p></div></body></html>", "text/html", "UTF-8", null);
            new Thread(new AnonymousClass1(this.val$web)).start();
        }

        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.TutorialActivity$5$1, reason: invalid class name */
        class AnonymousClass1 implements Runnable {
            private final /* synthetic */ WebView val$web;

            AnonymousClass1(WebView webView) {
                this.val$web = webView;
            }

            @Override // java.lang.Runnable
            public void run() throws Throwable {
                Throwable th;
                HttpURLConnection httpURLConnection;
                final JSONObject jSONObject = null;
                HttpURLConnection httpURLConnection2 = null;
                String strValueOf = String.valueOf(System.currentTimeMillis());
                String[] strArr = {"https://ronaldomods1.github.io/tutorialandroid/?v=" + strValueOf, "https://raw.githubusercontent.com/ronaldomods1/tutorialandroid/main/index.html?v=" + strValueOf};
                final Exception e = null;
                for (String str : strArr) {
                    try {
                        httpURLConnection = (HttpURLConnection) new URL(str).openConnection();
                        try {
                            httpURLConnection.setRequestMethod("GET");
                            httpURLConnection.setConnectTimeout(15000);
                            httpURLConnection.setReadTimeout(25000);
                            httpURLConnection.setUseCaches(false);
                            httpURLConnection.setRequestProperty("User-Agent", "JatoSystem-Tutorial/3.0");
                            httpURLConnection.setRequestProperty("Accept", "application/json,text/plain,*/*");
                            int responseCode = httpURLConnection.getResponseCode();
                            if (responseCode < 200 || responseCode >= 300) {
                                throw new IOException("Erro HTTP: " + responseCode);
                            }
                            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(httpURLConnection.getInputStream(), "UTF-8"));
                            StringBuilder sb = new StringBuilder();
                            while (true) {
                                String line = bufferedReader.readLine();
                                if (line == null) {
                                    break;
                                } else {
                                    sb.append(line);
                                }
                            }
                            bufferedReader.close();
                            String strTrim = sb.toString().trim();
                            String strTrim2 = strTrim.startsWith("\ufeff") ? strTrim.substring(1).trim() : strTrim;
                            if (strTrim2.startsWith("[")) {
                                JSONArray jSONArray = new JSONArray(strTrim2);
                                if (jSONArray.length() == 0) {
                                    throw new JSONException("A lista online está vazia.");
                                }
                                jSONObject = jSONArray.getJSONObject(0);
                            } else if (strTrim2.startsWith("{")) {
                                jSONObject = new JSONObject(strTrim2);
                            } else {
                                throw new JSONException("O arquivo online não contém JSON válido.");
                            }
                            if (httpURLConnection == null) {
                                break;
                            }
                            httpURLConnection.disconnect();
                            break;
                        } catch (Exception e2) {
                            e = e2;
                            if (httpURLConnection != null) {
                                httpURLConnection.disconnect();
                            }
                        } catch (Throwable th2) {
                            th = th2;
                            httpURLConnection2 = httpURLConnection;
                            if (httpURLConnection2 != null) {
                                httpURLConnection2.disconnect();
                            }
                            throw th;
                        }
                    } catch (Exception e3) {
                        e = e3;
                        httpURLConnection = null;
                    } catch (Throwable th3) {
                        th = th3;
                    }
                }
                TutorialActivity tutorialActivity = TutorialActivity.this;
                final WebView webView = this.val$web;
                tutorialActivity.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.TutorialActivity.5.1.1
                    @Override // java.lang.Runnable
                    public void run() {
                        if (jSONObject == null) {
                            if (e != null) {
                                Log.e("JATO_TUTORIAL", "Erro ao carregar tutorial", e);
                            }
                            webView.loadDataWithBaseURL(null, "<!doctype html><html><head><meta name='viewport' content='width=device-width,initial-scale=1'><style>*{box-sizing:border-box}body{margin:0;min-height:100vh;display:flex;align-items:center;justify-content:center;padding:22px;background:#02050d;color:#fff;font-family:Arial;text-align:center}.card{width:100%;max-width:440px;padding:26px 20px;border-radius:22px;background:#07111d;border:1px solid #17364d;box-shadow:0 0 38px rgba(0,216,255,.12)}.icon{width:72px;height:72px;margin:0 auto 18px;display:flex;align-items:center;justify-content:center;border-radius:50%;border:2px solid #ff3d71;color:#ff3d71;font-size:34px;box-shadow:0 0 24px rgba(255,61,113,.25)}h2{margin:0 0 10px}p{margin:0 0 20px;color:#8fa5ba;line-height:1.6}button{width:100%;padding:15px;margin-top:10px;border-radius:14px;border:0;font-weight:bold;font-size:14px;color:#03100d;background:linear-gradient(90deg,#00ffb3,#00d8ff)}.back{color:#fff;background:#0a1725;border:1px solid #17364d}</style></head><body><div class='card'><div class='icon'>!</div><h2>FALHA NA CONEXÃO</h2><p>Verifique sua internet e confirme se o arquivo index.html está publicado no repositório tutorialandroid.</p><button onclick='Aplicativo.recarregar()'>TENTAR NOVAMENTE</button><button class='back' onclick='Aplicativo.fechar()'>VOLTAR AO APLICATIVO</button></div></body></html>", "text/html", "UTF-8", null);
                            return;
                        }
                        if ("update".equalsIgnoreCase(jSONObject.optString("modo", "online").trim())) {
                            float f = TutorialActivity.this.getResources().getDisplayMetrics().density;
                            final Dialog dialog = new Dialog(TutorialActivity.this);
                            dialog.requestWindowFeature(1);
                            dialog.setCancelable(false);
                            dialog.setCanceledOnTouchOutside(false);
                            LinearLayout linearLayout = new LinearLayout(TutorialActivity.this);
                            linearLayout.setOrientation(1);
                            linearLayout.setGravity(17);
                            int i = (int) (20.0f * f);
                            linearLayout.setPadding(i, i, i, i);
                            LinearLayout linearLayout2 = new LinearLayout(TutorialActivity.this);
                            linearLayout2.setOrientation(1);
                            linearLayout2.setGravity(1);
                            int i2 = (int) (22.0f * f);
                            int i3 = (int) (24.0f * f);
                            linearLayout2.setPadding(i2, i3, i2, i3);
                            GradientDrawable gradientDrawable = new GradientDrawable();
                            gradientDrawable.setColor(Color.parseColor("#07111D"));
                            gradientDrawable.setCornerRadius(22.0f * f);
                            gradientDrawable.setStroke((int) (1.0f * f), Color.parseColor("#1E4359"));
                            if (Build.VERSION.SDK_INT >= 16) {
                                linearLayout2.setBackground(gradientDrawable);
                            } else {
                                linearLayout2.setBackgroundDrawable(gradientDrawable);
                            }
                            linearLayout2.setElevation(18.0f * f);
                            TextView textView = new TextView(TutorialActivity.this);
                            textView.setText(jSONObject.optString("update_badge", "●  GRAVANDO"));
                            textView.setTextColor(Color.parseColor("#FF5C7A"));
                            textView.setTextSize(11.0f);
                            textView.setGravity(17);
                            textView.setTypeface(Typeface.MONOSPACE, 1);
                            textView.setPadding((int) (13.0f * f), (int) (7.0f * f), (int) (13.0f * f), (int) (7.0f * f));
                            GradientDrawable gradientDrawable2 = new GradientDrawable();
                            gradientDrawable2.setColor(Color.parseColor("#22101A"));
                            gradientDrawable2.setCornerRadius(50.0f * f);
                            gradientDrawable2.setStroke((int) (1.0f * f), Color.parseColor("#713044"));
                            if (Build.VERSION.SDK_INT >= 16) {
                                textView.setBackground(gradientDrawable2);
                            } else {
                                textView.setBackgroundDrawable(gradientDrawable2);
                            }
                            AlphaAnimation alphaAnimation = new AlphaAnimation(1.0f, 0.42f);
                            alphaAnimation.setDuration(850L);
                            alphaAnimation.setRepeatMode(2);
                            alphaAnimation.setRepeatCount(-1);
                            textView.startAnimation(alphaAnimation);
                            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
                            layoutParams.bottomMargin = (int) (18.0f * f);
                            textView.setLayoutParams(layoutParams);
                            linearLayout2.addView(textView);
                            TextView textView2 = new TextView(TutorialActivity.this);
                            textView2.setText("▶");
                            textView2.setTextSize(25.0f);
                            textView2.setTextColor(Color.parseColor("#00FFB3"));
                            textView2.setGravity(17);
                            GradientDrawable gradientDrawable3 = new GradientDrawable();
                            gradientDrawable3.setShape(1);
                            gradientDrawable3.setColor(Color.parseColor("#081B20"));
                            gradientDrawable3.setStroke((int) (1.0f * f), Color.parseColor("#247B69"));
                            if (Build.VERSION.SDK_INT >= 16) {
                                textView2.setBackground(gradientDrawable3);
                            } else {
                                textView2.setBackgroundDrawable(gradientDrawable3);
                            }
                            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams((int) (74.0f * f), (int) (74.0f * f));
                            layoutParams2.bottomMargin = (int) (18.0f * f);
                            textView2.setLayoutParams(layoutParams2);
                            linearLayout2.addView(textView2);
                            TextView textView3 = new TextView(TutorialActivity.this);
                            textView3.setText(jSONObject.optString("update_titulo", "TUTORIAL EM ATUALIZAÇÃO"));
                            textView3.setTextColor(-1);
                            textView3.setTextSize(22.0f);
                            textView3.setGravity(17);
                            textView3.setTypeface(Typeface.DEFAULT, 1);
                            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
                            layoutParams3.bottomMargin = (int) (10.0f * f);
                            textView3.setLayoutParams(layoutParams3);
                            linearLayout2.addView(textView3);
                            TextView textView4 = new TextView(TutorialActivity.this);
                            textView4.setText(jSONObject.optString("update_texto", "O vídeo do tutorial está sendo gravado agora. Enquanto finalizamos a gravação, o tutorial ficará temporariamente indisponível. Volte em breve."));
                            textView4.setTextColor(Color.parseColor("#9DB1C4"));
                            textView4.setTextSize(14.0f);
                            textView4.setGravity(17);
                            textView4.setLineSpacing(0.0f, 1.18f);
                            LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, -2);
                            layoutParams4.bottomMargin = (int) (16.0f * f);
                            textView4.setLayoutParams(layoutParams4);
                            linearLayout2.addView(textView4);
                            TextView textView5 = new TextView(TutorialActivity.this);
                            textView5.setText(jSONObject.optString("update_status", "STATUS: VÍDEO EM PRODUÇÃO"));
                            textView5.setTextColor(Color.parseColor("#00D8FF"));
                            textView5.setTextSize(11.0f);
                            textView5.setGravity(17);
                            textView5.setTypeface(Typeface.MONOSPACE, 1);
                            LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, -2);
                            layoutParams5.bottomMargin = (int) (22.0f * f);
                            textView5.setLayoutParams(layoutParams5);
                            linearLayout2.addView(textView5);
                            TextView textView6 = new TextView(TutorialActivity.this);
                            textView6.setText(jSONObject.optString("update_botao", "SAIR"));
                            textView6.setTextColor(Color.parseColor("#02110D"));
                            textView6.setTextSize(14.0f);
                            textView6.setGravity(17);
                            textView6.setTypeface(Typeface.DEFAULT, 1);
                            GradientDrawable gradientDrawable4 = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{Color.parseColor("#00FFB3"), Color.parseColor("#00D8FF")});
                            gradientDrawable4.setCornerRadius(14.0f * f);
                            if (Build.VERSION.SDK_INT >= 16) {
                                textView6.setBackground(gradientDrawable4);
                            } else {
                                textView6.setBackgroundDrawable(gradientDrawable4);
                            }
                            textView6.setLayoutParams(new LinearLayout.LayoutParams(-1, (int) (f * 52.0f)));
                            linearLayout2.addView(textView6);
                            linearLayout2.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
                            linearLayout.addView(linearLayout2);
                            dialog.setContentView(linearLayout);
                            final WebView webView2 = webView;
                            textView6.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.TutorialActivity.5.1.1.1
                                @Override // android.view.View.OnClickListener
                                public void onClick(View view) {
                                    try {
                                        dialog.dismiss();
                                    } catch (Exception e4) {
                                    }
                                    try {
                                        webView2.stopLoading();
                                        webView2.loadUrl("about:blank");
                                        webView2.clearHistory();
                                        webView2.onPause();
                                        webView2.removeAllViews();
                                        webView2.destroy();
                                    } catch (Exception e5) {
                                    }
                                    if (Build.VERSION.SDK_INT >= 21) {
                                        TutorialActivity.this.finishAndRemoveTask();
                                    } else {
                                        TutorialActivity.this.finishAffinity();
                                    }
                                }
                            });
                            dialog.show();
                            Window window = dialog.getWindow();
                            if (window != null) {
                                window.setBackgroundDrawable(new ColorDrawable(0));
                                window.addFlags(2);
                                WindowManager.LayoutParams attributes = window.getAttributes();
                                attributes.width = -1;
                                attributes.height = -2;
                                attributes.dimAmount = 0.86f;
                                window.setAttributes(attributes);
                                return;
                            }
                            return;
                        }
                        webView.loadDataWithBaseURL("https://ronaldomods1.github.io/tutorialandroid/", "<!DOCTYPE html>\n<html lang=\"pt-BR\">\n<head>\n<meta charset=\"UTF-8\">\n<meta name=\"viewport\" content=\"width=device-width,initial-scale=1,maximum-scale=1,user-scalable=no,viewport-fit=cover\">\n<style>\n*{box-sizing:border-box;-webkit-tap-highlight-color:transparent}\n:root{\n  --bg:#02050d;--card:#07111d;--card2:#0a1725;--line:#16364d;\n  --green:#00ffb3;--cyan:#00d8ff;--pink:#ff3d71;--purple:#9c63ff;\n  --text:#f4f9ff;--muted:#8fa5ba;--gold:#ffd166;\n}\nhtml{scroll-behavior:smooth;background:var(--bg)}\nbody{margin:0;min-height:100vh;background:radial-gradient(circle at 50% -10%,#09263a 0,#02050d 38%);color:var(--text);font-family:Arial,Helvetica,sans-serif;overflow-x:hidden}\nbody.lock{overflow:hidden;touch-action:none}\nbody:before{content:'';position:fixed;inset:0;z-index:-4;background-image:linear-gradient(rgba(0,255,179,.035) 1px,transparent 1px),linear-gradient(90deg,rgba(0,216,255,.035) 1px,transparent 1px);background-size:28px 28px}\n.scan{position:fixed;left:0;right:0;top:-140px;height:110px;z-index:-3;background:linear-gradient(transparent,rgba(0,255,179,.065),transparent);animation:scan 7s linear infinite;pointer-events:none}\n@keyframes scan{to{transform:translateY(130vh)}}\n.orb{position:fixed;border-radius:50%;filter:blur(50px);opacity:.16;pointer-events:none;z-index:-2;animation:float 8s ease-in-out infinite}\n.orb.one{width:190px;height:190px;background:var(--green);top:18%;left:-80px}\n.orb.two{width:220px;height:220px;background:var(--purple);right:-110px;top:52%;animation-delay:-3s}\n@keyframes float{50%{transform:translateY(-25px) scale(1.08)}}\n.toolbar{position:sticky;top:0;z-index:60;display:flex;align-items:center;gap:12px;padding:12px 14px;background:rgba(2,5,13,.94);border-bottom:1px solid rgba(0,255,179,.18);backdrop-filter:blur(14px);box-shadow:0 8px 25px rgba(0,0,0,.35)}\n.back{width:44px;height:44px;flex:0 0 44px;display:flex;align-items:center;justify-content:center;padding:0;border-radius:14px;border:1px solid rgba(0,255,179,.38);background:linear-gradient(145deg,#0a1a29,#06101c);box-shadow:inset 0 0 18px rgba(0,255,179,.07),0 0 18px rgba(0,255,179,.08)}\n.back svg{width:22px;height:22px;display:block;stroke:var(--green);stroke-width:2.25;stroke-linecap:round;stroke-linejoin:round;fill:none;transform:translateX(-1px)}\n.toolbarText{min-width:0;flex:1}\n.toolbarTitle{font-size:16px;font-weight:900;letter-spacing:1.5px;color:var(--green);text-shadow:0 0 14px rgba(0,255,179,.45)}\n.toolbarSub{margin-top:4px;font-size:10px;color:var(--muted);letter-spacing:.7px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}\n.online{width:10px;height:10px;border-radius:50%;background:var(--green);box-shadow:0 0 14px var(--green);animation:pulse 1.4s infinite}\n@keyframes pulse{50%{opacity:.35;transform:scale(.75)}}\n.container{width:100%;max-width:780px;margin:auto;padding:17px 15px 34px}\n.reveal{opacity:0;transform:translateY(18px);animation:reveal .65s cubic-bezier(.2,.8,.2,1) forwards}\n.reveal:nth-child(2){animation-delay:.06s}.reveal:nth-child(3){animation-delay:.12s}.reveal:nth-child(4){animation-delay:.18s}.reveal:nth-child(5){animation-delay:.24s}\n@keyframes reveal{to{opacity:1;transform:none}}\n.card{position:relative;overflow:hidden;padding:19px;margin-bottom:15px;border-radius:21px;background:linear-gradient(145deg,rgba(9,23,37,.98),rgba(4,11,20,.98));border:1px solid var(--line);box-shadow:0 18px 38px rgba(0,0,0,.26)}\n.card:before{content:'';position:absolute;left:0;top:0;width:90px;height:2px;background:linear-gradient(90deg,var(--green),transparent)}\n.hero{padding:23px 19px;border-color:rgba(0,255,179,.3);background:radial-gradient(circle at top right,rgba(0,216,255,.12),transparent 42%),linear-gradient(145deg,#071a29,#040b14)}\n.terminal{font:11px monospace;color:var(--green);letter-spacing:.8px;margin-bottom:12px}\n.badge{display:inline-flex;align-items:center;gap:7px;padding:7px 11px;margin-bottom:13px;border-radius:50px;font-size:10px;font-weight:900;letter-spacing:1px;border:1px solid rgba(255,61,113,.5);color:#ff83a3;background:rgba(255,61,113,.1)}\n.badge.green{border-color:rgba(0,255,179,.38);color:var(--green);background:rgba(0,255,179,.08)}\n.badge.cyan{border-color:rgba(0,216,255,.38);color:var(--cyan);background:rgba(0,216,255,.08)}\n.badge.purple{border-color:rgba(156,99,255,.45);color:#c6a7ff;background:rgba(156,99,255,.1)}\nh1{margin:0 0 11px;font-size:27px;line-height:1.12}\nh2{margin:0 0 9px;font-size:20px;line-height:1.25}\np{margin:0;color:var(--muted);font-size:14px;line-height:1.62}\n.sectionTitle{margin:19px 2px 11px;font:700 13px monospace;color:var(--green);letter-spacing:1px}\n.versions{display:flex;gap:9px;overflow-x:auto;padding:0 1px 13px;scrollbar-width:none}\n.versions::-webkit-scrollbar{display:none}\n.version{flex:0 0 auto;padding:13px 15px;border-radius:13px;border:1px solid var(--line);background:#071321;color:#849ab2;font:700 12px monospace}\n.version.active{color:#03120e;border-color:var(--green);background:linear-gradient(90deg,var(--green),var(--cyan));box-shadow:0 0 22px rgba(0,255,179,.24)}\n.level{display:inline-block;margin:2px 0 13px;padding:6px 9px;border-radius:8px;font:10px monospace;color:var(--gold);background:rgba(255,209,102,.07);border:1px solid rgba(255,209,102,.25)}\n.step{display:flex;gap:12px;align-items:flex-start;margin-top:15px}\n.number{width:34px;height:34px;flex:0 0 34px;display:flex;align-items:center;justify-content:center;border-radius:10px;background:#061b1c;border:1px solid rgba(0,255,179,.35);color:var(--green);font:700 12px monospace;box-shadow:inset 0 0 13px rgba(0,255,179,.08)}\n.stepText{padding-top:4px;font-size:14px;line-height:1.55;color:#dce9f4}\n.note{display:none;margin-top:17px;padding:13px;border-radius:13px;border:1px solid rgba(255,209,102,.27);background:rgba(255,209,102,.06);color:var(--gold);font-size:13px;line-height:1.55}\n.method{border-color:rgba(0,216,255,.3);background:radial-gradient(circle at top right,rgba(0,216,255,.11),transparent 42%),linear-gradient(145deg,#071521,#050d17)}\n.zicon{width:58px;height:58px;display:flex;align-items:center;justify-content:center;margin-bottom:14px;border-radius:17px;background:linear-gradient(145deg,var(--green),var(--cyan));color:#03110e;font-size:27px;font-weight:900;box-shadow:0 0 28px rgba(0,216,255,.22)}\n.methodNote{margin-top:14px;padding:12px;border-left:3px solid var(--cyan);border-radius:5px 12px 12px 5px;background:rgba(0,216,255,.055);color:#c6f2ff;font-size:13px;line-height:1.55}\n.playerCard{border-color:rgba(0,255,179,.3)}\n.playerShell{position:relative;margin-top:15px;overflow:hidden;border-radius:18px;border:1px solid rgba(0,255,179,.28);background:#000;box-shadow:0 0 34px rgba(0,255,179,.1);isolation:isolate;transition:border-radius .25s ease,box-shadow .25s ease}\n.stage{position:relative;width:100%;aspect-ratio:16/9;min-height:220px;background:radial-gradient(circle at 50% 50%,#0b2030,#000 72%);overflow:hidden;display:flex;align-items:center;justify-content:center}\nvideo{position:absolute;inset:0;display:block;width:100%;height:100%;object-fit:contain;background:#000;z-index:1}\n.videoGlow{position:absolute;inset:-25%;z-index:0;background:radial-gradient(circle,rgba(0,216,255,.12),transparent 58%);animation:videoGlow 4s ease-in-out infinite;pointer-events:none}\n@keyframes videoGlow{50%{opacity:.45;transform:scale(1.08)}}\n.playerOverlay{position:absolute;inset:0;z-index:6;display:flex;flex-direction:column;justify-content:space-between;opacity:1;transition:opacity .22s ease;background:linear-gradient(180deg,rgba(0,0,0,.72) 0,transparent 26%,transparent 54%,rgba(0,0,0,.86) 100%);pointer-events:none}\n.playerShell.playing:not(.showControls) .playerOverlay{opacity:0}\n.playerShell.playing:not(.showControls) .centerPlay{opacity:0;transform:translate(-50%,-50%) scale(.86);pointer-events:none}\n.playerTop{display:flex;align-items:center;justify-content:space-between;gap:10px;padding:12px 12px 22px;pointer-events:none}\n.playerBrand{min-width:0;display:flex;align-items:center;gap:8px;font:700 11px monospace;color:var(--green);letter-spacing:1.1px;text-shadow:0 0 12px rgba(0,255,179,.6)}\n.playerBrand:before{content:'';width:8px;height:8px;border-radius:50%;background:var(--green);box-shadow:0 0 12px var(--green)}\n.playerTopActions{display:flex;gap:8px;pointer-events:auto}\n.topAction{width:40px;height:40px;display:none;align-items:center;justify-content:center;padding:0;border-radius:13px;border:1px solid rgba(255,255,255,.18);background:rgba(5,14,23,.82);backdrop-filter:blur(10px);color:#fff;box-shadow:0 8px 20px rgba(0,0,0,.28)}\n.topAction svg{width:20px;height:20px;stroke:currentColor;stroke-width:2.1;fill:none;stroke-linecap:round;stroke-linejoin:round}\n.centerPlay{position:absolute;left:50%;top:50%;z-index:8;transform:translate(-50%,-50%);width:72px;height:72px;display:flex;align-items:center;justify-content:center;padding:0;border-radius:50%;border:1px solid rgba(0,255,179,.62);background:rgba(2,8,14,.78);box-shadow:0 0 35px rgba(0,255,179,.3),inset 0 0 22px rgba(0,216,255,.08);backdrop-filter:blur(9px);transition:.2s ease;color:var(--green)}\n.centerPlay:active{transform:translate(-50%,-50%) scale(.92)}\n.centerPlay svg{width:31px;height:31px;fill:currentColor;margin-left:4px}\n.buffering{position:absolute;left:50%;top:50%;z-index:9;transform:translate(-50%,-50%);width:56px;height:56px;border:3px solid rgba(255,255,255,.15);border-top-color:var(--green);border-right-color:var(--cyan);border-radius:50%;animation:spin .75s linear infinite;display:none;pointer-events:none;box-shadow:0 0 24px rgba(0,255,179,.18)}\n@keyframes spin{to{transform:translate(-50%,-50%) rotate(360deg)}}\n.playerError{position:absolute;inset:0;z-index:11;display:none;align-items:center;justify-content:center;padding:22px;background:rgba(1,4,9,.94);text-align:center}\n.playerErrorBox{max-width:360px}\n.playerErrorIcon{width:58px;height:58px;margin:0 auto 13px;display:flex;align-items:center;justify-content:center;border-radius:50%;border:1px solid rgba(255,61,113,.65);color:var(--pink);font-size:26px;box-shadow:0 0 24px rgba(255,61,113,.18)}\n.playerErrorText{color:#ffc6d4;font-size:13px;line-height:1.55}\n.retryVideo{margin-top:14px;padding:11px 15px;border-radius:12px;border:1px solid rgba(0,255,179,.38);background:rgba(0,255,179,.08);color:var(--green);font-weight:900;font-size:12px}\n.playerBottom{padding:45px 12px 11px;pointer-events:auto}\n.progressRow{display:grid;grid-template-columns:42px minmax(0,1fr) 42px;align-items:center;gap:8px}\n.time{font:10px monospace;color:#d9e5ef;text-align:center;text-shadow:0 1px 4px #000}\n.seek{width:100%;height:5px;appearance:none;-webkit-appearance:none;border-radius:20px;background:linear-gradient(90deg,var(--green) var(--progress,0%),rgba(255,255,255,.25) var(--progress,0%));outline:none;box-shadow:0 0 10px rgba(0,0,0,.25)}\n.seek::-webkit-slider-thumb{-webkit-appearance:none;width:16px;height:16px;border-radius:50%;background:#fff;border:3px solid var(--green);box-shadow:0 0 12px rgba(0,255,179,.65)}\n.controlBar{display:flex;align-items:center;justify-content:space-between;gap:10px;margin-top:11px}\n.controlGroup{display:flex;align-items:center;gap:7px}\n.control{height:42px;min-width:42px;display:flex;align-items:center;justify-content:center;padding:0 10px;border-radius:13px;border:1px solid rgba(255,255,255,.16);background:rgba(5,17,28,.78);backdrop-filter:blur(10px);color:#fff;box-shadow:0 7px 18px rgba(0,0,0,.2)}\n.control.primary{width:48px;height:48px;border:0;background:linear-gradient(145deg,var(--green),var(--cyan));color:#03100d;box-shadow:0 0 20px rgba(0,255,179,.22)}\n.control svg{width:20px;height:20px;stroke:currentColor;stroke-width:2;fill:none;stroke-linecap:round;stroke-linejoin:round}\n.control.primary svg{fill:currentColor;stroke:none}\n.control.full svg{width:21px;height:21px}\n.tip{padding:10px 12px;text-align:center;font-size:10px;color:#70869a;background:linear-gradient(180deg,#06111d,#040a11);border-top:1px solid rgba(255,255,255,.06)}\n.playerShell.fullscreen{position:fixed;inset:0;width:100vw;height:100vh;height:100dvh;z-index:2147483647;margin:0;border:0;border-radius:0;background:#000;box-shadow:none;display:flex;flex-direction:column;animation:openPlayer .28s cubic-bezier(.2,.8,.2,1)}\n@keyframes openPlayer{from{opacity:.2;transform:scale(.96)}to{opacity:1;transform:none}}\n.playerShell.fullscreen .stage{flex:1;width:100%;height:100%;min-height:0;aspect-ratio:auto}\n.playerShell.fullscreen .topAction{display:flex}\n.playerShell.fullscreen .tip{display:none}\n.playerShell.fullscreen .playerTop{padding-top:max(12px,env(safe-area-inset-top))}\n.playerShell.fullscreen .playerBottom{padding-bottom:max(14px,env(safe-area-inset-bottom))}\n.playerShell.fullscreen .centerPlay{width:80px;height:80px}\n.downloadArea{margin-top:14px;padding:14px;border-radius:16px;border:1px solid rgba(0,216,255,.24);background:linear-gradient(145deg,rgba(0,255,179,.055),rgba(0,216,255,.04))}\n.downloadHead{display:flex;align-items:center;gap:10px;margin-bottom:8px}\n.downloadIcon{width:42px;height:42px;flex:0 0 42px;display:flex;align-items:center;justify-content:center;border-radius:13px;background:linear-gradient(145deg,var(--green),var(--cyan));color:#03110e;box-shadow:0 0 20px rgba(0,255,179,.18)}\n.downloadIcon svg{width:22px;height:22px;stroke:currentColor;stroke-width:2.2;fill:none;stroke-linecap:round;stroke-linejoin:round}\n.downloadTexts{min-width:0;flex:1}\n.downloadBadge{font:700 9px monospace;color:var(--cyan);letter-spacing:1px;margin-bottom:4px}\n.downloadTitle{font-size:15px;font-weight:900;color:#f1f8ff;line-height:1.25}\n.downloadDescription{margin-top:7px;color:#8fa5ba;font-size:12px;line-height:1.5}\n.downloadBtn{margin-top:12px;width:100%;min-height:52px;border:0;border-radius:14px;display:flex;align-items:center;justify-content:center;gap:9px;padding:12px 15px;background:linear-gradient(90deg,var(--green),var(--cyan));color:#03110e;font-size:13px;font-weight:900;letter-spacing:.45px;box-shadow:0 0 22px rgba(0,255,179,.17);transition:transform .15s ease,filter .15s ease}\n.downloadBtn:active{transform:scale(.98);filter:brightness(.92)}\n.downloadBtn svg{width:21px;height:21px;stroke:currentColor;stroke-width:2.2;fill:none;stroke-linecap:round;stroke-linejoin:round}\n.downloadDest{margin-top:9px;text-align:center;font:9px monospace;color:#5f8096;letter-spacing:.25px;word-break:break-word}\n.vip{border-color:rgba(156,99,255,.36);background:radial-gradient(circle at top right,rgba(156,99,255,.15),transparent 45%),linear-gradient(145deg,#130d22,#090b17)}\n.vipNote{margin:13px 0 15px;padding:11px;border-radius:11px;background:rgba(255,255,255,.04);color:#cbbede;font-size:12px;line-height:1.5}\n.warning{border-color:rgba(255,61,113,.3);background:radial-gradient(circle at top right,rgba(255,61,113,.1),transparent 45%),linear-gradient(145deg,#170b15,#090b14)}\n.warning p{color:#ffc7d5}\n.btn{display:flex;align-items:center;justify-content:center;gap:8px;width:100%;min-height:50px;padding:13px 15px;border-radius:14px;border:0;font-size:13px;font-weight:900;letter-spacing:.4px}\n.btn.primary{background:linear-gradient(90deg,var(--green),var(--cyan));color:#03100d;box-shadow:0 0 22px rgba(0,255,179,.18)}\n.btn.vipbtn{background:linear-gradient(90deg,#984fff,var(--pink));color:#fff;box-shadow:0 0 25px rgba(152,79,255,.2)}\n.btn.dark{margin-top:10px;background:#081522;border:1px solid var(--line);color:#b7c6d6}\n.footer{padding:22px 5px 5px;text-align:center;font-family:monospace}\n.footer1{font-size:13px;font-weight:bold;color:var(--green);letter-spacing:2px}\n.footer2{margin-top:6px;font-size:9px;color:#596d82;letter-spacing:1px}\n@media(max-width:360px){.control{min-width:38px;height:38px;padding:0 8px}.control.primary{width:44px;height:44px}.controlGroup{gap:5px}.playerBottom{padding-left:8px;padding-right:8px}.time{font-size:9px}}\n</style>\n</head>\n<body>\n<div class=\"scan\"></div><div class=\"orb one\"></div><div class=\"orb two\"></div>\n<header class=\"toolbar\">\n  <button class=\"back\" onclick=\"Aplicativo.fechar()\" aria-label=\"Voltar\">\n    <svg viewBox=\"0 0 24 24\"><path d=\"M14.5 5.5L8 12l6.5 6.5\"/><path d=\"M8.5 12H20\"/></svg>\n  </button>\n  <div class=\"toolbarText\"><div id=\"toolbarTitle\" class=\"toolbarTitle\"></div><div id=\"toolbarSub\" class=\"toolbarSub\"></div></div>\n  <div class=\"online\"></div>\n</header>\n<main class=\"container\">\n  <section class=\"card hero reveal\">\n    <div class=\"terminal\">&gt; SYSTEM_STORAGE_SCAN.EXE</div>\n    <div id=\"status\" class=\"badge\"></div>\n    <h1 id=\"mainTitle\"></h1><p id=\"mainSub\"></p>\n  </section>\n  <div id=\"selectorTitle\" class=\"sectionTitle reveal\"></div>\n  <div id=\"versions\" class=\"versions reveal\"></div>\n  <section class=\"card reveal\">\n    <h2 id=\"androidTitle\"></h2><div id=\"androidLevel\" class=\"level\"></div>\n    <p id=\"androidSummary\"></p><div id=\"androidSteps\"></div><div id=\"androidNote\" class=\"note\"></div>\n  </section>\n  <section class=\"card method reveal\">\n    <div class=\"zicon\">Z</div><div id=\"methodBadge\" class=\"badge cyan\"></div>\n    <h2 id=\"methodTitle\"></h2><p id=\"methodText\"></p><div id=\"methodNote\" class=\"methodNote\"></div>\n  </section>\n  <section class=\"card playerCard reveal\">\n    <div id=\"videoBadge\" class=\"badge green\"></div><h2 id=\"videoTitle\"></h2><p id=\"videoDescription\"></p>\n    <div id=\"playerShell\" class=\"playerShell showControls\">\n      <div id=\"stage\" class=\"stage\">\n        <div class=\"videoGlow\"></div>\n        <video id=\"video\" playsinline webkit-playsinline preload=\"metadata\"></video>\n        <div id=\"buffering\" class=\"buffering\"></div>\n        <div id=\"playerError\" class=\"playerError\">\n          <div class=\"playerErrorBox\">\n            <div class=\"playerErrorIcon\">!</div>\n            <div id=\"playerErrorText\" class=\"playerErrorText\"></div>\n            <button id=\"retryVideo\" class=\"retryVideo\">TENTAR NOVAMENTE</button>\n          </div>\n        </div>\n        <button id=\"centerPlay\" class=\"centerPlay\" aria-label=\"Reproduzir\">\n          <svg viewBox=\"0 0 24 24\"><path d=\"M8 5v14l11-7z\"/></svg>\n        </button>\n        <div id=\"playerOverlay\" class=\"playerOverlay\">\n          <div class=\"playerTop\">\n            <div id=\"playerBrand\" class=\"playerBrand\"></div>\n            <div class=\"playerTopActions\">\n              <button id=\"closeFullscreen\" class=\"topAction\" aria-label=\"Sair da tela cheia\">\n                <svg viewBox=\"0 0 24 24\"><path d=\"M7 7l10 10M17 7L7 17\"/></svg>\n              </button>\n            </div>\n          </div>\n          <div class=\"playerBottom\">\n            <div class=\"progressRow\">\n              <span id=\"current\" class=\"time\">00:00</span>\n              <input id=\"seek\" class=\"seek\" type=\"range\" min=\"0\" max=\"1000\" value=\"0\" aria-label=\"Progresso do vídeo\">\n              <span id=\"duration\" class=\"time\">00:00</span>\n            </div>\n            <div class=\"controlBar\">\n              <div class=\"controlGroup\">\n                <button id=\"back10\" class=\"control\" aria-label=\"Voltar 10 segundos\">\n                  <svg viewBox=\"0 0 24 24\"><path d=\"M9 7H5V3\"/><path d=\"M5.5 7.5A8 8 0 1 1 4 13\"/><path d=\"M10 11v4M14 11v4\"/></svg>\n                </button>\n                <button id=\"play\" class=\"control primary\" aria-label=\"Reproduzir\">\n                  <svg id=\"playIcon\" viewBox=\"0 0 24 24\"><path d=\"M8 5v14l11-7z\"/></svg>\n                </button>\n                <button id=\"forward10\" class=\"control\" aria-label=\"Avançar 10 segundos\">\n                  <svg viewBox=\"0 0 24 24\"><path d=\"M15 7h4V3\"/><path d=\"M18.5 7.5A8 8 0 1 0 20 13\"/><path d=\"M10 11v4M14 11v4\"/></svg>\n                </button>\n                <button id=\"mute\" class=\"control\" aria-label=\"Som\">\n                  <svg id=\"muteIcon\" viewBox=\"0 0 24 24\"><path d=\"M11 5L6 9H3v6h3l5 4z\"/><path d=\"M15 9a4 4 0 0 1 0 6\"/></svg>\n                </button>\n              </div>\n              <button id=\"fullscreen\" class=\"control full\" aria-label=\"Abrir em tela cheia\">\n                <svg id=\"fullscreenIcon\" viewBox=\"0 0 24 24\"><path d=\"M8 3H3v5M16 3h5v5M8 21H3v-5M16 21h5v-5\"/></svg>\n              </button>\n            </div>\n          </div>\n        </div>\n      </div>\n      <div class=\"tip\">Toque no vídeo para mostrar ou esconder os controles.</div>\n    </div>\n    <div class=\"downloadArea\">\n      <div class=\"downloadHead\">\n        <div class=\"downloadIcon\"><svg viewBox=\"0 0 24 24\"><path d=\"M12 3v12M7 10l5 5 5-5\"/><path d=\"M5 20h14\"/></svg></div>\n        <div class=\"downloadTexts\"><div id=\"downloadBadge\" class=\"downloadBadge\"></div><div id=\"downloadTitle\" class=\"downloadTitle\"></div></div>\n      </div>\n      <div id=\"downloadDescription\" class=\"downloadDescription\"></div>\n      <button id=\"downloadButton\" class=\"downloadBtn\"><svg viewBox=\"0 0 24 24\"><path d=\"M12 3v12M7 10l5 5 5-5\"/><path d=\"M5 20h14\"/></svg><span id=\"downloadButtonText\"></span></button>\n      <div id=\"downloadDest\" class=\"downloadDest\"></div>\n    </div>\n  </section>\n  <section class=\"card vip reveal\">\n    <div id=\"vipBadge\" class=\"badge purple\"></div><h2 id=\"vipTitle\"></h2><p id=\"vipText\"></p>\n    <div id=\"vipNote\" class=\"vipNote\"></div><button id=\"vipButton\" class=\"btn vipbtn\"></button>\n  </section>\n  <section class=\"card warning reveal\"><h2 id=\"warningTitle\"></h2><p id=\"warningText\"></p></section>\n  <button id=\"reloadButton\" class=\"btn primary reveal\" onclick=\"Aplicativo.recarregar()\"></button>\n  <button id=\"closeButton\" class=\"btn dark reveal\" onclick=\"Aplicativo.fechar()\"></button>\n  <footer class=\"footer\"><div id=\"footer1\" class=\"footer1\"></div><div id=\"footer2\" class=\"footer2\"></div></footer>\n</main>\n<script>\nvar D=" + jSONObject.toString().replace("</", "<\\/") + ";\nfunction el(id){return document.getElementById(id)}\nfunction text(id,value){var e=el(id);if(e)e.textContent=value||''}\ntext('toolbarTitle',D.toolbar_titulo);text('toolbarSub',D.toolbar_subtitulo);text('status',D.status);\ntext('mainTitle',D.titulo);text('mainSub',D.subtitulo);text('selectorTitle',D.seletor_titulo);\ntext('methodBadge',D.metodo_badge);text('methodTitle',D.metodo_titulo);text('methodText',D.metodo_texto);text('methodNote',D.metodo_aviso);\ntext('videoBadge',D.video_badge);text('videoTitle',D.video_titulo);text('videoDescription',D.video_descricao);text('playerBrand',D.player_nome||'JATO PLAYER');\ntext('downloadBadge',D.download_badge||'DOWNLOAD DIRETO');text('downloadTitle',D.download_titulo||'BAIXE O ARQUIVO PELO APLICATIVO');text('downloadDescription',D.download_descricao||'O arquivo será salvo em /Download/JatoDesban/.');text('downloadButtonText',D.download_botao||'BAIXAR ARQUIVO');text('downloadDest',(D.download_destino||'DESTINO: /Download/JatoDesban/')+'<nome do arquivo>');\ntext('vipBadge',D.vip_badge);text('vipTitle',D.vip_titulo);text('vipText',D.vip_texto);text('vipNote',D.vip_aviso);text('vipButton',D.vip_botao);\ntext('warningTitle',D.aviso_titulo);text('warningText',D.aviso_texto);text('reloadButton',D.botao_recarregar);text('closeButton',D.botao_voltar);\ntext('footer1',D.rodape_linha1);text('footer2',D.rodape_linha2);\nvar androids=D.android||{},currentVersion=String(D.versao_padrao||12);\nfunction renderAndroid(v){\n  currentVersion=String(v);\n  var buttons=document.querySelectorAll('.version');\n  for(var i=0;i<buttons.length;i++){buttons[i].classList.toggle('active',buttons[i].getAttribute('data-v')===currentVersion)}\n  var x=androids[currentVersion]||{};\n  text('androidTitle',x.titulo);text('androidLevel',x.nivel);text('androidSummary',x.resumo);\n  var box=el('androidSteps');box.innerHTML='';\n  var steps=x.passos||[];\n  for(var j=0;j<steps.length;j++){\n    var row=document.createElement('div');row.className='step';\n    var n=document.createElement('div');n.className='number';n.textContent=(j+1<10?'0':'')+(j+1);\n    var t=document.createElement('div');t.className='stepText';t.textContent=steps[j];\n    row.appendChild(n);row.appendChild(t);box.appendChild(row);\n  }\n  var note=(x.observacao||'').trim();text('androidNote',note);el('androidNote').style.display=note?'block':'none';\n}\nfor(var v=12;v<=16;v++){\n  (function(n){var b=document.createElement('button');b.className='version';b.setAttribute('data-v',String(n));b.textContent=(D.android_prefixo||'ANDROID')+' '+n;b.onclick=function(){renderAndroid(n)};el('versions').appendChild(b)})(v);\n}\nrenderAndroid(currentVersion);\n\nvar video=el('video');\nvar shell=el('playerShell');\nvar stage=el('stage');\nvar centerPlay=el('centerPlay');\nvar play=el('play');\nvar playIcon=el('playIcon');\nvar buffering=el('buffering');\nvar seek=el('seek');\nvar current=el('current');\nvar duration=el('duration');\nvar mute=el('mute');\nvar muteIcon=el('muteIcon');\nvar fullscreen=el('fullscreen');\nvar fullscreenIcon=el('fullscreenIcon');\nvar closeFullscreen=el('closeFullscreen');\nvar playerError=el('playerError');\nvar playerErrorText=el('playerErrorText');\nvar retryVideo=el('retryVideo');\nvar hideTimer=null;\nvar seeking=false;\nvar playerHome=shell.parentNode;\nvar playerNext=shell.nextSibling;\nvar savedScroll=0;\n\nfunction formatTime(value){\n  if(!isFinite(value)||value<0)return'00:00';\n  var total=Math.floor(value),hours=Math.floor(total/3600),minutes=Math.floor((total%3600)/60),seconds=total%60;\n  if(hours>0)return(hours<10?'0':'')+hours+':'+(minutes<10?'0':'')+minutes+':'+(seconds<10?'0':'')+seconds;\n  return(minutes<10?'0':'')+minutes+':'+(seconds<10?'0':'')+seconds;\n}\nfunction setPlayState(isPlaying){\n  playIcon.innerHTML=isPlaying?\"<path d='M7 5h4v14H7zM13 5h4v14h-4z'/>\":\"<path d='M8 5v14l11-7z'/>\";\n  centerPlay.style.display=isPlaying?'none':'flex';\n  shell.classList.toggle('playing',isPlaying);\n  play.setAttribute('aria-label',isPlaying?(D.player_pausar||'Pausar'):(D.player_reproduzir||'Reproduzir'));\n}\nfunction showControls(keep){\n  shell.classList.add('showControls');\n  if(hideTimer){clearTimeout(hideTimer);hideTimer=null}\n  if(!keep&&!video.paused){hideTimer=setTimeout(function(){shell.classList.remove('showControls')},2600)}\n}\nfunction toggleControls(){\n  if(shell.classList.contains('showControls')&&!video.paused){shell.classList.remove('showControls');if(hideTimer){clearTimeout(hideTimer);hideTimer=null}}\n  else showControls(false);\n}\nfunction togglePlay(){\n  if(video.paused||video.ended){\n    var result=video.play();\n    if(result&&result.catch){result.catch(function(){showControls(true)})}\n  }else video.pause();\n}\nfunction updateProgress(){\n  if(!seeking&&video.duration&&isFinite(video.duration)){\n    var p=(video.currentTime/video.duration)*1000;\n    seek.value=String(p);\n    seek.style.setProperty('--progress',(p/10)+'%');\n  }\n  current.textContent=formatTime(video.currentTime);\n}\nfunction updateMuteIcon(){\n  muteIcon.innerHTML=video.muted?\"<path d='M11 5L6 9H3v6h3l5 4z'/><path d='M16 9l5 6M21 9l-5 6'/>\":\"<path d='M11 5L6 9H3v6h3l5 4z'/><path d='M15 9a4 4 0 0 1 0 6'/>\";\n  mute.setAttribute('aria-label',video.muted?(D.player_desmutar||'Ativar som'):(D.player_mutar||'Desativar som'));\n}\nfunction mostrarErro(){\n  buffering.style.display='none';\n  playerErrorText.textContent=D.video_erro||'Não foi possível carregar o vídeo.';\n  playerError.style.display='flex';\n  showControls(true);\n}\nfunction esconderErro(){playerError.style.display='none'}\nfunction recarregarVideo(){\n  esconderErro();buffering.style.display='block';\n  var source=D.video_url||'';\n  video.pause();video.removeAttribute('src');video.load();video.src=source;video.load();\n}\nfunction entrarTelaCheiaPlayer(){\n  if(shell.classList.contains('fullscreen'))return;\n  savedScroll=window.pageYOffset||document.documentElement.scrollTop||0;\n  playerHome=shell.parentNode;playerNext=shell.nextSibling;\n  document.body.appendChild(shell);\n  shell.classList.add('fullscreen');document.body.classList.add('lock');showControls(false);\n  fullscreen.setAttribute('aria-label',D.player_sair_tela_cheia||'Sair da tela cheia');\n  fullscreenIcon.innerHTML=\"<path d='M9 3v6H3M15 3v6h6M9 21v-6H3M15 21v-6h6'/>\";\n  Aplicativo.entrarPlayer();\n}\nfunction sairTelaCheiaPlayer(){\n  if(!shell.classList.contains('fullscreen'))return;\n  shell.classList.remove('fullscreen');document.body.classList.remove('lock');\n  if(playerNext&&playerNext.parentNode===playerHome)playerHome.insertBefore(shell,playerNext);else playerHome.appendChild(shell);\n  fullscreen.setAttribute('aria-label',D.player_tela_cheia||'Abrir em tela cheia');\n  fullscreenIcon.innerHTML=\"<path d='M8 3H3v5M16 3h5v5M8 21H3v-5M16 21h5v-5'/>\";\n  Aplicativo.sairPlayer();\n  setTimeout(function(){window.scrollTo(0,savedScroll);showControls(false)},30);\n}\n\nvideo.src=D.video_url||'';\nvideo.load();\nvideo.addEventListener('loadedmetadata',function(){duration.textContent=formatTime(video.duration);buffering.style.display='none';updateProgress()});\nvideo.addEventListener('loadeddata',function(){buffering.style.display='none';esconderErro()});\nvideo.addEventListener('durationchange',function(){duration.textContent=formatTime(video.duration)});\nvideo.addEventListener('timeupdate',updateProgress);\nvideo.addEventListener('play',function(){setPlayState(true);showControls(false)});\nvideo.addEventListener('pause',function(){setPlayState(false);showControls(true)});\nvideo.addEventListener('ended',function(){setPlayState(false);showControls(true);seek.value='1000';seek.style.setProperty('--progress','100%')});\nvideo.addEventListener('waiting',function(){buffering.style.display='block'});\nvideo.addEventListener('seeking',function(){buffering.style.display='block'});\nvideo.addEventListener('playing',function(){buffering.style.display='none';esconderErro()});\nvideo.addEventListener('canplay',function(){buffering.style.display='none'});\nvideo.addEventListener('error',mostrarErro);\ncenterPlay.onclick=function(e){e.stopPropagation();togglePlay()};\nplay.onclick=function(e){e.stopPropagation();togglePlay()};\nel('back10').onclick=function(e){e.stopPropagation();video.currentTime=Math.max(0,(video.currentTime||0)-10);showControls(false)};\nel('forward10').onclick=function(e){e.stopPropagation();var target=(video.currentTime||0)+10;video.currentTime=video.duration&&isFinite(video.duration)?Math.min(video.duration,target):target;showControls(false)};\nmute.onclick=function(e){e.stopPropagation();video.muted=!video.muted;updateMuteIcon();showControls(false)};\nfullscreen.onclick=function(e){e.stopPropagation();if(shell.classList.contains('fullscreen'))sairTelaCheiaPlayer();else entrarTelaCheiaPlayer()};\ncloseFullscreen.onclick=function(e){e.stopPropagation();sairTelaCheiaPlayer()};\nretryVideo.onclick=function(e){e.stopPropagation();recarregarVideo()};\nseek.addEventListener('touchstart',function(e){e.stopPropagation();seeking=true;showControls(true)});\nseek.addEventListener('mousedown',function(e){e.stopPropagation();seeking=true;showControls(true)});\nseek.addEventListener('input',function(e){e.stopPropagation();var p=Number(seek.value);seek.style.setProperty('--progress',(p/10)+'%');if(video.duration&&isFinite(video.duration)){current.textContent=formatTime((p/1000)*video.duration)}});\nseek.addEventListener('change',function(e){e.stopPropagation();if(video.duration&&isFinite(video.duration)){video.currentTime=(Number(seek.value)/1000)*video.duration}seeking=false;showControls(false)});\nstage.addEventListener('click',function(e){if(e.target.closest&&e.target.closest('button,input'))return;toggleControls()});\nupdateMuteIcon();setPlayState(false);showControls(true);\nwindow.JDMBack=function(){if(shell.classList.contains('fullscreen'))sairTelaCheiaPlayer();else Aplicativo.fechar()};\nel('downloadButton').onclick=function(){var u=(D.download_url||'').trim();Aplicativo.baixarArquivo(u,D.download_botao||'BAIXAR ARQUIVO',D.download_nome||'')};\nel('vipButton').onclick=function(){Aplicativo.abrirLink(D.vip_url||'https://jatodosmods.com/')};\n</script>\n</body>\n</html>\n", "text/html", "UTF-8", null);
                    }
                });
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
