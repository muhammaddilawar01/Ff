package com.jatodoshackers.returnsffh4v151;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ObjectAnimator;
import android.animation.ValueAnimator;
import android.app.Activity;
import android.app.AlertDialog;
import android.app.Dialog;
import android.app.DownloadManager;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageInfo;
import android.content.res.ColorStateList;
import android.database.Cursor;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.ClipDrawable;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.LayerDrawable;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.provider.MediaStore;
import android.provider.Settings;
import android.telephony.TelephonyManager;
import android.text.Editable;
import android.text.InputFilter;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.util.Base64;
import android.util.Log;
import android.util.SparseBooleanArray;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewAnimationUtils;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.ViewPropertyAnimator;
import android.view.Window;
import android.view.WindowManager;
import android.view.animation.AccelerateDecelerateInterpolator;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.LinearInterpolator;
import android.view.animation.OvershootInterpolator;
import android.view.inputmethod.InputMethodManager;
import android.webkit.CookieManager;
import android.webkit.URLUtil;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.GridLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.ProgressBar;
import android.widget.RadioButton;
import android.widget.RadioGroup;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.Switch;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;
import androidx.constraintlayout.motion.widget.Key;
import androidx.core.app.NotificationCompat;
import androidx.exifinterface.media.ExifInterface;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.firebase.FirebaseApp;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLConnection;
import java.net.URLEncoder;
import java.security.MessageDigest;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.Locale;
import java.util.Random;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.atomic.AtomicBoolean;
import kotlin.UByte;
import org.apache.http.HttpHost;
import org.apache.http.HttpStatus;
import org.apache.http.cookie.ClientCookie;
import org.apache.http.cookie.SM;
import org.apache.http.protocol.HTTP;
import org.bouncycastle.i18n.MessageBundle;
import org.bouncycastle.i18n.TextBundle;
import org.bouncycastle.jcajce.util.AnnotatedPrivateKey;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes88.dex */
public class DesbanidActivity extends AppCompatActivity {
    private AlertDialog.Builder JATO;

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.desbanid);
        initialize(bundle);
        FirebaseApp.initializeApp(this);
        initializeLogic();
    }

    private void initialize(Bundle bundle) {
        this.JATO = new AlertDialog.Builder(this);
    }

    /* JADX WARN: Unreachable blocks removed: 1, instructions: 1 */
    private void initializeLogic() {
        String upperCase;
        String str;
        String lowerCase;
        String upperCase2;
        String string;
        String str2;
        String str3;
        String strSubstring;
        String string2;
        String str4;
        final float f = getResources().getDisplayMetrics().density;
        int color = Color.parseColor("#0E1220");
        int color2 = Color.parseColor("#11182A");
        final int color3 = Color.parseColor("#15192B");
        Color.parseColor("#171E32");
        int color4 = Color.parseColor("#1C243A");
        int color5 = Color.parseColor("#0B1020");
        int color6 = Color.parseColor("#29334D");
        int color7 = Color.parseColor("#F4F7FF");
        int color8 = Color.parseColor("#93A0BD");
        int color9 = Color.parseColor("#FF1E36");
        final int color10 = Color.parseColor("#28D17C");
        Color.parseColor("#FFB52E");
        final JSONObject[] jSONObjectArr = new JSONObject[1];
        JSONArray[] jSONArrayArr = {new JSONArray()};
        CountDownLatch countDownLatch = new CountDownLatch(1);
        String[] strArr = {"https://jatodosmods.com/wp-content/uploads/2026/08/jatouncc.png"};
        String[] strArr2 = {""};
        final String[] strArr3 = {""};
        final String[] strArr4 = {"https://jatodosmods.com/"};
        String[] strArr5 = {"https://jatodosmods.com/obterkey"};
        String[] strArr6 = {"https://jatodosmods.com/wp-json/jato-private/v1/freefire"};
        String[] strArr7 = {"https://jatodosmods.com/garena-check.php"};
        String[] strArr8 = {""};
        String[] strArr9 = {""};
        String[] strArr10 = {""};
        String[] strArr11 = {""};
        String[] strArr12 = {""};
        SharedPreferences sharedPreferences = getSharedPreferences("jato_key_session", 0);
        String[] strArr13 = {sharedPreferences.getString("api_token", "")};
        final int[] iArr = {color9};
        final int[] iArr2 = {color5};
        final int[] iArr3 = {color6};
        final int[] iArr4 = {color7};
        final int[] iArr5 = {color8};
        boolean[] zArr = new boolean[1];
        boolean[] zArr2 = new boolean[1];
        boolean[] zArr3 = new boolean[1];
        String[] strArr14 = {"und"};
        String[] strArr15 = {"Desconhecido"};
        String[] strArr16 = {""};
        String upperCase3 = "";
        String displayLanguage = "";
        try {
            TelephonyManager telephonyManager = (TelephonyManager) getSystemService("phone");
            if (telephonyManager == null) {
                str = "";
            } else {
                String simCountryIso = telephonyManager.getSimCountryIso();
                String networkCountryIso = telephonyManager.getNetworkCountryIso();
                if (simCountryIso == null) {
                    upperCase = "";
                } else {
                    upperCase = simCountryIso.trim().toUpperCase(Locale.US);
                }
                if (networkCountryIso != null) {
                    try {
                        upperCase3 = networkCountryIso.trim().toUpperCase(Locale.US);
                        str = upperCase;
                    } catch (Exception e) {
                        str = upperCase;
                    }
                } else {
                    str = upperCase;
                }
            }
        } catch (Exception e2) {
            upperCase = "";
        }
        try {
            Locale locale = Locale.getDefault();
            if (locale == null) {
                lowerCase = "";
                upperCase2 = "";
            } else {
                String country = locale.getCountry();
                String language = locale.getLanguage();
                if (country == null) {
                    upperCase2 = "";
                } else {
                    upperCase2 = country.trim().toUpperCase(Locale.US);
                }
                if (language == null) {
                    lowerCase = "";
                } else {
                    try {
                        lowerCase = language.trim().toLowerCase(Locale.US);
                    } catch (Exception e3) {
                        lowerCase = "";
                    }
                }
                try {
                    displayLanguage = locale.getDisplayLanguage(locale);
                } catch (Exception e4) {
                    displayLanguage = "";
                }
            }
        } catch (Exception e5) {
            lowerCase = "";
            upperCase2 = "";
        }
        try {
            String str5 = lowerCase.length() == 0 ? "und" : lowerCase;
            String strTrim = ((displayLanguage == null || displayLanguage.trim().length() == 0) ? str5 : displayLanguage).trim();
            if (strTrim.length() > 0) {
                try {
                    StringBuilder sb = new StringBuilder(String.valueOf(strTrim.substring(0, 1).toUpperCase(Locale.getDefault())));
                    if (strTrim.length() > 1) {
                        strSubstring = strTrim.substring(1);
                    } else {
                        strSubstring = "";
                    }
                    string2 = sb.append(strSubstring).toString();
                } catch (Exception e6) {
                    string2 = strTrim;
                }
            } else {
                string2 = strTrim;
            }
            if (str.length() > 0) {
                str4 = str;
            } else {
                str4 = upperCase3.length() > 0 ? upperCase3 : upperCase2;
            }
            strArr16[0] = str4;
            strArr14[0] = str5;
            strArr15[0] = string2;
            zArr[0] = "BR".equalsIgnoreCase(str) || "BR".equalsIgnoreCase(upperCase3) || "BR".equalsIgnoreCase(upperCase2);
            zArr2[0] = "pt".equalsIgnoreCase(str5);
            zArr3[0] = zArr[0] && zArr2[0];
        } catch (Exception e7) {
            zArr[0] = false;
            zArr2[0] = false;
            zArr3[0] = false;
            strArr14[0] = "und";
            strArr15[0] = "Desconhecido";
            strArr16[0] = "";
        }
        final C1JatoRemoteText c1JatoRemoteText = new C1JatoRemoteText(jSONObjectArr);
        final C1JatoInternalScreen c1JatoInternalScreen = new C1JatoInternalScreen(jSONObjectArr, this, c1JatoRemoteText);
        String string3 = Settings.Secure.getString(getContentResolver(), "android_id");
        if (string3 == null || string3.trim().length() == 0) {
            string3 = String.valueOf(Build.FINGERPRINT) + "|" + Build.MODEL;
        }
        try {
            byte[] bArrDigest = MessageDigest.getInstance("SHA-256").digest(string3.getBytes("UTF-8"));
            StringBuilder sb2 = new StringBuilder();
            for (byte b : bArrDigest) {
                sb2.append(String.format(Locale.US, "%02x", Integer.valueOf(b & UByte.MAX_VALUE)));
            }
            string = sb2.toString();
        } catch (Exception e8) {
            string = "";
        }
        long[] jArr = new long[1];
        if (Build.VERSION.SDK_INT >= 21) {
            getWindow().setStatusBarColor(Color.parseColor("#0B0F1B"));
        }
        final C1JatoGameLauncher c1JatoGameLauncher = new C1JatoGameLauncher(jSONObjectArr, this, c1JatoRemoteText, f, iArr3, iArr, iArr4, color10, iArr5);
        final FrameLayout frameLayout = new FrameLayout(this);
        frameLayout.setBackgroundColor(color);
        frameLayout.setAlpha(0.0f);
        frameLayout.setScaleX(0.992f);
        frameLayout.setScaleY(0.992f);
        frameLayout.setTranslationY(6.0f * f);
        frameLayout.setEnabled(false);
        addContentView(frameLayout, new FrameLayout.LayoutParams(-1, -1));
        final LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setBackgroundColor(color);
        frameLayout.addView(linearLayout, new FrameLayout.LayoutParams(-1, -1));
        final LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.setPadding((int) (10.0f * f), (int) (6.0f * f), (int) (10.0f * f), (int) (6.0f * f));
        linearLayout2.setBackgroundColor(color3);
        if (Build.VERSION.SDK_INT >= 21) {
            linearLayout2.setElevation(6.0f * f);
        }
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(-1, (int) (72.0f * f)));
        final TextView textView = new TextView(this);
        textView.setText("☰");
        textView.setTextColor(color7);
        textView.setTextSize(29.0f);
        textView.setGravity(17);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(color4);
        gradientDrawable.setCornerRadius(14.0f * f);
        gradientDrawable.setStroke((int) (1.0f * f), color6);
        textView.setBackground(gradientDrawable);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams((int) (54.0f * f), (int) (54.0f * f));
        layoutParams.setMargins(0, 0, (int) (10.0f * f), 0);
        linearLayout2.addView(textView, layoutParams);
        LinearLayout linearLayout3 = new LinearLayout(this);
        linearLayout3.setOrientation(1);
        linearLayout3.setGravity(16);
        linearLayout2.addView(linearLayout3, new LinearLayout.LayoutParams(0, -2, 1.0f));
        final TextView textView2 = new TextView(this);
        textView2.setText("JATO ADB");
        textView2.setTextColor(color7);
        textView2.setTextSize(21.0f);
        textView2.setTypeface(Typeface.DEFAULT, 1);
        linearLayout3.addView(textView2);
        final TextView textView3 = new TextView(this);
        textView3.setText("Versão atualizada");
        textView3.setTextColor(color9);
        textView3.setTextSize(11.0f);
        textView3.setTypeface(Typeface.DEFAULT, 1);
        linearLayout3.addView(textView3);
        final FrameLayout frameLayout2 = new FrameLayout(this);
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setColor(color4);
        gradientDrawable2.setCornerRadius(13.0f * f);
        gradientDrawable2.setStroke((int) (1.0f * f), color6);
        frameLayout2.setBackground(gradientDrawable2);
        if (Build.VERSION.SDK_INT >= 21) {
            frameLayout2.setElevation(2.0f * f);
        }
        TextView textView4 = new TextView(this);
        textView4.setText("✆");
        textView4.setTextColor(color7);
        textView4.setTextSize(22.0f);
        textView4.setGravity(17);
        textView4.setTypeface(Typeface.DEFAULT, 1);
        GradientDrawable gradientDrawable3 = new GradientDrawable();
        gradientDrawable3.setColor(Color.parseColor("#25D366"));
        gradientDrawable3.setShape(1);
        textView4.setBackground(gradientDrawable3);
        FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams((int) (33.0f * f), (int) (33.0f * f));
        layoutParams2.gravity = 17;
        frameLayout2.addView(textView4, layoutParams2);
        ImageView imageView = new ImageView(this);
        imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
        imageView.setVisibility(8);
        FrameLayout.LayoutParams layoutParams3 = new FrameLayout.LayoutParams((int) (33.0f * f), (int) (33.0f * f));
        layoutParams3.gravity = 17;
        frameLayout2.addView(imageView, layoutParams3);
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams((int) (45.0f * f), (int) (45.0f * f));
        layoutParams4.setMargins(0, 0, (int) (7.0f * f), 0);
        linearLayout2.addView(frameLayout2, layoutParams4);
        final boolean[] zArr4 = new boolean[1];
        final FrameLayout frameLayout3 = new FrameLayout(this);
        GradientDrawable gradientDrawable4 = new GradientDrawable();
        gradientDrawable4.setColor(color4);
        gradientDrawable4.setCornerRadius(13.0f * f);
        gradientDrawable4.setStroke((int) (1.0f * f), color6);
        frameLayout3.setBackground(gradientDrawable4);
        if (Build.VERSION.SDK_INT >= 21) {
            frameLayout3.setElevation(2.0f * f);
        }
        final View view = new View(this) { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.1
            final Paint p = new Paint(1);

            @Override // android.view.View
            protected void onDraw(Canvas canvas) {
                super.onDraw(canvas);
                float width = getWidth() / 2.0f;
                float height = getHeight() / 2.0f;
                if (!zArr4[0]) {
                    this.p.setStyle(Paint.Style.FILL);
                    this.p.setColor(Color.parseColor("#EEF2FF"));
                    canvas.drawCircle(width - (1.0f * f), height, f * 10.0f, this.p);
                    this.p.setColor(color3);
                    canvas.drawCircle((5.0f * f) + width, height - (4.0f * f), f * 9.0f, this.p);
                    this.p.setColor(Color.parseColor("#FFB52E"));
                    canvas.drawCircle((f * 10.0f) + width, (f * 9.0f) + height, 1.7f * f, this.p);
                    return;
                }
                this.p.setStyle(Paint.Style.FILL);
                this.p.setColor(Color.parseColor("#FFD45C"));
                canvas.drawCircle(width, height, 7.5f * f, this.p);
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(f * 2.0f);
                this.p.setStrokeCap(Paint.Cap.ROUND);
                int i = 0;
                while (true) {
                    int i2 = i;
                    if (i2 < 8) {
                        double radians = Math.toRadians(i2 * 45);
                        canvas.drawLine(width + (((float) Math.cos(radians)) * f * 12.0f), height + (((float) Math.sin(radians)) * f * 12.0f), width + (((float) Math.cos(radians)) * f * 15.5f), height + (((float) Math.sin(radians)) * f * 15.5f), this.p);
                        i = i2 + 1;
                    } else {
                        return;
                    }
                }
            }
        };
        frameLayout3.addView(view, new FrameLayout.LayoutParams(-1, -1));
        linearLayout2.addView(frameLayout3, new LinearLayout.LayoutParams((int) (45.0f * f), (int) (45.0f * f)));
        final ScrollView scrollView = new ScrollView(this);
        scrollView.setFillViewport(true);
        scrollView.setVerticalScrollBarEnabled(false);
        linearLayout.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        LinearLayout linearLayout4 = new LinearLayout(this);
        linearLayout4.setOrientation(1);
        linearLayout4.setPadding((int) (18.0f * f), (int) (22.0f * f), (int) (18.0f * f), (int) (34.0f * f));
        scrollView.addView(linearLayout4, new FrameLayout.LayoutParams(-1, -2));
        final LinearLayout linearLayout5 = new LinearLayout(this);
        linearLayout5.setOrientation(0);
        linearLayout5.setGravity(16);
        linearLayout5.setPadding((int) (15.0f * f), (int) (15.0f * f), (int) (15.0f * f), (int) (15.0f * f));
        GradientDrawable gradientDrawable5 = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{Color.parseColor("#1A2942"), Color.parseColor("#101A2C")});
        gradientDrawable5.setCornerRadius(22.0f * f);
        gradientDrawable5.setStroke((int) (1.0f * f), color6);
        linearLayout5.setBackground(gradientDrawable5);
        if (Build.VERSION.SDK_INT >= 21) {
            linearLayout5.setElevation(4.0f * f);
        }
        LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams5.setMargins(0, 0, 0, (int) (12.0f * f));
        linearLayout4.addView(linearLayout5, layoutParams5);
        final FrameLayout frameLayout4 = new FrameLayout(this);
        GradientDrawable gradientDrawable6 = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{Color.parseColor("#243650"), Color.parseColor("#111B2D")});
        gradientDrawable6.setCornerRadius(20.0f * f);
        gradientDrawable6.setStroke((int) (1.0f * f), color6);
        frameLayout4.setBackground(gradientDrawable6);
        if (Build.VERSION.SDK_INT >= 21) {
            frameLayout4.setElevation(3.0f * f);
        }
        linearLayout5.addView(frameLayout4, new LinearLayout.LayoutParams((int) (78.0f * f), (int) (78.0f * f)));
        ImageView imageView2 = new ImageView(this);
        imageView2.setScaleType(ImageView.ScaleType.CENTER_CROP);
        imageView2.setAlpha(0.0f);
        GradientDrawable gradientDrawable7 = new GradientDrawable();
        gradientDrawable7.setColor(Color.parseColor("#101728"));
        gradientDrawable7.setCornerRadius(17.0f * f);
        imageView2.setBackground(gradientDrawable7);
        if (Build.VERSION.SDK_INT >= 21) {
            imageView2.setClipToOutline(true);
        }
        FrameLayout.LayoutParams layoutParams6 = new FrameLayout.LayoutParams((int) (66.0f * f), (int) (66.0f * f));
        layoutParams6.gravity = 17;
        frameLayout4.addView(imageView2, layoutParams6);
        TextView textView5 = new TextView(this);
        textView5.setText("J");
        textView5.setTextColor(color7);
        textView5.setTextSize(26.0f);
        textView5.setGravity(17);
        textView5.setTypeface(Typeface.DEFAULT, 1);
        GradientDrawable gradientDrawable8 = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{color9, Color.parseColor("#B80D24")});
        gradientDrawable8.setCornerRadius(17.0f * f);
        textView5.setBackground(gradientDrawable8);
        textView5.setVisibility(8);
        frameLayout4.addView(textView5, layoutParams6);
        ProgressBar progressBar = new ProgressBar(this);
        if (Build.VERSION.SDK_INT >= 21) {
            progressBar.setIndeterminateTintList(ColorStateList.valueOf(color9));
        }
        FrameLayout.LayoutParams layoutParams7 = new FrameLayout.LayoutParams((int) (36.0f * f), (int) (36.0f * f));
        layoutParams7.gravity = 17;
        frameLayout4.addView(progressBar, layoutParams7);
        LinearLayout linearLayout6 = new LinearLayout(this);
        linearLayout6.setOrientation(1);
        linearLayout6.setGravity(16);
        linearLayout6.setPadding((int) (14.0f * f), 0, 0, 0);
        linearLayout5.addView(linearLayout6, new LinearLayout.LayoutParams(0, -2, 1.0f));
        final TextView textView6 = new TextView(this);
        textView6.setText("PAINEL PRINCIPAL");
        textView6.setTextColor(color8);
        textView6.setTextSize(9.0f);
        textView6.setLetterSpacing(0.1f);
        textView6.setTypeface(Typeface.DEFAULT, 1);
        linearLayout6.addView(textView6);
        final TextView textView7 = new TextView(this);
        textView7.setText("JATO ADB PROXY");
        textView7.setTextColor(color7);
        textView7.setTextSize(21.0f);
        textView7.setTypeface(Typeface.DEFAULT, 1);
        textView7.setPadding(0, (int) (3.0f * f), 0, 0);
        linearLayout6.addView(textView7);
        final TextView textView8 = new TextView(this);
        textView8.setText("●  SISTEMA ONLINE");
        textView8.setTextColor(color10);
        textView8.setTextSize(10.0f);
        textView8.setTypeface(Typeface.DEFAULT, 1);
        textView8.setPadding(0, (int) (5.0f * f), 0, 0);
        linearLayout6.addView(textView8);
        final TextView textView9 = new TextView(this);
        textView9.setText("V30");
        textView9.setTextColor(color7);
        textView9.setTextSize(10.0f);
        textView9.setGravity(17);
        textView9.setTypeface(Typeface.DEFAULT, 1);
        GradientDrawable gradientDrawable9 = new GradientDrawable();
        gradientDrawable9.setColor(color9);
        gradientDrawable9.setCornerRadius(12.0f * f);
        textView9.setBackground(gradientDrawable9);
        LinearLayout.LayoutParams layoutParams8 = new LinearLayout.LayoutParams((int) (44.0f * f), (int) (28.0f * f));
        layoutParams8.setMargins((int) (7.0f * f), 0, 0, 0);
        linearLayout5.addView(textView9, layoutParams8);
        final LinearLayout linearLayout7 = new LinearLayout(this);
        linearLayout7.setOrientation(0);
        linearLayout7.setGravity(16);
        linearLayout7.setPadding((int) (14.0f * f), (int) (12.0f * f), (int) (14.0f * f), (int) (12.0f * f));
        GradientDrawable gradientDrawable10 = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{Color.parseColor("#17243A"), Color.parseColor("#111B2E")});
        gradientDrawable10.setCornerRadius(17.0f * f);
        gradientDrawable10.setStroke((int) (1.0f * f), color6);
        linearLayout7.setBackground(gradientDrawable10);
        LinearLayout.LayoutParams layoutParams9 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams9.setMargins(0, 0, 0, (int) (18.0f * f));
        linearLayout4.addView(linearLayout7, layoutParams9);
        final TextView textView10 = new TextView(this);
        textView10.setText(ExifInterface.GPS_MEASUREMENT_IN_PROGRESS);
        textView10.setTextColor(color7);
        textView10.setTextSize(17.0f);
        textView10.setGravity(17);
        textView10.setTypeface(Typeface.DEFAULT, 1);
        GradientDrawable gradientDrawable11 = new GradientDrawable();
        gradientDrawable11.setColor(Color.parseColor("#1C2A43"));
        gradientDrawable11.setCornerRadius(13.0f * f);
        gradientDrawable11.setStroke((int) (1.0f * f), color6);
        textView10.setBackground(gradientDrawable11);
        linearLayout7.addView(textView10, new LinearLayout.LayoutParams((int) (44.0f * f), (int) (44.0f * f)));
        LinearLayout linearLayout8 = new LinearLayout(this);
        linearLayout8.setOrientation(1);
        linearLayout8.setPadding((int) (11.0f * f), 0, 0, 0);
        linearLayout7.addView(linearLayout8, new LinearLayout.LayoutParams(0, -2, 1.0f));
        final TextView textView11 = new TextView(this);
        textView11.setText("Android " + Build.VERSION.RELEASE + "  •  " + Build.MODEL);
        textView11.setTextColor(color7);
        textView11.setTextSize(12.0f);
        textView11.setTypeface(Typeface.DEFAULT, 1);
        linearLayout8.addView(textView11);
        final TextView textView12 = new TextView(this);
        StringBuilder sbAppend = new StringBuilder("Idioma: ").append(strArr15[0]);
        if (strArr16[0].length() > 0) {
            str2 = " • " + strArr16[0];
        } else {
            str2 = "";
        }
        StringBuilder sbAppend2 = sbAppend.append(str2);
        if (zArr3[0]) {
            str3 = " • acesso completo";
        } else {
            str3 = " • modo básico";
        }
        textView12.setText(sbAppend2.append(str3).toString());
        textView12.setTextColor(color8);
        textView12.setTextSize(10.0f);
        textView12.setPadding(0, (int) (4.0f * f), 0, 0);
        linearLayout8.addView(textView12);
        TextView textView13 = new TextView(this);
        textView13.setText("OK");
        textView13.setTextColor(color10);
        textView13.setTextSize(9.0f);
        textView13.setGravity(17);
        textView13.setTypeface(Typeface.DEFAULT, 1);
        GradientDrawable gradientDrawable12 = new GradientDrawable();
        gradientDrawable12.setColor(Color.parseColor("#10271F"));
        gradientDrawable12.setCornerRadius(11.0f * f);
        gradientDrawable12.setStroke((int) (1.0f * f), Color.parseColor("#1E6B4B"));
        textView13.setBackground(gradientDrawable12);
        linearLayout7.addView(textView13, new LinearLayout.LayoutParams((int) (42.0f * f), (int) (28.0f * f)));
        LinearLayout linearLayout9 = new LinearLayout(this);
        linearLayout9.setOrientation(0);
        linearLayout9.setGravity(16);
        linearLayout4.addView(linearLayout9, new LinearLayout.LayoutParams(-1, (int) (48.0f * f)));
        final View view2 = new View(this);
        view2.setBackgroundColor(color9);
        linearLayout9.addView(view2, new LinearLayout.LayoutParams(0, (int) (3.0f * f), 1.0f));
        final TextView textView14 = new TextView(this);
        textView14.setText("VERIFICADOR");
        textView14.setTextColor(color7);
        textView14.setTextSize(16.0f);
        textView14.setGravity(17);
        textView14.setTypeface(Typeface.DEFAULT, 1);
        GradientDrawable gradientDrawable13 = new GradientDrawable();
        gradientDrawable13.setColor(color2);
        gradientDrawable13.setCornerRadius(8.0f * f);
        gradientDrawable13.setStroke((int) (2.0f * f), color9);
        textView14.setBackground(gradientDrawable13);
        linearLayout9.addView(textView14, new LinearLayout.LayoutParams((int) (152.0f * f), (int) (40.0f * f)));
        final View view3 = new View(this);
        view3.setBackgroundColor(color9);
        linearLayout9.addView(view3, new LinearLayout.LayoutParams(0, (int) (3.0f * f), 1.0f));
        final LinearLayout linearLayout10 = new LinearLayout(this);
        linearLayout10.setOrientation(1);
        linearLayout10.setPadding((int) (18.0f * f), (int) (17.0f * f), (int) (18.0f * f), (int) (17.0f * f));
        GradientDrawable gradientDrawable14 = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{Color.parseColor("#19243A"), Color.parseColor("#131B2C")});
        gradientDrawable14.setCornerRadius(16.0f * f);
        gradientDrawable14.setStroke((int) (1.0f * f), color6);
        linearLayout10.setBackground(gradientDrawable14);
        LinearLayout.LayoutParams layoutParams10 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams10.setMargins(0, (int) (12.0f * f), 0, (int) (22.0f * f));
        linearLayout4.addView(linearLayout10, layoutParams10);
        LinearLayout linearLayout11 = new LinearLayout(this);
        linearLayout11.setOrientation(0);
        linearLayout11.setGravity(16);
        linearLayout10.addView(linearLayout11);
        LinearLayout linearLayout12 = new LinearLayout(this);
        linearLayout12.setOrientation(1);
        linearLayout11.addView(linearLayout12, new LinearLayout.LayoutParams(0, -2, 1.0f));
        final TextView textView15 = new TextView(this);
        textView15.setText("Verificador de Conta");
        textView15.setTextColor(color7);
        textView15.setTextSize(16.0f);
        textView15.setTypeface(Typeface.DEFAULT, 1);
        linearLayout12.addView(textView15);
        final TextView textView16 = new TextView(this);
        textView16.setText("Consultar pelo ID do jogador");
        textView16.setTextColor(color8);
        textView16.setTextSize(11.0f);
        textView16.setPadding(0, (int) (4.0f * f), 0, 0);
        linearLayout12.addView(textView16);
        final boolean[] zArr5 = new boolean[1];
        final boolean[] zArr6 = new boolean[1];
        final FrameLayout frameLayout5 = new FrameLayout(this);
        GradientDrawable gradientDrawable15 = new GradientDrawable();
        gradientDrawable15.setColor(color5);
        gradientDrawable15.setCornerRadius(18.0f * f);
        gradientDrawable15.setStroke((int) (2.0f * f), color6);
        frameLayout5.setBackground(gradientDrawable15);
        linearLayout11.addView(frameLayout5, new LinearLayout.LayoutParams((int) (62.0f * f), (int) (34.0f * f)));
        final View view4 = new View(this);
        GradientDrawable gradientDrawable16 = new GradientDrawable();
        gradientDrawable16.setColor(Color.parseColor("#8E98AD"));
        gradientDrawable16.setShape(1);
        view4.setBackground(gradientDrawable16);
        FrameLayout.LayoutParams layoutParams11 = new FrameLayout.LayoutParams((int) (28.0f * f), (int) (28.0f * f));
        layoutParams11.gravity = 19;
        layoutParams11.setMargins((int) (3.0f * f), 0, 0, 0);
        frameLayout5.addView(view4, layoutParams11);
        final TextView textView17 = new TextView(this);
        textView17.setText("Gere uma Key de 1 hora vinculada a este aparelho para liberar o Verificador.");
        textView17.setTextColor(color8);
        textView17.setTextSize(12.0f);
        textView17.setLineSpacing(0.0f, 1.12f);
        textView17.setPadding(0, (int) (14.0f * f), 0, (int) (13.0f * f));
        linearLayout10.addView(textView17);
        final TextView textView18 = new TextView(this);
        textView18.setText("ABRIR VERIFICADOR");
        textView18.setTextColor(color7);
        textView18.setTextSize(13.0f);
        textView18.setGravity(17);
        textView18.setTypeface(Typeface.DEFAULT, 1);
        GradientDrawable gradientDrawable17 = new GradientDrawable();
        gradientDrawable17.setColor(color9);
        gradientDrawable17.setCornerRadius(11.0f * f);
        textView18.setBackground(gradientDrawable17);
        textView18.setEnabled(false);
        textView18.setAlpha(0.38f);
        linearLayout10.addView(textView18, new LinearLayout.LayoutParams(-1, (int) (50.0f * f)));
        Runnable runnable = new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.2
            @Override // java.lang.Runnable
            public void run() {
                float f2;
                JSONObject jSONObjectOptJSONObject;
                boolean zOptBoolean = true;
                zArr5[0] = true;
                zArr6[0] = true;
                GradientDrawable gradientDrawable18 = new GradientDrawable();
                gradientDrawable18.setColor(iArr[0]);
                gradientDrawable18.setCornerRadius(18.0f * f);
                gradientDrawable18.setStroke((int) (2.0f * f), iArr[0]);
                frameLayout5.setBackground(gradientDrawable18);
                GradientDrawable gradientDrawable19 = new GradientDrawable();
                gradientDrawable19.setColor(iArr4[0]);
                gradientDrawable19.setShape(1);
                view4.setBackground(gradientDrawable19);
                view4.animate().translationX(28.0f * f).rotation(360.0f).setDuration(230L).start();
                try {
                    if (jSONObjectArr[0] != null) {
                        JSONObject jSONObjectOptJSONObject2 = jSONObjectArr[0].optJSONObject("features");
                        if (jSONObjectOptJSONObject2 != null) {
                            jSONObjectOptJSONObject = jSONObjectOptJSONObject2.optJSONObject("verifier");
                        } else {
                            jSONObjectOptJSONObject = null;
                        }
                        if (jSONObjectOptJSONObject != null) {
                            zOptBoolean = jSONObjectOptJSONObject.optBoolean("enabled", true);
                        }
                    }
                } catch (Exception e9) {
                }
                textView18.setEnabled(zOptBoolean);
                ViewPropertyAnimator viewPropertyAnimatorAnimate = textView18.animate();
                if (zOptBoolean) {
                    f2 = 1.0f;
                } else {
                    f2 = 0.38f;
                }
                viewPropertyAnimatorAnimate.alpha(f2).setDuration(180L).start();
            }
        };
        Runnable runnable2 = new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.3
            @Override // java.lang.Runnable
            public void run() {
                zArr5[0] = false;
                zArr6[0] = false;
                int i = iArr2[0];
                int i2 = iArr3[0];
                GradientDrawable gradientDrawable18 = new GradientDrawable();
                gradientDrawable18.setColor(i);
                gradientDrawable18.setCornerRadius(18.0f * f);
                gradientDrawable18.setStroke((int) (2.0f * f), i2);
                frameLayout5.setBackground(gradientDrawable18);
                GradientDrawable gradientDrawable19 = new GradientDrawable();
                gradientDrawable19.setColor(Color.parseColor("#8E98AD"));
                gradientDrawable19.setShape(1);
                view4.setBackground(gradientDrawable19);
                view4.animate().translationX(0.0f).rotation(0.0f).setDuration(220L).start();
                textView18.setEnabled(false);
                textView18.animate().alpha(0.38f).setDuration(150L).start();
            }
        };
        final AnonymousClass4 anonymousClass4 = new AnonymousClass4(jSONObjectArr, this, zArr5, runnable2, zArr4, f, color9, string, c1JatoRemoteText, color7, strArr13, jArr, sharedPreferences, zArr6, runnable, strArr5);
        frameLayout5.setOnClickListener(anonymousClass4);
        linearLayout10.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.5
            @Override // android.view.View.OnClickListener
            public void onClick(View view5) {
                ViewPropertyAnimator duration = linearLayout10.animate().scaleX(0.988f).scaleY(0.988f).setDuration(65L);
                final LinearLayout linearLayout13 = linearLayout10;
                final View.OnClickListener onClickListener = anonymousClass4;
                duration.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.5.1
                    @Override // java.lang.Runnable
                    public void run() {
                        linearLayout13.animate().scaleX(1.0f).scaleY(1.0f).setDuration(95L).start();
                        onClickListener.onClick(linearLayout13);
                    }
                }).start();
            }
        });
        long j = sharedPreferences.getLong("expires_at_ms", 0L);
        String string4 = sharedPreferences.getString("device", "");
        String string5 = sharedPreferences.getString("api_token", "");
        if (string.equals(string4) && j > System.currentTimeMillis() && string5.matches("[a-fA-F0-9]{64}")) {
            strArr13[0] = string5;
            jArr[0] = j;
            zArr6[0] = true;
        } else {
            strArr13[0] = "";
            sharedPreferences.edit().clear().apply();
        }
        new Object() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.1JatoDownloader
            void download(String str6, String str7, String str8) {
                NetworkInfo activeNetworkInfo;
                String strTrim2;
                boolean zDelete;
                int color11 = Color.parseColor("#E50914");
                final int color12 = Color.parseColor("#FF3344");
                int color13 = Color.parseColor("#080A12");
                int color14 = Color.parseColor("#0E1220");
                int color15 = Color.parseColor("#65121C");
                int color16 = Color.parseColor("#AAB2C8");
                String str9 = c1JatoRemoteText.get("download_package_ready", "PACOTE SEGURO PRONTO PARA CARREGAR");
                final AtomicBoolean atomicBoolean = new AtomicBoolean(false);
                final C1JatoInternalScreen c1JatoInternalScreen2 = c1JatoInternalScreen;
                final Activity activity = this;
                final Runnable runnable3 = new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.1JatoDownloader.1
                    @Override // java.lang.Runnable
                    public void run() {
                        if (atomicBoolean.compareAndSet(false, true)) {
                            DesbanidActivity desbanidActivity = DesbanidActivity.this;
                            final C1JatoInternalScreen c1JatoInternalScreen3 = c1JatoInternalScreen2;
                            final AtomicBoolean atomicBoolean2 = atomicBoolean;
                            final Activity activity2 = activity;
                            desbanidActivity.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.1JatoDownloader.1.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    try {
                                        if (!c1JatoInternalScreen3.openTutorial()) {
                                            atomicBoolean2.set(false);
                                        }
                                    } catch (Exception e9) {
                                        atomicBoolean2.set(false);
                                        Toast.makeText(activity2, "Download não concluído. Use o tutorial para continuar.", 1).show();
                                    }
                                }
                            });
                        }
                    }
                };
                ConnectivityManager connectivityManager = (ConnectivityManager) DesbanidActivity.this.getSystemService("connectivity");
                if (connectivityManager == null) {
                    activeNetworkInfo = null;
                } else {
                    try {
                        activeNetworkInfo = connectivityManager.getActiveNetworkInfo();
                    } catch (Exception e9) {
                        activeNetworkInfo = null;
                    }
                }
                if (activeNetworkInfo == null || !activeNetworkInfo.isConnected()) {
                    Toast.makeText(this, c1JatoRemoteText.get("toast_download_no_internet", "Sem conexão com a internet."), 1).show();
                    return;
                }
                if (str6 == null) {
                    strTrim2 = "";
                } else {
                    try {
                        try {
                            strTrim2 = str6.trim();
                        } catch (SecurityException e10) {
                            Toast.makeText(this, c1JatoRemoteText.get("toast_download_permission", "Falha de permissão para iniciar o download."), 1).show();
                            runnable3.run();
                            return;
                        }
                    } catch (Exception e11) {
                        Toast.makeText(this, c1JatoRemoteText.get("toast_download_start_error", "Não foi possível iniciar o download."), 1).show();
                        runnable3.run();
                        return;
                    }
                }
                if (strTrim2.equals("")) {
                    Toast.makeText(this, c1JatoRemoteText.get("toast_download_empty_url", "Link de download vazio."), 1).show();
                    runnable3.run();
                    return;
                }
                String scheme = Uri.parse(strTrim2).getScheme();
                if (scheme == null || (!scheme.equalsIgnoreCase(HttpHost.DEFAULT_SCHEME_NAME) && !scheme.equalsIgnoreCase("https"))) {
                    Toast.makeText(this, c1JatoRemoteText.get("toast_download_bad_url", "Link de download inválido."), 1).show();
                    runnable3.run();
                    return;
                }
                String strTrim3 = str8 == null ? "" : str8.trim();
                if (strTrim3.equals("")) {
                    strTrim3 = URLUtil.guessFileName(strTrim2, null, null);
                }
                if (strTrim3 == null || strTrim3.trim().equals("")) {
                    strTrim3 = "arquivo_" + System.currentTimeMillis();
                }
                final String strReplace = strTrim3.replace("/", "_").replace("\\", "_").replace(":", "_").replace("*", "_").replace("?", "_").replace("\"", "_").replace("<", "_").replace(">", "_").replace("|", "_");
                String strTrim4 = str7 == null ? "" : str7.trim();
                if (strTrim4.equals("")) {
                    strTrim4 = Environment.DIRECTORY_DOWNLOADS;
                }
                final String strReplace2 = strTrim4.replace("\\", "/");
                while (strReplace2.startsWith("/")) {
                    strReplace2 = strReplace2.substring(1);
                }
                while (strReplace2.endsWith("/") && strReplace2.length() > 1) {
                    strReplace2 = strReplace2.substring(0, strReplace2.length() - 1);
                }
                if (strReplace2.trim().equals("")) {
                    strReplace2 = Environment.DIRECTORY_DOWNLOADS;
                }
                DownloadManager.Request request = new DownloadManager.Request(Uri.parse(strTrim2));
                request.setTitle(strReplace);
                request.setDescription("Baixando arquivo...");
                String cookie = CookieManager.getInstance().getCookie(strTrim2);
                if (cookie != null && !cookie.trim().equals("")) {
                    request.addRequestHeader(SM.COOKIE, cookie);
                }
                String property = System.getProperty("http.agent");
                if (property != null && !property.trim().equals("")) {
                    request.addRequestHeader("User-Agent", property);
                }
                String strGuessContentTypeFromName = URLConnection.guessContentTypeFromName(strReplace);
                if (strGuessContentTypeFromName != null) {
                    request.setMimeType(strGuessContentTypeFromName);
                }
                request.allowScanningByMediaScanner();
                request.setNotificationVisibility(2);
                request.setDestinationInExternalPublicDir(strReplace2, strReplace);
                final DownloadManager downloadManager = (DownloadManager) DesbanidActivity.this.getSystemService("download");
                if (downloadManager == null) {
                    Toast.makeText(this, c1JatoRemoteText.get("toast_download_manager", "Gerenciador de downloads indisponível."), 1).show();
                    runnable3.run();
                    return;
                }
                File file = new File(Environment.getExternalStorageDirectory(), strReplace2);
                try {
                    if (!file.exists()) {
                        file.mkdirs();
                    }
                } catch (Exception e12) {
                }
                File file2 = new File(file, strReplace);
                Cursor cursorQuery = null;
                try {
                    try {
                        cursorQuery = downloadManager.query(new DownloadManager.Query());
                        if (cursorQuery != null) {
                            int columnIndex = cursorQuery.getColumnIndex("_id");
                            int columnIndex2 = cursorQuery.getColumnIndex("local_uri");
                            if (columnIndex >= 0 && columnIndex2 >= 0) {
                                while (cursorQuery.moveToNext()) {
                                    String string6 = cursorQuery.getString(columnIndex2);
                                    if (string6 != null && !string6.trim().equals("")) {
                                        try {
                                            String path = Uri.parse(string6).getPath();
                                            if (path != null && !path.trim().equals("") && new File(path).getAbsolutePath().equals(file2.getAbsolutePath())) {
                                                try {
                                                    downloadManager.remove(cursorQuery.getLong(columnIndex));
                                                } catch (Exception e13) {
                                                }
                                            }
                                        } catch (Exception e14) {
                                        }
                                    }
                                }
                            }
                        }
                        if (cursorQuery != null) {
                            try {
                                cursorQuery.close();
                            } catch (Exception e15) {
                            }
                        }
                    } catch (Throwable th) {
                        if (cursorQuery != null) {
                            try {
                                cursorQuery.close();
                            } catch (Exception e16) {
                            }
                        }
                        throw th;
                    }
                } catch (Exception e17) {
                    if (cursorQuery != null) {
                        try {
                            cursorQuery.close();
                        } catch (Exception e18) {
                        }
                    }
                }
                if (file2.exists()) {
                    try {
                        zDelete = file2.delete();
                    } catch (Exception e19) {
                        zDelete = false;
                    }
                    if (!zDelete && file2.exists() && Build.VERSION.SDK_INT >= 29) {
                        String strSubstring2 = strReplace2;
                        while (strSubstring2.startsWith("/")) {
                            try {
                                strSubstring2 = strSubstring2.substring(1);
                            } catch (Exception e20) {
                                zDelete = !file2.exists();
                            }
                        }
                        if (!strSubstring2.endsWith("/")) {
                            strSubstring2 = String.valueOf(strSubstring2) + "/";
                        }
                        zDelete = DesbanidActivity.this.getContentResolver().delete(MediaStore.Downloads.EXTERNAL_CONTENT_URI, "_display_name=? AND relative_path=?", new String[]{strReplace, strSubstring2}) > 0 || !file2.exists();
                    }
                    if (!zDelete && file2.exists()) {
                        Toast.makeText(this, "Android/SDK não compatível, siga o tutorial.", 1).show();
                        runnable3.run();
                        return;
                    }
                }
                final long jEnqueue = downloadManager.enqueue(request);
                final AtomicBoolean atomicBoolean2 = new AtomicBoolean(false);
                final AtomicBoolean atomicBoolean3 = new AtomicBoolean(true);
                final float f2 = DesbanidActivity.this.getResources().getDisplayMetrics().density;
                LinearLayout linearLayout13 = new LinearLayout(this);
                linearLayout13.setOrientation(1);
                linearLayout13.setPadding((int) (22.0f * f2), (int) (20.0f * f2), (int) (22.0f * f2), (int) (22.0f * f2));
                GradientDrawable gradientDrawable18 = new GradientDrawable();
                gradientDrawable18.setColor(color13);
                gradientDrawable18.setCornerRadius(24.0f * f2);
                gradientDrawable18.setStroke(1, color11);
                linearLayout13.setBackground(gradientDrawable18);
                LinearLayout linearLayout14 = new LinearLayout(this);
                linearLayout14.setOrientation(0);
                linearLayout14.setGravity(16);
                final TextView textView19 = new TextView(this);
                textView19.setText("●");
                textView19.setTextSize(17.0f);
                textView19.setTextColor(color12);
                linearLayout14.addView(textView19);
                TextView textView20 = new TextView(this);
                textView20.setText("  " + c1JatoRemoteText.get("download_title", "DOWNLOAD"));
                textView20.setTextColor(-1);
                textView20.setTextSize(19.0f);
                textView20.setTypeface(Typeface.MONOSPACE, 1);
                linearLayout14.addView(textView20);
                linearLayout13.addView(linearLayout14);
                TextView textView21 = new TextView(this);
                textView21.setText(c1JatoRemoteText.get("download_secure_status", "CONEXÃO SEGURA • SERVIDOR PROTEGIDO"));
                textView21.setTextColor(color12);
                textView21.setTextSize(10.0f);
                textView21.setTypeface(Typeface.MONOSPACE, 0);
                LinearLayout.LayoutParams layoutParams12 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams12.topMargin = (int) (4.0f * f2);
                textView21.setLayoutParams(layoutParams12);
                linearLayout13.addView(textView21);
                final View view5 = new View(this);
                GradientDrawable gradientDrawable19 = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{0, color11, color12, color11, 0});
                gradientDrawable19.setCornerRadius(4.0f * f2);
                view5.setBackground(gradientDrawable19);
                LinearLayout.LayoutParams layoutParams13 = new LinearLayout.LayoutParams(-1, (int) (3.0f * f2));
                layoutParams13.topMargin = (int) (13.0f * f2);
                layoutParams13.bottomMargin = (int) (14.0f * f2);
                view5.setLayoutParams(layoutParams13);
                linearLayout13.addView(view5);
                TextView textView22 = new TextView(this);
                textView22.setText(c1JatoRemoteText.get("download_package_label", "PACOTE SELECIONADO"));
                textView22.setTextColor(Color.parseColor("#737D98"));
                textView22.setTextSize(9.0f);
                textView22.setTypeface(Typeface.MONOSPACE, 1);
                linearLayout13.addView(textView22);
                TextView textView23 = new TextView(this);
                textView23.setText(str9);
                textView23.setTextColor(Color.parseColor("#F4F6FF"));
                textView23.setTextSize(13.0f);
                textView23.setTypeface(Typeface.MONOSPACE, 1);
                textView23.setSingleLine(false);
                LinearLayout.LayoutParams layoutParams14 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams14.topMargin = (int) (3.0f * f2);
                textView23.setLayoutParams(layoutParams14);
                linearLayout13.addView(textView23);
                final TextView textView24 = new TextView(this);
                textView24.setText(String.valueOf(c1JatoRemoteText.get("download_auth_log", "> AUTENTICANDO CONEXÃO...")) + "\n> PREPARANDO DOWNLOAD_");
                textView24.setTextColor(color12);
                textView24.setTextSize(11.0f);
                textView24.setTypeface(Typeface.MONOSPACE, 0);
                textView24.setLineSpacing(0.0f, 1.15f);
                textView24.setPadding((int) (13.0f * f2), (int) (11.0f * f2), (int) (13.0f * f2), (int) (11.0f * f2));
                GradientDrawable gradientDrawable20 = new GradientDrawable();
                gradientDrawable20.setColor(color14);
                gradientDrawable20.setCornerRadius(13.0f * f2);
                gradientDrawable20.setStroke(1, color15);
                textView24.setBackground(gradientDrawable20);
                LinearLayout.LayoutParams layoutParams15 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams15.topMargin = (int) (14.0f * f2);
                textView24.setLayoutParams(layoutParams15);
                linearLayout13.addView(textView24);
                LinearLayout linearLayout15 = new LinearLayout(this);
                linearLayout15.setOrientation(0);
                linearLayout15.setGravity(16);
                LinearLayout.LayoutParams layoutParams16 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams16.topMargin = (int) (18.0f * f2);
                linearLayout15.setLayoutParams(layoutParams16);
                final TextView textView25 = new TextView(this);
                textView25.setText(c1JatoRemoteText.get("download_preparing", "PREPARANDO..."));
                textView25.setTextColor(-1);
                textView25.setTextSize(13.0f);
                textView25.setTypeface(Typeface.MONOSPACE, 1);
                textView25.setLayoutParams(new LinearLayout.LayoutParams(0, -2, 1.0f));
                final TextView textView26 = new TextView(this);
                textView26.setText("0%");
                textView26.setTextColor(color12);
                textView26.setTextSize(17.0f);
                textView26.setTypeface(Typeface.MONOSPACE, 1);
                linearLayout15.addView(textView25);
                linearLayout15.addView(textView26);
                linearLayout13.addView(linearLayout15);
                final ProgressBar progressBar2 = new ProgressBar(this, null, android.R.attr.progressBarStyleHorizontal);
                progressBar2.setMax(100);
                progressBar2.setProgress(0);
                if (Build.VERSION.SDK_INT >= 21) {
                    progressBar2.setProgressTintList(ColorStateList.valueOf(color11));
                    progressBar2.setProgressBackgroundTintList(ColorStateList.valueOf(Color.parseColor("#251018")));
                }
                LinearLayout.LayoutParams layoutParams17 = new LinearLayout.LayoutParams(-1, (int) (9.0f * f2));
                layoutParams17.topMargin = (int) (11.0f * f2);
                progressBar2.setLayoutParams(layoutParams17);
                linearLayout13.addView(progressBar2);
                final TextView textView27 = new TextView(this);
                textView27.setText(c1JatoRemoteText.get("download_progress_initial", "0,0 MB de -- MB"));
                textView27.setTextColor(color16);
                textView27.setTextSize(12.0f);
                textView27.setGravity(17);
                textView27.setTypeface(Typeface.MONOSPACE, 1);
                LinearLayout.LayoutParams layoutParams18 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams18.topMargin = (int) (8.0f * f2);
                textView27.setLayoutParams(layoutParams18);
                linearLayout13.addView(textView27);
                final TextView textView28 = new TextView(this);
                textView28.setText(c1JatoRemoteText.get("download_loading_message", "Baixando o recurso para a pasta configurada..."));
                textView28.setTextColor(Color.parseColor("#777F96"));
                textView28.setTextSize(11.0f);
                textView28.setGravity(17);
                textView28.setTypeface(Typeface.MONOSPACE, 0);
                LinearLayout.LayoutParams layoutParams19 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams19.topMargin = (int) (7.0f * f2);
                textView28.setLayoutParams(layoutParams19);
                linearLayout13.addView(textView28);
                final TextView textView29 = new TextView(this);
                textView29.setText(c1JatoRemoteText.get("download_tutorial_button", "ABRIR TUTORIAL"));
                textView29.setTextColor(-1);
                textView29.setTextSize(12.0f);
                textView29.setGravity(17);
                textView29.setTypeface(Typeface.DEFAULT, 1);
                textView29.setPadding((int) (12.0f * f2), (int) (12.0f * f2), (int) (12.0f * f2), (int) (12.0f * f2));
                GradientDrawable gradientDrawable21 = new GradientDrawable();
                gradientDrawable21.setColor(color11);
                gradientDrawable21.setCornerRadius(13.0f * f2);
                textView29.setBackground(gradientDrawable21);
                textView29.setVisibility(8);
                LinearLayout.LayoutParams layoutParams20 = new LinearLayout.LayoutParams(-1, (int) (50.0f * f2));
                layoutParams20.topMargin = (int) (14.0f * f2);
                textView29.setLayoutParams(layoutParams20);
                linearLayout13.addView(textView29);
                final AlertDialog alertDialogCreate = new AlertDialog.Builder(this).setView(linearLayout13).setCancelable(false).create();
                alertDialogCreate.show();
                final C1JatoInternalScreen c1JatoInternalScreen3 = c1JatoInternalScreen;
                textView29.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.1JatoDownloader.2
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view6) {
                        if (c1JatoInternalScreen3.openTutorial() && alertDialogCreate.isShowing()) {
                            alertDialogCreate.dismiss();
                        }
                    }
                });
                if (alertDialogCreate.getWindow() != null) {
                    alertDialogCreate.getWindow().setBackgroundDrawable(new ColorDrawable(0));
                    WindowManager.LayoutParams layoutParams21 = new WindowManager.LayoutParams();
                    layoutParams21.copyFrom(alertDialogCreate.getWindow().getAttributes());
                    layoutParams21.width = (int) (((double) DesbanidActivity.this.getResources().getDisplayMetrics().widthPixels) * 0.92d);
                    alertDialogCreate.getWindow().setAttributes(layoutParams21);
                }
                linearLayout13.setAlpha(0.0f);
                linearLayout13.setScaleX(0.94f);
                linearLayout13.setScaleY(0.94f);
                linearLayout13.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).setDuration(260L).start();
                final ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(textView19, "alpha", 1.0f, 0.25f, 1.0f);
                objectAnimatorOfFloat.setDuration(900L);
                objectAnimatorOfFloat.setRepeatCount(-1);
                objectAnimatorOfFloat.start();
                final ObjectAnimator objectAnimatorOfFloat2 = ObjectAnimator.ofFloat(view5, "alpha", 0.45f, 1.0f, 0.45f);
                objectAnimatorOfFloat2.setDuration(1300L);
                objectAnimatorOfFloat2.setRepeatCount(-1);
                objectAnimatorOfFloat2.start();
                final Handler handler = new Handler(Looper.getMainLooper());
                final Runnable[] runnableArr = new Runnable[1];
                final C1JatoRemoteText c1JatoRemoteText2 = c1JatoRemoteText;
                runnableArr[0] = new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.1JatoDownloader.3
                    private int quadro = 0;

                    @Override // java.lang.Runnable
                    public void run() {
                        String str10;
                        String str11;
                        if (atomicBoolean3.get()) {
                            if (this.quadro % 3 == 0) {
                                str10 = "_";
                            } else if (this.quadro % 3 == 1) {
                                str10 = "▌";
                            } else {
                                str10 = "■";
                            }
                            String upperCase4 = Long.toHexString(System.currentTimeMillis()).toUpperCase(Locale.US);
                            if (upperCase4.length() > 8) {
                                upperCase4 = upperCase4.substring(upperCase4.length() - 8);
                            }
                            if (this.quadro % 4 == 0) {
                                str11 = "[■□□□]";
                            } else if (this.quadro % 4 == 1) {
                                str11 = "[■■□□]";
                            } else if (this.quadro % 4 == 2) {
                                str11 = "[■■■□]";
                            } else {
                                str11 = "[■■■■]";
                            }
                            textView24.setTextColor(color12);
                            textView24.setText(String.valueOf(c1JatoRemoteText2.get("download_channel_log", "> CANAL SEGURO ESTABELECIDO")) + "\n> BLOCO #" + upperCase4 + " VALIDADO\n> CARREGANDO " + str11 + " " + str10);
                            this.quadro++;
                            handler.postDelayed(runnableArr[0], 420L);
                        }
                    }
                };
                handler.post(runnableArr[0]);
                alertDialogCreate.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.1JatoDownloader.4
                    @Override // android.content.DialogInterface.OnDismissListener
                    public void onDismiss(DialogInterface dialogInterface) {
                        atomicBoolean3.set(false);
                        handler.removeCallbacks(runnableArr[0]);
                        try {
                            objectAnimatorOfFloat.cancel();
                            objectAnimatorOfFloat2.cancel();
                        } catch (Exception e21) {
                        }
                    }
                });
                final C1JatoRemoteText c1JatoRemoteText3 = c1JatoRemoteText;
                final Activity activity2 = this;
                new Thread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.1JatoDownloader.5
                    /* JADX WARN: Code duplicated, block: B:104:0x027d A[EXC_TOP_SPLITTER, SYNTHETIC] */
                    @Override // java.lang.Runnable
                    public void run() throws Throwable {
                        Cursor cursorQuery2;
                        Cursor cursor;
                        boolean z;
                        final int i;
                        boolean z2 = true;
                        while (z2 && !atomicBoolean2.get()) {
                            try {
                                DownloadManager.Query query = new DownloadManager.Query();
                                query.setFilterById(jEnqueue);
                                cursorQuery2 = downloadManager.query(query);
                                try {
                                    if (cursorQuery2 != null) {
                                        try {
                                            if (cursorQuery2.moveToFirst()) {
                                                long j2 = cursorQuery2.getLong(cursorQuery2.getColumnIndexOrThrow("bytes_so_far"));
                                                long j3 = cursorQuery2.getLong(cursorQuery2.getColumnIndexOrThrow("total_size"));
                                                int i2 = cursorQuery2.getInt(cursorQuery2.getColumnIndexOrThrow(NotificationCompat.CATEGORY_STATUS));
                                                int columnIndex3 = cursorQuery2.getColumnIndex("reason");
                                                final int i3 = columnIndex3 >= 0 ? cursorQuery2.getInt(columnIndex3) : 0;
                                                if (j3 > 0) {
                                                    long j4 = (100 * j2) / j3;
                                                    if (j4 < 0) {
                                                        j4 = 0;
                                                    }
                                                    if (j4 > 100) {
                                                        j4 = 100;
                                                    }
                                                    i = (int) j4;
                                                } else {
                                                    i = 0;
                                                }
                                                double d = (j2 / 1024.0d) / 1024.0d;
                                                final String str10 = j3 > 0 ? String.format(Locale.getDefault(), "%.1f MB de %.1f MB", Double.valueOf(d), Double.valueOf((j3 / 1024.0d) / 1024.0d)) : String.format(Locale.getDefault(), "%.1f MB baixados", Double.valueOf(d));
                                                final String str11 = "PROCESSANDO...";
                                                if (i2 == 2) {
                                                    str11 = "INJETANDO ARQUIVO...";
                                                } else if (i2 == 1) {
                                                    str11 = "PREPARANDO PACOTE...";
                                                } else if (i2 == 4) {
                                                    if (i3 == 2) {
                                                        str11 = "AGUARDANDO INTERNET...";
                                                    } else {
                                                        str11 = i3 == 3 ? "AGUARDANDO WI-FI..." : "DOWNLOAD PAUSADO...";
                                                    }
                                                }
                                                if (i2 == 8) {
                                                    atomicBoolean2.set(true);
                                                    atomicBoolean3.set(false);
                                                    DesbanidActivity desbanidActivity = DesbanidActivity.this;
                                                    final Handler handler2 = handler;
                                                    final Runnable[] runnableArr2 = runnableArr;
                                                    final ObjectAnimator objectAnimator = objectAnimatorOfFloat;
                                                    final ObjectAnimator objectAnimator2 = objectAnimatorOfFloat2;
                                                    final TextView textView30 = textView19;
                                                    final View view6 = view5;
                                                    final ProgressBar progressBar3 = progressBar2;
                                                    final TextView textView31 = textView26;
                                                    final int i4 = color12;
                                                    final TextView textView32 = textView25;
                                                    final C1JatoRemoteText c1JatoRemoteText4 = c1JatoRemoteText3;
                                                    final TextView textView33 = textView27;
                                                    final TextView textView34 = textView28;
                                                    final TextView textView35 = textView24;
                                                    final String str12 = strReplace2;
                                                    final String str13 = strReplace;
                                                    final TextView textView36 = textView29;
                                                    final float f3 = f2;
                                                    final AlertDialog alertDialog = alertDialogCreate;
                                                    final Activity activity3 = activity2;
                                                    desbanidActivity.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.1JatoDownloader.5.1
                                                        @Override // java.lang.Runnable
                                                        public void run() {
                                                            handler2.removeCallbacks(runnableArr2[0]);
                                                            try {
                                                                objectAnimator.cancel();
                                                                objectAnimator2.cancel();
                                                            } catch (Exception e21) {
                                                            }
                                                            textView30.setAlpha(1.0f);
                                                            view6.setAlpha(1.0f);
                                                            progressBar3.setIndeterminate(false);
                                                            progressBar3.setProgress(100);
                                                            textView31.setText("100%");
                                                            textView31.setTextColor(i4);
                                                            textView32.setText(c1JatoRemoteText4.get("download_complete_title", "DOWNLOAD CONCLUÍDO"));
                                                            textView32.setTextColor(i4);
                                                            textView33.setText(str10);
                                                            textView34.setText(c1JatoRemoteText4.get("download_complete_message", "Arquivo carregado com sucesso"));
                                                            textView34.setTextColor(i4);
                                                            textView35.setAlpha(1.0f);
                                                            textView35.setTextColor(i4);
                                                            textView35.setText(c1JatoRemoteText4.get("download_success_log", "> PACOTE VALIDADO\\n> TRANSFERÊNCIA FINALIZADA\\n> STATUS: CONCLUÍDO"));
                                                            textView34.setText(String.valueOf(c1JatoRemoteText4.get("download_saved_prefix", "Salvo em")) + " /" + str12 + "/" + str13);
                                                            textView36.setVisibility(0);
                                                            textView36.setAlpha(0.0f);
                                                            textView36.setScaleX(0.88f);
                                                            textView36.setScaleY(0.88f);
                                                            textView36.setTranslationY(14.0f * f3);
                                                            textView36.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).translationY(0.0f).setDuration(340L).setInterpolator(new OvershootInterpolator(0.9f)).start();
                                                            alertDialog.setCancelable(true);
                                                            alertDialog.setCanceledOnTouchOutside(true);
                                                            Toast.makeText(activity3, c1JatoRemoteText4.get("download_complete_toast", "Download concluído. Tutorial liberado."), 0).show();
                                                        }
                                                    });
                                                    z = false;
                                                } else if (i2 == 16) {
                                                    atomicBoolean2.set(true);
                                                    atomicBoolean3.set(false);
                                                    DesbanidActivity desbanidActivity2 = DesbanidActivity.this;
                                                    final Handler handler3 = handler;
                                                    final Runnable[] runnableArr3 = runnableArr;
                                                    final ObjectAnimator objectAnimator3 = objectAnimatorOfFloat;
                                                    final ObjectAnimator objectAnimator4 = objectAnimatorOfFloat2;
                                                    final TextView textView37 = textView25;
                                                    final C1JatoRemoteText c1JatoRemoteText5 = c1JatoRemoteText3;
                                                    final TextView textView38 = textView28;
                                                    final TextView textView39 = textView24;
                                                    final AlertDialog alertDialog2 = alertDialogCreate;
                                                    final Runnable runnable4 = runnable3;
                                                    desbanidActivity2.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.1JatoDownloader.5.2
                                                        @Override // java.lang.Runnable
                                                        public void run() {
                                                            handler3.removeCallbacks(runnableArr3[0]);
                                                            try {
                                                                objectAnimator3.cancel();
                                                                objectAnimator4.cancel();
                                                            } catch (Exception e21) {
                                                            }
                                                            textView37.setText(c1JatoRemoteText5.get("download_failed_title", "FALHA NO DOWNLOAD"));
                                                            textView37.setTextColor(Color.parseColor("#FF4455"));
                                                            textView38.setText(c1JatoRemoteText5.get("download_failed_message", "Não foi possível concluir neste aparelho"));
                                                            textView38.setTextColor(Color.parseColor("#FF6B78"));
                                                            textView39.setAlpha(1.0f);
                                                            textView39.setTextColor(Color.parseColor("#FF4455"));
                                                            textView39.setText(String.valueOf(c1JatoRemoteText5.get("download_failed_log", "> DOWNLOADMANAGER RETORNOU FALHA")) + "\n> CÓDIGO: " + i3 + "\n> ABRINDO MÉTODO ALTERNATIVO");
                                                            Handler handler4 = new Handler(Looper.getMainLooper());
                                                            final AlertDialog alertDialog3 = alertDialog2;
                                                            final Runnable runnable5 = runnable4;
                                                            handler4.postDelayed(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.1JatoDownloader.5.2.1
                                                                @Override // java.lang.Runnable
                                                                public void run() {
                                                                    if (alertDialog3.isShowing()) {
                                                                        alertDialog3.dismiss();
                                                                    }
                                                                    runnable5.run();
                                                                }
                                                            }, 700L);
                                                        }
                                                    });
                                                    z = false;
                                                } else {
                                                    DesbanidActivity desbanidActivity3 = DesbanidActivity.this;
                                                    final AtomicBoolean atomicBoolean4 = atomicBoolean2;
                                                    final ProgressBar progressBar4 = progressBar2;
                                                    final TextView textView40 = textView26;
                                                    final TextView textView41 = textView25;
                                                    final TextView textView42 = textView27;
                                                    desbanidActivity3.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.1JatoDownloader.5.3
                                                        @Override // java.lang.Runnable
                                                        public void run() {
                                                            if (!atomicBoolean4.get()) {
                                                                if (i > 0) {
                                                                    progressBar4.setIndeterminate(false);
                                                                    progressBar4.setProgress(i);
                                                                } else {
                                                                    progressBar4.setIndeterminate(true);
                                                                }
                                                                textView40.setText(String.valueOf(i) + "%");
                                                                textView41.setText(str11);
                                                                textView41.setTextColor(-1);
                                                                textView42.setText(str10);
                                                            }
                                                        }
                                                    });
                                                    z = z2;
                                                }
                                                if (cursorQuery2 != null) {
                                                    try {
                                                        cursorQuery2.close();
                                                    } catch (Exception e21) {
                                                    }
                                                }
                                                if (z || atomicBoolean2.get()) {
                                                    z2 = z;
                                                } else {
                                                    try {
                                                        Thread.sleep(500L);
                                                        z2 = z;
                                                    } catch (InterruptedException e22) {
                                                        Thread.currentThread().interrupt();
                                                        z2 = false;
                                                    }
                                                }
                                            }
                                        } catch (Exception e23) {
                                            cursor = cursorQuery2;
                                            try {
                                                if (atomicBoolean2.compareAndSet(false, true)) {
                                                    atomicBoolean3.set(false);
                                                    DesbanidActivity desbanidActivity4 = DesbanidActivity.this;
                                                    final Handler handler4 = handler;
                                                    final Runnable[] runnableArr4 = runnableArr;
                                                    final ObjectAnimator objectAnimator5 = objectAnimatorOfFloat;
                                                    final ObjectAnimator objectAnimator6 = objectAnimatorOfFloat2;
                                                    final AlertDialog alertDialog3 = alertDialogCreate;
                                                    final Runnable runnable5 = runnable3;
                                                    desbanidActivity4.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.1JatoDownloader.5.4
                                                        @Override // java.lang.Runnable
                                                        public void run() {
                                                            handler4.removeCallbacks(runnableArr4[0]);
                                                            try {
                                                                objectAnimator5.cancel();
                                                                objectAnimator6.cancel();
                                                            } catch (Exception e24) {
                                                            }
                                                            if (alertDialog3.isShowing()) {
                                                                alertDialog3.dismiss();
                                                            }
                                                            runnable5.run();
                                                        }
                                                    });
                                                }
                                                if (cursor != null) {
                                                    try {
                                                        cursor.close();
                                                        z = false;
                                                    } catch (Exception e24) {
                                                        z = false;
                                                    }
                                                } else {
                                                    z = false;
                                                }
                                                if (z) {
                                                }
                                                z2 = z;
                                            } catch (Throwable th2) {
                                                th = th2;
                                                cursorQuery2 = cursor;
                                                if (cursorQuery2 != null) {
                                                    try {
                                                        cursorQuery2.close();
                                                    } catch (Exception e25) {
                                                    }
                                                }
                                                throw th;
                                            }
                                        } catch (Throwable th3) {
                                            th = th3;
                                            if (cursorQuery2 != null) {
                                                cursorQuery2.close();
                                            }
                                            throw th;
                                        }
                                    }
                                    Thread.sleep(500L);
                                } catch (InterruptedException e26) {
                                    Thread.currentThread().interrupt();
                                    z2 = false;
                                }
                                if (cursorQuery2 != null) {
                                    try {
                                        cursorQuery2.close();
                                    } catch (Exception e27) {
                                    }
                                }
                            } catch (Exception e28) {
                                cursor = null;
                            } catch (Throwable th4) {
                                th = th4;
                                cursorQuery2 = null;
                            }
                        }
                    }
                }).start();
            }
        };
        LinearLayout linearLayout13 = new LinearLayout(this);
        linearLayout13.setOrientation(0);
        linearLayout13.setGravity(16);
        linearLayout4.addView(linearLayout13, new LinearLayout.LayoutParams(-1, (int) (48.0f * f)));
        final View view5 = new View(this);
        view5.setBackgroundColor(color9);
        linearLayout13.addView(view5, new LinearLayout.LayoutParams(0, (int) (3.0f * f), 1.0f));
        final TextView textView19 = new TextView(this);
        textView19.setText("FUNÇÕES");
        textView19.setTextColor(color7);
        textView19.setTextSize(16.0f);
        textView19.setGravity(17);
        textView19.setTypeface(Typeface.DEFAULT, 1);
        GradientDrawable gradientDrawable18 = new GradientDrawable();
        gradientDrawable18.setColor(color2);
        gradientDrawable18.setCornerRadius(8.0f * f);
        gradientDrawable18.setStroke((int) (2.0f * f), color9);
        textView19.setBackground(gradientDrawable18);
        linearLayout13.addView(textView19, new LinearLayout.LayoutParams((int) (132.0f * f), (int) (40.0f * f)));
        final View view6 = new View(this);
        view6.setBackgroundColor(color9);
        linearLayout13.addView(view6, new LinearLayout.LayoutParams(0, (int) (3.0f * f), 1.0f));
        final LinearLayout linearLayout14 = new LinearLayout(this);
        linearLayout14.setOrientation(1);
        linearLayout14.setPadding((int) (17.0f * f), (int) (16.0f * f), (int) (17.0f * f), (int) (16.0f * f));
        GradientDrawable gradientDrawable19 = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{Color.parseColor("#19243A"), Color.parseColor("#131B2C")});
        gradientDrawable19.setCornerRadius(16.0f * f);
        gradientDrawable19.setStroke((int) (1.0f * f), color6);
        linearLayout14.setBackground(gradientDrawable19);
        LinearLayout.LayoutParams layoutParams12 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams12.setMargins(0, (int) (12.0f * f), 0, (int) (24.0f * f));
        linearLayout4.addView(linearLayout14, layoutParams12);
        LinearLayout linearLayout15 = new LinearLayout(this);
        linearLayout15.setOrientation(0);
        linearLayout15.setGravity(16);
        linearLayout14.addView(linearLayout15);
        LinearLayout linearLayout16 = new LinearLayout(this);
        linearLayout16.setOrientation(1);
        linearLayout15.addView(linearLayout16, new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView textView20 = new TextView(this);
        textView20.setText("Desbanir Contas");
        textView20.setTextColor(color7);
        textView20.setTextSize(16.0f);
        textView20.setTypeface(Typeface.DEFAULT, 1);
        linearLayout16.addView(textView20);
        TextView textView21 = new TextView(this);
        textView21.setText("Ativar função");
        textView21.setTextColor(color8);
        textView21.setTextSize(11.0f);
        textView21.setPadding(0, (int) (4.0f * f), 0, 0);
        linearLayout16.addView(textView21);
        final boolean[] zArr7 = new boolean[1];
        final FrameLayout frameLayout6 = new FrameLayout(this);
        GradientDrawable gradientDrawable20 = new GradientDrawable();
        gradientDrawable20.setColor(color5);
        gradientDrawable20.setCornerRadius(18.0f * f);
        gradientDrawable20.setStroke((int) (2.0f * f), color6);
        frameLayout6.setBackground(gradientDrawable20);
        linearLayout15.addView(frameLayout6, new LinearLayout.LayoutParams((int) (62.0f * f), (int) (34.0f * f)));
        final View view7 = new View(this);
        GradientDrawable gradientDrawable21 = new GradientDrawable();
        gradientDrawable21.setColor(Color.parseColor("#9A9CAD"));
        gradientDrawable21.setShape(1);
        view7.setBackground(gradientDrawable21);
        FrameLayout.LayoutParams layoutParams13 = new FrameLayout.LayoutParams((int) (28.0f * f), (int) (28.0f * f));
        layoutParams13.gravity = 19;
        layoutParams13.setMargins((int) (3.0f * f), 0, 0, 0);
        frameLayout6.addView(view7, layoutParams13);
        final Runnable[] runnableArr = {new AnonymousClass6(this, jSONObjectArr, strArr2, strArr, strArr5, string, c1JatoRemoteText, f, sharedPreferences, strArr13, jArr, zArr7, iArr2, iArr3, frameLayout6, view7)};
        final View.OnClickListener onClickListener = new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.7
            /* JADX WARN: Code duplicated, block: B:20:0x004c  */
            @Override // android.view.View.OnClickListener
            public void onClick(View view8) {
                boolean z;
                JSONObject jSONObjectOptJSONObject;
                try {
                    if (jSONObjectArr[0] == null) {
                        z = true;
                    } else {
                        JSONObject jSONObjectOptJSONObject2 = jSONObjectArr[0].optJSONObject("features");
                        if (jSONObjectOptJSONObject2 != null) {
                            jSONObjectOptJSONObject = jSONObjectOptJSONObject2.optJSONObject("unban");
                        } else {
                            jSONObjectOptJSONObject = null;
                        }
                        if (jSONObjectOptJSONObject != null) {
                            z = jSONObjectOptJSONObject.optBoolean("visible", true) && jSONObjectOptJSONObject.optBoolean("enabled", true);
                        } else {
                            z = true;
                        }
                    }
                } catch (Exception e9) {
                }
                if (!z) {
                    Toast.makeText(this, c1JatoRemoteText.get("toast_desban_blocked", "Desbanir Contas está temporariamente bloqueado."), 0).show();
                    return;
                }
                zArr7[0] = true;
                GradientDrawable gradientDrawable22 = new GradientDrawable();
                gradientDrawable22.setColor(iArr[0]);
                gradientDrawable22.setCornerRadius(18.0f * f);
                gradientDrawable22.setStroke((int) (2.0f * f), iArr[0]);
                frameLayout6.setBackground(gradientDrawable22);
                GradientDrawable gradientDrawable23 = new GradientDrawable();
                gradientDrawable23.setColor(iArr4[0]);
                gradientDrawable23.setShape(1);
                view7.setBackground(gradientDrawable23);
                view7.animate().translationX(28.0f * f).rotation(360.0f).setDuration(220L).start();
                runnableArr[0].run();
            }
        };
        frameLayout6.setOnClickListener(onClickListener);
        linearLayout14.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.8
            @Override // android.view.View.OnClickListener
            public void onClick(View view8) {
                ViewPropertyAnimator duration = linearLayout14.animate().scaleX(0.985f).scaleY(0.985f).setDuration(70L);
                final LinearLayout linearLayout17 = linearLayout14;
                final View.OnClickListener onClickListener2 = onClickListener;
                duration.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.8.1
                    @Override // java.lang.Runnable
                    public void run() {
                        linearLayout17.animate().scaleX(1.0f).scaleY(1.0f).setDuration(100L).start();
                        onClickListener2.onClick(linearLayout17);
                    }
                }).start();
            }
        });
        final boolean[] zArr8 = new boolean[1];
        LinearLayout linearLayout17 = new LinearLayout(this);
        linearLayout17.setVisibility(8);
        final FrameLayout frameLayout7 = new FrameLayout(this);
        new TextView(this);
        TextView textView22 = new TextView(this);
        LinearLayout linearLayout18 = new LinearLayout(this);
        linearLayout18.setOrientation(0);
        linearLayout18.setGravity(16);
        linearLayout4.addView(linearLayout18, new LinearLayout.LayoutParams(-1, (int) (48.0f * f)));
        final View view8 = new View(this);
        view8.setBackgroundColor(color9);
        linearLayout18.addView(view8, new LinearLayout.LayoutParams(0, (int) (3.0f * f), 1.0f));
        final TextView textView23 = new TextView(this);
        textView23.setText("START GAME");
        textView23.setTextColor(color7);
        textView23.setTextSize(16.0f);
        textView23.setGravity(17);
        textView23.setTypeface(Typeface.DEFAULT, 1);
        GradientDrawable gradientDrawable22 = new GradientDrawable();
        gradientDrawable22.setColor(color2);
        gradientDrawable22.setCornerRadius(8.0f * f);
        gradientDrawable22.setStroke((int) (2.0f * f), color9);
        textView23.setBackground(gradientDrawable22);
        linearLayout18.addView(textView23, new LinearLayout.LayoutParams((int) (145.0f * f), (int) (40.0f * f)));
        final View view9 = new View(this);
        view9.setBackgroundColor(color9);
        linearLayout18.addView(view9, new LinearLayout.LayoutParams(0, (int) (3.0f * f), 1.0f));
        final LinearLayout linearLayout19 = new LinearLayout(this);
        linearLayout19.setOrientation(0);
        linearLayout19.setGravity(16);
        linearLayout19.setPadding((int) (15.0f * f), (int) (14.0f * f), (int) (15.0f * f), (int) (14.0f * f));
        GradientDrawable gradientDrawable23 = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{Color.parseColor("#19243A"), Color.parseColor("#131B2C")});
        gradientDrawable23.setCornerRadius(16.0f * f);
        gradientDrawable23.setStroke((int) (1.0f * f), color6);
        linearLayout19.setBackground(gradientDrawable23);
        LinearLayout.LayoutParams layoutParams14 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams14.setMargins(0, (int) (12.0f * f), 0, (int) (24.0f * f));
        linearLayout4.addView(linearLayout19, layoutParams14);
        FrameLayout frameLayout8 = new FrameLayout(this);
        GradientDrawable gradientDrawable24 = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{Color.parseColor("#FF152D"), Color.parseColor("#8B0715")});
        gradientDrawable24.setCornerRadius(10.0f * f);
        frameLayout8.setBackground(gradientDrawable24);
        linearLayout19.addView(frameLayout8, new LinearLayout.LayoutParams((int) (60.0f * f), (int) (60.0f * f)));
        TextView textView24 = new TextView(this);
        textView24.setText("FF");
        textView24.setTextColor(color7);
        textView24.setTextSize(17.0f);
        textView24.setGravity(17);
        textView24.setTypeface(Typeface.DEFAULT, 1);
        frameLayout8.addView(textView24, new FrameLayout.LayoutParams(-1, -1));
        ImageView imageView3 = new ImageView(this);
        imageView3.setScaleType(ImageView.ScaleType.CENTER_CROP);
        imageView3.setVisibility(8);
        GradientDrawable gradientDrawable25 = new GradientDrawable();
        gradientDrawable25.setColor(Color.parseColor("#101728"));
        gradientDrawable25.setCornerRadius(10.0f * f);
        imageView3.setBackground(gradientDrawable25);
        if (Build.VERSION.SDK_INT >= 21) {
            imageView3.setClipToOutline(true);
        }
        frameLayout8.addView(imageView3, new FrameLayout.LayoutParams(-1, -1));
        ProgressBar progressBar2 = new ProgressBar(this);
        progressBar2.setVisibility(8);
        if (Build.VERSION.SDK_INT >= 21) {
            progressBar2.setIndeterminateTintList(ColorStateList.valueOf(color9));
        }
        FrameLayout.LayoutParams layoutParams15 = new FrameLayout.LayoutParams((int) (30.0f * f), (int) (30.0f * f));
        layoutParams15.gravity = 17;
        frameLayout8.addView(progressBar2, layoutParams15);
        LinearLayout linearLayout20 = new LinearLayout(this);
        linearLayout20.setOrientation(1);
        linearLayout20.setPadding((int) (12.0f * f), 0, 0, 0);
        linearLayout19.addView(linearLayout20, new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView textView25 = new TextView(this);
        textView25.setText("Garena Free Fire");
        textView25.setTextColor(color7);
        textView25.setTextSize(15.0f);
        textView25.setTypeface(Typeface.DEFAULT, 1);
        linearLayout20.addView(textView25);
        TextView textView26 = new TextView(this);
        textView26.setText("Versão v1.130.X");
        textView26.setTextColor(color9);
        textView26.setTextSize(12.0f);
        textView26.setPadding(0, (int) (4.0f * f), 0, 0);
        linearLayout20.addView(textView26);
        final TextView textView27 = new TextView(this);
        textView27.setText("ABRIR JOGO");
        textView27.setTextColor(color7);
        textView27.setTextSize(11.0f);
        textView27.setGravity(17);
        textView27.setTypeface(Typeface.DEFAULT, 1);
        GradientDrawable gradientDrawable26 = new GradientDrawable();
        gradientDrawable26.setColor(color2);
        gradientDrawable26.setCornerRadius(9.0f * f);
        gradientDrawable26.setStroke((int) (2.0f * f), color9);
        textView27.setBackground(gradientDrawable26);
        linearLayout19.addView(textView27, new LinearLayout.LayoutParams((int) (112.0f * f), (int) (50.0f * f)));
        textView27.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.9
            @Override // android.view.View.OnClickListener
            public void onClick(View view10) {
                c1JatoGameLauncher.open();
            }
        });
        LinearLayout linearLayout21 = new LinearLayout(this);
        linearLayout21.setOrientation(0);
        linearLayout21.setGravity(16);
        linearLayout21.setVisibility(8);
        linearLayout4.addView(linearLayout21, new LinearLayout.LayoutParams(-1, (int) (48.0f * f)));
        final View view10 = new View(this);
        view10.setBackgroundColor(color9);
        linearLayout21.addView(view10, new LinearLayout.LayoutParams(0, (int) (3.0f * f), 1.0f));
        final TextView textView28 = new TextView(this);
        textView28.setText("RECURSOS ONLINE");
        textView28.setTextColor(color7);
        textView28.setTextSize(14.0f);
        textView28.setGravity(17);
        textView28.setTypeface(Typeface.DEFAULT, 1);
        GradientDrawable gradientDrawable27 = new GradientDrawable();
        gradientDrawable27.setColor(color2);
        gradientDrawable27.setCornerRadius(8.0f * f);
        gradientDrawable27.setStroke((int) (2.0f * f), color9);
        textView28.setBackground(gradientDrawable27);
        linearLayout21.addView(textView28, new LinearLayout.LayoutParams((int) (165.0f * f), (int) (40.0f * f)));
        final View view11 = new View(this);
        view11.setBackgroundColor(color9);
        linearLayout21.addView(view11, new LinearLayout.LayoutParams(0, (int) (3.0f * f), 1.0f));
        final LinearLayout linearLayout22 = new LinearLayout(this);
        linearLayout22.setOrientation(1);
        linearLayout22.setVisibility(8);
        linearLayout4.addView(linearLayout22, new LinearLayout.LayoutParams(-1, -2));
        final View view12 = new View(this);
        view12.setBackgroundColor(Color.parseColor("#C9000000"));
        view12.setVisibility(8);
        view12.setAlpha(0.0f);
        frameLayout.addView(view12, new FrameLayout.LayoutParams(-1, -1));
        final int i = (int) (296.0f * f);
        final LinearLayout linearLayout23 = new LinearLayout(this);
        linearLayout23.setOrientation(1);
        linearLayout23.setPadding((int) (12.0f * f), (int) (14.0f * f), (int) (12.0f * f), (int) (12.0f * f));
        linearLayout23.setTranslationX(-i);
        GradientDrawable gradientDrawable28 = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{Color.parseColor("#101B2E"), Color.parseColor("#080E19")});
        gradientDrawable28.setCornerRadii(new float[]{0.0f, 0.0f, 28.0f * f, 28.0f * f, 28.0f * f, 28.0f * f, 0.0f, 0.0f});
        linearLayout23.setBackground(gradientDrawable28);
        if (Build.VERSION.SDK_INT >= 21) {
            linearLayout23.setElevation(20.0f * f);
        }
        FrameLayout.LayoutParams layoutParams16 = new FrameLayout.LayoutParams(i, -1);
        layoutParams16.gravity = 3;
        frameLayout.addView(linearLayout23, layoutParams16);
        final LinearLayout linearLayout24 = new LinearLayout(this);
        linearLayout24.setOrientation(1);
        linearLayout24.setPadding((int) (18.0f * f), (int) (18.0f * f), (int) (18.0f * f), (int) (18.0f * f));
        GradientDrawable gradientDrawable29 = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{Color.parseColor("#213755"), Color.parseColor("#14223A")});
        gradientDrawable29.setCornerRadius(24.0f * f);
        gradientDrawable29.setStroke((int) (1.0f * f), color6);
        linearLayout24.setBackground(gradientDrawable29);
        linearLayout23.addView(linearLayout24, new LinearLayout.LayoutParams(-1, (int) (170.0f * f)));
        LinearLayout linearLayout25 = new LinearLayout(this);
        linearLayout25.setOrientation(0);
        linearLayout25.setGravity(16);
        linearLayout24.addView(linearLayout25);
        final FrameLayout frameLayout9 = new FrameLayout(this);
        GradientDrawable gradientDrawable30 = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{Color.parseColor("#142236"), Color.parseColor("#0D1625")});
        gradientDrawable30.setCornerRadius(18.0f * f);
        gradientDrawable30.setStroke((int) (1.0f * f), color6);
        frameLayout9.setBackground(gradientDrawable30);
        linearLayout25.addView(frameLayout9, new LinearLayout.LayoutParams((int) (68.0f * f), (int) (68.0f * f)));
        ImageView imageView4 = new ImageView(this);
        imageView4.setScaleType(ImageView.ScaleType.CENTER_CROP);
        imageView4.setAlpha(0.0f);
        GradientDrawable gradientDrawable31 = new GradientDrawable();
        gradientDrawable31.setColor(Color.parseColor("#0E1626"));
        gradientDrawable31.setCornerRadius(15.0f * f);
        imageView4.setBackground(gradientDrawable31);
        if (Build.VERSION.SDK_INT >= 21) {
            imageView4.setClipToOutline(true);
        }
        FrameLayout.LayoutParams layoutParams17 = new FrameLayout.LayoutParams((int) (58.0f * f), (int) (58.0f * f));
        layoutParams17.gravity = 17;
        frameLayout9.addView(imageView4, layoutParams17);
        TextView textView29 = new TextView(this);
        textView29.setText("J");
        textView29.setTextColor(color7);
        textView29.setTextSize(24.0f);
        textView29.setGravity(17);
        textView29.setTypeface(Typeface.DEFAULT, 1);
        GradientDrawable gradientDrawable32 = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{Color.parseColor("#FF3048"), Color.parseColor("#B70C20")});
        gradientDrawable32.setCornerRadius(15.0f * f);
        textView29.setBackground(gradientDrawable32);
        textView29.setVisibility(8);
        frameLayout9.addView(textView29, layoutParams17);
        ProgressBar progressBar3 = new ProgressBar(this);
        if (Build.VERSION.SDK_INT >= 21) {
            progressBar3.setIndeterminateTintList(ColorStateList.valueOf(color9));
        }
        FrameLayout.LayoutParams layoutParams18 = new FrameLayout.LayoutParams((int) (34.0f * f), (int) (34.0f * f));
        layoutParams18.gravity = 17;
        frameLayout9.addView(progressBar3, layoutParams18);
        LinearLayout linearLayout26 = new LinearLayout(this);
        linearLayout26.setOrientation(1);
        linearLayout26.setPadding((int) (13.0f * f), 0, 0, 0);
        linearLayout25.addView(linearLayout26, new LinearLayout.LayoutParams(0, -2, 1.0f));
        final TextView textView30 = new TextView(this);
        textView30.setText("JATO ADB PROXY");
        textView30.setTextColor(color7);
        textView30.setTextSize(18.0f);
        textView30.setTypeface(Typeface.DEFAULT, 1);
        linearLayout26.addView(textView30);
        final TextView textView31 = new TextView(this);
        textView31.setText("●  ONLINE");
        textView31.setTextColor(color10);
        textView31.setTextSize(10.0f);
        textView31.setTypeface(Typeface.DEFAULT, 1);
        textView31.setPadding(0, (int) (5.0f * f), 0, 0);
        linearLayout26.addView(textView31);
        final TextView textView32 = new TextView(this);
        textView32.setText("Central oficial • versão atualizada");
        textView32.setTextColor(Color.parseColor("#AAB6CC"));
        textView32.setTextSize(11.0f);
        textView32.setPadding(0, (int) (16.0f * f), 0, 0);
        linearLayout24.addView(textView32);
        final TextView textView33 = new TextView(this);
        textView33.setText("NAVEGAÇÃO");
        textView33.setTextColor(color8);
        textView33.setTextSize(10.0f);
        textView33.setTypeface(Typeface.DEFAULT, 1);
        textView33.setPadding((int) (10.0f * f), (int) (18.0f * f), (int) (10.0f * f), (int) (9.0f * f));
        linearLayout23.addView(textView33, new LinearLayout.LayoutParams(-1, -2));
        int color11 = Color.parseColor("#162239");
        final LinearLayout linearLayout27 = new LinearLayout(this);
        linearLayout27.setOrientation(0);
        linearLayout27.setGravity(16);
        linearLayout27.setPadding((int) (14.0f * f), (int) (9.0f * f), (int) (14.0f * f), (int) (9.0f * f));
        GradientDrawable gradientDrawable33 = new GradientDrawable();
        gradientDrawable33.setColor(color11);
        gradientDrawable33.setCornerRadius(17.0f * f);
        gradientDrawable33.setStroke((int) (1.0f * f), color6);
        linearLayout27.setBackground(gradientDrawable33);
        LinearLayout.LayoutParams layoutParams19 = new LinearLayout.LayoutParams(-1, (int) (66.0f * f));
        layoutParams19.setMargins(0, 0, 0, (int) (10.0f * f));
        linearLayout23.addView(linearLayout27, layoutParams19);
        final FrameLayout frameLayout10 = new FrameLayout(this);
        GradientDrawable gradientDrawable34 = new GradientDrawable();
        gradientDrawable34.setColor(Color.parseColor("#102032"));
        gradientDrawable34.setCornerRadius(14.0f * f);
        gradientDrawable34.setStroke((int) (1.0f * f), color6);
        frameLayout10.setBackground(gradientDrawable34);
        linearLayout27.addView(frameLayout10, new LinearLayout.LayoutParams((int) (42.0f * f), (int) (42.0f * f)));
        TextView textView34 = new TextView(this);
        textView34.setText("✆");
        textView34.setTextColor(color7);
        textView34.setTextSize(20.0f);
        textView34.setGravity(17);
        textView34.setTypeface(Typeface.DEFAULT, 1);
        GradientDrawable gradientDrawable35 = new GradientDrawable();
        gradientDrawable35.setColor(Color.parseColor("#25D366"));
        gradientDrawable35.setShape(1);
        textView34.setBackground(gradientDrawable35);
        frameLayout10.addView(textView34, new FrameLayout.LayoutParams(-1, -1));
        ImageView imageView5 = new ImageView(this);
        imageView5.setScaleType(ImageView.ScaleType.CENTER_CROP);
        imageView5.setVisibility(8);
        frameLayout10.addView(imageView5, new FrameLayout.LayoutParams(-1, -1));
        final TextView textView35 = new TextView(this);
        textView35.setText("Grupo no WhatsApp");
        textView35.setTextColor(color7);
        textView35.setTextSize(14.0f);
        textView35.setGravity(16);
        textView35.setTypeface(Typeface.DEFAULT, 1);
        textView35.setPadding((int) (12.0f * f), 0, 0, 0);
        linearLayout27.addView(textView35, new LinearLayout.LayoutParams(0, -1, 1.0f));
        final TextView textView36 = new TextView(this);
        textView36.setText("›");
        textView36.setTextColor(color8);
        textView36.setTextSize(28.0f);
        textView36.setGravity(17);
        linearLayout27.addView(textView36, new LinearLayout.LayoutParams((int) (28.0f * f), -1));
        final LinearLayout linearLayout28 = new LinearLayout(this);
        linearLayout28.setOrientation(0);
        linearLayout28.setGravity(16);
        linearLayout28.setPadding((int) (14.0f * f), (int) (9.0f * f), (int) (14.0f * f), (int) (9.0f * f));
        GradientDrawable gradientDrawable36 = new GradientDrawable();
        gradientDrawable36.setColor(color11);
        gradientDrawable36.setCornerRadius(17.0f * f);
        gradientDrawable36.setStroke((int) (1.0f * f), color6);
        linearLayout28.setBackground(gradientDrawable36);
        LinearLayout.LayoutParams layoutParams20 = new LinearLayout.LayoutParams(-1, (int) (66.0f * f));
        layoutParams20.setMargins(0, 0, 0, (int) (10.0f * f));
        linearLayout23.addView(linearLayout28, layoutParams20);
        final FrameLayout frameLayout11 = new FrameLayout(this);
        GradientDrawable gradientDrawable37 = new GradientDrawable();
        gradientDrawable37.setColor(Color.parseColor("#102032"));
        gradientDrawable37.setCornerRadius(14.0f * f);
        gradientDrawable37.setStroke((int) (1.0f * f), color6);
        frameLayout11.setBackground(gradientDrawable37);
        linearLayout28.addView(frameLayout11, new LinearLayout.LayoutParams((int) (42.0f * f), (int) (42.0f * f)));
        TextView textView37 = new TextView(this);
        textView37.setText("✓");
        textView37.setTextColor(color7);
        textView37.setTextSize(19.0f);
        textView37.setGravity(17);
        textView37.setTypeface(Typeface.DEFAULT, 1);
        GradientDrawable gradientDrawable38 = new GradientDrawable();
        gradientDrawable38.setColor(color9);
        gradientDrawable38.setShape(1);
        textView37.setBackground(gradientDrawable38);
        frameLayout11.addView(textView37, new FrameLayout.LayoutParams(-1, -1));
        ImageView imageView6 = new ImageView(this);
        imageView6.setScaleType(ImageView.ScaleType.CENTER_CROP);
        imageView6.setVisibility(8);
        frameLayout11.addView(imageView6, new FrameLayout.LayoutParams(-1, -1));
        final TextView textView38 = new TextView(this);
        textView38.setText("Verificador de contas");
        textView38.setTextColor(color7);
        textView38.setTextSize(14.0f);
        textView38.setGravity(16);
        textView38.setTypeface(Typeface.DEFAULT, 1);
        textView38.setPadding((int) (12.0f * f), 0, 0, 0);
        linearLayout28.addView(textView38, new LinearLayout.LayoutParams(0, -1, 1.0f));
        final TextView textView39 = new TextView(this);
        textView39.setText("›");
        textView39.setTextColor(color8);
        textView39.setTextSize(28.0f);
        textView39.setGravity(17);
        linearLayout28.addView(textView39, new LinearLayout.LayoutParams((int) (28.0f * f), -1));
        final LinearLayout linearLayout29 = new LinearLayout(this);
        linearLayout29.setOrientation(0);
        linearLayout29.setGravity(16);
        linearLayout29.setPadding((int) (14.0f * f), (int) (9.0f * f), (int) (14.0f * f), (int) (9.0f * f));
        GradientDrawable gradientDrawable39 = new GradientDrawable();
        gradientDrawable39.setColor(color11);
        gradientDrawable39.setCornerRadius(17.0f * f);
        gradientDrawable39.setStroke((int) (1.0f * f), color6);
        linearLayout29.setBackground(gradientDrawable39);
        linearLayout23.addView(linearLayout29, new LinearLayout.LayoutParams(-1, (int) (66.0f * f)));
        final FrameLayout frameLayout12 = new FrameLayout(this);
        GradientDrawable gradientDrawable40 = new GradientDrawable();
        gradientDrawable40.setColor(Color.parseColor("#102032"));
        gradientDrawable40.setCornerRadius(14.0f * f);
        gradientDrawable40.setStroke((int) (1.0f * f), color6);
        frameLayout12.setBackground(gradientDrawable40);
        linearLayout29.addView(frameLayout12, new LinearLayout.LayoutParams((int) (42.0f * f), (int) (42.0f * f)));
        TextView textView40 = new TextView(this);
        textView40.setText("◎");
        textView40.setTextColor(color7);
        textView40.setTextSize(21.0f);
        textView40.setGravity(17);
        GradientDrawable gradientDrawable41 = new GradientDrawable();
        gradientDrawable41.setColor(Color.parseColor("#3974FF"));
        gradientDrawable41.setShape(1);
        textView40.setBackground(gradientDrawable41);
        frameLayout12.addView(textView40, new FrameLayout.LayoutParams(-1, -1));
        ImageView imageView7 = new ImageView(this);
        imageView7.setScaleType(ImageView.ScaleType.CENTER_CROP);
        imageView7.setVisibility(8);
        frameLayout12.addView(imageView7, new FrameLayout.LayoutParams(-1, -1));
        final TextView textView41 = new TextView(this);
        textView41.setText("Site Jato dos Mods");
        textView41.setTextColor(color7);
        textView41.setTextSize(14.0f);
        textView41.setGravity(16);
        textView41.setTypeface(Typeface.DEFAULT, 1);
        textView41.setPadding((int) (12.0f * f), 0, 0, 0);
        linearLayout29.addView(textView41, new LinearLayout.LayoutParams(0, -1, 1.0f));
        final TextView textView42 = new TextView(this);
        textView42.setText("›");
        textView42.setTextColor(color8);
        textView42.setTextSize(28.0f);
        textView42.setGravity(17);
        linearLayout29.addView(textView42, new LinearLayout.LayoutParams((int) (28.0f * f), -1));
        LinearLayout linearLayout30 = new LinearLayout(this);
        linearLayout30.setOrientation(1);
        linearLayout30.setGravity(81);
        linearLayout23.addView(linearLayout30, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        final TextView textView43 = new TextView(this);
        textView43.setText(c1JatoRemoteText.get("drawer_footer", "JATODOSMODS.COM  •  2026"));
        textView43.setTextColor(Color.parseColor("#7B8BA8"));
        textView43.setTextSize(9.0f);
        textView43.setGravity(17);
        textView43.setPadding((int) (10.0f * f), (int) (8.0f * f), (int) (10.0f * f), (int) (10.0f * f));
        GradientDrawable gradientDrawable42 = new GradientDrawable();
        gradientDrawable42.setColor(Color.parseColor("#10192A"));
        gradientDrawable42.setCornerRadius(999.0f * f);
        gradientDrawable42.setStroke((int) (1.0f * f), color6);
        textView43.setBackground(gradientDrawable42);
        linearLayout30.addView(textView43);
        final boolean[] zArr9 = new boolean[1];
        textView.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.10
            /* JADX WARN: Code duplicated, block: B:15:0x003e  */
            @Override // android.view.View.OnClickListener
            public void onClick(View view13) {
                boolean zOptBoolean;
                try {
                    if (jSONObjectArr[0] == null) {
                        zOptBoolean = true;
                    } else {
                        JSONObject jSONObjectOptJSONObject = jSONObjectArr[0].optJSONObject("features");
                        JSONObject jSONObjectOptJSONObject2 = jSONObjectOptJSONObject != null ? jSONObjectOptJSONObject.optJSONObject("drawer") : null;
                        if (jSONObjectOptJSONObject2 != null) {
                            zOptBoolean = jSONObjectOptJSONObject2.optBoolean("enabled", true);
                        } else {
                            zOptBoolean = true;
                        }
                    }
                } catch (Exception e9) {
                }
                if (!zOptBoolean) {
                    Toast.makeText(this, c1JatoRemoteText.get("toast_drawer_blocked", "Drawer temporariamente bloqueado."), 0).show();
                } else if (!zArr9[0]) {
                    zArr9[0] = true;
                    view12.setVisibility(0);
                    view12.animate().alpha(1.0f).setDuration(200L).start();
                    linearLayout23.animate().translationX(0.0f).setDuration(280L).setInterpolator(new DecelerateInterpolator(1.6f)).start();
                }
            }
        });
        view12.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.11
            @Override // android.view.View.OnClickListener
            public void onClick(View view13) {
                zArr9[0] = false;
                linearLayout23.animate().translationX(-i).setDuration(230L).start();
                ViewPropertyAnimator duration = view12.animate().alpha(0.0f).setDuration(180L);
                final View view14 = view12;
                duration.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.11.1
                    @Override // java.lang.Runnable
                    public void run() {
                        view14.setVisibility(8);
                    }
                }).start();
            }
        });
        View view13 = new View(this);
        FrameLayout.LayoutParams layoutParams21 = new FrameLayout.LayoutParams((int) (30.0f * f), -1);
        layoutParams21.gravity = 3;
        frameLayout.addView(view13, layoutParams21);
        view12.bringToFront();
        linearLayout23.bringToFront();
        final float[] fArr = {0.0f};
        final boolean[] zArr10 = new boolean[1];
        view13.setOnTouchListener(new View.OnTouchListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.12
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view14, MotionEvent motionEvent) {
                switch (motionEvent.getActionMasked()) {
                    case 0:
                        if (zArr9[0]) {
                            return false;
                        }
                        fArr[0] = motionEvent.getRawX();
                        zArr10[0] = true;
                        view12.setVisibility(0);
                        view12.setAlpha(0.0f);
                        return true;
                    case 1:
                    case 3:
                        if (!zArr10[0]) {
                            return false;
                        }
                        zArr10[0] = false;
                        if (linearLayout23.getTranslationX() + i > i * 0.32f) {
                            zArr9[0] = true;
                            linearLayout23.animate().translationX(0.0f).setDuration(190L).setInterpolator(new DecelerateInterpolator(1.8f)).start();
                            view12.animate().alpha(1.0f).setDuration(170L).start();
                        } else {
                            zArr9[0] = false;
                            linearLayout23.animate().translationX(-i).setDuration(180L).start();
                            ViewPropertyAnimator duration = view12.animate().alpha(0.0f).setDuration(150L);
                            final View view15 = view12;
                            duration.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.12.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    view15.setVisibility(8);
                                }
                            }).start();
                        }
                        return true;
                    case 2:
                        if (!zArr10[0]) {
                            return false;
                        }
                        float rawX = motionEvent.getRawX() - fArr[0];
                        float f2 = rawX >= 0.0f ? rawX : 0.0f;
                        if (f2 > i) {
                            f2 = i;
                        }
                        linearLayout23.setTranslationX((-i) + f2);
                        view12.setAlpha((f2 / i) * 0.95f);
                        return true;
                    default:
                        return false;
                }
            }
        });
        final float[] fArr2 = {0.0f};
        final boolean[] zArr11 = new boolean[1];
        linearLayout23.setOnTouchListener(new View.OnTouchListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.13
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view14, MotionEvent motionEvent) {
                switch (motionEvent.getActionMasked()) {
                    case 0:
                        fArr2[0] = motionEvent.getRawX();
                        zArr11[0] = false;
                        return false;
                    case 1:
                    case 3:
                        if (!zArr11[0]) {
                            return false;
                        }
                        zArr11[0] = false;
                        if (linearLayout23.getTranslationX() < (-(i * 0.22f))) {
                            zArr9[0] = false;
                            linearLayout23.animate().translationX(-i).setDuration(190L).start();
                            ViewPropertyAnimator duration = view12.animate().alpha(0.0f).setDuration(160L);
                            final View view15 = view12;
                            duration.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.13.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    view15.setVisibility(8);
                                }
                            }).start();
                        } else {
                            zArr9[0] = true;
                            linearLayout23.animate().translationX(0.0f).setDuration(180L).start();
                            view12.animate().alpha(1.0f).setDuration(170L).start();
                        }
                        return true;
                    case 2:
                        float rawX = motionEvent.getRawX() - fArr2[0];
                        if (rawX < (-(9.0f * f))) {
                            zArr11[0] = true;
                        }
                        if (!zArr11[0]) {
                            return false;
                        }
                        float f2 = rawX <= 0.0f ? rawX : 0.0f;
                        if (f2 < (-i)) {
                            f2 = -i;
                        }
                        linearLayout23.setTranslationX(f2);
                        view12.setAlpha((f2 / i) + 1.0f);
                        return true;
                    default:
                        return false;
                }
            }
        });
        final Dialog dialog = new Dialog(this);
        dialog.requestWindowFeature(1);
        dialog.setCancelable(false);
        dialog.setCanceledOnTouchOutside(false);
        final FrameLayout frameLayout13 = new FrameLayout(this);
        frameLayout13.setBackgroundColor(Color.parseColor("#05080E"));
        frameLayout13.addView(new View(this) { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.14
            final Paint matrixPaint = new Paint(1);
            final Random matrixRandom = new Random();
            float[] matrixY = null;
            float[] matrixSpeed = null;
            final String matrixChars = "01JATOADB<>[]{}#$+*";

            @Override // android.view.View
            protected void onDraw(Canvas canvas) {
                super.onDraw(canvas);
                canvas.drawColor(Color.parseColor("#05080E"));
                float f2 = f * 13.0f;
                float f3 = f * 18.0f;
                int iMax = Math.max(1, (int) (getWidth() / f3));
                if (this.matrixY == null || this.matrixY.length != iMax) {
                    this.matrixY = new float[iMax];
                    this.matrixSpeed = new float[iMax];
                    for (int i2 = 0; i2 < iMax; i2++) {
                        this.matrixY[i2] = -this.matrixRandom.nextInt(Math.max(1, getHeight()));
                        this.matrixSpeed[i2] = (2.5f + (this.matrixRandom.nextFloat() * 5.5f)) * f;
                    }
                }
                this.matrixPaint.setTypeface(Typeface.MONOSPACE);
                this.matrixPaint.setTextSize(f2);
                for (int i3 = 0; i3 < iMax; i3++) {
                    float f4 = i3 * f3;
                    float f5 = this.matrixY[i3];
                    this.matrixPaint.setColor(Color.argb(220, 52, 255, 186));
                    canvas.drawText(String.valueOf("01JATOADB<>[]{}#$+*".charAt(this.matrixRandom.nextInt("01JATOADB<>[]{}#$+*".length()))), f4, f5, this.matrixPaint);
                    for (int i4 = 1; i4 <= 8; i4++) {
                        this.matrixPaint.setColor(Color.argb(Math.max(8, 150 - (i4 * 17)), 11, HttpStatus.SC_RESET_CONTENT, 143));
                        canvas.drawText(String.valueOf("01JATOADB<>[]{}#$+*".charAt(this.matrixRandom.nextInt("01JATOADB<>[]{}#$+*".length()))), f4, f5 - ((i4 * 17) * f), this.matrixPaint);
                    }
                    float[] fArr3 = this.matrixY;
                    fArr3[i3] = fArr3[i3] + this.matrixSpeed[i3];
                    if (this.matrixY[i3] > getHeight() + (150.0f * f)) {
                        this.matrixY[i3] = (-(this.matrixRandom.nextInt(220) + 20)) * f;
                        this.matrixSpeed[i3] = (2.5f + (this.matrixRandom.nextFloat() * 5.5f)) * f;
                    }
                }
                postInvalidateDelayed(48L);
            }
        }, new FrameLayout.LayoutParams(-1, -1));
        View view14 = new View(this);
        view14.setBackgroundColor(Color.parseColor("#A8000000"));
        frameLayout13.addView(view14, new FrameLayout.LayoutParams(-1, -1));
        final LinearLayout linearLayout31 = new LinearLayout(this);
        linearLayout31.setOrientation(1);
        linearLayout31.setPadding((int) (20.0f * f), (int) (19.0f * f), (int) (20.0f * f), (int) (18.0f * f));
        GradientDrawable gradientDrawable43 = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{Color.parseColor("#161F33"), Color.parseColor("#0D1424")});
        gradientDrawable43.setCornerRadius(24.0f * f);
        gradientDrawable43.setStroke((int) (1.0f * f), Color.parseColor("#38506D"));
        linearLayout31.setBackground(gradientDrawable43);
        if (Build.VERSION.SDK_INT >= 21) {
            linearLayout31.setElevation(18.0f * f);
        }
        LinearLayout linearLayout32 = new LinearLayout(this);
        linearLayout32.setOrientation(0);
        linearLayout32.setGravity(16);
        linearLayout32.setPadding((int) (10.0f * f), (int) (7.0f * f), (int) (10.0f * f), (int) (7.0f * f));
        GradientDrawable gradientDrawable44 = new GradientDrawable();
        gradientDrawable44.setColor(Color.parseColor("#101B29"));
        gradientDrawable44.setCornerRadius(999.0f * f);
        gradientDrawable44.setStroke((int) (1.0f * f), Color.parseColor("#1B8D6B"));
        linearLayout32.setBackground(gradientDrawable44);
        View view15 = new View(this);
        GradientDrawable gradientDrawable45 = new GradientDrawable();
        gradientDrawable45.setShape(1);
        gradientDrawable45.setColor(Color.parseColor("#2DF5B1"));
        view15.setBackground(gradientDrawable45);
        linearLayout32.addView(view15, new LinearLayout.LayoutParams((int) (7.0f * f), (int) (7.0f * f)));
        TextView textView44 = new TextView(this);
        textView44.setText("JATO SYSTEM  //  BOOT");
        textView44.setTextColor(Color.parseColor("#56F4C3"));
        textView44.setTextSize(9.5f);
        textView44.setTypeface(Typeface.MONOSPACE, 1);
        textView44.setPadding((int) (7.0f * f), 0, 0, 0);
        linearLayout32.addView(textView44);
        linearLayout31.addView(linearLayout32, new LinearLayout.LayoutParams(-2, -2));
        final TextView textView45 = new TextView(this);
        textView45.setText("CONECTANDO AO SERVIDOR");
        textView45.setTextColor(iArr4[0]);
        textView45.setTextSize(18.0f);
        textView45.setTypeface(Typeface.DEFAULT, 1);
        textView45.setPadding(0, (int) (16.0f * f), 0, 0);
        linearLayout31.addView(textView45);
        TextView textView46 = new TextView(this);
        textView46.setText("Sincronizando configurações e imagens do painel.");
        textView46.setTextColor(iArr5[0]);
        textView46.setTextSize(11.0f);
        textView46.setLineSpacing(0.0f, 1.12f);
        textView46.setPadding(0, (int) (6.0f * f), 0, 0);
        linearLayout31.addView(textView46);
        final TextView textView47 = new TextView(this);
        textView47.setText("> INITIALIZING JATO_CORE\n> WAITING SERVER RESPONSE_");
        textView47.setTextColor(Color.parseColor("#4AE6B3"));
        textView47.setTextSize(10.0f);
        textView47.setTypeface(Typeface.MONOSPACE);
        textView47.setPadding((int) (12.0f * f), (int) (11.0f * f), (int) (12.0f * f), (int) (11.0f * f));
        GradientDrawable gradientDrawable46 = new GradientDrawable();
        gradientDrawable46.setColor(Color.parseColor("#09121B"));
        gradientDrawable46.setCornerRadius(13.0f * f);
        gradientDrawable46.setStroke((int) (1.0f * f), Color.parseColor("#1D604F"));
        textView47.setBackground(gradientDrawable46);
        LinearLayout.LayoutParams layoutParams22 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams22.topMargin = (int) (15.0f * f);
        linearLayout31.addView(textView47, layoutParams22);
        LinearLayout linearLayout33 = new LinearLayout(this);
        linearLayout33.setOrientation(0);
        linearLayout33.setGravity(16);
        LinearLayout.LayoutParams layoutParams23 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams23.topMargin = (int) (15.0f * f);
        final TextView textView48 = new TextView(this);
        textView48.setText("Conectando ao servidor...");
        textView48.setTextColor(iArr5[0]);
        textView48.setTextSize(10.5f);
        final TextView textView49 = new TextView(this);
        textView49.setText("12%");
        textView49.setTextColor(Color.parseColor("#4AE6B3"));
        textView49.setTextSize(12.0f);
        textView49.setTypeface(Typeface.DEFAULT, 1);
        linearLayout33.addView(textView48, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout33.addView(textView49, new LinearLayout.LayoutParams(-2, -2));
        linearLayout31.addView(linearLayout33, layoutParams23);
        final ProgressBar progressBar4 = new ProgressBar(this, null, android.R.attr.progressBarStyleHorizontal);
        progressBar4.setMax(100);
        progressBar4.setProgress(12);
        progressBar4.setIndeterminate(false);
        if (Build.VERSION.SDK_INT >= 21) {
            progressBar4.setProgressTintList(ColorStateList.valueOf(Color.parseColor("#2DF5B1")));
            progressBar4.setProgressBackgroundTintList(ColorStateList.valueOf(Color.parseColor("#263449")));
            progressBar4.setIndeterminateTintList(ColorStateList.valueOf(iArr[0]));
        }
        LinearLayout.LayoutParams layoutParams24 = new LinearLayout.LayoutParams(-1, (int) (8.0f * f));
        layoutParams24.topMargin = (int) (9.0f * f);
        linearLayout31.addView(progressBar4, layoutParams24);
        frameLayout13.addView(linearLayout31, new FrameLayout.LayoutParams((int) (getResources().getDisplayMetrics().widthPixels * 0.88f), -2, 17));
        dialog.setContentView(frameLayout13);
        dialog.show();
        Window window = dialog.getWindow();
        if (window != null) {
            window.setBackgroundDrawable(new ColorDrawable(0));
            window.setDimAmount(0.0f);
            WindowManager.LayoutParams layoutParams25 = new WindowManager.LayoutParams();
            layoutParams25.copyFrom(window.getAttributes());
            layoutParams25.width = -1;
            layoutParams25.height = -1;
            layoutParams25.gravity = 17;
            window.setAttributes(layoutParams25);
        }
        frameLayout13.setAlpha(0.0f);
        linearLayout31.setAlpha(0.0f);
        linearLayout31.setScaleX(0.88f);
        linearLayout31.setScaleY(0.88f);
        linearLayout31.setTranslationY(22.0f * f);
        frameLayout13.animate().alpha(1.0f).setDuration(240L).start();
        linearLayout31.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).translationY(0.0f).setDuration(390L).setInterpolator(new OvershootInterpolator(0.58f)).start();
        final ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(view15, "scaleX", 0.72f, 1.45f, 0.72f);
        objectAnimatorOfFloat.setDuration(850L);
        objectAnimatorOfFloat.setRepeatCount(-1);
        objectAnimatorOfFloat.start();
        final ObjectAnimator objectAnimatorOfFloat2 = ObjectAnimator.ofFloat(view15, "scaleY", 0.72f, 1.45f, 0.72f);
        objectAnimatorOfFloat2.setDuration(850L);
        objectAnimatorOfFloat2.setRepeatCount(-1);
        objectAnimatorOfFloat2.start();
        ValueAnimator valueAnimatorOfInt = ValueAnimator.ofInt(12, 28);
        valueAnimatorOfInt.setDuration(850L);
        valueAnimatorOfInt.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.15
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator) {
                int iIntValue = ((Integer) valueAnimator.getAnimatedValue()).intValue();
                progressBar4.setProgress(iIntValue);
                textView49.setText(String.valueOf(iIntValue) + "%");
                if (iIntValue >= 21) {
                    textView48.setText("Abrindo canal seguro...");
                    textView47.setText("> JATO_CORE READY\n> OPENING SECURE CHANNEL_");
                }
            }
        });
        valueAnimatorOfInt.start();
        final boolean[] zArr12 = new boolean[1];
        final long jCurrentTimeMillis = System.currentTimeMillis();
        final Runnable runnable3 = new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.16
            @Override // java.lang.Runnable
            public void run() {
                long j2;
                if (!zArr12[0]) {
                    zArr12[0] = true;
                    progressBar4.setIndeterminate(false);
                    progressBar4.setProgress(100);
                    textView49.setText("100%");
                    textView49.setTextColor(Color.parseColor("#34E69B"));
                    textView45.setText("SISTEMA PRONTO");
                    textView48.setText("Configurações e imagens carregadas");
                    textView48.setTextColor(Color.parseColor("#34E69B"));
                    textView47.setText("> SERVER ONLINE\n> ASSETS VERIFIED\n> ACCESS GRANTED");
                    textView47.setTextColor(Color.parseColor("#34E69B"));
                    try {
                        objectAnimatorOfFloat.cancel();
                        objectAnimatorOfFloat2.cancel();
                    } catch (Exception e9) {
                    }
                    long jCurrentTimeMillis2 = System.currentTimeMillis() - jCurrentTimeMillis;
                    if (jCurrentTimeMillis2 < 1050) {
                        j2 = 1050 - jCurrentTimeMillis2;
                    } else {
                        j2 = 180;
                    }
                    Handler handler = new Handler(Looper.getMainLooper());
                    final LinearLayout linearLayout34 = linearLayout31;
                    final FrameLayout frameLayout14 = frameLayout13;
                    final float f2 = f;
                    final Dialog dialog2 = dialog;
                    final FrameLayout frameLayout15 = frameLayout;
                    final LinearLayout linearLayout35 = linearLayout2;
                    final ScrollView scrollView2 = scrollView;
                    final LinearLayout linearLayout36 = linearLayout5;
                    handler.postDelayed(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.16.1
                        @Override // java.lang.Runnable
                        public void run() {
                            ViewPropertyAnimator duration = linearLayout34.animate().scaleX(1.035f).scaleY(1.035f).setDuration(110L);
                            final FrameLayout frameLayout16 = frameLayout14;
                            final LinearLayout linearLayout37 = linearLayout34;
                            final float f3 = f2;
                            final Dialog dialog3 = dialog2;
                            final FrameLayout frameLayout17 = frameLayout15;
                            final LinearLayout linearLayout38 = linearLayout35;
                            final ScrollView scrollView3 = scrollView2;
                            final LinearLayout linearLayout39 = linearLayout36;
                            duration.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.16.1.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    frameLayout16.animate().alpha(0.0f).setDuration(330L).start();
                                    ViewPropertyAnimator duration2 = linearLayout37.animate().scaleX(0.94f).scaleY(0.94f).translationY((-12.0f) * f3).setDuration(300L);
                                    final Dialog dialog4 = dialog3;
                                    final FrameLayout frameLayout18 = frameLayout17;
                                    final float f4 = f3;
                                    final LinearLayout linearLayout40 = linearLayout38;
                                    final ScrollView scrollView4 = scrollView3;
                                    final LinearLayout linearLayout41 = linearLayout39;
                                    duration2.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.16.1.1.1
                                        @Override // java.lang.Runnable
                                        public void run() {
                                            try {
                                                if (dialog4.isShowing()) {
                                                    dialog4.dismiss();
                                                }
                                            } catch (Exception e10) {
                                            }
                                            frameLayout18.setEnabled(true);
                                            frameLayout18.setAlpha(0.0f);
                                            frameLayout18.setScaleX(0.975f);
                                            frameLayout18.setScaleY(0.975f);
                                            frameLayout18.setTranslationY(10.0f * f4);
                                            linearLayout40.setAlpha(0.0f);
                                            linearLayout40.setTranslationY((-18.0f) * f4);
                                            scrollView4.setAlpha(0.0f);
                                            scrollView4.setTranslationY(24.0f * f4);
                                            linearLayout41.setAlpha(0.0f);
                                            linearLayout41.setScaleX(0.94f);
                                            linearLayout41.setScaleY(0.94f);
                                            linearLayout41.setTranslationY(16.0f * f4);
                                            frameLayout18.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).translationY(0.0f).setDuration(420L).setInterpolator(new DecelerateInterpolator(1.7f)).start();
                                            linearLayout40.animate().alpha(1.0f).translationY(0.0f).setDuration(360L).setStartDelay(70L).setInterpolator(new OvershootInterpolator(0.25f)).start();
                                            scrollView4.animate().alpha(1.0f).translationY(0.0f).setDuration(480L).setStartDelay(130L).setInterpolator(new DecelerateInterpolator(1.5f)).start();
                                            linearLayout41.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).translationY(0.0f).setDuration(460L).setStartDelay(210L).setInterpolator(new OvershootInterpolator(0.45f)).start();
                                        }
                                    }).start();
                                }
                            }).start();
                        }
                    }, j2);
                }
            }
        };
        final int[] iArr6 = {2};
        Runnable runnable4 = new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.17
            @Override // java.lang.Runnable
            public void run() {
                if (!zArr12[0]) {
                    if (iArr6[0] > 0) {
                        int[] iArr7 = iArr6;
                        iArr7[0] = iArr7[0] - 1;
                    }
                    if (iArr6[0] == 1) {
                        progressBar4.setProgress(76);
                        textView49.setText("76%");
                        textView48.setText("Imagem principal carregada...");
                        textView47.setText("> SERVER ONLINE\n> MAIN IMAGE OK\n> LOADING REMAINING ASSETS_");
                        return;
                    }
                    if (iArr6[0] <= 0) {
                        progressBar4.setProgress(94);
                        textView49.setText("94%");
                        textView48.setText("Imagens carregadas • finalizando...");
                        textView47.setText("> ASSETS LOADED\n> VERIFYING INTERFACE_");
                        Handler handler = new Handler(Looper.getMainLooper());
                        final Runnable runnable5 = runnable3;
                        handler.postDelayed(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.17.1
                            @Override // java.lang.Runnable
                            public void run() {
                                runnable5.run();
                            }
                        }, 230L);
                    }
                }
            }
        };
        new Handler(Looper.getMainLooper()).postDelayed(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.18
            @Override // java.lang.Runnable
            public void run() {
                if (!zArr12[0]) {
                    progressBar4.setProgress(96);
                    textView49.setText("96%");
                    textView48.setText("Finalizando inicialização...");
                    textView47.setText("> SAFE FALLBACK\n> FINALIZING UI_");
                    runnable3.run();
                }
            }
        }, 10000L);
        new Thread(new AnonymousClass19(jSONObjectArr, strArr, strArr2, strArr8, strArr9, strArr10, strArr11, strArr12, strArr3, strArr4, strArr5, strArr6, strArr7, jSONArrayArr, countDownLatch, iArr, iArr2, iArr3, iArr4, iArr5, textView45, textView48, progressBar4, this, frameLayout, linearLayout, linearLayout2, f, frameLayout2, frameLayout3, textView2, textView3, textView7, textView8, textView11, textView12, strArr15, strArr16, zArr3, textView14, textView15, textView16, textView17, textView18, textView19, textView20, textView21, textView23, textView25, textView26, textView27, textView30, textView31, textView35, textView38, textView41, textView33, textView43, textView28, zArr12, textView49, textView47, new C1JatoIconLoader(imageView2, progressBar, imageView4, progressBar3, runnable4), imageView2, textView5, imageView, textView4, imageView5, textView34, imageView6, textView37, imageView7, textView40, imageView4, textView29, textView22, textView6, textView9, textView10, linearLayout5, frameLayout4, textView, linearLayout7, view2, view3, view5, view6, view8, view9, view10, view11, linearLayout10, linearLayout14, linearLayout19, linearLayout23, linearLayout24, linearLayout27, linearLayout28, linearLayout29, linearLayout9, frameLayout5, zArr5, zArr6, linearLayout13, frameLayout6, linearLayout17, linearLayout18, linearLayout22, linearLayout21, c1JatoRemoteText, progressBar2, imageView3)).start();
        View.OnClickListener onClickListener2 = new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.20
            @Override // android.view.View.OnClickListener
            public void onClick(View view16) {
                boolean zOptBoolean = true;
                try {
                    if (jSONObjectArr[0] != null) {
                        JSONObject jSONObjectOptJSONObject = jSONObjectArr[0].optJSONObject("features");
                        JSONObject jSONObjectOptJSONObject2 = jSONObjectOptJSONObject != null ? jSONObjectOptJSONObject.optJSONObject("whatsapp") : null;
                        if (jSONObjectOptJSONObject2 != null) {
                            zOptBoolean = jSONObjectOptJSONObject2.optBoolean("enabled", true);
                        }
                    }
                } catch (Exception e9) {
                }
                if (!zOptBoolean) {
                    Toast.makeText(this, c1JatoRemoteText.get("toast_whatsapp_blocked", "WhatsApp temporariamente bloqueado."), 0).show();
                } else {
                    if (strArr3[0].length() == 0) {
                        Toast.makeText(this, c1JatoRemoteText.get("toast_whatsapp_missing", "Link do WhatsApp ainda não configurado."), 0).show();
                        return;
                    }
                    try {
                        DesbanidActivity.this.startActivity(new Intent("android.intent.action.VIEW", Uri.parse(strArr3[0])));
                    } catch (Exception e10) {
                        Toast.makeText(this, c1JatoRemoteText.get("toast_whatsapp_open_error", "Não foi possível abrir o WhatsApp."), 0).show();
                    }
                }
            }
        };
        frameLayout2.setOnClickListener(onClickListener2);
        linearLayout27.setOnClickListener(onClickListener2);
        linearLayout29.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.21
            @Override // android.view.View.OnClickListener
            public void onClick(View view16) {
                boolean zOptBoolean = true;
                try {
                    if (jSONObjectArr[0] != null) {
                        JSONObject jSONObjectOptJSONObject = jSONObjectArr[0].optJSONObject("features");
                        JSONObject jSONObjectOptJSONObject2 = jSONObjectOptJSONObject != null ? jSONObjectOptJSONObject.optJSONObject("site") : null;
                        if (jSONObjectOptJSONObject2 != null) {
                            zOptBoolean = jSONObjectOptJSONObject2.optBoolean("enabled", true);
                        }
                    }
                } catch (Exception e9) {
                }
                if (!zOptBoolean) {
                    Toast.makeText(this, c1JatoRemoteText.get("toast_site_blocked", "Site temporariamente bloqueado."), 0).show();
                    return;
                }
                try {
                    DesbanidActivity.this.startActivity(new Intent("android.intent.action.VIEW", Uri.parse(strArr4[0])));
                } catch (Exception e10) {
                    Toast.makeText(this, c1JatoRemoteText.get("toast_site_open_error", "Não foi possível abrir o site."), 0).show();
                }
            }
        });
        frameLayout3.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.22
            @Override // android.view.View.OnClickListener
            public void onClick(View view16) {
                JSONObject jSONObjectOptJSONObject;
                String strOptString;
                String strOptString2;
                String strOptString3;
                String strOptString4;
                String strOptString5;
                String strOptString6;
                String strOptString7;
                String strOptString8;
                String strOptString9;
                String strOptString10;
                String strOptString11;
                String strOptString12;
                String str6;
                String str7;
                String str8;
                String str9;
                String str10;
                String str11;
                String str12;
                String str13;
                String str14;
                String str15;
                String str16;
                String str17;
                String str18;
                String str19;
                String str20;
                String str21;
                String str22;
                String str23;
                JSONObject jSONObjectOptJSONObject2;
                boolean zOptBoolean = true;
                try {
                    if (jSONObjectArr[0] != null) {
                        JSONObject jSONObjectOptJSONObject3 = jSONObjectArr[0].optJSONObject("features");
                        if (jSONObjectOptJSONObject3 != null) {
                            jSONObjectOptJSONObject2 = jSONObjectOptJSONObject3.optJSONObject("theme_switch");
                        } else {
                            jSONObjectOptJSONObject2 = null;
                        }
                        if (jSONObjectOptJSONObject2 != null) {
                            zOptBoolean = jSONObjectOptJSONObject2.optBoolean("enabled", true);
                        }
                    }
                } catch (Exception e9) {
                }
                if (!zOptBoolean) {
                    Toast.makeText(this, c1JatoRemoteText.get("toast_theme_blocked", "Troca de tema temporariamente bloqueada."), 0).show();
                    return;
                }
                zArr4[0] = !zArr4[0];
                try {
                    if (jSONObjectArr[0] == null) {
                        jSONObjectOptJSONObject = null;
                    } else {
                        jSONObjectOptJSONObject = jSONObjectArr[0].optJSONObject("theme");
                    }
                } catch (Exception e10) {
                }
                if (jSONObjectOptJSONObject != null) {
                    if (zArr4[0]) {
                        str22 = "alt_background";
                    } else {
                        str22 = "background";
                    }
                    if (zArr4[0]) {
                        str23 = "#0B0D11";
                    } else {
                        str23 = "#0E1220";
                    }
                    strOptString = jSONObjectOptJSONObject.optString(str22, str23);
                } else if (zArr4[0]) {
                    strOptString = "#0B0D11";
                } else {
                    strOptString = "#0E1220";
                }
                final int color12 = Color.parseColor(strOptString);
                if (jSONObjectOptJSONObject != null) {
                    if (zArr4[0]) {
                        str20 = "alt_toolbar";
                    } else {
                        str20 = "toolbar";
                    }
                    if (zArr4[0]) {
                        str21 = "#12161C";
                    } else {
                        str21 = "#15192B";
                    }
                    strOptString2 = jSONObjectOptJSONObject.optString(str20, str21);
                } else if (zArr4[0]) {
                    strOptString2 = "#12161C";
                } else {
                    strOptString2 = "#15192B";
                }
                final int color13 = Color.parseColor(strOptString2);
                if (jSONObjectOptJSONObject != null) {
                    if (zArr4[0]) {
                        str18 = "alt_card";
                    } else {
                        str18 = "card";
                    }
                    if (zArr4[0]) {
                        str19 = "#171C24";
                    } else {
                        str19 = "#171E32";
                    }
                    strOptString3 = jSONObjectOptJSONObject.optString(str18, str19);
                } else if (zArr4[0]) {
                    strOptString3 = "#171C24";
                } else {
                    strOptString3 = "#171E32";
                }
                final int color14 = Color.parseColor(strOptString3);
                if (jSONObjectOptJSONObject != null) {
                    if (zArr4[0]) {
                        str16 = "alt_card_alt";
                    } else {
                        str16 = "card_alt";
                    }
                    if (zArr4[0]) {
                        str17 = "#1E252E";
                    } else {
                        str17 = "#1C243A";
                    }
                    strOptString4 = jSONObjectOptJSONObject.optString(str16, str17);
                } else if (zArr4[0]) {
                    strOptString4 = "#1E252E";
                } else {
                    strOptString4 = "#1C243A";
                }
                final int color15 = Color.parseColor(strOptString4);
                if (jSONObjectOptJSONObject != null) {
                    if (zArr4[0]) {
                        str14 = "alt_input";
                    } else {
                        str14 = "input";
                    }
                    if (zArr4[0]) {
                        str15 = "#0F1217";
                    } else {
                        str15 = "#101827";
                    }
                    strOptString5 = jSONObjectOptJSONObject.optString(str14, str15);
                } else if (zArr4[0]) {
                    strOptString5 = "#0F1217";
                } else {
                    strOptString5 = "#101827";
                }
                final int color16 = Color.parseColor(strOptString5);
                if (jSONObjectOptJSONObject != null) {
                    if (zArr4[0]) {
                        str12 = "alt_line";
                    } else {
                        str12 = "line";
                    }
                    if (zArr4[0]) {
                        str13 = "#343B46";
                    } else {
                        str13 = "#2A3A52";
                    }
                    strOptString6 = jSONObjectOptJSONObject.optString(str12, str13);
                } else if (zArr4[0]) {
                    strOptString6 = "#343B46";
                } else {
                    strOptString6 = "#2A3A52";
                }
                final int color17 = Color.parseColor(strOptString6);
                if (jSONObjectOptJSONObject != null) {
                    strOptString7 = jSONObjectOptJSONObject.optString("accent", "#FF1E36");
                } else {
                    strOptString7 = "#FF1E36";
                }
                final int color18 = Color.parseColor(strOptString7);
                if (jSONObjectOptJSONObject != null) {
                    strOptString8 = jSONObjectOptJSONObject.optString(TextBundle.TEXT_ENTRY, "#F7F8FC");
                } else {
                    strOptString8 = "#F7F8FC";
                }
                final int color19 = Color.parseColor(strOptString8);
                if (jSONObjectOptJSONObject != null) {
                    strOptString9 = jSONObjectOptJSONObject.optString(zArr4[0] ? "alt_muted" : "muted", zArr4[0] ? "#A8B0BD" : "#95A1B8");
                } else {
                    strOptString9 = zArr4[0] ? "#A8B0BD" : "#95A1B8";
                }
                final int color20 = Color.parseColor(strOptString9);
                if (jSONObjectOptJSONObject != null) {
                    if (zArr4[0]) {
                        str10 = "alt_drawer";
                    } else {
                        str10 = "drawer";
                    }
                    if (zArr4[0]) {
                        str11 = "#090B0F";
                    } else {
                        str11 = "#0B111E";
                    }
                    strOptString10 = jSONObjectOptJSONObject.optString(str10, str11);
                } else if (zArr4[0]) {
                    strOptString10 = "#090B0F";
                } else {
                    strOptString10 = "#0B111E";
                }
                final int color21 = Color.parseColor(strOptString10);
                if (jSONObjectOptJSONObject != null) {
                    if (zArr4[0]) {
                        str8 = "alt_drawer_header";
                    } else {
                        str8 = "drawer_header";
                    }
                    if (zArr4[0]) {
                        str9 = "#242A33";
                    } else {
                        str9 = "#1B2942";
                    }
                    strOptString11 = jSONObjectOptJSONObject.optString(str8, str9);
                } else if (zArr4[0]) {
                    strOptString11 = "#242A33";
                } else {
                    strOptString11 = "#1B2942";
                }
                final int color22 = Color.parseColor(strOptString11);
                if (jSONObjectOptJSONObject != null) {
                    if (zArr4[0]) {
                        str6 = "alt_status_bar";
                    } else {
                        str6 = "status_bar";
                    }
                    if (zArr4[0]) {
                        str7 = "#07080B";
                    } else {
                        str7 = "#0B0F1B";
                    }
                    strOptString12 = jSONObjectOptJSONObject.optString(str6, str7);
                } else if (zArr4[0]) {
                    strOptString12 = "#07080B";
                } else {
                    strOptString12 = "#0B0F1B";
                }
                final int color23 = Color.parseColor(strOptString12);
                iArr[0] = color18;
                iArr2[0] = color16;
                iArr3[0] = color17;
                iArr4[0] = color19;
                iArr5[0] = color20;
                final View view17 = new View(this);
                view17.setBackgroundColor(color12);
                frameLayout.addView(view17, new FrameLayout.LayoutParams(-1, -1));
                view17.bringToFront();
                final FrameLayout frameLayout14 = frameLayout;
                final LinearLayout linearLayout34 = linearLayout;
                final LinearLayout linearLayout35 = linearLayout2;
                final Activity activity = this;
                final float f2 = f;
                final FrameLayout frameLayout15 = frameLayout2;
                final FrameLayout frameLayout16 = frameLayout3;
                final LinearLayout linearLayout36 = linearLayout7;
                final LinearLayout linearLayout37 = linearLayout10;
                final LinearLayout linearLayout38 = linearLayout14;
                final LinearLayout linearLayout39 = linearLayout19;
                final TextView textView50 = textView14;
                final TextView textView51 = textView19;
                final TextView textView52 = textView23;
                final TextView textView53 = textView28;
                final View view18 = view2;
                final View view19 = view3;
                final View view20 = view5;
                final View view21 = view6;
                final View view22 = view8;
                final View view23 = view9;
                final View view24 = view10;
                final View view25 = view11;
                final TextView textView54 = textView27;
                final LinearLayout linearLayout40 = linearLayout23;
                final LinearLayout linearLayout41 = linearLayout24;
                final LinearLayout linearLayout42 = linearLayout27;
                final LinearLayout linearLayout43 = linearLayout28;
                final LinearLayout linearLayout44 = linearLayout29;
                final TextView textView55 = textView33;
                final int[] iArr7 = iArr5;
                final TextView textView56 = textView30;
                final TextView textView57 = textView31;
                final int i2 = color10;
                final TextView textView58 = textView32;
                final TextView textView59 = textView35;
                final TextView textView60 = textView38;
                final TextView textView61 = textView41;
                final TextView textView62 = textView36;
                final TextView textView63 = textView39;
                final TextView textView64 = textView42;
                final TextView textView65 = textView43;
                final FrameLayout frameLayout17 = frameLayout10;
                final FrameLayout frameLayout18 = frameLayout11;
                final FrameLayout frameLayout19 = frameLayout12;
                final FrameLayout frameLayout20 = frameLayout9;
                final LinearLayout linearLayout45 = linearLayout22;
                final boolean[] zArr13 = zArr7;
                final FrameLayout frameLayout21 = frameLayout6;
                final boolean[] zArr14 = zArr5;
                final FrameLayout frameLayout22 = frameLayout5;
                final boolean[] zArr15 = zArr8;
                final FrameLayout frameLayout23 = frameLayout7;
                final TextView textView66 = textView2;
                final TextView textView67 = textView3;
                final TextView textView68 = textView7;
                final TextView textView69 = textView8;
                final TextView textView70 = textView11;
                final TextView textView71 = textView12;
                final TextView textView72 = textView6;
                final TextView textView73 = textView15;
                final TextView textView74 = textView16;
                final TextView textView75 = textView17;
                final TextView textView76 = textView18;
                final LinearLayout linearLayout46 = linearLayout5;
                final FrameLayout frameLayout24 = frameLayout4;
                final TextView textView77 = textView;
                final TextView textView78 = textView9;
                final TextView textView79 = textView10;
                final View view26 = view;
                final Runnable runnable5 = new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.22.1
                    @Override // java.lang.Runnable
                    public void run() {
                        frameLayout14.setBackgroundColor(color12);
                        linearLayout34.setBackgroundColor(color12);
                        linearLayout35.setBackgroundColor(color13);
                        if (Build.VERSION.SDK_INT >= 21) {
                            activity.getWindow().setStatusBarColor(color23);
                        }
                        GradientDrawable gradientDrawable47 = new GradientDrawable();
                        gradientDrawable47.setColor(color15);
                        gradientDrawable47.setCornerRadius(13.0f * f2);
                        gradientDrawable47.setStroke((int) (f2 * 1.0f), color17);
                        frameLayout15.setBackground(gradientDrawable47);
                        GradientDrawable gradientDrawable48 = new GradientDrawable();
                        gradientDrawable48.setColor(color15);
                        gradientDrawable48.setCornerRadius(13.0f * f2);
                        gradientDrawable48.setStroke((int) (f2 * 1.0f), color17);
                        frameLayout16.setBackground(gradientDrawable48);
                        GradientDrawable gradientDrawable49 = new GradientDrawable();
                        gradientDrawable49.setColor(color15);
                        gradientDrawable49.setCornerRadius(15.0f * f2);
                        gradientDrawable49.setStroke((int) (f2 * 1.0f), color17);
                        linearLayout36.setBackground(gradientDrawable49);
                        for (LinearLayout linearLayout47 : new LinearLayout[]{linearLayout37, linearLayout38, linearLayout39}) {
                            GradientDrawable gradientDrawable50 = new GradientDrawable();
                            gradientDrawable50.setColor(color14);
                            gradientDrawable50.setCornerRadius(16.0f * f2);
                            gradientDrawable50.setStroke((int) (f2 * 1.0f), color17);
                            linearLayout47.setBackground(gradientDrawable50);
                        }
                        TextView[] textViewArr = {textView50, textView51, textView52, textView53};
                        for (int i3 = 0; i3 < textViewArr.length; i3++) {
                            GradientDrawable gradientDrawable51 = new GradientDrawable();
                            gradientDrawable51.setColor(color15);
                            gradientDrawable51.setCornerRadius(8.0f * f2);
                            gradientDrawable51.setStroke((int) (f2 * 1.0f), color18);
                            textViewArr[i3].setBackground(gradientDrawable51);
                            textViewArr[i3].setTextColor(color19);
                        }
                        view18.setBackgroundColor(color18);
                        view19.setBackgroundColor(color18);
                        view20.setBackgroundColor(color18);
                        view21.setBackgroundColor(color18);
                        view22.setBackgroundColor(color18);
                        view23.setBackgroundColor(color18);
                        view24.setBackgroundColor(color18);
                        view25.setBackgroundColor(color18);
                        GradientDrawable gradientDrawable52 = new GradientDrawable();
                        gradientDrawable52.setColor(color15);
                        gradientDrawable52.setCornerRadius(9.0f * f2);
                        gradientDrawable52.setStroke((int) (f2 * 1.0f), color18);
                        textView54.setBackground(gradientDrawable52);
                        GradientDrawable gradientDrawable53 = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{color21, color12});
                        gradientDrawable53.setCornerRadii(new float[]{0.0f, 0.0f, 28.0f * f2, 28.0f * f2, 28.0f * f2, 28.0f * f2, 0.0f, 0.0f});
                        linearLayout40.setBackground(gradientDrawable53);
                        GradientDrawable gradientDrawable54 = new GradientDrawable();
                        gradientDrawable54.setColor(color22);
                        gradientDrawable54.setCornerRadius(24.0f * f2);
                        gradientDrawable54.setStroke((int) (f2 * 1.0f), color17);
                        linearLayout41.setBackground(gradientDrawable54);
                        for (LinearLayout linearLayout48 : new LinearLayout[]{linearLayout42, linearLayout43, linearLayout44}) {
                            GradientDrawable gradientDrawable55 = new GradientDrawable();
                            gradientDrawable55.setColor(color14);
                            gradientDrawable55.setCornerRadius(17.0f * f2);
                            gradientDrawable55.setStroke((int) (f2 * 1.0f), color17);
                            linearLayout48.setBackground(gradientDrawable55);
                        }
                        textView55.setTextColor(iArr7[0]);
                        textView56.setTextColor(color19);
                        textView57.setTextColor(i2);
                        textView58.setTextColor(iArr7[0]);
                        textView59.setTextColor(color19);
                        textView60.setTextColor(color19);
                        textView61.setTextColor(color19);
                        textView62.setTextColor(iArr7[0]);
                        textView63.setTextColor(iArr7[0]);
                        textView64.setTextColor(iArr7[0]);
                        textView65.setTextColor(iArr7[0]);
                        GradientDrawable gradientDrawable56 = new GradientDrawable();
                        gradientDrawable56.setColor(color15);
                        gradientDrawable56.setCornerRadius(999.0f * f2);
                        gradientDrawable56.setStroke((int) (f2 * 1.0f), color17);
                        textView65.setBackground(gradientDrawable56);
                        GradientDrawable gradientDrawable57 = new GradientDrawable();
                        gradientDrawable57.setColor(color16);
                        gradientDrawable57.setCornerRadius(14.0f * f2);
                        gradientDrawable57.setStroke((int) (f2 * 1.0f), color17);
                        frameLayout17.setBackground(gradientDrawable57);
                        GradientDrawable gradientDrawable58 = new GradientDrawable();
                        gradientDrawable58.setColor(color16);
                        gradientDrawable58.setCornerRadius(14.0f * f2);
                        gradientDrawable58.setStroke((int) (f2 * 1.0f), color17);
                        frameLayout18.setBackground(gradientDrawable58);
                        GradientDrawable gradientDrawable59 = new GradientDrawable();
                        gradientDrawable59.setColor(color16);
                        gradientDrawable59.setCornerRadius(14.0f * f2);
                        gradientDrawable59.setStroke((int) (f2 * 1.0f), color17);
                        frameLayout19.setBackground(gradientDrawable59);
                        GradientDrawable gradientDrawable60 = new GradientDrawable();
                        gradientDrawable60.setColor(color16);
                        gradientDrawable60.setCornerRadius(18.0f * f2);
                        gradientDrawable60.setStroke((int) (f2 * 1.0f), color17);
                        frameLayout20.setBackground(gradientDrawable60);
                        for (int i4 = 0; i4 < linearLayout45.getChildCount(); i4++) {
                            View childAt = linearLayout45.getChildAt(i4);
                            GradientDrawable gradientDrawable61 = new GradientDrawable();
                            gradientDrawable61.setColor(color14);
                            gradientDrawable61.setCornerRadius(16.0f * f2);
                            gradientDrawable61.setStroke((int) (f2 * 1.0f), color17);
                            childAt.setBackground(gradientDrawable61);
                        }
                        if (!zArr13[0]) {
                            GradientDrawable gradientDrawable62 = new GradientDrawable();
                            gradientDrawable62.setColor(color16);
                            gradientDrawable62.setCornerRadius(18.0f * f2);
                            gradientDrawable62.setStroke((int) (2.0f * f2), color17);
                            frameLayout21.setBackground(gradientDrawable62);
                        }
                        if (!zArr14[0]) {
                            GradientDrawable gradientDrawable63 = new GradientDrawable();
                            gradientDrawable63.setColor(color16);
                            gradientDrawable63.setCornerRadius(18.0f * f2);
                            gradientDrawable63.setStroke((int) (2.0f * f2), color17);
                            frameLayout22.setBackground(gradientDrawable63);
                        }
                        if (!zArr15[0]) {
                            GradientDrawable gradientDrawable64 = new GradientDrawable();
                            gradientDrawable64.setColor(color16);
                            gradientDrawable64.setCornerRadius(7.0f * f2);
                            gradientDrawable64.setStroke((int) (2.0f * f2), color17);
                            frameLayout23.setBackground(gradientDrawable64);
                        }
                        textView66.setTextColor(color19);
                        textView67.setTextColor(color18);
                        textView68.setTextColor(color19);
                        textView69.setTextColor(color18);
                        textView70.setTextColor(color19);
                        textView71.setTextColor(color20);
                        textView72.setTextColor(color20);
                        textView73.setTextColor(color19);
                        textView74.setTextColor(color20);
                        textView75.setTextColor(color20);
                        textView76.setTextColor(color19);
                        GradientDrawable gradientDrawable65 = new GradientDrawable();
                        gradientDrawable65.setColor(color18);
                        gradientDrawable65.setCornerRadius(11.0f * f2);
                        textView76.setBackground(gradientDrawable65);
                        GradientDrawable gradientDrawable66 = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{color15, color14});
                        gradientDrawable66.setCornerRadius(22.0f * f2);
                        gradientDrawable66.setStroke((int) (f2 * 1.0f), color17);
                        linearLayout46.setBackground(gradientDrawable66);
                        GradientDrawable gradientDrawable67 = new GradientDrawable();
                        gradientDrawable67.setColor(color16);
                        gradientDrawable67.setCornerRadius(20.0f * f2);
                        gradientDrawable67.setStroke((int) (f2 * 1.0f), color17);
                        frameLayout24.setBackground(gradientDrawable67);
                        GradientDrawable gradientDrawable68 = new GradientDrawable();
                        gradientDrawable68.setColor(color15);
                        gradientDrawable68.setCornerRadius(14.0f * f2);
                        gradientDrawable68.setStroke((int) (f2 * 1.0f), color17);
                        textView77.setBackground(gradientDrawable68);
                        GradientDrawable gradientDrawable69 = new GradientDrawable();
                        gradientDrawable69.setColor(color18);
                        gradientDrawable69.setCornerRadius(12.0f * f2);
                        textView78.setBackground(gradientDrawable69);
                        textView78.setTextColor(color19);
                        textView79.setTextColor(color19);
                        view26.invalidate();
                        ViewPropertyAnimator duration = view17.animate().alpha(0.0f).setDuration(180L);
                        final FrameLayout frameLayout25 = frameLayout14;
                        final View view27 = view17;
                        duration.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.22.1.1
                            @Override // java.lang.Runnable
                            public void run() {
                                try {
                                    frameLayout25.removeView(view27);
                                } catch (Exception e11) {
                                }
                            }
                        }).start();
                    }
                };
                if (Build.VERSION.SDK_INT >= 21 && frameLayout.getWidth() > 0 && frameLayout.getHeight() > 0) {
                    Animator animatorCreateCircularReveal = ViewAnimationUtils.createCircularReveal(view17, (int) (frameLayout.getWidth() - (28.0f * f)), (int) (36.0f * f), 0.0f, (float) Math.hypot(frameLayout.getWidth(), frameLayout.getHeight()));
                    animatorCreateCircularReveal.setDuration(310L);
                    animatorCreateCircularReveal.setInterpolator(new DecelerateInterpolator());
                    animatorCreateCircularReveal.addListener(new AnimatorListenerAdapter() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.22.2
                        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                        public void onAnimationEnd(Animator animator) {
                            runnable5.run();
                        }
                    });
                    animatorCreateCircularReveal.start();
                    return;
                }
                runnable5.run();
            }
        });
        textView18.setOnClickListener(new AnonymousClass23(jSONObjectArr, this, zArr5, zArr6, jArr, strArr13, sharedPreferences, runnable2, zArr4, f, color8, color7, color9, zArr3, strArr7, strArr6, string, strArr14, onClickListener, color10));
        linearLayout28.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.24
            @Override // android.view.View.OnClickListener
            public void onClick(View view16) {
                zArr9[0] = false;
                linearLayout23.animate().translationX(-i).setDuration(170L).start();
                ViewPropertyAnimator duration = view12.animate().alpha(0.0f).setDuration(150L);
                final View view17 = view12;
                final boolean[] zArr13 = zArr5;
                final TextView textView50 = textView18;
                final View.OnClickListener onClickListener3 = anonymousClass4;
                final LinearLayout linearLayout34 = linearLayout10;
                duration.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.24.1
                    @Override // java.lang.Runnable
                    public void run() {
                        view17.setVisibility(8);
                        if (zArr13[0]) {
                            textView50.performClick();
                        } else {
                            onClickListener3.onClick(linearLayout34);
                        }
                    }
                }).start();
            }
        });
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.DesbanidActivity$1JatoRemoteText, reason: invalid class name */
    final class C1JatoRemoteText {
        private final /* synthetic */ JSONObject[] val$JATO_REMOTE_CONFIG;

        C1JatoRemoteText(JSONObject[] jSONObjectArr) {
            this.val$JATO_REMOTE_CONFIG = jSONObjectArr;
        }

        String get(String str, String str2) {
            String strOptString;
            JSONObject jSONObjectOptJSONObject;
            if (str2 == null) {
                str2 = "";
            }
            try {
                strOptString = (this.val$JATO_REMOTE_CONFIG[0] == null || (jSONObjectOptJSONObject = this.val$JATO_REMOTE_CONFIG[0].optJSONObject("texts")) == null) ? str2 : jSONObjectOptJSONObject.optString(str, str2);
            } catch (Exception e) {
            }
            if (strOptString == null) {
                strOptString = "";
            }
            return strOptString.replace("\\n", "\n");
        }
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.DesbanidActivity$1JatoInternalScreen, reason: invalid class name */
    final class C1JatoInternalScreen {
        private final /* synthetic */ Activity val$A;
        private final /* synthetic */ JSONObject[] val$JATO_REMOTE_CONFIG;
        private final /* synthetic */ C1JatoRemoteText val$JATO_TEXT;

        C1JatoInternalScreen(JSONObject[] jSONObjectArr, Activity activity, C1JatoRemoteText c1JatoRemoteText) {
            this.val$JATO_REMOTE_CONFIG = jSONObjectArr;
            this.val$A = activity;
            this.val$JATO_TEXT = c1JatoRemoteText;
        }

        /* JADX WARN: Code duplicated, block: B:22:0x008e  */
        boolean openTutorial() {
            String strTrim;
            String strTrim2;
            try {
                if (this.val$JATO_REMOTE_CONFIG[0] == null || this.val$JATO_REMOTE_CONFIG[0].optJSONObject("desban") == null) {
                    strTrim = "TutorialAcitivy";
                } else {
                    strTrim = this.val$JATO_REMOTE_CONFIG[0].optJSONObject("desban").optString("tutorial_activity", "TutorialAcitivy").trim();
                    if (strTrim.length() <= 0) {
                        strTrim = "TutorialAcitivy";
                    }
                }
            } catch (Exception e) {
            }
            LinkedHashSet<String> linkedHashSet = new LinkedHashSet();
            linkedHashSet.add(strTrim);
            linkedHashSet.add("TutorialAcitivy");
            linkedHashSet.add("TutorialActivity");
            linkedHashSet.add("TutorialAcitivyActivity");
            linkedHashSet.add("TutorialActivityActivity");
            for (String str : linkedHashSet) {
                if (str != null && str.trim().length() != 0) {
                    if (str.contains(".")) {
                        strTrim2 = str.trim();
                    } else {
                        strTrim2 = String.valueOf(this.val$A.getPackageName()) + "." + str.trim();
                    }
                    try {
                        this.val$A.startActivity(new Intent(this.val$A, Class.forName(strTrim2)));
                        return true;
                    } catch (Exception e2) {
                    }
                }
            }
            try {
                PackageInfo packageInfo = this.val$A.getPackageManager().getPackageInfo(this.val$A.getPackageName(), 1);
                if (packageInfo != null && packageInfo.activities != null) {
                    ActivityInfo[] activityInfoArr = packageInfo.activities;
                    for (ActivityInfo activityInfo : activityInfoArr) {
                        if (activityInfo != null && activityInfo.name != null && activityInfo.name.toLowerCase(Locale.US).contains("tutorial")) {
                            Intent intent = new Intent();
                            intent.setClassName(this.val$A.getPackageName(), activityInfo.name);
                            this.val$A.startActivity(intent);
                            return true;
                        }
                    }
                }
            } catch (Exception e3) {
            }
            Toast.makeText(this.val$A, this.val$JATO_TEXT.get("toast_tutorial_not_found", "Tela de tutorial não encontrada no aplicativo."), 1).show();
            return false;
        }
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.DesbanidActivity$1JatoGameLauncher, reason: invalid class name */
    final class C1JatoGameLauncher {
        private final /* synthetic */ Activity val$A;
        private final /* synthetic */ float val$D;
        private final /* synthetic */ int val$GREEN;
        private final /* synthetic */ int[] val$JATO_CURRENT_ACCENT;
        private final /* synthetic */ int[] val$JATO_CURRENT_LINE;
        private final /* synthetic */ int[] val$JATO_CURRENT_MUTED;
        private final /* synthetic */ int[] val$JATO_CURRENT_TEXT;
        private final /* synthetic */ JSONObject[] val$JATO_REMOTE_CONFIG;
        private final /* synthetic */ C1JatoRemoteText val$JATO_TEXT;

        C1JatoGameLauncher(JSONObject[] jSONObjectArr, Activity activity, C1JatoRemoteText c1JatoRemoteText, float f, int[] iArr, int[] iArr2, int[] iArr3, int i, int[] iArr4) {
            this.val$JATO_REMOTE_CONFIG = jSONObjectArr;
            this.val$A = activity;
            this.val$JATO_TEXT = c1JatoRemoteText;
            this.val$D = f;
            this.val$JATO_CURRENT_LINE = iArr;
            this.val$JATO_CURRENT_ACCENT = iArr2;
            this.val$JATO_CURRENT_TEXT = iArr3;
            this.val$GREEN = i;
            this.val$JATO_CURRENT_MUTED = iArr4;
        }

        /* JADX WARN: Code duplicated, block: B:27:0x02f3  */
        void open() {
            String str;
            JSONObject jSONObjectOptJSONObject;
            boolean zOptBoolean = true;
            try {
                if (this.val$JATO_REMOTE_CONFIG[0] != null) {
                    JSONObject jSONObjectOptJSONObject2 = this.val$JATO_REMOTE_CONFIG[0].optJSONObject("features");
                    if (jSONObjectOptJSONObject2 != null) {
                        jSONObjectOptJSONObject = jSONObjectOptJSONObject2.optJSONObject("game");
                    } else {
                        jSONObjectOptJSONObject = null;
                    }
                    if (jSONObjectOptJSONObject != null) {
                        zOptBoolean = jSONObjectOptJSONObject.optBoolean("enabled", true);
                    }
                }
            } catch (Exception e) {
            }
            if (!zOptBoolean) {
                Toast.makeText(this.val$A, this.val$JATO_TEXT.get("toast_game_blocked", "Jogo temporariamente bloqueado."), 0).show();
                return;
            }
            try {
                if (this.val$JATO_REMOTE_CONFIG[0] == null || this.val$JATO_REMOTE_CONFIG[0].optJSONObject("desban") == null) {
                    str = "com.dts.freefireth";
                } else {
                    String strTrim = this.val$JATO_REMOTE_CONFIG[0].optJSONObject("desban").optString("game_package", "com.dts.freefireth").trim();
                    if (strTrim.length() > 0) {
                        str = strTrim;
                    } else {
                        str = "com.dts.freefireth";
                    }
                }
            } catch (Exception e2) {
            }
            final Dialog dialog = new Dialog(this.val$A);
            dialog.requestWindowFeature(1);
            dialog.setCancelable(false);
            dialog.setCanceledOnTouchOutside(false);
            final LinearLayout linearLayout = new LinearLayout(this.val$A);
            linearLayout.setOrientation(1);
            linearLayout.setGravity(1);
            linearLayout.setPadding((int) (20.0f * this.val$D), (int) (21.0f * this.val$D), (int) (20.0f * this.val$D), (int) (20.0f * this.val$D));
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setColor(Color.parseColor("#151E31"));
            gradientDrawable.setCornerRadius(23.0f * this.val$D);
            gradientDrawable.setStroke((int) (1.0f * this.val$D), this.val$JATO_CURRENT_LINE[0]);
            linearLayout.setBackground(gradientDrawable);
            FrameLayout frameLayout = new FrameLayout(this.val$A);
            linearLayout.addView(frameLayout, new LinearLayout.LayoutParams((int) (78.0f * this.val$D), (int) (78.0f * this.val$D)));
            Activity activity = this.val$A;
            final float f = this.val$D;
            final int[] iArr = this.val$JATO_CURRENT_LINE;
            final int[] iArr2 = this.val$JATO_CURRENT_ACCENT;
            final int[] iArr3 = this.val$JATO_CURRENT_TEXT;
            View view = new View(activity) { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.1JatoGameLauncher.1
                final Paint p = new Paint(1);

                @Override // android.view.View
                protected void onDraw(Canvas canvas) {
                    super.onDraw(canvas);
                    float f2 = 3.2f * f;
                    float f3 = f2 + (5.0f * f);
                    RectF rectF = new RectF(f3, f3, getWidth() - f3, getHeight() - f3);
                    this.p.setStyle(Paint.Style.STROKE);
                    this.p.setStrokeWidth(f2);
                    this.p.setStrokeCap(Paint.Cap.ROUND);
                    this.p.setColor(iArr[0]);
                    canvas.drawCircle(getWidth() / 2.0f, getHeight() / 2.0f, (getWidth() / 2.0f) - f3, this.p);
                    this.p.setColor(iArr2[0]);
                    canvas.drawArc(rectF, -70.0f, 225.0f, false, this.p);
                    this.p.setColor(iArr3[0]);
                    canvas.drawArc(rectF, 174.0f, 32.0f, false, this.p);
                }
            };
            frameLayout.addView(view, new FrameLayout.LayoutParams(-1, -1));
            View view2 = new View(this.val$A);
            GradientDrawable gradientDrawable2 = new GradientDrawable();
            gradientDrawable2.setColor(this.val$JATO_CURRENT_ACCENT[0]);
            gradientDrawable2.setShape(1);
            view2.setBackground(gradientDrawable2);
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams((int) (14.0f * this.val$D), (int) (14.0f * this.val$D));
            layoutParams.gravity = 17;
            frameLayout.addView(view2, layoutParams);
            final TextView textView = new TextView(this.val$A);
            textView.setText(this.val$JATO_TEXT.get("outer_game_loading_title", "ABRINDO FREE FIRE"));
            textView.setTextColor(this.val$JATO_CURRENT_TEXT[0]);
            textView.setTextSize(17.0f);
            textView.setGravity(17);
            textView.setTypeface(Typeface.DEFAULT, 1);
            textView.setPadding(0, (int) (15.0f * this.val$D), 0, 0);
            linearLayout.addView(textView);
            final TextView textView2 = new TextView(this.val$A);
            textView2.setText(this.val$JATO_TEXT.get("outer_game_loading_status", "JATO ADB • CONEXÃO SEGURA"));
            textView2.setTextColor(this.val$GREEN);
            textView2.setTextSize(9.0f);
            textView2.setGravity(17);
            textView2.setTypeface(Typeface.DEFAULT, 1);
            textView2.setPadding(0, (int) (5.0f * this.val$D), 0, 0);
            linearLayout.addView(textView2);
            TextView textView3 = new TextView(this.val$A);
            textView3.setText(this.val$JATO_TEXT.get("outer_game_loading_subtitle", "Validando conexão e preparando o jogo..."));
            textView3.setTextColor(this.val$JATO_CURRENT_MUTED[0]);
            textView3.setTextSize(11.0f);
            textView3.setGravity(17);
            textView3.setLineSpacing(0.0f, 1.12f);
            textView3.setPadding((int) (8.0f * this.val$D), (int) (12.0f * this.val$D), (int) (8.0f * this.val$D), 0);
            linearLayout.addView(textView3);
            final ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(view, Key.ROTATION, 0.0f, 360.0f);
            objectAnimatorOfFloat.setDuration(720L);
            objectAnimatorOfFloat.setRepeatCount(-1);
            objectAnimatorOfFloat.setInterpolator(new LinearInterpolator());
            final ObjectAnimator objectAnimatorOfFloat2 = ObjectAnimator.ofFloat(view2, "scaleX", 0.62f, 1.55f, 0.62f);
            objectAnimatorOfFloat2.setDuration(820L);
            objectAnimatorOfFloat2.setRepeatCount(-1);
            final ObjectAnimator objectAnimatorOfFloat3 = ObjectAnimator.ofFloat(view2, "scaleY", 0.62f, 1.55f, 0.62f);
            objectAnimatorOfFloat3.setDuration(820L);
            objectAnimatorOfFloat3.setRepeatCount(-1);
            dialog.setContentView(linearLayout);
            dialog.show();
            Window window = dialog.getWindow();
            if (window != null) {
                window.setBackgroundDrawable(new ColorDrawable(0));
                window.setDimAmount(0.88f);
                window.addFlags(2);
                WindowManager.LayoutParams layoutParams2 = new WindowManager.LayoutParams();
                layoutParams2.copyFrom(window.getAttributes());
                layoutParams2.width = (int) (DesbanidActivity.this.getResources().getDisplayMetrics().widthPixels * 0.88f);
                layoutParams2.height = -2;
                layoutParams2.gravity = 17;
                window.setAttributes(layoutParams2);
            }
            linearLayout.setAlpha(0.0f);
            linearLayout.setScaleX(0.9f);
            linearLayout.setScaleY(0.9f);
            linearLayout.setTranslationY(18.0f * this.val$D);
            linearLayout.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).translationY(0.0f).setDuration(280L).setInterpolator(new OvershootInterpolator(0.78f)).start();
            objectAnimatorOfFloat.start();
            objectAnimatorOfFloat2.start();
            objectAnimatorOfFloat3.start();
            Handler handler = new Handler(Looper.getMainLooper());
            final Activity activity2 = this.val$A;
            final C1JatoRemoteText c1JatoRemoteText = this.val$JATO_TEXT;
            final int i = this.val$GREEN;
            final String str2 = str;
            handler.postDelayed(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.1JatoGameLauncher.2
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        final Intent launchIntentForPackage = activity2.getPackageManager().getLaunchIntentForPackage(str2);
                        if (launchIntentForPackage == null) {
                            try {
                                objectAnimatorOfFloat.cancel();
                                objectAnimatorOfFloat2.cancel();
                                objectAnimatorOfFloat3.cancel();
                            } catch (Exception e3) {
                            }
                            if (dialog.isShowing()) {
                                dialog.dismiss();
                            }
                            Toast.makeText(activity2, c1JatoRemoteText.get("toast_game_not_found", "Free Fire não encontrado."), 0).show();
                            return;
                        }
                        textView.setText(c1JatoRemoteText.get("desban_game_opening", "ABRINDO FREE FIRE..."));
                        textView2.setTextColor(i);
                        ViewPropertyAnimator duration = linearLayout.animate().alpha(0.72f).scaleX(0.96f).scaleY(0.96f).setDuration(150L);
                        final ObjectAnimator objectAnimator = objectAnimatorOfFloat;
                        final ObjectAnimator objectAnimator2 = objectAnimatorOfFloat2;
                        final ObjectAnimator objectAnimator3 = objectAnimatorOfFloat3;
                        final Dialog dialog2 = dialog;
                        final Activity activity3 = activity2;
                        final C1JatoRemoteText c1JatoRemoteText2 = c1JatoRemoteText;
                        duration.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.1JatoGameLauncher.2.1
                            @Override // java.lang.Runnable
                            public void run() {
                                try {
                                    objectAnimator.cancel();
                                    objectAnimator2.cancel();
                                    objectAnimator3.cancel();
                                } catch (Exception e4) {
                                }
                                if (dialog2.isShowing()) {
                                    dialog2.dismiss();
                                }
                                try {
                                    activity3.startActivity(launchIntentForPackage);
                                } catch (Exception e5) {
                                    Toast.makeText(activity3, c1JatoRemoteText2.get("toast_game_open_error", "Não foi possível abrir o jogo."), 0).show();
                                }
                            }
                        }).start();
                    } catch (Exception e4) {
                        try {
                            objectAnimatorOfFloat.cancel();
                            objectAnimatorOfFloat2.cancel();
                            objectAnimatorOfFloat3.cancel();
                        } catch (Exception e5) {
                        }
                        if (dialog.isShowing()) {
                            dialog.dismiss();
                        }
                        Toast.makeText(activity2, c1JatoRemoteText.get("toast_game_open_error", "Não foi possível abrir o jogo."), 0).show();
                    }
                }
            }, 1050L);
        }
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.DesbanidActivity$4, reason: invalid class name */
    class AnonymousClass4 implements View.OnClickListener {
        private final /* synthetic */ Activity val$A;
        private final /* synthetic */ float val$D;
        private final /* synthetic */ String[] val$JATO_API_SESSION_TOKEN;
        private final /* synthetic */ String val$JATO_DEVICE_TOKEN;
        private final /* synthetic */ long[] val$JATO_KEY_EXPIRES_AT_MS;
        private final /* synthetic */ String[] val$JATO_KEY_PAGE_URL_REMOTE;
        private final /* synthetic */ SharedPreferences val$JATO_KEY_SESSION;
        private final /* synthetic */ JSONObject[] val$JATO_REMOTE_CONFIG;
        private final /* synthetic */ C1JatoRemoteText val$JATO_TEXT;
        private final /* synthetic */ int val$RED;
        private final /* synthetic */ int val$WHITE;
        private final /* synthetic */ boolean[] val$blackTheme;
        private final /* synthetic */ Runnable val$disableVerifierSwitch;
        private final /* synthetic */ Runnable val$enableVerifierSwitch;
        private final /* synthetic */ boolean[] val$verifierKeyAccepted;
        private final /* synthetic */ boolean[] val$verifierSwitchState;

        AnonymousClass4(JSONObject[] jSONObjectArr, Activity activity, boolean[] zArr, Runnable runnable, boolean[] zArr2, float f, int i, String str, C1JatoRemoteText c1JatoRemoteText, int i2, String[] strArr, long[] jArr, SharedPreferences sharedPreferences, boolean[] zArr3, Runnable runnable2, String[] strArr2) {
            this.val$JATO_REMOTE_CONFIG = jSONObjectArr;
            this.val$A = activity;
            this.val$verifierSwitchState = zArr;
            this.val$disableVerifierSwitch = runnable;
            this.val$blackTheme = zArr2;
            this.val$D = f;
            this.val$RED = i;
            this.val$JATO_DEVICE_TOKEN = str;
            this.val$JATO_TEXT = c1JatoRemoteText;
            this.val$WHITE = i2;
            this.val$JATO_API_SESSION_TOKEN = strArr;
            this.val$JATO_KEY_EXPIRES_AT_MS = jArr;
            this.val$JATO_KEY_SESSION = sharedPreferences;
            this.val$verifierKeyAccepted = zArr3;
            this.val$enableVerifierSwitch = runnable2;
            this.val$JATO_KEY_PAGE_URL_REMOTE = strArr2;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            JSONObject jSONObjectOptJSONObject;
            String strOptString;
            String strOptString2;
            String strOptString3;
            String strOptString4;
            String strOptString5;
            String strOptString6;
            String strOptString7;
            String strOptString8;
            String strOptString9;
            String strOptString10;
            String strOptString11;
            String strOptString12;
            String strOptString13;
            String strOptString14;
            JSONObject jSONObjectOptJSONObject2;
            boolean zOptBoolean = true;
            try {
                if (this.val$JATO_REMOTE_CONFIG[0] != null) {
                    JSONObject jSONObjectOptJSONObject3 = this.val$JATO_REMOTE_CONFIG[0].optJSONObject("features");
                    if (jSONObjectOptJSONObject3 != null) {
                        jSONObjectOptJSONObject2 = jSONObjectOptJSONObject3.optJSONObject("verifier");
                    } else {
                        jSONObjectOptJSONObject2 = null;
                    }
                    if (jSONObjectOptJSONObject2 != null) {
                        zOptBoolean = jSONObjectOptJSONObject2.optBoolean("enabled", true);
                    }
                }
            } catch (Exception e) {
            }
            if (!zOptBoolean) {
                Toast.makeText(this.val$A, "Verificador temporariamente bloqueado.", 0).show();
                return;
            }
            if (this.val$verifierSwitchState[0]) {
                this.val$disableVerifierSwitch.run();
                return;
            }
            try {
                if (this.val$JATO_REMOTE_CONFIG[0] == null) {
                    jSONObjectOptJSONObject = null;
                } else {
                    jSONObjectOptJSONObject = this.val$JATO_REMOTE_CONFIG[0].optJSONObject("theme");
                }
            } catch (Exception e2) {
            }
            if (jSONObjectOptJSONObject != null) {
                strOptString = jSONObjectOptJSONObject.optString(this.val$blackTheme[0] ? "alt_dialog" : "dialog", this.val$blackTheme[0] ? "#171C24" : "#151E31");
            } else {
                strOptString = this.val$blackTheme[0] ? "#171C24" : "#151E31";
            }
            int color = Color.parseColor(strOptString);
            if (jSONObjectOptJSONObject != null) {
                strOptString2 = jSONObjectOptJSONObject.optString(this.val$blackTheme[0] ? "alt_dialog_alt" : "dialog_alt", this.val$blackTheme[0] ? "#20262F" : "#1C2941");
            } else {
                strOptString2 = this.val$blackTheme[0] ? "#20262F" : "#1C2941";
            }
            int color2 = Color.parseColor(strOptString2);
            if (jSONObjectOptJSONObject != null) {
                strOptString3 = jSONObjectOptJSONObject.optString(this.val$blackTheme[0] ? "alt_input" : "input", this.val$blackTheme[0] ? "#0F1217" : "#101827");
            } else {
                strOptString3 = this.val$blackTheme[0] ? "#0F1217" : "#101827";
            }
            int color3 = Color.parseColor(strOptString3);
            if (jSONObjectOptJSONObject != null) {
                strOptString4 = jSONObjectOptJSONObject.optString(this.val$blackTheme[0] ? "alt_line" : "line", this.val$blackTheme[0] ? "#343B46" : "#2A3A52");
            } else {
                strOptString4 = this.val$blackTheme[0] ? "#343B46" : "#2A3A52";
            }
            int color4 = Color.parseColor(strOptString4);
            if (jSONObjectOptJSONObject != null) {
                strOptString5 = jSONObjectOptJSONObject.optString("accent", "#FF1E36");
            } else {
                strOptString5 = "#FF1E36";
            }
            int color5 = Color.parseColor(strOptString5);
            if (jSONObjectOptJSONObject != null) {
                strOptString6 = jSONObjectOptJSONObject.optString(TextBundle.TEXT_ENTRY, "#F7F8FC");
            } else {
                strOptString6 = "#F7F8FC";
            }
            int color6 = Color.parseColor(strOptString6);
            if (jSONObjectOptJSONObject != null) {
                strOptString7 = jSONObjectOptJSONObject.optString("muted", "#95A1B8");
            } else {
                strOptString7 = "#95A1B8";
            }
            int color7 = Color.parseColor(strOptString7);
            final Dialog dialog = new Dialog(this.val$A);
            dialog.requestWindowFeature(1);
            dialog.setCancelable(true);
            dialog.setCanceledOnTouchOutside(true);
            final LinearLayout linearLayout = new LinearLayout(this.val$A);
            linearLayout.setOrientation(1);
            linearLayout.setPadding((int) (20.0f * this.val$D), (int) (20.0f * this.val$D), (int) (20.0f * this.val$D), (int) (20.0f * this.val$D));
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setColor(color);
            gradientDrawable.setCornerRadius(22.0f * this.val$D);
            gradientDrawable.setStroke((int) (1.0f * this.val$D), color4);
            linearLayout.setBackground(gradientDrawable);
            LinearLayout linearLayout2 = new LinearLayout(this.val$A);
            linearLayout2.setOrientation(0);
            linearLayout2.setGravity(16);
            linearLayout.addView(linearLayout2);
            FrameLayout frameLayout = new FrameLayout(this.val$A);
            GradientDrawable gradientDrawable2 = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{Color.parseColor("#FF3048"), Color.parseColor("#C90C22")});
            gradientDrawable2.setCornerRadius(14.0f * this.val$D);
            frameLayout.setBackground(gradientDrawable2);
            if (Build.VERSION.SDK_INT >= 21) {
                frameLayout.setElevation(3.0f * this.val$D);
            }
            linearLayout2.addView(frameLayout, new LinearLayout.LayoutParams((int) (48.0f * this.val$D), (int) (48.0f * this.val$D)));
            Activity activity = this.val$A;
            final int i = this.val$WHITE;
            final float f = this.val$D;
            frameLayout.addView(new View(activity) { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.4.1
                final Paint p = new Paint(1);

                @Override // android.view.View
                protected void onDraw(Canvas canvas) {
                    super.onDraw(canvas);
                    float width = getWidth() / 2.0f;
                    float height = getHeight() / 2.0f;
                    this.p.setColor(i);
                    this.p.setStyle(Paint.Style.STROKE);
                    this.p.setStrokeWidth(3.0f * f);
                    this.p.setStrokeCap(Paint.Cap.ROUND);
                    this.p.setStrokeJoin(Paint.Join.ROUND);
                    canvas.drawCircle(width - (f * 7.0f), height - (4.0f * f), 6.0f * f, this.p);
                    canvas.drawLine(width - (f * 2.0f), height, width + (f * 10.0f), height + (12.0f * f), this.p);
                    canvas.drawLine(width + (5.0f * f), height + (f * 7.0f), width + (f * 10.0f), height + (f * 2.0f), this.p);
                    canvas.drawLine(width + (9.0f * f), height + (11.0f * f), width + (13.0f * f), height + (f * 7.0f), this.p);
                }
            }, new FrameLayout.LayoutParams(-1, -1));
            LinearLayout linearLayout3 = new LinearLayout(this.val$A);
            linearLayout3.setOrientation(1);
            linearLayout3.setPadding((int) (12.0f * this.val$D), 0, 0, 0);
            linearLayout2.addView(linearLayout3, new LinearLayout.LayoutParams(0, -2, 1.0f));
            TextView textView = new TextView(this.val$A);
            if (this.val$JATO_REMOTE_CONFIG[0] != null && this.val$JATO_REMOTE_CONFIG[0].optJSONObject("texts") != null) {
                strOptString8 = this.val$JATO_REMOTE_CONFIG[0].optJSONObject("texts").optString("key_title", "Ativar Verificador");
            } else {
                strOptString8 = "Ativar Verificador";
            }
            textView.setText(strOptString8);
            textView.setTextColor(color6);
            textView.setTextSize(18.0f);
            textView.setTypeface(Typeface.DEFAULT, 1);
            linearLayout3.addView(textView);
            TextView textView2 = new TextView(this.val$A);
            if (this.val$JATO_REMOTE_CONFIG[0] != null && this.val$JATO_REMOTE_CONFIG[0].optJSONObject("texts") != null) {
                strOptString9 = this.val$JATO_REMOTE_CONFIG[0].optJSONObject("texts").optString("key_subtitle", "Acesso individual • válido por 1 hora");
            } else {
                strOptString9 = "Acesso individual • válido por 1 hora";
            }
            textView2.setText(strOptString9);
            textView2.setTextColor(color7);
            textView2.setTextSize(11.0f);
            textView2.setPadding(0, (int) (3.0f * this.val$D), 0, 0);
            linearLayout3.addView(textView2);
            TextView textView3 = new TextView(this.val$A);
            textView3.setText("×");
            textView3.setTextColor(color7);
            textView3.setTextSize(25.0f);
            textView3.setGravity(17);
            GradientDrawable gradientDrawable3 = new GradientDrawable();
            gradientDrawable3.setColor(color2);
            gradientDrawable3.setCornerRadius(11.0f * this.val$D);
            gradientDrawable3.setStroke((int) (1.0f * this.val$D), color4);
            textView3.setBackground(gradientDrawable3);
            linearLayout2.addView(textView3, new LinearLayout.LayoutParams((int) (40.0f * this.val$D), (int) (40.0f * this.val$D)));
            TextView textView4 = new TextView(this.val$A);
            if (this.val$JATO_REMOTE_CONFIG[0] != null && this.val$JATO_REMOTE_CONFIG[0].optJSONObject("texts") != null) {
                strOptString10 = this.val$JATO_REMOTE_CONFIG[0].optJSONObject("texts").optString("key_help", "Gere a Key no site, copie e volte ao aplicativo para ativar.");
            } else {
                strOptString10 = "Gere a Key no site, copie e volte ao aplicativo para ativar.";
            }
            textView4.setText(strOptString10);
            textView4.setTextColor(color7);
            textView4.setTextSize(12.0f);
            textView4.setLineSpacing(0.0f, 1.12f);
            textView4.setPadding(0, (int) (17.0f * this.val$D), 0, (int) (12.0f * this.val$D));
            linearLayout.addView(textView4);
            final TextView textView5 = new TextView(this.val$A);
            if (this.val$JATO_REMOTE_CONFIG[0] != null && this.val$JATO_REMOTE_CONFIG[0].optJSONObject("texts") != null) {
                strOptString11 = this.val$JATO_REMOTE_CONFIG[0].optJSONObject("texts").optString("key_get_button", "OBTER KEY DE 1 HORA");
            } else {
                strOptString11 = "OBTER KEY DE 1 HORA";
            }
            textView5.setText(strOptString11);
            textView5.setTextColor(color6);
            textView5.setTextSize(12.0f);
            textView5.setGravity(17);
            textView5.setTypeface(Typeface.DEFAULT, 1);
            GradientDrawable gradientDrawable4 = new GradientDrawable();
            gradientDrawable4.setColor(color2);
            gradientDrawable4.setCornerRadius(12.0f * this.val$D);
            gradientDrawable4.setStroke((int) (1.0f * this.val$D), Color.parseColor("#3A5276"));
            textView5.setBackground(gradientDrawable4);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, (int) (50.0f * this.val$D));
            layoutParams.setMargins(0, 0, 0, (int) (11.0f * this.val$D));
            linearLayout.addView(textView5, layoutParams);
            final String str = this.val$JATO_DEVICE_TOKEN;
            final Activity activity2 = this.val$A;
            final C1JatoRemoteText c1JatoRemoteText = this.val$JATO_TEXT;
            final String[] strArr = this.val$JATO_KEY_PAGE_URL_REMOTE;
            textView5.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.4.2
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    if (str.length() != 64) {
                        Toast.makeText(activity2, c1JatoRemoteText.get("toast_device_error", "Não foi possível identificar este aparelho."), 0).show();
                        return;
                    }
                    try {
                        DesbanidActivity.this.startActivity(new Intent("android.intent.action.VIEW", Uri.parse(String.valueOf(strArr[0]) + "?device=" + URLEncoder.encode(str, "UTF-8"))));
                    } catch (Exception e3) {
                        Toast.makeText(activity2, c1JatoRemoteText.get("toast_key_page_error", "Não foi possível abrir a página de Key."), 0).show();
                    }
                }
            });
            FrameLayout frameLayout2 = new FrameLayout(this.val$A);
            GradientDrawable gradientDrawable5 = new GradientDrawable();
            gradientDrawable5.setColor(color3);
            gradientDrawable5.setCornerRadius(12.0f * this.val$D);
            gradientDrawable5.setStroke((int) (1.0f * this.val$D), color4);
            frameLayout2.setBackground(gradientDrawable5);
            final EditText editText = new EditText(this.val$A);
            editText.setHint("Digite sua Key");
            editText.setHintTextColor(Color.parseColor("#71809A"));
            editText.setTextColor(color6);
            editText.setTextSize(15.0f);
            editText.setSingleLine(true);
            editText.setPadding((int) (15.0f * this.val$D), 0, (int) (112.0f * this.val$D), 0);
            editText.setBackgroundColor(0);
            editText.setInputType(145);
            frameLayout2.addView(editText, new FrameLayout.LayoutParams(-1, -1));
            final boolean[] zArr = new boolean[1];
            final LinearLayout linearLayout4 = new LinearLayout(this.val$A);
            linearLayout4.setOrientation(0);
            linearLayout4.setGravity(17);
            linearLayout4.setPadding((int) (8.0f * this.val$D), 0, (int) (10.0f * this.val$D), 0);
            GradientDrawable gradientDrawable6 = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{color5, Color.parseColor("#D81132")});
            gradientDrawable6.setCornerRadius(10.0f * this.val$D);
            gradientDrawable6.setStroke((int) (1.0f * this.val$D), Color.parseColor("#FF6075"));
            linearLayout4.setBackground(gradientDrawable6);
            linearLayout4.setClickable(true);
            linearLayout4.setFocusable(true);
            if (Build.VERSION.SDK_INT >= 21) {
                linearLayout4.setElevation(7.0f * this.val$D);
            }
            Activity activity3 = this.val$A;
            final float f2 = this.val$D;
            final View view2 = new View(activity3) { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.4.3
                final Paint p = new Paint(1);

                @Override // android.view.View
                protected void onDraw(Canvas canvas) {
                    super.onDraw(canvas);
                    float width = getWidth() / 2.0f;
                    float height = getHeight() / 2.0f;
                    this.p.setColor(-1);
                    this.p.setStyle(Paint.Style.STROKE);
                    this.p.setStrokeWidth(1.8f * f2);
                    this.p.setStrokeCap(Paint.Cap.ROUND);
                    if (zArr[0]) {
                        canvas.drawLine(width - (f2 * 5.0f), height - (f2 * 5.0f), width + (f2 * 5.0f), height + (f2 * 5.0f), this.p);
                        canvas.drawLine(width + (f2 * 5.0f), height - (f2 * 5.0f), width - (f2 * 5.0f), height + (f2 * 5.0f), this.p);
                    } else {
                        canvas.drawRoundRect(new RectF(width - (f2 * 5.5f), height - (6.0f * f2), (f2 * 5.5f) + width, (7.0f * f2) + height), f2 * 2.0f, f2 * 2.0f, this.p);
                        canvas.drawRoundRect(new RectF(width - (f2 * 3.0f), height - (8.0f * f2), (f2 * 3.0f) + width, height - (4.0f * f2)), f2 * 1.5f, f2 * 1.5f, this.p);
                    }
                }
            };
            linearLayout4.addView(view2, new LinearLayout.LayoutParams((int) (19.0f * this.val$D), (int) (19.0f * this.val$D)));
            final TextView textView6 = new TextView(this.val$A);
            textView6.setText("COLAR");
            textView6.setTextColor(-1);
            textView6.setTextSize(10.2f);
            textView6.setTypeface(Typeface.DEFAULT, 1);
            textView6.setPadding((int) (5.0f * this.val$D), 0, 0, 0);
            linearLayout4.addView(textView6, new LinearLayout.LayoutParams(-2, -2));
            FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams((int) (92.0f * this.val$D), (int) (40.0f * this.val$D), 21);
            layoutParams2.rightMargin = (int) (6.0f * this.val$D);
            frameLayout2.addView(linearLayout4, layoutParams2);
            linearLayout4.bringToFront();
            final Activity activity4 = this.val$A;
            linearLayout4.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.4.4
                @Override // android.view.View.OnClickListener
                public void onClick(View view3) {
                    String strTrim;
                    CharSequence charSequenceCoerceToText;
                    if (editText.getText() == null) {
                        strTrim = "";
                    } else {
                        strTrim = editText.getText().toString().trim();
                    }
                    if (strTrim.length() > 0) {
                        editText.setText("");
                        editText.requestFocus();
                        return;
                    }
                    try {
                        ClipboardManager clipboardManager = (ClipboardManager) activity4.getSystemService("clipboard");
                        if (clipboardManager != null && clipboardManager.hasPrimaryClip() && clipboardManager.getPrimaryClip() != null && clipboardManager.getPrimaryClip().getItemCount() > 0 && (charSequenceCoerceToText = clipboardManager.getPrimaryClip().getItemAt(0).coerceToText(activity4)) != null) {
                            String strTrim2 = charSequenceCoerceToText.toString().trim();
                            if (strTrim2.length() > 0) {
                                editText.setText(strTrim2);
                                editText.setSelection(editText.length());
                                editText.requestFocus();
                            }
                        }
                    } catch (Exception e3) {
                        Toast.makeText(activity4, "Não foi possível acessar a área de transferência.", 0).show();
                    }
                }
            });
            editText.addTextChangedListener(new TextWatcher() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.4.5
                @Override // android.text.TextWatcher
                public void beforeTextChanged(CharSequence charSequence, int i2, int i3, int i4) {
                }

                @Override // android.text.TextWatcher
                public void onTextChanged(CharSequence charSequence, int i2, int i3, int i4) {
                    String str2;
                    zArr[0] = charSequence != null && charSequence.toString().trim().length() > 0;
                    TextView textView7 = textView6;
                    if (zArr[0]) {
                        str2 = "LIMPAR";
                    } else {
                        str2 = "COLAR";
                    }
                    textView7.setText(str2);
                    view2.invalidate();
                    linearLayout4.bringToFront();
                    ViewPropertyAnimator duration = linearLayout4.animate().scaleX(0.96f).scaleY(0.96f).setDuration(65L);
                    final LinearLayout linearLayout5 = linearLayout4;
                    duration.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.4.5.1
                        @Override // java.lang.Runnable
                        public void run() {
                            linearLayout5.animate().scaleX(1.0f).scaleY(1.0f).setDuration(95L).start();
                        }
                    }).start();
                }

                @Override // android.text.TextWatcher
                public void afterTextChanged(Editable editable) {
                }
            });
            linearLayout.addView(frameLayout2, new LinearLayout.LayoutParams(-1, (int) (54.0f * this.val$D)));
            final TextView textView7 = new TextView(this.val$A);
            if (this.val$JATO_REMOTE_CONFIG[0] != null && this.val$JATO_REMOTE_CONFIG[0].optJSONObject("texts") != null) {
                strOptString12 = this.val$JATO_REMOTE_CONFIG[0].optJSONObject("texts").optString("key_activate_button", "ATIVAR COM KEY");
            } else {
                strOptString12 = "ATIVAR COM KEY";
            }
            textView7.setText(strOptString12);
            textView7.setTextColor(color6);
            textView7.setTextSize(13.0f);
            textView7.setGravity(17);
            textView7.setTypeface(Typeface.DEFAULT, 1);
            GradientDrawable gradientDrawable7 = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{color5, color5});
            gradientDrawable7.setCornerRadius(12.0f * this.val$D);
            textView7.setBackground(gradientDrawable7);
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, (int) (52.0f * this.val$D));
            layoutParams3.setMargins(0, (int) (11.0f * this.val$D), 0, 0);
            linearLayout.addView(textView7, layoutParams3);
            final LinearLayout linearLayout5 = new LinearLayout(this.val$A);
            linearLayout5.setOrientation(0);
            linearLayout5.setGravity(16);
            linearLayout5.setPadding((int) (13.0f * this.val$D), (int) (12.0f * this.val$D), (int) (13.0f * this.val$D), (int) (12.0f * this.val$D));
            linearLayout5.setVisibility(8);
            GradientDrawable gradientDrawable8 = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{Color.parseColor("#1A2A45"), Color.parseColor("#10192B")});
            gradientDrawable8.setCornerRadius(16.0f * this.val$D);
            gradientDrawable8.setStroke((int) (1.0f * this.val$D), color4);
            linearLayout5.setBackground(gradientDrawable8);
            LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, (int) (78.0f * this.val$D));
            layoutParams4.setMargins(0, (int) (10.0f * this.val$D), 0, 0);
            linearLayout.addView(linearLayout5, layoutParams4);
            FrameLayout frameLayout3 = new FrameLayout(this.val$A);
            linearLayout5.addView(frameLayout3, new LinearLayout.LayoutParams((int) (54.0f * this.val$D), (int) (54.0f * this.val$D)));
            Activity activity5 = this.val$A;
            final float f3 = this.val$D;
            final int i2 = this.val$RED;
            final int i3 = this.val$WHITE;
            View view3 = new View(activity5) { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.4.6
                final Paint p = new Paint(1);

                @Override // android.view.View
                protected void onDraw(Canvas canvas) {
                    super.onDraw(canvas);
                    float f4 = f3 * 3.0f;
                    float f5 = f4 + (f3 * 3.0f);
                    RectF rectF = new RectF(f5, f5, getWidth() - f5, getHeight() - f5);
                    this.p.setStyle(Paint.Style.STROKE);
                    this.p.setStrokeWidth(f4);
                    this.p.setStrokeCap(Paint.Cap.ROUND);
                    this.p.setColor(Color.parseColor("#344760"));
                    canvas.drawCircle(getWidth() / 2.0f, getHeight() / 2.0f, (getWidth() / 2.0f) - f5, this.p);
                    this.p.setColor(i2);
                    canvas.drawArc(rectF, -70.0f, 215.0f, false, this.p);
                    this.p.setColor(i3);
                    canvas.drawArc(rectF, 160.0f, 38.0f, false, this.p);
                }
            };
            frameLayout3.addView(view3, new FrameLayout.LayoutParams(-1, -1));
            View view4 = new View(this.val$A);
            GradientDrawable gradientDrawable9 = new GradientDrawable();
            gradientDrawable9.setColor(this.val$RED);
            gradientDrawable9.setShape(1);
            view4.setBackground(gradientDrawable9);
            FrameLayout.LayoutParams layoutParams5 = new FrameLayout.LayoutParams((int) (8.0f * this.val$D), (int) (8.0f * this.val$D));
            layoutParams5.gravity = 17;
            frameLayout3.addView(view4, layoutParams5);
            LinearLayout linearLayout6 = new LinearLayout(this.val$A);
            linearLayout6.setOrientation(1);
            linearLayout6.setPadding((int) (12.0f * this.val$D), 0, 0, 0);
            linearLayout5.addView(linearLayout6, new LinearLayout.LayoutParams(0, -2, 1.0f));
            TextView textView8 = new TextView(this.val$A);
            if (this.val$JATO_REMOTE_CONFIG[0] != null && this.val$JATO_REMOTE_CONFIG[0].optJSONObject("texts") != null) {
                strOptString13 = this.val$JATO_REMOTE_CONFIG[0].optJSONObject("texts").optString("key_loading_title", "VALIDANDO KEY");
            } else {
                strOptString13 = "VALIDANDO KEY";
            }
            textView8.setText(strOptString13);
            textView8.setTextColor(color6);
            textView8.setTextSize(12.0f);
            textView8.setTypeface(Typeface.DEFAULT, 1);
            linearLayout6.addView(textView8);
            TextView textView9 = new TextView(this.val$A);
            if (this.val$JATO_REMOTE_CONFIG[0] != null && this.val$JATO_REMOTE_CONFIG[0].optJSONObject("texts") != null) {
                strOptString14 = this.val$JATO_REMOTE_CONFIG[0].optJSONObject("texts").optString("key_loading_subtitle", "Conferindo aparelho e validade no servidor...");
            } else {
                strOptString14 = "Conferindo aparelho e validade no servidor...";
            }
            textView9.setText(strOptString14);
            textView9.setTextColor(color7);
            textView9.setTextSize(10.0f);
            textView9.setPadding(0, (int) (4.0f * this.val$D), 0, 0);
            linearLayout6.addView(textView9);
            final ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(view3, Key.ROTATION, 0.0f, 360.0f);
            objectAnimatorOfFloat.setDuration(720L);
            objectAnimatorOfFloat.setRepeatCount(-1);
            objectAnimatorOfFloat.setInterpolator(new LinearInterpolator());
            final ObjectAnimator objectAnimatorOfFloat2 = ObjectAnimator.ofFloat(view4, "scaleX", 0.65f, 1.55f, 0.65f);
            objectAnimatorOfFloat2.setDuration(850L);
            objectAnimatorOfFloat2.setRepeatCount(-1);
            final ObjectAnimator objectAnimatorOfFloat3 = ObjectAnimator.ofFloat(view4, "scaleY", 0.65f, 1.55f, 0.65f);
            objectAnimatorOfFloat3.setDuration(850L);
            objectAnimatorOfFloat3.setRepeatCount(-1);
            final TextView textView10 = new TextView(this.val$A);
            textView10.setText("");
            textView10.setTextColor(this.val$RED);
            textView10.setTextSize(11.0f);
            textView10.setGravity(17);
            textView10.setVisibility(8);
            textView10.setPadding(0, (int) (8.0f * this.val$D), 0, 0);
            linearLayout.addView(textView10);
            textView3.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.4.7
                @Override // android.view.View.OnClickListener
                public void onClick(View view5) {
                    try {
                        objectAnimatorOfFloat.cancel();
                        objectAnimatorOfFloat2.cancel();
                        objectAnimatorOfFloat3.cancel();
                    } catch (Exception e3) {
                    }
                    dialog.dismiss();
                }
            });
            final String str2 = this.val$JATO_DEVICE_TOKEN;
            final C1JatoRemoteText c1JatoRemoteText2 = this.val$JATO_TEXT;
            final float f4 = this.val$D;
            final JSONObject[] jSONObjectArr = this.val$JATO_REMOTE_CONFIG;
            final String[] strArr2 = this.val$JATO_API_SESSION_TOKEN;
            final long[] jArr = this.val$JATO_KEY_EXPIRES_AT_MS;
            final SharedPreferences sharedPreferences = this.val$JATO_KEY_SESSION;
            final boolean[] zArr2 = this.val$verifierKeyAccepted;
            final Runnable runnable = this.val$enableVerifierSwitch;
            final Activity activity6 = this.val$A;
            textView7.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.4.8
                @Override // android.view.View.OnClickListener
                public void onClick(View view5) {
                    final String upperCase = editText.getText().toString().trim().toUpperCase(Locale.US);
                    if (upperCase.length() < 8) {
                        editText.setError("Digite a Key gerada no site");
                        editText.requestFocus();
                        return;
                    }
                    if (str2.length() != 64) {
                        textView10.setText(c1JatoRemoteText2.get("toast_device_error", "Não foi possível identificar este aparelho."));
                        textView10.setVisibility(0);
                        return;
                    }
                    try {
                        ((InputMethodManager) DesbanidActivity.this.getSystemService("input_method")).hideSoftInputFromWindow(editText.getWindowToken(), 0);
                    } catch (Exception e3) {
                    }
                    textView10.setVisibility(8);
                    editText.setEnabled(false);
                    textView7.setEnabled(false);
                    textView5.setEnabled(false);
                    textView7.setAlpha(0.45f);
                    textView5.setAlpha(0.45f);
                    textView7.setText("VALIDANDO...");
                    linearLayout5.setVisibility(0);
                    linearLayout5.setAlpha(0.0f);
                    linearLayout5.setTranslationY(7.0f * f4);
                    linearLayout5.animate().alpha(1.0f).translationY(0.0f).setDuration(180L).start();
                    objectAnimatorOfFloat.start();
                    objectAnimatorOfFloat2.start();
                    objectAnimatorOfFloat3.start();
                    final String str3 = str2;
                    final ObjectAnimator objectAnimator = objectAnimatorOfFloat;
                    final ObjectAnimator objectAnimator2 = objectAnimatorOfFloat2;
                    final ObjectAnimator objectAnimator3 = objectAnimatorOfFloat3;
                    final LinearLayout linearLayout7 = linearLayout5;
                    final EditText editText2 = editText;
                    final TextView textView11 = textView7;
                    final TextView textView12 = textView5;
                    final JSONObject[] jSONObjectArr2 = jSONObjectArr;
                    final TextView textView13 = textView10;
                    final String[] strArr3 = strArr2;
                    final long[] jArr2 = jArr;
                    final SharedPreferences sharedPreferences2 = sharedPreferences;
                    final boolean[] zArr3 = zArr2;
                    final Runnable runnable2 = runnable;
                    final LinearLayout linearLayout8 = linearLayout;
                    final float f5 = f4;
                    final Dialog dialog2 = dialog;
                    final Activity activity7 = activity6;
                    new Thread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.4.8.1
                        /* JADX WARN: Code duplicated, block: B:36:0x012b  */
                        /* JADX WARN: Code duplicated, block: B:60:0x0126 A[EXC_TOP_SPLITTER, SYNTHETIC] */
                        /* JADX WARN: Code duplicated, block: B:72:? A[SYNTHETIC] */
                        @Override // java.lang.Runnable
                        public void run() throws Throwable {
                            BufferedReader bufferedReader;
                            BufferedReader bufferedReader2;
                            InputStream errorStream;
                            String str4;
                            HttpURLConnection httpURLConnection = null;
                            try {
                                httpURLConnection = (HttpURLConnection) new URL("https://jatodosmods.com/wp-json/jato-key/v1/validate").openConnection();
                                httpURLConnection.setRequestMethod("POST");
                                httpURLConnection.setConnectTimeout(12000);
                                httpURLConnection.setReadTimeout(18000);
                                httpURLConnection.setDoOutput(true);
                                httpURLConnection.setUseCaches(false);
                                httpURLConnection.setRequestProperty(HTTP.CONTENT_TYPE, "application/json; charset=UTF-8");
                                httpURLConnection.setRequestProperty("Accept", "application/json");
                                httpURLConnection.setRequestProperty("Cache-Control", "no-cache");
                                httpURLConnection.setRequestProperty("User-Agent", "JatoADB/14.0 Android");
                                JSONObject jSONObject = new JSONObject();
                                jSONObject.put("device", str3);
                                jSONObject.put("key", upperCase);
                                OutputStream outputStream = httpURLConnection.getOutputStream();
                                outputStream.write(jSONObject.toString().getBytes("UTF-8"));
                                outputStream.flush();
                                outputStream.close();
                                int responseCode = httpURLConnection.getResponseCode();
                                if (responseCode >= 200 && responseCode < 300) {
                                    errorStream = httpURLConnection.getInputStream();
                                } else {
                                    errorStream = httpURLConnection.getErrorStream();
                                }
                                if (errorStream == null) {
                                    throw new Exception("empty_response");
                                }
                                bufferedReader = new BufferedReader(new InputStreamReader(errorStream, "UTF-8"));
                                try {
                                    StringBuilder sb = new StringBuilder();
                                    while (true) {
                                        String line = bufferedReader.readLine();
                                        if (line == null) {
                                            break;
                                        } else {
                                            sb.append(line);
                                        }
                                    }
                                    String strTrim = sb.toString().trim();
                                    if (strTrim.length() == 0) {
                                        throw new Exception("empty_json");
                                    }
                                    JSONObject jSONObject2 = new JSONObject(strTrim);
                                    final boolean zOptBoolean2 = jSONObject2.optBoolean("ok", false);
                                    if (zOptBoolean2) {
                                        str4 = "Key validada.";
                                    } else {
                                        str4 = "Key inválida.";
                                    }
                                    final String strOptString15 = jSONObject2.optString("message", str4);
                                    final long jOptLong = jSONObject2.optLong("expires_in", 0L);
                                    final long jOptLong2 = jSONObject2.optLong("expires_at", 0L);
                                    final String strTrim2 = jSONObject2.optString("api_token", "").trim();
                                    DesbanidActivity desbanidActivity = DesbanidActivity.this;
                                    final ObjectAnimator objectAnimator4 = objectAnimator;
                                    final ObjectAnimator objectAnimator5 = objectAnimator2;
                                    final ObjectAnimator objectAnimator6 = objectAnimator3;
                                    final LinearLayout linearLayout9 = linearLayout7;
                                    final EditText editText3 = editText2;
                                    final TextView textView14 = textView11;
                                    final TextView textView15 = textView12;
                                    final JSONObject[] jSONObjectArr3 = jSONObjectArr2;
                                    final String[] strArr4 = strArr3;
                                    final long[] jArr3 = jArr2;
                                    final SharedPreferences sharedPreferences3 = sharedPreferences2;
                                    final String str5 = str3;
                                    final boolean[] zArr4 = zArr3;
                                    final Runnable runnable3 = runnable2;
                                    final LinearLayout linearLayout10 = linearLayout8;
                                    final TextView textView16 = textView13;
                                    final float f6 = f5;
                                    final Dialog dialog3 = dialog2;
                                    final Activity activity8 = activity7;
                                    desbanidActivity.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.4.8.1.1
                                        @Override // java.lang.Runnable
                                        public void run() {
                                            String strOptString16;
                                            try {
                                                objectAnimator4.cancel();
                                                objectAnimator5.cancel();
                                                objectAnimator6.cancel();
                                            } catch (Exception e4) {
                                            }
                                            linearLayout9.setVisibility(8);
                                            editText3.setEnabled(true);
                                            textView14.setEnabled(true);
                                            textView15.setEnabled(true);
                                            textView14.setAlpha(1.0f);
                                            textView15.setAlpha(1.0f);
                                            TextView textView17 = textView14;
                                            if (jSONObjectArr3[0] != null && jSONObjectArr3[0].optJSONObject("texts") != null) {
                                                strOptString16 = jSONObjectArr3[0].optJSONObject("texts").optString("key_activate_button", "ATIVAR COM KEY");
                                            } else {
                                                strOptString16 = "ATIVAR COM KEY";
                                            }
                                            textView17.setText(strOptString16);
                                            if (zOptBoolean2 && strTrim2.matches("[a-fA-F0-9]{64}")) {
                                                strArr4[0] = strTrim2;
                                                if (jOptLong2 > 0) {
                                                    jArr3[0] = jOptLong2 * 1000;
                                                } else {
                                                    jArr3[0] = System.currentTimeMillis() + (Math.max(1L, jOptLong) * 1000);
                                                }
                                                sharedPreferences3.edit().putString("device", str5).putLong("expires_at_ms", jArr3[0]).putString("api_token", strArr4[0]).apply();
                                                zArr4[0] = true;
                                                runnable3.run();
                                                textView14.setText("KEY APROVADA ✓");
                                                textView14.setEnabled(false);
                                                textView15.setEnabled(false);
                                                ViewPropertyAnimator duration = linearLayout10.animate().alpha(0.78f).scaleX(0.97f).scaleY(0.97f).setDuration(180L);
                                                final Dialog dialog4 = dialog3;
                                                final Activity activity9 = activity8;
                                                duration.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.4.8.1.1.1
                                                    @Override // java.lang.Runnable
                                                    public void run() {
                                                        dialog4.dismiss();
                                                        Toast.makeText(activity9, "Verificador liberado por 1 hora.", 0).show();
                                                    }
                                                }).start();
                                                return;
                                            }
                                            zArr4[0] = false;
                                            jArr3[0] = 0;
                                            strArr4[0] = "";
                                            textView16.setText(strOptString15);
                                            textView16.setVisibility(0);
                                            editText3.setText("");
                                            editText3.requestFocus();
                                            ViewPropertyAnimator duration2 = linearLayout10.animate().translationX((-6.0f) * f6).setDuration(55L);
                                            final LinearLayout linearLayout11 = linearLayout10;
                                            final float f7 = f6;
                                            duration2.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.4.8.1.1.2
                                                @Override // java.lang.Runnable
                                                public void run() {
                                                    ViewPropertyAnimator duration3 = linearLayout11.animate().translationX(6.0f * f7).setDuration(65L);
                                                    final LinearLayout linearLayout12 = linearLayout11;
                                                    duration3.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.4.8.1.1.2.1
                                                        @Override // java.lang.Runnable
                                                        public void run() {
                                                            linearLayout12.animate().translationX(0.0f).setDuration(60L).start();
                                                        }
                                                    }).start();
                                                }
                                            }).start();
                                        }
                                    });
                                    if (bufferedReader != null) {
                                        try {
                                            bufferedReader.close();
                                        } catch (Exception e4) {
                                        }
                                    }
                                    if (httpURLConnection != null) {
                                        httpURLConnection.disconnect();
                                    }
                                } catch (Exception e5) {
                                    bufferedReader2 = bufferedReader;
                                    try {
                                        DesbanidActivity desbanidActivity2 = DesbanidActivity.this;
                                        final ObjectAnimator objectAnimator7 = objectAnimator;
                                        final ObjectAnimator objectAnimator8 = objectAnimator2;
                                        final ObjectAnimator objectAnimator9 = objectAnimator3;
                                        final LinearLayout linearLayout11 = linearLayout7;
                                        final EditText editText4 = editText2;
                                        final TextView textView17 = textView11;
                                        final TextView textView18 = textView12;
                                        final JSONObject[] jSONObjectArr4 = jSONObjectArr2;
                                        final TextView textView19 = textView13;
                                        desbanidActivity2.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.4.8.1.2
                                            @Override // java.lang.Runnable
                                            public void run() {
                                                String strOptString16;
                                                try {
                                                    objectAnimator7.cancel();
                                                    objectAnimator8.cancel();
                                                    objectAnimator9.cancel();
                                                } catch (Exception e6) {
                                                }
                                                linearLayout11.setVisibility(8);
                                                editText4.setEnabled(true);
                                                textView17.setEnabled(true);
                                                textView18.setEnabled(true);
                                                textView17.setAlpha(1.0f);
                                                textView18.setAlpha(1.0f);
                                                TextView textView20 = textView17;
                                                if (jSONObjectArr4[0] != null && jSONObjectArr4[0].optJSONObject("texts") != null) {
                                                    strOptString16 = jSONObjectArr4[0].optJSONObject("texts").optString("key_activate_button", "ATIVAR COM KEY");
                                                } else {
                                                    strOptString16 = "ATIVAR COM KEY";
                                                }
                                                textView20.setText(strOptString16);
                                                textView19.setText("Não foi possível validar agora. Verifique sua internet.");
                                                textView19.setVisibility(0);
                                            }
                                        });
                                        if (bufferedReader2 != null) {
                                            try {
                                                bufferedReader2.close();
                                            } catch (Exception e6) {
                                            }
                                        }
                                        if (httpURLConnection != null) {
                                            httpURLConnection.disconnect();
                                        }
                                    } catch (Throwable th) {
                                        th = th;
                                        bufferedReader = bufferedReader2;
                                        if (bufferedReader != null) {
                                            try {
                                                bufferedReader.close();
                                            } catch (Exception e7) {
                                            }
                                        }
                                        if (httpURLConnection != null) {
                                            httpURLConnection.disconnect();
                                            throw th;
                                        }
                                        throw th;
                                    }
                                } catch (Throwable th2) {
                                    th = th2;
                                    if (bufferedReader != null) {
                                        bufferedReader.close();
                                    }
                                    if (httpURLConnection != null) {
                                        httpURLConnection.disconnect();
                                        throw th;
                                    }
                                    throw th;
                                }
                            } catch (Exception e8) {
                                bufferedReader2 = null;
                            } catch (Throwable th3) {
                                th = th3;
                                bufferedReader = null;
                            }
                        }
                    }).start();
                }
            });
            dialog.setContentView(linearLayout);
            dialog.show();
            Window window = dialog.getWindow();
            if (window != null) {
                window.setBackgroundDrawable(new ColorDrawable(0));
                window.setDimAmount(0.86f);
                window.addFlags(2);
                WindowManager.LayoutParams layoutParams6 = new WindowManager.LayoutParams();
                layoutParams6.copyFrom(window.getAttributes());
                layoutParams6.width = (int) (DesbanidActivity.this.getResources().getDisplayMetrics().widthPixels * 0.9f);
                layoutParams6.height = -2;
                layoutParams6.gravity = 17;
                window.setAttributes(layoutParams6);
            }
            linearLayout.setAlpha(0.0f);
            linearLayout.setScaleX(0.95f);
            linearLayout.setScaleY(0.95f);
            linearLayout.setTranslationY(12.0f * this.val$D);
            linearLayout.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).translationY(0.0f).setDuration(220L).start();
            editText.clearFocus();
        }
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.DesbanidActivity$6, reason: invalid class name */
    class AnonymousClass6 implements Runnable {
        private final /* synthetic */ Activity val$A;
        private final /* synthetic */ float val$D;
        private final /* synthetic */ String[] val$JATO_API_SESSION_TOKEN;
        private final /* synthetic */ int[] val$JATO_CURRENT_INPUT;
        private final /* synthetic */ int[] val$JATO_CURRENT_LINE;
        private final /* synthetic */ String val$JATO_DEVICE_TOKEN;
        private final /* synthetic */ String[] val$JATO_GAME_ICON_URL_REMOTE;
        private final /* synthetic */ String[] val$JATO_ICON_URL_REMOTE;
        private final /* synthetic */ long[] val$JATO_KEY_EXPIRES_AT_MS;
        private final /* synthetic */ String[] val$JATO_KEY_PAGE_URL_REMOTE;
        private final /* synthetic */ SharedPreferences val$JATO_KEY_SESSION;
        private final /* synthetic */ JSONObject[] val$JATO_REMOTE_CONFIG;
        private final /* synthetic */ C1JatoRemoteText val$JATO_TEXT;
        private final /* synthetic */ View val$unbanKnob;
        private final /* synthetic */ boolean[] val$unbanOn;
        private final /* synthetic */ FrameLayout val$unbanSwitch;

        AnonymousClass6(Activity activity, JSONObject[] jSONObjectArr, String[] strArr, String[] strArr2, String[] strArr3, String str, C1JatoRemoteText c1JatoRemoteText, float f, SharedPreferences sharedPreferences, String[] strArr4, long[] jArr, boolean[] zArr, int[] iArr, int[] iArr2, FrameLayout frameLayout, View view) {
            this.val$A = activity;
            this.val$JATO_REMOTE_CONFIG = jSONObjectArr;
            this.val$JATO_GAME_ICON_URL_REMOTE = strArr;
            this.val$JATO_ICON_URL_REMOTE = strArr2;
            this.val$JATO_KEY_PAGE_URL_REMOTE = strArr3;
            this.val$JATO_DEVICE_TOKEN = str;
            this.val$JATO_TEXT = c1JatoRemoteText;
            this.val$D = f;
            this.val$JATO_KEY_SESSION = sharedPreferences;
            this.val$JATO_API_SESSION_TOKEN = strArr4;
            this.val$JATO_KEY_EXPIRES_AT_MS = jArr;
            this.val$unbanOn = zArr;
            this.val$JATO_CURRENT_INPUT = iArr;
            this.val$JATO_CURRENT_LINE = iArr2;
            this.val$unbanSwitch = frameLayout;
            this.val$unbanKnob = view;
        }

        @Override // java.lang.Runnable
        public void run() {
            JSONObject jSONObject;
            JSONObject jSONObject2;
            JSONObject jSONObject3;
            final String strTrim;
            Bitmap bitmapDecodeFile;
            final Activity activity = this.val$A;
            float f = DesbanidActivity.this.getResources().getDisplayMetrics().density;
            if (this.val$JATO_REMOTE_CONFIG[0] != null && this.val$JATO_REMOTE_CONFIG[0].optJSONObject("desban") != null) {
                jSONObject = this.val$JATO_REMOTE_CONFIG[0].optJSONObject("desban");
            } else {
                jSONObject = new JSONObject();
            }
            if (this.val$JATO_REMOTE_CONFIG[0] != null && this.val$JATO_REMOTE_CONFIG[0].optJSONObject("images") != null) {
                jSONObject2 = this.val$JATO_REMOTE_CONFIG[0].optJSONObject("images");
            } else {
                jSONObject2 = new JSONObject();
            }
            if (this.val$JATO_REMOTE_CONFIG[0] != null && this.val$JATO_REMOTE_CONFIG[0].optJSONObject("theme") != null) {
                jSONObject3 = this.val$JATO_REMOTE_CONFIG[0].optJSONObject("theme");
            } else {
                jSONObject3 = new JSONObject();
            }
            if (jSONObject.optString("image_url", this.val$JATO_GAME_ICON_URL_REMOTE[0]).trim().length() > 0) {
                strTrim = jSONObject.optString("image_url", this.val$JATO_GAME_ICON_URL_REMOTE[0]).trim();
            } else {
                strTrim = this.val$JATO_GAME_ICON_URL_REMOTE[0];
            }
            String strOptString = jSONObject.optString(ClientCookie.VERSION_ATTR, "V147");
            jSONObject.optString("download_url", "").trim();
            jSONObject.optString("download_path", Environment.DIRECTORY_DOWNLOADS).trim();
            jSONObject.optString("download_filename", "jato_recurso.bin").trim();
            final String strTrim2 = jSONObject.optString("game_package", "com.dts.freefireth").trim();
            final String strTrim3 = jSONObject2.optString("desban_header_icon", this.val$JATO_ICON_URL_REMOTE[0]).trim();
            String str = this.val$JATO_KEY_PAGE_URL_REMOTE[0];
            try {
                str = String.valueOf(str) + "?device=" + URLEncoder.encode(this.val$JATO_DEVICE_TOKEN, "UTF-8");
            } catch (Exception e) {
            }
            final int color = Color.parseColor(jSONObject3.optString("background", "#0E1220"));
            int color2 = Color.parseColor(jSONObject3.optString("card", "#171E32"));
            final int color3 = Color.parseColor(jSONObject3.optString("card_alt", "#1C243A"));
            final int color4 = Color.parseColor(jSONObject3.optString("accent", "#FF1E36"));
            int color5 = Color.parseColor("#5C1017");
            int color6 = Color.parseColor(jSONObject3.optString("line", "#2A3A52"));
            final int color7 = Color.parseColor(jSONObject3.optString(TextBundle.TEXT_ENTRY, "#F7F8FC"));
            int color8 = Color.parseColor(jSONObject3.optString("muted", "#95A1B8"));
            int color9 = Color.parseColor("#697087");
            final int color10 = Color.parseColor(jSONObject3.optString("success", "#28D17C"));
            final C1Visual c1Visual = new C1Visual(f, activity);
            final LinearLayout linearLayout = new LinearLayout(activity);
            linearLayout.setOrientation(1);
            linearLayout.setPadding(c1Visual.dp(18.0f), c1Visual.dp(16.0f), c1Visual.dp(18.0f), c1Visual.dp(18.0f));
            linearLayout.setBackground(c1Visual.fundo(color, 22.0f, 1, color5));
            final FrameLayout frameLayout = new FrameLayout(activity);
            frameLayout.setLayoutParams(new LinearLayout.LayoutParams(-1, c1Visual.dp(3.0f)));
            final View view = new View(activity);
            view.setBackground(c1Visual.fundo(color4, 2.0f, 0, 0));
            view.setLayoutParams(new FrameLayout.LayoutParams(c1Visual.dp(88.0f), c1Visual.dp(3.0f)));
            frameLayout.addView(view);
            linearLayout.addView(frameLayout);
            LinearLayout linearLayout2 = new LinearLayout(activity);
            linearLayout2.setOrientation(0);
            linearLayout2.setGravity(16);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.topMargin = c1Visual.dp(14.0f);
            linearLayout2.setLayoutParams(layoutParams);
            FrameLayout frameLayout2 = new FrameLayout(activity);
            frameLayout2.setLayoutParams(new LinearLayout.LayoutParams(c1Visual.dp(46.0f), c1Visual.dp(46.0f)));
            frameLayout2.setPadding(c1Visual.dp(4.0f), c1Visual.dp(4.0f), c1Visual.dp(4.0f), c1Visual.dp(4.0f));
            frameLayout2.setBackground(c1Visual.fundo(color3, 23.0f, 1, color4));
            final ImageView imageView = new ImageView(activity);
            imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
            imageView.setImageResource(android.R.drawable.ic_menu_compass);
            if (strTrim3.length() > 0) {
                new Thread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.6.1
                    @Override // java.lang.Runnable
                    public void run() throws Throwable {
                        Throwable th;
                        InputStream inputStream;
                        HttpURLConnection httpURLConnection;
                        InputStream inputStream2;
                        HttpURLConnection httpURLConnection2;
                        try {
                            httpURLConnection2 = (HttpURLConnection) new URL(strTrim3).openConnection();
                            try {
                                httpURLConnection2.setConnectTimeout(8000);
                                httpURLConnection2.setReadTimeout(11000);
                                httpURLConnection2.connect();
                                inputStream2 = httpURLConnection2.getInputStream();
                                try {
                                    final Bitmap bitmapDecodeStream = BitmapFactory.decodeStream(inputStream2);
                                    if (bitmapDecodeStream != null) {
                                        DesbanidActivity desbanidActivity = DesbanidActivity.this;
                                        final ImageView imageView2 = imageView;
                                        desbanidActivity.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.6.1.1
                                            @Override // java.lang.Runnable
                                            public void run() {
                                                imageView2.clearColorFilter();
                                                imageView2.setImageBitmap(bitmapDecodeStream);
                                                imageView2.setAlpha(0.0f);
                                                imageView2.animate().alpha(1.0f).setDuration(180L).start();
                                            }
                                        });
                                    }
                                    if (inputStream2 != null) {
                                        try {
                                            inputStream2.close();
                                        } catch (Exception e2) {
                                        }
                                    }
                                    if (httpURLConnection2 != null) {
                                        httpURLConnection2.disconnect();
                                    }
                                } catch (Exception e3) {
                                    if (inputStream2 != null) {
                                        try {
                                            inputStream2.close();
                                        } catch (Exception e4) {
                                        }
                                    }
                                    if (httpURLConnection2 != null) {
                                        httpURLConnection2.disconnect();
                                    }
                                } catch (Throwable th2) {
                                    th = th2;
                                    inputStream = inputStream2;
                                    httpURLConnection = httpURLConnection2;
                                    if (inputStream != null) {
                                        try {
                                            inputStream.close();
                                        } catch (Exception e5) {
                                        }
                                    }
                                    if (httpURLConnection != null) {
                                        httpURLConnection.disconnect();
                                        throw th;
                                    }
                                    throw th;
                                }
                            } catch (Exception e6) {
                                inputStream2 = null;
                            } catch (Throwable th3) {
                                th = th3;
                                inputStream = null;
                                httpURLConnection = httpURLConnection2;
                            }
                        } catch (Exception e7) {
                            inputStream2 = null;
                            httpURLConnection2 = null;
                        } catch (Throwable th4) {
                            th = th4;
                            inputStream = null;
                            httpURLConnection = null;
                        }
                    }
                }).start();
            }
            imageView.setLayoutParams(new FrameLayout.LayoutParams(-1, -1));
            frameLayout2.addView(imageView);
            linearLayout2.addView(frameLayout2);
            LinearLayout linearLayout3 = new LinearLayout(activity);
            linearLayout3.setOrientation(1);
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2, 1.0f);
            layoutParams2.leftMargin = c1Visual.dp(13.0f);
            linearLayout3.setLayoutParams(layoutParams2);
            linearLayout3.addView(c1Visual.texto(this.val$JATO_TEXT.get("desban_server_title", "SERVIDOR • ONLINE"), 17.0f, color7, true));
            TextView textViewTexto = c1Visual.texto(this.val$JATO_TEXT.get("desban_screen_subtitle", "PAINEL DE CONEXÃO SEGURA"), 10.0f, color4, true);
            textViewTexto.setTypeface(Typeface.MONOSPACE);
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-2, -2);
            layoutParams3.topMargin = c1Visual.dp(3.0f);
            textViewTexto.setLayoutParams(layoutParams3);
            linearLayout3.addView(textViewTexto);
            linearLayout2.addView(linearLayout3);
            View view2 = new View(activity);
            view2.setBackground(c1Visual.fundo(color10, 9.0f, 0, 0));
            view2.setLayoutParams(new LinearLayout.LayoutParams(c1Visual.dp(12.0f), c1Visual.dp(12.0f)));
            linearLayout2.addView(view2);
            linearLayout.addView(linearLayout2);
            LinearLayout linearLayout4 = new LinearLayout(activity);
            linearLayout4.setOrientation(0);
            linearLayout4.setGravity(16);
            linearLayout4.setPadding(c1Visual.dp(12.0f), c1Visual.dp(12.0f), c1Visual.dp(12.0f), c1Visual.dp(12.0f));
            linearLayout4.setBackground(c1Visual.fundo(color2, 16.0f, 1, color6));
            LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams4.topMargin = c1Visual.dp(18.0f);
            linearLayout4.setLayoutParams(layoutParams4);
            final ImageView imageView2 = new ImageView(activity);
            imageView2.setScaleType(ImageView.ScaleType.CENTER_CROP);
            imageView2.setBackground(c1Visual.fundo(color3, 13.0f, 1, color4));
            imageView2.setPadding(c1Visual.dp(2.0f), c1Visual.dp(2.0f), c1Visual.dp(2.0f), c1Visual.dp(2.0f));
            if (Build.VERSION.SDK_INT >= 21) {
                imageView2.setClipToOutline(true);
            }
            imageView2.setLayoutParams(new LinearLayout.LayoutParams(c1Visual.dp(54.0f), c1Visual.dp(54.0f)));
            linearLayout4.addView(imageView2);
            LinearLayout linearLayout5 = new LinearLayout(activity);
            linearLayout5.setOrientation(1);
            LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(0, -2, 1.0f);
            layoutParams5.leftMargin = c1Visual.dp(12.0f);
            linearLayout5.setLayoutParams(layoutParams5);
            linearLayout5.addView(c1Visual.texto(this.val$JATO_TEXT.get("desban_game_title", "GARENA FREE FIRE"), 14.0f, color7, true));
            TextView textViewTexto2 = c1Visual.texto(strOptString, 12.0f, color4, false);
            LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(-2, -2);
            layoutParams6.topMargin = c1Visual.dp(4.0f);
            textViewTexto2.setLayoutParams(layoutParams6);
            linearLayout5.addView(textViewTexto2);
            linearLayout4.addView(linearLayout5);
            final TextView textViewTexto3 = c1Visual.texto(this.val$JATO_TEXT.get("desban_start_button", "INICIAR\\nJOGO"), 11.0f, color7, true);
            textViewTexto3.setGravity(17);
            textViewTexto3.setPadding(c1Visual.dp(13.0f), c1Visual.dp(10.0f), c1Visual.dp(13.0f), c1Visual.dp(10.0f));
            textViewTexto3.setAlpha(0.48f);
            textViewTexto3.setBackground(c1Visual.fundo(color5, 13.0f, 1, color6));
            textViewTexto3.setLayoutParams(new LinearLayout.LayoutParams(c1Visual.dp(96.0f), c1Visual.dp(52.0f)));
            linearLayout4.addView(textViewTexto3);
            linearLayout.addView(linearLayout4);
            TextView textViewTexto4 = c1Visual.texto(this.val$JATO_TEXT.get("desban_instruction", "Ative a conexão, valide sua Key de 1 hora e aguarde o carregamento antes de iniciar o jogo."), 12.0f, color8, false);
            textViewTexto4.setLineSpacing(c1Visual.dp(3.0f), 1.0f);
            LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams7.topMargin = c1Visual.dp(16.0f);
            textViewTexto4.setLayoutParams(layoutParams7);
            linearLayout.addView(textViewTexto4);
            LinearLayout linearLayout6 = new LinearLayout(activity);
            linearLayout6.setOrientation(1);
            linearLayout6.setPadding(c1Visual.dp(13.0f), c1Visual.dp(12.0f), c1Visual.dp(13.0f), c1Visual.dp(12.0f));
            linearLayout6.setBackground(c1Visual.fundo(color2, 15.0f, 1, color6));
            LinearLayout.LayoutParams layoutParams8 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams8.topMargin = c1Visual.dp(15.0f);
            linearLayout6.setLayoutParams(layoutParams8);
            LinearLayout linearLayout7 = new LinearLayout(activity);
            linearLayout7.setOrientation(0);
            linearLayout7.setGravity(16);
            LinearLayout linearLayout8 = new LinearLayout(activity);
            linearLayout8.setOrientation(1);
            linearLayout8.setLayoutParams(new LinearLayout.LayoutParams(0, -2, 1.0f));
            linearLayout8.addView(c1Visual.texto(this.val$JATO_TEXT.get("desban_connect_title", "CONECTAR (SEGURANÇA)"), 13.0f, color7, true));
            TextView textViewTexto5 = c1Visual.texto(this.val$JATO_TEXT.get("desban_disconnected", "STATUS: DESCONECTADO"), 10.0f, color9, true);
            textViewTexto5.setTypeface(Typeface.MONOSPACE);
            LinearLayout.LayoutParams layoutParams9 = new LinearLayout.LayoutParams(-2, -2);
            layoutParams9.topMargin = c1Visual.dp(3.0f);
            textViewTexto5.setLayoutParams(layoutParams9);
            linearLayout8.addView(textViewTexto5);
            linearLayout7.addView(linearLayout8);
            final Switch r36 = new Switch(activity);
            r36.setChecked(false);
            r36.setShowText(false);
            if (Build.VERSION.SDK_INT >= 21) {
                int[][] iArr = {new int[]{android.R.attr.state_checked}, new int[]{-16842912}};
                int[] iArr2 = {color4, Color.parseColor("#7A7F8E")};
                int[] iArr3 = {Color.parseColor("#7C1821"), Color.parseColor("#303442")};
                r36.setThumbTintList(new ColorStateList(iArr, iArr2));
                r36.setTrackTintList(new ColorStateList(iArr, iArr3));
            }
            linearLayout7.addView(r36);
            linearLayout6.addView(linearLayout7);
            linearLayout.addView(linearLayout6);
            LinearLayout linearLayout9 = new LinearLayout(activity);
            linearLayout9.setOrientation(1);
            linearLayout9.setPadding(c1Visual.dp(13.0f), c1Visual.dp(12.0f), c1Visual.dp(13.0f), c1Visual.dp(12.0f));
            linearLayout9.setBackground(c1Visual.fundo(color2, 15.0f, 1, color6));
            LinearLayout.LayoutParams layoutParams10 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams10.topMargin = c1Visual.dp(12.0f);
            linearLayout9.setLayoutParams(layoutParams10);
            linearLayout9.addView(c1Visual.texto(this.val$JATO_TEXT.get("desban_settings_title", "CONFIGURAÇÕES"), 13.0f, color7, true));
            final TextView textViewTexto6 = c1Visual.texto(String.valueOf(this.val$JATO_TEXT.get("desban_sensi_prefix", "Sensi =")) + " 0", 12.0f, color8, false);
            LinearLayout.LayoutParams layoutParams11 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams11.topMargin = c1Visual.dp(10.0f);
            textViewTexto6.setLayoutParams(layoutParams11);
            linearLayout9.addView(textViewTexto6);
            SeekBar seekBar = new SeekBar(activity);
            seekBar.setMax(100);
            seekBar.setProgress(0);
            seekBar.setPadding(c1Visual.dp(13.0f), c1Visual.dp(7.0f), c1Visual.dp(13.0f), c1Visual.dp(7.0f));
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setColor(Color.parseColor("#292D39"));
            gradientDrawable.setCornerRadius(c1Visual.dp(6.0f));
            GradientDrawable gradientDrawable2 = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{color5, color4, color4});
            gradientDrawable2.setCornerRadius(c1Visual.dp(6.0f));
            LayerDrawable layerDrawable = new LayerDrawable(new Drawable[]{gradientDrawable, new ClipDrawable(gradientDrawable2, 3, 1)});
            layerDrawable.setId(0, android.R.id.background);
            layerDrawable.setId(1, android.R.id.progress);
            seekBar.setProgressDrawable(layerDrawable);
            GradientDrawable gradientDrawableFundo = c1Visual.fundo(color4, 12.0f, 2, color7);
            gradientDrawableFundo.setSize(c1Visual.dp(22.0f), c1Visual.dp(22.0f));
            seekBar.setThumb(gradientDrawableFundo);
            if (Build.VERSION.SDK_INT >= 21) {
                seekBar.setSplitTrack(false);
            }
            linearLayout9.addView(seekBar);
            RadioGroup radioGroup = new RadioGroup(activity);
            radioGroup.setOrientation(0);
            radioGroup.setGravity(16);
            RadioButton radioButton = new RadioButton(activity);
            radioButton.setText(this.val$JATO_TEXT.get("desban_dpi_label", "DPI"));
            radioButton.setTextSize(12.0f);
            radioButton.setGravity(16);
            radioButton.setPadding(c1Visual.dp(8.0f), c1Visual.dp(6.0f), c1Visual.dp(10.0f), c1Visual.dp(6.0f));
            radioButton.setBackground(c1Visual.fundo(color3, 11.0f, 1, color6));
            radioButton.setLayoutParams(new RadioGroup.LayoutParams(0, -2, 1.0f));
            radioGroup.addView(radioButton);
            RadioButton radioButton2 = new RadioButton(activity);
            radioButton2.setText(this.val$JATO_TEXT.get("desban_antban_label", "AntBan (Novo)"));
            radioButton2.setTextSize(12.0f);
            radioButton2.setChecked(true);
            radioButton2.setGravity(16);
            radioButton2.setPadding(c1Visual.dp(8.0f), c1Visual.dp(6.0f), c1Visual.dp(10.0f), c1Visual.dp(6.0f));
            radioButton2.setBackground(c1Visual.fundo(color3, 11.0f, 1, color6));
            RadioGroup.LayoutParams layoutParams12 = new RadioGroup.LayoutParams(0, -2, 1.0f);
            layoutParams12.leftMargin = c1Visual.dp(8.0f);
            radioButton2.setLayoutParams(layoutParams12);
            radioGroup.addView(radioButton2);
            if (Build.VERSION.SDK_INT >= 21) {
                ColorStateList colorStateList = new ColorStateList(new int[][]{new int[]{android.R.attr.state_checked}, new int[]{-16842912}}, new int[]{color4, color9});
                radioButton.setButtonTintList(colorStateList);
                radioButton2.setButtonTintList(colorStateList);
            }
            ColorStateList colorStateList2 = new ColorStateList(new int[][]{new int[]{android.R.attr.state_checked}, new int[]{-16842912}}, new int[]{color7, color8});
            radioButton.setTextColor(colorStateList2);
            radioButton2.setTextColor(colorStateList2);
            LinearLayout.LayoutParams layoutParams13 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams13.topMargin = c1Visual.dp(7.0f);
            radioGroup.setLayoutParams(layoutParams13);
            linearLayout9.addView(radioGroup);
            linearLayout.addView(linearLayout9);
            TextView textViewTexto7 = c1Visual.texto(this.val$JATO_TEXT.get("desban_close_button", "FECHAR"), 13.0f, color7, true);
            textViewTexto7.setGravity(17);
            textViewTexto7.setPadding(c1Visual.dp(18.0f), c1Visual.dp(13.0f), c1Visual.dp(18.0f), c1Visual.dp(13.0f));
            textViewTexto7.setBackground(c1Visual.fundo(color4, 13.0f, 0, 0));
            LinearLayout.LayoutParams layoutParams14 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams14.topMargin = c1Visual.dp(15.0f);
            textViewTexto7.setLayoutParams(layoutParams14);
            linearLayout.addView(textViewTexto7);
            final AlertDialog alertDialogCreate = new AlertDialog.Builder(activity).setView(linearLayout).setCancelable(true).create();
            alertDialogCreate.show();
            alertDialogCreate.setCanceledOnTouchOutside(true);
            if (alertDialogCreate.getWindow() != null) {
                alertDialogCreate.getWindow().setBackgroundDrawable(new ColorDrawable(0));
                alertDialogCreate.getWindow().addFlags(2);
                WindowManager.LayoutParams layoutParams15 = new WindowManager.LayoutParams();
                layoutParams15.copyFrom(alertDialogCreate.getWindow().getAttributes());
                layoutParams15.width = (int) (DesbanidActivity.this.getResources().getDisplayMetrics().widthPixels * 0.92f);
                layoutParams15.dimAmount = 0.82f;
                alertDialogCreate.getWindow().setAttributes(layoutParams15);
                alertDialogCreate.getWindow().setSoftInputMode(16);
            }
            linearLayout.setAlpha(0.0f);
            linearLayout.setScaleX(0.87f);
            linearLayout.setScaleY(0.87f);
            linearLayout.setTranslationY(36.0f * this.val$D);
            linearLayout.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).translationY(0.0f).setDuration(370L).setInterpolator(new OvershootInterpolator(0.88f)).start();
            final ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(view2, "alpha", 0.25f, 1.0f);
            objectAnimatorOfFloat.setDuration(650L);
            objectAnimatorOfFloat.setRepeatMode(2);
            objectAnimatorOfFloat.setRepeatCount(-1);
            objectAnimatorOfFloat.start();
            final ObjectAnimator[] objectAnimatorArr = new ObjectAnimator[1];
            frameLayout.post(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.6.2
                @Override // java.lang.Runnable
                public void run() {
                    objectAnimatorArr[0] = ObjectAnimator.ofFloat(view, "translationX", -c1Visual.dp(90.0f), frameLayout.getWidth());
                    objectAnimatorArr[0].setDuration(1500L);
                    objectAnimatorArr[0].setRepeatCount(-1);
                    objectAnimatorArr[0].setInterpolator(new LinearInterpolator());
                    objectAnimatorArr[0].start();
                }
            });
            imageView2.setImageResource(android.R.drawable.ic_menu_gallery);
            imageView2.setColorFilter(color4);
            imageView2.setAlpha(0.48f);
            final File file = new File(activity.getCacheDir(), "freefire_" + Integer.toHexString(strTrim.hashCode()) + ".png");
            boolean z = false;
            try {
                if (file.exists() && file.length() > 0 && (bitmapDecodeFile = BitmapFactory.decodeFile(file.getAbsolutePath())) != null) {
                    imageView2.clearColorFilter();
                    imageView2.setImageBitmap(bitmapDecodeFile);
                    imageView2.setAlpha(1.0f);
                    z = true;
                }
            } catch (Exception e2) {
            }
            boolean z2 = (z && file.exists() && System.currentTimeMillis() - file.lastModified() <= 86400000) ? false : true;
            if (!strTrim.equals("") && z2) {
                new Thread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.6.3
                    /* JADX WARN: Code duplicated, block: B:104:? A[SYNTHETIC] */
                    /* JADX WARN: Code duplicated, block: B:47:0x00e3  */
                    /* JADX WARN: Code duplicated, block: B:80:0x00de A[EXC_TOP_SPLITTER, SYNTHETIC] */
                    /* JADX WARN: Code duplicated, block: B:84:0x00d9 A[EXC_TOP_SPLITTER, SYNTHETIC] */
                    @Override // java.lang.Runnable
                    public void run() throws Throwable {
                        Throwable th;
                        FileOutputStream fileOutputStream;
                        InputStream inputStream;
                        HttpURLConnection httpURLConnection;
                        FileOutputStream fileOutputStream2;
                        HttpURLConnection httpURLConnection2;
                        final Bitmap bitmapCreateScaledBitmap;
                        FileOutputStream fileOutputStream3;
                        FileOutputStream fileOutputStream4 = null;
                        try {
                            httpURLConnection2 = (HttpURLConnection) new URL(strTrim).openConnection();
                            try {
                                httpURLConnection2.setConnectTimeout(6500);
                                httpURLConnection2.setReadTimeout(9000);
                                httpURLConnection2.setUseCaches(true);
                                httpURLConnection2.setInstanceFollowRedirects(true);
                                httpURLConnection2.setRequestProperty("User-Agent", System.getProperty("http.agent"));
                                httpURLConnection2.setRequestProperty("Cache-Control", "max-age=86400");
                                httpURLConnection2.connect();
                                int responseCode = httpURLConnection2.getResponseCode();
                                if (responseCode < 200 || responseCode >= 300) {
                                    throw new IOException("HTTP " + responseCode);
                                }
                                inputStream = httpURLConnection2.getInputStream();
                                try {
                                    try {
                                        Bitmap bitmapDecodeStream = BitmapFactory.decodeStream(inputStream);
                                        if (bitmapDecodeStream != null) {
                                            int width = bitmapDecodeStream.getWidth();
                                            int height = bitmapDecodeStream.getHeight();
                                            int iMax = Math.max(width, height);
                                            if (iMax > 320) {
                                                float f2 = 320.0f / iMax;
                                                bitmapCreateScaledBitmap = Bitmap.createScaledBitmap(bitmapDecodeStream, Math.max(1, (int) (width * f2)), Math.max(1, (int) (height * f2)), true);
                                            } else {
                                                bitmapCreateScaledBitmap = bitmapDecodeStream;
                                            }
                                            try {
                                                fileOutputStream3 = new FileOutputStream(file);
                                                try {
                                                    bitmapCreateScaledBitmap.compress(Bitmap.CompressFormat.PNG, 100, fileOutputStream3);
                                                    fileOutputStream3.flush();
                                                    fileOutputStream4 = fileOutputStream3;
                                                } catch (Exception e3) {
                                                    fileOutputStream4 = fileOutputStream3;
                                                } catch (Throwable th2) {
                                                    th = th2;
                                                    fileOutputStream = fileOutputStream3;
                                                    httpURLConnection = httpURLConnection2;
                                                    if (fileOutputStream != null) {
                                                        try {
                                                            fileOutputStream.close();
                                                        } catch (Exception e4) {
                                                        }
                                                    }
                                                    if (inputStream != null) {
                                                        try {
                                                            inputStream.close();
                                                        } catch (Exception e5) {
                                                        }
                                                    }
                                                    if (httpURLConnection != null) {
                                                        httpURLConnection.disconnect();
                                                        throw th;
                                                    }
                                                    throw th;
                                                }
                                            } catch (Exception e6) {
                                                fileOutputStream3 = null;
                                            }
                                            try {
                                                Activity activity2 = activity;
                                                final AlertDialog alertDialog = alertDialogCreate;
                                                final ImageView imageView3 = imageView2;
                                                activity2.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.6.3.1
                                                    @Override // java.lang.Runnable
                                                    public void run() {
                                                        if (alertDialog.isShowing()) {
                                                            imageView3.animate().cancel();
                                                            imageView3.setAlpha(0.0f);
                                                            imageView3.clearColorFilter();
                                                            imageView3.setImageBitmap(bitmapCreateScaledBitmap);
                                                            imageView3.animate().alpha(1.0f).setDuration(180L).start();
                                                        }
                                                    }
                                                });
                                            } catch (Exception e7) {
                                                fileOutputStream2 = fileOutputStream4;
                                                if (fileOutputStream2 != null) {
                                                    try {
                                                        fileOutputStream2.close();
                                                    } catch (Exception e8) {
                                                    }
                                                }
                                                if (inputStream != null) {
                                                    try {
                                                        inputStream.close();
                                                    } catch (Exception e9) {
                                                    }
                                                }
                                                if (httpURLConnection2 != null) {
                                                    httpURLConnection2.disconnect();
                                                    return;
                                                }
                                                return;
                                            } catch (Throwable th3) {
                                                th = th3;
                                                fileOutputStream = fileOutputStream4;
                                                httpURLConnection = httpURLConnection2;
                                                if (fileOutputStream != null) {
                                                    fileOutputStream.close();
                                                }
                                                if (inputStream != null) {
                                                    inputStream.close();
                                                }
                                                if (httpURLConnection != null) {
                                                    httpURLConnection.disconnect();
                                                    throw th;
                                                }
                                                throw th;
                                            }
                                        }
                                        if (fileOutputStream4 != null) {
                                            try {
                                                fileOutputStream4.close();
                                            } catch (Exception e10) {
                                            }
                                        }
                                        if (inputStream != null) {
                                            try {
                                                inputStream.close();
                                            } catch (Exception e11) {
                                            }
                                        }
                                        if (httpURLConnection2 != null) {
                                            httpURLConnection2.disconnect();
                                        }
                                    } catch (Exception e12) {
                                        fileOutputStream2 = null;
                                    }
                                } catch (Throwable th4) {
                                    th = th4;
                                    fileOutputStream = null;
                                    httpURLConnection = httpURLConnection2;
                                }
                            } catch (Exception e13) {
                                fileOutputStream2 = null;
                                inputStream = null;
                            } catch (Throwable th5) {
                                th = th5;
                                fileOutputStream = null;
                                inputStream = null;
                                httpURLConnection = httpURLConnection2;
                            }
                        } catch (Exception e14) {
                            fileOutputStream2 = null;
                            inputStream = null;
                            httpURLConnection2 = null;
                        } catch (Throwable th6) {
                            th = th6;
                            fileOutputStream = null;
                            inputStream = null;
                            httpURLConnection = null;
                        }
                    }
                }).start();
            }
            final boolean[] zArr = new boolean[1];
            final boolean[] zArr2 = new boolean[1];
            final boolean[] zArr3 = new boolean[1];
            final C1Mensagem c1Mensagem = new C1Mensagem(activity, c1Visual, color, color4, color4, color8, this.val$JATO_TEXT, color7);
            final C1JatoRemoteText c1JatoRemoteText = this.val$JATO_TEXT;
            seekBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.6.4
                @Override // android.widget.SeekBar.OnSeekBarChangeListener
                public void onProgressChanged(SeekBar seekBar2, int i, boolean z3) {
                    textViewTexto6.setText(String.valueOf(c1JatoRemoteText.get("desban_sensi_prefix", "Sensi =")) + " " + i);
                }

                @Override // android.widget.SeekBar.OnSeekBarChangeListener
                public void onStartTrackingTouch(SeekBar seekBar2) {
                }

                @Override // android.widget.SeekBar.OnSeekBarChangeListener
                public void onStopTrackingTouch(SeekBar seekBar2) {
                }
            });
            r36.setOnCheckedChangeListener(new AnonymousClass5(zArr2, zArr, textViewTexto5, this.val$JATO_TEXT, color9, textViewTexto3, c1Visual, color5, color6, r36, this.val$JATO_KEY_SESSION, activity, color, color4, color4, color7, color3, strOptString, color8, color2, c1Mensagem, this.val$JATO_DEVICE_TOKEN, str, this.val$JATO_API_SESSION_TOKEN, this.val$JATO_KEY_EXPIRES_AT_MS, color10, this.val$A, this.val$D, alertDialogCreate));
            linearLayout6.setClickable(true);
            linearLayout6.setFocusable(true);
            linearLayout6.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.6.6
                @Override // android.view.View.OnClickListener
                public void onClick(View view3) {
                    if (!zArr2[0]) {
                        r36.performClick();
                    }
                }
            });
            final C1JatoRemoteText c1JatoRemoteText2 = this.val$JATO_TEXT;
            textViewTexto3.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.6.7
                @Override // android.view.View.OnClickListener
                public void onClick(View view3) {
                    if (!zArr3[0]) {
                        ViewPropertyAnimator duration = view3.animate().scaleX(0.96f).scaleY(0.96f).setDuration(80L);
                        final TextView textView = textViewTexto3;
                        duration.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.6.7.1
                            @Override // java.lang.Runnable
                            public void run() {
                                textView.animate().scaleX(1.0f).scaleY(1.0f).setDuration(90L).start();
                            }
                        }).start();
                        if (!zArr[0] || !r36.isChecked()) {
                            c1Mensagem.mostrar("CONEXÃO NECESSÁRIA", "Ative o SWITCH Conectar e valide sua Key de 1 hora antes de iniciar o jogo.");
                            return;
                        }
                        zArr3[0] = true;
                        textViewTexto3.setEnabled(false);
                        textViewTexto3.setAlpha(0.72f);
                        LinearLayout linearLayout10 = new LinearLayout(activity);
                        linearLayout10.setOrientation(1);
                        linearLayout10.setGravity(1);
                        linearLayout10.setPadding(c1Visual.dp(22.0f), c1Visual.dp(20.0f), c1Visual.dp(22.0f), c1Visual.dp(20.0f));
                        linearLayout10.setBackground(c1Visual.fundo(color, 20.0f, 1, color4));
                        FrameLayout frameLayout3 = new FrameLayout(activity);
                        frameLayout3.setLayoutParams(new LinearLayout.LayoutParams(c1Visual.dp(62.0f), c1Visual.dp(62.0f)));
                        frameLayout3.setBackground(c1Visual.fundo(color3, 31.0f, 1, color4));
                        ProgressBar progressBar = new ProgressBar(activity, null, android.R.attr.progressBarStyleLarge);
                        progressBar.setLayoutParams(new FrameLayout.LayoutParams(c1Visual.dp(42.0f), c1Visual.dp(42.0f), 17));
                        if (Build.VERSION.SDK_INT >= 21) {
                            progressBar.setIndeterminateTintList(ColorStateList.valueOf(color4));
                        }
                        frameLayout3.addView(progressBar);
                        linearLayout10.addView(frameLayout3);
                        TextView textViewTexto8 = c1Visual.texto(c1JatoRemoteText2.get("desban_open_game_title", "INICIANDO JOGO"), 16.0f, color7, true);
                        textViewTexto8.setGravity(17);
                        LinearLayout.LayoutParams layoutParams16 = new LinearLayout.LayoutParams(-1, -2);
                        layoutParams16.topMargin = c1Visual.dp(13.0f);
                        textViewTexto8.setLayoutParams(layoutParams16);
                        linearLayout10.addView(textViewTexto8);
                        final TextView textViewTexto9 = c1Visual.texto(c1JatoRemoteText2.get("desban_open_game_subtitle", "VALIDANDO CONEXÃO SEGURA..."), 10.0f, color4, true);
                        textViewTexto9.setTypeface(Typeface.MONOSPACE, 1);
                        textViewTexto9.setGravity(17);
                        LinearLayout.LayoutParams layoutParams17 = new LinearLayout.LayoutParams(-1, -2);
                        layoutParams17.topMargin = c1Visual.dp(7.0f);
                        textViewTexto9.setLayoutParams(layoutParams17);
                        linearLayout10.addView(textViewTexto9);
                        View view4 = new View(activity);
                        view4.setBackground(c1Visual.fundo(color4, 2.0f, 0, 0));
                        LinearLayout.LayoutParams layoutParams18 = new LinearLayout.LayoutParams(c1Visual.dp(82.0f), c1Visual.dp(3.0f));
                        layoutParams18.topMargin = c1Visual.dp(14.0f);
                        view4.setLayoutParams(layoutParams18);
                        linearLayout10.addView(view4);
                        final AlertDialog alertDialogCreate2 = new AlertDialog.Builder(activity).setView(linearLayout10).setCancelable(false).create();
                        alertDialogCreate2.show();
                        alertDialogCreate2.setCanceledOnTouchOutside(false);
                        if (alertDialogCreate2.getWindow() != null) {
                            alertDialogCreate2.getWindow().setBackgroundDrawable(new ColorDrawable(0));
                            WindowManager.LayoutParams layoutParams19 = new WindowManager.LayoutParams();
                            layoutParams19.copyFrom(alertDialogCreate2.getWindow().getAttributes());
                            layoutParams19.width = (int) (DesbanidActivity.this.getResources().getDisplayMetrics().widthPixels * 0.76f);
                            alertDialogCreate2.getWindow().setAttributes(layoutParams19);
                        }
                        linearLayout10.setAlpha(0.0f);
                        linearLayout10.setScaleX(0.9f);
                        linearLayout10.setScaleY(0.9f);
                        linearLayout10.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).setDuration(230L).setInterpolator(new DecelerateInterpolator()).start();
                        final ObjectAnimator objectAnimatorOfFloat2 = ObjectAnimator.ofFloat(frameLayout3, "scaleX", 0.92f, 1.06f);
                        objectAnimatorOfFloat2.setDuration(430L);
                        objectAnimatorOfFloat2.setRepeatMode(2);
                        objectAnimatorOfFloat2.setRepeatCount(-1);
                        objectAnimatorOfFloat2.start();
                        final ObjectAnimator objectAnimatorOfFloat3 = ObjectAnimator.ofFloat(view4, "alpha", 0.25f, 1.0f);
                        objectAnimatorOfFloat3.setDuration(300L);
                        objectAnimatorOfFloat3.setRepeatMode(2);
                        objectAnimatorOfFloat3.setRepeatCount(-1);
                        objectAnimatorOfFloat3.start();
                        Handler handler = new Handler(Looper.getMainLooper());
                        final C1JatoRemoteText c1JatoRemoteText3 = c1JatoRemoteText2;
                        handler.postDelayed(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.6.7.2
                            @Override // java.lang.Runnable
                            public void run() {
                                if (alertDialogCreate2.isShowing()) {
                                    textViewTexto9.setText(c1JatoRemoteText3.get("desban_loading_resources", "CARREGANDO RECURSOS..."));
                                }
                            }
                        }, 520L);
                        final C1JatoRemoteText c1JatoRemoteText4 = c1JatoRemoteText2;
                        final int i = color10;
                        handler.postDelayed(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.6.7.3
                            @Override // java.lang.Runnable
                            public void run() {
                                if (alertDialogCreate2.isShowing()) {
                                    textViewTexto9.setText(c1JatoRemoteText4.get("desban_game_opening", "ABRINDO FREE FIRE..."));
                                    textViewTexto9.setTextColor(i);
                                }
                            }
                        }, 980L);
                        final Activity activity2 = activity;
                        final String str2 = strTrim2;
                        final boolean[] zArr4 = zArr3;
                        final TextView textView2 = textViewTexto3;
                        final C1Mensagem c1Mensagem2 = c1Mensagem;
                        handler.postDelayed(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.6.7.4
                            @Override // java.lang.Runnable
                            public void run() {
                                try {
                                    objectAnimatorOfFloat2.cancel();
                                    objectAnimatorOfFloat3.cancel();
                                } catch (Exception e3) {
                                }
                                if (alertDialogCreate2.isShowing()) {
                                    alertDialogCreate2.dismiss();
                                }
                                try {
                                    Intent launchIntentForPackage = activity2.getPackageManager().getLaunchIntentForPackage(str2);
                                    if (launchIntentForPackage != null) {
                                        zArr4[0] = false;
                                        textView2.setEnabled(true);
                                        textView2.setAlpha(1.0f);
                                        activity2.startActivity(launchIntentForPackage);
                                        return;
                                    }
                                    zArr4[0] = false;
                                    textView2.setEnabled(true);
                                    textView2.setAlpha(1.0f);
                                    c1Mensagem2.mostrar("JOGO NÃO ENCONTRADO", "O Garena Free Fire não está instalado neste aparelho.");
                                } catch (Exception e4) {
                                    zArr4[0] = false;
                                    textView2.setEnabled(true);
                                    textView2.setAlpha(1.0f);
                                    c1Mensagem2.mostrar("ERRO AO ABRIR", "Não foi possível abrir o jogo: " + e4.getMessage());
                                }
                            }
                        }, 1450L);
                    }
                }
            });
            final float f2 = this.val$D;
            textViewTexto7.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.6.8
                @Override // android.view.View.OnClickListener
                public void onClick(View view3) {
                    ViewPropertyAnimator duration = linearLayout.animate().alpha(0.0f).scaleX(0.89f).scaleY(0.89f).translationY(30.0f * f2).setDuration(220L);
                    final AlertDialog alertDialog = alertDialogCreate;
                    duration.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.6.8.1
                        @Override // java.lang.Runnable
                        public void run() {
                            alertDialog.dismiss();
                        }
                    }).start();
                }
            });
            final boolean[] zArr4 = this.val$unbanOn;
            final int[] iArr4 = this.val$JATO_CURRENT_INPUT;
            final float f3 = this.val$D;
            final int[] iArr5 = this.val$JATO_CURRENT_LINE;
            final FrameLayout frameLayout3 = this.val$unbanSwitch;
            final View view3 = this.val$unbanKnob;
            alertDialogCreate.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.6.9
                @Override // android.content.DialogInterface.OnDismissListener
                public void onDismiss(DialogInterface dialogInterface) {
                    zArr4[0] = false;
                    GradientDrawable gradientDrawable3 = new GradientDrawable();
                    gradientDrawable3.setColor(iArr4[0]);
                    gradientDrawable3.setCornerRadius(18.0f * f3);
                    gradientDrawable3.setStroke((int) (2.0f * f3), iArr5[0]);
                    frameLayout3.setBackground(gradientDrawable3);
                    GradientDrawable gradientDrawable4 = new GradientDrawable();
                    gradientDrawable4.setColor(Color.parseColor("#8E98AD"));
                    gradientDrawable4.setShape(1);
                    view3.setBackground(gradientDrawable4);
                    view3.animate().translationX(0.0f).rotation(0.0f).setDuration(210L).start();
                    try {
                        objectAnimatorOfFloat.cancel();
                    } catch (Exception e3) {
                    }
                    try {
                        if (objectAnimatorArr[0] != null) {
                            objectAnimatorArr[0].cancel();
                        }
                    } catch (Exception e4) {
                    }
                }
            });
        }

        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.DesbanidActivity$6$1Visual, reason: invalid class name */
        final class C1Visual {
            private final /* synthetic */ Activity val$activity;
            private final /* synthetic */ float val$density;

            C1Visual(float f, Activity activity) {
                this.val$density = f;
                this.val$activity = activity;
            }

            int dp(float f) {
                return (int) (this.val$density * f);
            }

            GradientDrawable fundo(int i, float f, int i2, int i3) {
                GradientDrawable gradientDrawable = new GradientDrawable();
                gradientDrawable.setColor(i);
                gradientDrawable.setCornerRadius(dp(f));
                if (i2 > 0) {
                    gradientDrawable.setStroke(dp(i2), i3);
                }
                return gradientDrawable;
            }

            TextView texto(String str, float f, int i, boolean z) {
                TextView textView = new TextView(this.val$activity);
                textView.setText(str);
                textView.setTextSize(f);
                textView.setTextColor(i);
                textView.setGravity(16);
                if (z) {
                    textView.setTypeface(Typeface.DEFAULT, 1);
                }
                return textView;
            }
        }

        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.DesbanidActivity$6$1Mensagem, reason: invalid class name */
        final class C1Mensagem {
            private final /* synthetic */ int val$COR_BRANCO;
            private final /* synthetic */ int val$COR_CINZA;
            private final /* synthetic */ int val$COR_FUNDO;
            private final /* synthetic */ int val$COR_VERMELHO;
            private final /* synthetic */ int val$COR_VERMELHO_CLARO;
            private final /* synthetic */ C1JatoRemoteText val$JATO_TEXT;
            private final /* synthetic */ Activity val$activity;
            private final /* synthetic */ C1Visual val$visual;

            C1Mensagem(Activity activity, C1Visual c1Visual, int i, int i2, int i3, int i4, C1JatoRemoteText c1JatoRemoteText, int i5) {
                this.val$activity = activity;
                this.val$visual = c1Visual;
                this.val$COR_FUNDO = i;
                this.val$COR_VERMELHO = i2;
                this.val$COR_VERMELHO_CLARO = i3;
                this.val$COR_CINZA = i4;
                this.val$JATO_TEXT = c1JatoRemoteText;
                this.val$COR_BRANCO = i5;
            }

            void mostrar(String str, String str2) {
                LinearLayout linearLayout = new LinearLayout(this.val$activity);
                linearLayout.setOrientation(1);
                linearLayout.setPadding(this.val$visual.dp(20.0f), this.val$visual.dp(18.0f), this.val$visual.dp(20.0f), this.val$visual.dp(18.0f));
                linearLayout.setBackground(this.val$visual.fundo(this.val$COR_FUNDO, 20.0f, 1, this.val$COR_VERMELHO));
                linearLayout.addView(this.val$visual.texto(str, 17.0f, this.val$COR_VERMELHO_CLARO, true));
                TextView textViewTexto = this.val$visual.texto(str2, 13.0f, this.val$COR_CINZA, false);
                textViewTexto.setLineSpacing(this.val$visual.dp(3.0f), 1.0f);
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
                layoutParams.topMargin = this.val$visual.dp(10.0f);
                textViewTexto.setLayoutParams(layoutParams);
                linearLayout.addView(textViewTexto);
                TextView textViewTexto2 = this.val$visual.texto(this.val$JATO_TEXT.get("desban_info_button", "ENTENDI"), 13.0f, this.val$COR_BRANCO, true);
                textViewTexto2.setGravity(17);
                textViewTexto2.setPadding(this.val$visual.dp(15.0f), this.val$visual.dp(12.0f), this.val$visual.dp(15.0f), this.val$visual.dp(12.0f));
                textViewTexto2.setBackground(this.val$visual.fundo(this.val$COR_VERMELHO, 12.0f, 0, 0));
                LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams2.topMargin = this.val$visual.dp(16.0f);
                textViewTexto2.setLayoutParams(layoutParams2);
                linearLayout.addView(textViewTexto2);
                final AlertDialog alertDialogCreate = new AlertDialog.Builder(this.val$activity).setView(linearLayout).setCancelable(false).create();
                alertDialogCreate.show();
                if (alertDialogCreate.getWindow() != null) {
                    alertDialogCreate.getWindow().setBackgroundDrawable(new ColorDrawable(0));
                    WindowManager.LayoutParams layoutParams3 = new WindowManager.LayoutParams();
                    layoutParams3.copyFrom(alertDialogCreate.getWindow().getAttributes());
                    layoutParams3.width = (int) (DesbanidActivity.this.getResources().getDisplayMetrics().widthPixels * 0.84f);
                    alertDialogCreate.getWindow().setAttributes(layoutParams3);
                }
                textViewTexto2.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.6.1Mensagem.1
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        alertDialogCreate.dismiss();
                    }
                });
            }
        }

        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.DesbanidActivity$6$5, reason: invalid class name */
        class AnonymousClass5 implements CompoundButton.OnCheckedChangeListener {
            private final /* synthetic */ Activity val$A;
            private final /* synthetic */ int val$COR_BORDA;
            private final /* synthetic */ int val$COR_BRANCO;
            private final /* synthetic */ int val$COR_CARTAO;
            private final /* synthetic */ int val$COR_CARTAO_2;
            private final /* synthetic */ int val$COR_CINZA;
            private final /* synthetic */ int val$COR_CINZA_ESCURO;
            private final /* synthetic */ int val$COR_FUNDO;
            private final /* synthetic */ int val$COR_VERDE;
            private final /* synthetic */ int val$COR_VERMELHO;
            private final /* synthetic */ int val$COR_VERMELHO_CLARO;
            private final /* synthetic */ int val$COR_VERMELHO_ESCURO;
            private final /* synthetic */ float val$D;
            private final /* synthetic */ String[] val$JATO_API_SESSION_TOKEN;
            private final /* synthetic */ String val$JATO_DEVICE_TOKEN;
            private final /* synthetic */ long[] val$JATO_KEY_EXPIRES_AT_MS;
            private final /* synthetic */ SharedPreferences val$JATO_KEY_SESSION;
            private final /* synthetic */ C1JatoRemoteText val$JATO_TEXT;
            private final /* synthetic */ Activity val$activity;
            private final /* synthetic */ boolean[] val$alterandoSwitch;
            private final /* synthetic */ TextView val$botaoIniciar;
            private final /* synthetic */ boolean[] val$conectado;
            private final /* synthetic */ AlertDialog val$dialogoPrincipal;
            private final /* synthetic */ String val$linkPegarCodigo;
            private final /* synthetic */ C1Mensagem val$mensagem;
            private final /* synthetic */ TextView val$statusConexao;
            private final /* synthetic */ Switch val$switchConectar;
            private final /* synthetic */ String val$versaoFreeFire;
            private final /* synthetic */ C1Visual val$visual;

            AnonymousClass5(boolean[] zArr, boolean[] zArr2, TextView textView, C1JatoRemoteText c1JatoRemoteText, int i, TextView textView2, C1Visual c1Visual, int i2, int i3, Switch r12, SharedPreferences sharedPreferences, Activity activity, int i4, int i5, int i6, int i7, int i8, String str, int i9, int i10, C1Mensagem c1Mensagem, String str2, String str3, String[] strArr, long[] jArr, int i11, Activity activity2, float f, AlertDialog alertDialog) {
                this.val$alterandoSwitch = zArr;
                this.val$conectado = zArr2;
                this.val$statusConexao = textView;
                this.val$JATO_TEXT = c1JatoRemoteText;
                this.val$COR_CINZA_ESCURO = i;
                this.val$botaoIniciar = textView2;
                this.val$visual = c1Visual;
                this.val$COR_VERMELHO_ESCURO = i2;
                this.val$COR_BORDA = i3;
                this.val$switchConectar = r12;
                this.val$JATO_KEY_SESSION = sharedPreferences;
                this.val$activity = activity;
                this.val$COR_FUNDO = i4;
                this.val$COR_VERMELHO = i5;
                this.val$COR_VERMELHO_CLARO = i6;
                this.val$COR_BRANCO = i7;
                this.val$COR_CARTAO_2 = i8;
                this.val$versaoFreeFire = str;
                this.val$COR_CINZA = i9;
                this.val$COR_CARTAO = i10;
                this.val$mensagem = c1Mensagem;
                this.val$JATO_DEVICE_TOKEN = str2;
                this.val$linkPegarCodigo = str3;
                this.val$JATO_API_SESSION_TOKEN = strArr;
                this.val$JATO_KEY_EXPIRES_AT_MS = jArr;
                this.val$COR_VERDE = i11;
                this.val$A = activity2;
                this.val$D = f;
                this.val$dialogoPrincipal = alertDialog;
            }

            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (!this.val$alterandoSwitch[0]) {
                    if (!z) {
                        this.val$conectado[0] = false;
                        this.val$statusConexao.setText(this.val$JATO_TEXT.get("desban_disconnected", "STATUS: DESCONECTADO"));
                        this.val$statusConexao.setTextColor(this.val$COR_CINZA_ESCURO);
                        this.val$botaoIniciar.setAlpha(0.48f);
                        this.val$botaoIniciar.setBackground(this.val$visual.fundo(this.val$COR_VERMELHO_ESCURO, 13.0f, 1, this.val$COR_BORDA));
                        return;
                    }
                    this.val$alterandoSwitch[0] = true;
                    this.val$switchConectar.setChecked(false);
                    this.val$alterandoSwitch[0] = false;
                    if (this.val$JATO_KEY_SESSION.getLong("expires_at_ms", 0L) <= System.currentTimeMillis()) {
                        this.val$JATO_KEY_SESSION.edit().clear().apply();
                    }
                    LinearLayout linearLayout = new LinearLayout(this.val$activity);
                    linearLayout.setOrientation(1);
                    linearLayout.setPadding(this.val$visual.dp(18.0f), this.val$visual.dp(16.0f), this.val$visual.dp(18.0f), this.val$visual.dp(17.0f));
                    linearLayout.setBackground(this.val$visual.fundo(this.val$COR_FUNDO, 20.0f, 1, this.val$COR_VERMELHO));
                    View view = new View(this.val$activity);
                    view.setBackground(this.val$visual.fundo(this.val$COR_VERMELHO_CLARO, 2.0f, 0, 0));
                    view.setLayoutParams(new LinearLayout.LayoutParams(this.val$visual.dp(82.0f), this.val$visual.dp(3.0f)));
                    linearLayout.addView(view);
                    LinearLayout linearLayout2 = new LinearLayout(this.val$activity);
                    linearLayout2.setOrientation(0);
                    linearLayout2.setGravity(16);
                    LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams.topMargin = this.val$visual.dp(10.0f);
                    linearLayout2.setLayoutParams(layoutParams);
                    TextView textViewTexto = this.val$visual.texto(this.val$JATO_TEXT.get("desban_key_input_title", "Digite sua Key de 1 hora"), 16.0f, this.val$COR_BRANCO, true);
                    textViewTexto.setLayoutParams(new LinearLayout.LayoutParams(0, -2, 1.0f));
                    linearLayout2.addView(textViewTexto);
                    TextView textViewTexto2 = this.val$visual.texto("×", 22.0f, this.val$COR_BRANCO, true);
                    textViewTexto2.setGravity(17);
                    textViewTexto2.setPadding(this.val$visual.dp(10.0f), this.val$visual.dp(4.0f), this.val$visual.dp(10.0f), this.val$visual.dp(4.0f));
                    textViewTexto2.setBackground(this.val$visual.fundo(this.val$COR_CARTAO_2, 18.0f, 1, this.val$COR_BORDA));
                    textViewTexto2.setLayoutParams(new LinearLayout.LayoutParams(this.val$visual.dp(40.0f), this.val$visual.dp(40.0f)));
                    linearLayout2.addView(textViewTexto2);
                    linearLayout.addView(linearLayout2);
                    TextView textViewTexto3 = this.val$visual.texto(String.valueOf(this.val$JATO_TEXT.get("desban_key_description", "Use a mesma Key de 1 hora do JATO ADB. Ela é vinculada a este aparelho.\nDepois da validação, o arquivo configurado no WordPress será carregado.")) + "\nVersão: " + this.val$versaoFreeFire, 12.0f, this.val$COR_CINZA, false);
                    textViewTexto3.setLineSpacing(this.val$visual.dp(2.0f), 1.02f);
                    LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams2.topMargin = this.val$visual.dp(8.0f);
                    textViewTexto3.setLayoutParams(layoutParams2);
                    linearLayout.addView(textViewTexto3);
                    FrameLayout frameLayout = new FrameLayout(this.val$activity);
                    LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, this.val$visual.dp(52.0f));
                    layoutParams3.topMargin = this.val$visual.dp(13.0f);
                    frameLayout.setLayoutParams(layoutParams3);
                    final EditText editText = new EditText(this.val$activity);
                    editText.setHint(this.val$JATO_TEXT.get("desban_key_input_hint", "Digite sua Key de 1 hora"));
                    editText.setHintTextColor(this.val$COR_CINZA_ESCURO);
                    editText.setTextColor(this.val$COR_BRANCO);
                    editText.setTextSize(14.0f);
                    editText.setSingleLine(true);
                    editText.setPadding(this.val$visual.dp(13.0f), this.val$visual.dp(10.0f), this.val$visual.dp(56.0f), this.val$visual.dp(10.0f));
                    editText.setInputType(145);
                    editText.setFilters(new InputFilter[]{new InputFilter.LengthFilter(23)});
                    editText.setBackground(this.val$visual.fundo(this.val$COR_CARTAO_2, 12.0f, 1, this.val$COR_BORDA));
                    editText.setLayoutParams(new FrameLayout.LayoutParams(-1, -1));
                    frameLayout.addView(editText);
                    final TextView textViewTexto4 = this.val$visual.texto("📋", 18.0f, this.val$COR_VERMELHO_CLARO, false);
                    textViewTexto4.setGravity(17);
                    textViewTexto4.setContentDescription("Colar código copiado");
                    textViewTexto4.setClickable(true);
                    textViewTexto4.setFocusable(true);
                    textViewTexto4.setBackground(this.val$visual.fundo(this.val$COR_VERMELHO_ESCURO, 10.0f, 1, this.val$COR_VERMELHO_CLARO));
                    FrameLayout.LayoutParams layoutParams4 = new FrameLayout.LayoutParams(this.val$visual.dp(42.0f), this.val$visual.dp(42.0f), 8388629);
                    layoutParams4.rightMargin = this.val$visual.dp(5.0f);
                    textViewTexto4.setLayoutParams(layoutParams4);
                    frameLayout.addView(textViewTexto4);
                    linearLayout.addView(frameLayout);
                    LinearLayout linearLayout3 = new LinearLayout(this.val$activity);
                    linearLayout3.setOrientation(0);
                    linearLayout3.setGravity(16);
                    linearLayout3.setPadding(this.val$visual.dp(11.0f), this.val$visual.dp(9.0f), this.val$visual.dp(11.0f), this.val$visual.dp(9.0f));
                    linearLayout3.setBackground(this.val$visual.fundo(this.val$COR_CARTAO, 11.0f, 1, this.val$COR_VERMELHO_ESCURO));
                    linearLayout3.setVisibility(8);
                    LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams5.topMargin = this.val$visual.dp(10.0f);
                    linearLayout3.setLayoutParams(layoutParams5);
                    ProgressBar progressBar = new ProgressBar(this.val$activity, null, android.R.attr.progressBarStyleSmall);
                    progressBar.setLayoutParams(new LinearLayout.LayoutParams(this.val$visual.dp(22.0f), this.val$visual.dp(22.0f)));
                    if (Build.VERSION.SDK_INT >= 21) {
                        progressBar.setIndeterminateTintList(ColorStateList.valueOf(this.val$COR_VERMELHO_CLARO));
                    }
                    linearLayout3.addView(progressBar);
                    TextView textViewTexto5 = this.val$visual.texto(this.val$JATO_TEXT.get("desban_key_loading_text", "VALIDANDO KEY NO SERVIDOR..."), 10.0f, this.val$COR_VERMELHO_CLARO, true);
                    textViewTexto5.setTypeface(Typeface.MONOSPACE, 1);
                    LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                    layoutParams6.leftMargin = this.val$visual.dp(9.0f);
                    textViewTexto5.setLayoutParams(layoutParams6);
                    linearLayout3.addView(textViewTexto5);
                    linearLayout.addView(linearLayout3);
                    LinearLayout linearLayout4 = new LinearLayout(this.val$activity);
                    linearLayout4.setOrientation(0);
                    LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams7.topMargin = this.val$visual.dp(13.0f);
                    linearLayout4.setLayoutParams(layoutParams7);
                    TextView textViewTexto6 = this.val$visual.texto(this.val$JATO_TEXT.get("desban_get_key_button", "OBTER KEY"), 11.0f, this.val$COR_CINZA, true);
                    textViewTexto6.setGravity(17);
                    textViewTexto6.setPadding(this.val$visual.dp(10.0f), this.val$visual.dp(11.0f), this.val$visual.dp(10.0f), this.val$visual.dp(11.0f));
                    textViewTexto6.setBackground(this.val$visual.fundo(this.val$COR_CARTAO_2, 12.0f, 1, this.val$COR_BORDA));
                    textViewTexto6.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
                    linearLayout4.addView(textViewTexto6);
                    linearLayout.addView(linearLayout4);
                    TextView textViewTexto7 = this.val$visual.texto(this.val$JATO_TEXT.get("desban_validate_button", "VALIDAR E CONECTAR"), 11.0f, this.val$COR_BRANCO, true);
                    textViewTexto7.setGravity(17);
                    textViewTexto7.setPadding(this.val$visual.dp(10.0f), this.val$visual.dp(11.0f), this.val$visual.dp(10.0f), this.val$visual.dp(11.0f));
                    textViewTexto7.setBackground(this.val$visual.fundo(this.val$COR_VERMELHO, 12.0f, 0, 0));
                    LinearLayout.LayoutParams layoutParams8 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams8.topMargin = this.val$visual.dp(9.0f);
                    textViewTexto7.setLayoutParams(layoutParams8);
                    linearLayout.addView(textViewTexto7);
                    final AlertDialog alertDialogCreate = new AlertDialog.Builder(this.val$activity).setView(linearLayout).setCancelable(true).create();
                    alertDialogCreate.show();
                    alertDialogCreate.setCanceledOnTouchOutside(true);
                    final boolean[] zArr = this.val$conectado;
                    final boolean[] zArr2 = this.val$alterandoSwitch;
                    final Switch r6 = this.val$switchConectar;
                    final TextView textView = this.val$statusConexao;
                    final C1JatoRemoteText c1JatoRemoteText = this.val$JATO_TEXT;
                    final int i = this.val$COR_CINZA_ESCURO;
                    alertDialogCreate.setOnCancelListener(new DialogInterface.OnCancelListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.6.5.1
                        @Override // android.content.DialogInterface.OnCancelListener
                        public void onCancel(DialogInterface dialogInterface) {
                            zArr[0] = false;
                            zArr2[0] = true;
                            r6.setChecked(false);
                            zArr2[0] = false;
                            textView.setText(c1JatoRemoteText.get("desban_disconnected", "STATUS: DESCONECTADO"));
                            textView.setTextColor(i);
                        }
                    });
                    if (alertDialogCreate.getWindow() != null) {
                        alertDialogCreate.getWindow().setBackgroundDrawable(new ColorDrawable(0));
                        WindowManager.LayoutParams layoutParams9 = new WindowManager.LayoutParams();
                        layoutParams9.copyFrom(alertDialogCreate.getWindow().getAttributes());
                        layoutParams9.width = (int) (DesbanidActivity.this.getResources().getDisplayMetrics().widthPixels * 0.88f);
                        alertDialogCreate.getWindow().setAttributes(layoutParams9);
                        alertDialogCreate.getWindow().setSoftInputMode(19);
                    }
                    linearLayout.setAlpha(0.0f);
                    linearLayout.setScaleX(0.94f);
                    linearLayout.setScaleY(0.94f);
                    linearLayout.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).setDuration(220L).setInterpolator(new DecelerateInterpolator()).start();
                    view.setScaleX(0.25f);
                    view.setPivotX(0.0f);
                    view.animate().scaleX(1.0f).setDuration(650L).setInterpolator(new AccelerateDecelerateInterpolator()).start();
                    linearLayout.setFocusableInTouchMode(true);
                    linearLayout.requestFocus();
                    editText.clearFocus();
                    final boolean[] zArr3 = new boolean[1];
                    final boolean[] zArr4 = this.val$conectado;
                    final boolean[] zArr5 = this.val$alterandoSwitch;
                    final Switch r7 = this.val$switchConectar;
                    final Activity activity = this.val$activity;
                    textViewTexto2.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.6.5.2
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view2) {
                            if (!zArr3[0]) {
                                zArr4[0] = false;
                                zArr5[0] = true;
                                r7.setChecked(false);
                                zArr5[0] = false;
                                InputMethodManager inputMethodManager = (InputMethodManager) activity.getSystemService("input_method");
                                if (inputMethodManager != null) {
                                    inputMethodManager.hideSoftInputFromWindow(editText.getWindowToken(), 0);
                                }
                                alertDialogCreate.dismiss();
                            }
                        }
                    });
                    final Activity activity2 = this.val$activity;
                    final C1Mensagem c1Mensagem = this.val$mensagem;
                    textViewTexto4.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.6.5.3
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view2) {
                            if (!zArr3[0]) {
                                try {
                                    ClipboardManager clipboardManager = (ClipboardManager) activity2.getSystemService("clipboard");
                                    if (clipboardManager == null || !clipboardManager.hasPrimaryClip() || clipboardManager.getPrimaryClip() == null || clipboardManager.getPrimaryClip().getItemCount() == 0) {
                                        c1Mensagem.mostrar("NADA PARA COLAR", "Não há nenhum texto copiado no Android.");
                                        return;
                                    }
                                    CharSequence charSequenceCoerceToText = clipboardManager.getPrimaryClip().getItemAt(0).coerceToText(activity2);
                                    if (charSequenceCoerceToText == null || charSequenceCoerceToText.toString().trim().equals("")) {
                                        c1Mensagem.mostrar("NADA PARA COLAR", "O conteúdo copiado está vazio.");
                                        return;
                                    }
                                    String strTrim = charSequenceCoerceToText.toString().trim();
                                    if (strTrim.length() > 23) {
                                        strTrim = strTrim.substring(0, 23);
                                    }
                                    editText.setText(strTrim);
                                    editText.setSelection(editText.getText().length());
                                    editText.clearFocus();
                                    ViewPropertyAnimator duration = textViewTexto4.animate().scaleX(0.96f).scaleY(0.96f).setDuration(70L);
                                    final TextView textView2 = textViewTexto4;
                                    duration.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.6.5.3.1
                                        @Override // java.lang.Runnable
                                        public void run() {
                                            textView2.animate().scaleX(1.0f).scaleY(1.0f).setDuration(90L).start();
                                        }
                                    }).start();
                                } catch (Exception e) {
                                    c1Mensagem.mostrar("ERRO AO COLAR", "Não foi possível ler o conteúdo copiado.");
                                }
                            }
                        }
                    });
                    final boolean[] zArr6 = this.val$conectado;
                    final boolean[] zArr7 = this.val$alterandoSwitch;
                    final Switch r0 = this.val$switchConectar;
                    final String str = this.val$linkPegarCodigo;
                    final C1Mensagem c1Mensagem2 = this.val$mensagem;
                    final Activity activity3 = this.val$activity;
                    textViewTexto6.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.6.5.4
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view2) {
                            if (!zArr3[0]) {
                                zArr6[0] = false;
                                zArr7[0] = true;
                                r0.setChecked(false);
                                zArr7[0] = false;
                                alertDialogCreate.dismiss();
                                try {
                                    if (str.equals("")) {
                                        c1Mensagem2.mostrar("LINK INDISPONÍVEL", "O link para pegar o código ainda não foi configurado.");
                                        return;
                                    }
                                    String str2 = str;
                                    if (!str2.startsWith("http://") && !str2.startsWith("https://")) {
                                        str2 = "https://" + str2;
                                    }
                                    activity3.startActivity(new Intent("android.intent.action.VIEW", Uri.parse(str2)));
                                } catch (Exception e) {
                                    c1Mensagem2.mostrar("ERRO AO ABRIR LINK", "Não foi possível abrir o site para pegar o código.");
                                }
                            }
                        }
                    });
                    textViewTexto7.setOnClickListener(new ViewOnClickListenerC01625(zArr3, editText, this.val$mensagem, textViewTexto4, textViewTexto6, textViewTexto2, textViewTexto7, this.val$JATO_TEXT, linearLayout3, this.val$visual, this.val$activity, this.val$JATO_DEVICE_TOKEN, alertDialogCreate, this.val$JATO_KEY_SESSION, this.val$JATO_API_SESSION_TOKEN, this.val$JATO_KEY_EXPIRES_AT_MS, textViewTexto5, this.val$COR_VERDE, this.val$conectado, this.val$alterandoSwitch, this.val$switchConectar, this.val$statusConexao, this.val$COR_VERMELHO_CLARO, this.val$botaoIniciar, this.val$COR_VERMELHO, this.val$A, this.val$D, this.val$COR_BRANCO, this.val$COR_CINZA, this.val$dialogoPrincipal));
                }
            }

            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.DesbanidActivity$6$5$5, reason: invalid class name and collision with other inner class name */
            class ViewOnClickListenerC01625 implements View.OnClickListener {
                private final /* synthetic */ Activity val$A;
                private final /* synthetic */ int val$COR_BRANCO;
                private final /* synthetic */ int val$COR_CINZA;
                private final /* synthetic */ int val$COR_VERDE;
                private final /* synthetic */ int val$COR_VERMELHO;
                private final /* synthetic */ int val$COR_VERMELHO_CLARO;
                private final /* synthetic */ float val$D;
                private final /* synthetic */ String[] val$JATO_API_SESSION_TOKEN;
                private final /* synthetic */ String val$JATO_DEVICE_TOKEN;
                private final /* synthetic */ long[] val$JATO_KEY_EXPIRES_AT_MS;
                private final /* synthetic */ SharedPreferences val$JATO_KEY_SESSION;
                private final /* synthetic */ C1JatoRemoteText val$JATO_TEXT;
                private final /* synthetic */ Activity val$activity;
                private final /* synthetic */ boolean[] val$alterandoSwitch;
                private final /* synthetic */ LinearLayout val$areaValidando;
                private final /* synthetic */ TextView val$botaoIniciar;
                private final /* synthetic */ EditText val$campoSenha;
                private final /* synthetic */ TextView val$colarCodigo;
                private final /* synthetic */ boolean[] val$conectado;
                private final /* synthetic */ AlertDialog val$dialogoPrincipal;
                private final /* synthetic */ AlertDialog val$dialogoSenha;
                private final /* synthetic */ TextView val$fecharCodigo;
                private final /* synthetic */ C1Mensagem val$mensagem;
                private final /* synthetic */ TextView val$pegarCodigo;
                private final /* synthetic */ TextView val$statusConexao;
                private final /* synthetic */ Switch val$switchConectar;
                private final /* synthetic */ TextView val$textoValidando;
                private final /* synthetic */ TextView val$validarSenha;
                private final /* synthetic */ boolean[] val$verificandoCodigo;
                private final /* synthetic */ C1Visual val$visual;

                ViewOnClickListenerC01625(boolean[] zArr, EditText editText, C1Mensagem c1Mensagem, TextView textView, TextView textView2, TextView textView3, TextView textView4, C1JatoRemoteText c1JatoRemoteText, LinearLayout linearLayout, C1Visual c1Visual, Activity activity, String str, AlertDialog alertDialog, SharedPreferences sharedPreferences, String[] strArr, long[] jArr, TextView textView5, int i, boolean[] zArr2, boolean[] zArr3, Switch r23, TextView textView6, int i2, TextView textView7, int i3, Activity activity2, float f, int i4, int i5, AlertDialog alertDialog2) {
                    this.val$verificandoCodigo = zArr;
                    this.val$campoSenha = editText;
                    this.val$mensagem = c1Mensagem;
                    this.val$colarCodigo = textView;
                    this.val$pegarCodigo = textView2;
                    this.val$fecharCodigo = textView3;
                    this.val$validarSenha = textView4;
                    this.val$JATO_TEXT = c1JatoRemoteText;
                    this.val$areaValidando = linearLayout;
                    this.val$visual = c1Visual;
                    this.val$activity = activity;
                    this.val$JATO_DEVICE_TOKEN = str;
                    this.val$dialogoSenha = alertDialog;
                    this.val$JATO_KEY_SESSION = sharedPreferences;
                    this.val$JATO_API_SESSION_TOKEN = strArr;
                    this.val$JATO_KEY_EXPIRES_AT_MS = jArr;
                    this.val$textoValidando = textView5;
                    this.val$COR_VERDE = i;
                    this.val$conectado = zArr2;
                    this.val$alterandoSwitch = zArr3;
                    this.val$switchConectar = r23;
                    this.val$statusConexao = textView6;
                    this.val$COR_VERMELHO_CLARO = i2;
                    this.val$botaoIniciar = textView7;
                    this.val$COR_VERMELHO = i3;
                    this.val$A = activity2;
                    this.val$D = f;
                    this.val$COR_BRANCO = i4;
                    this.val$COR_CINZA = i5;
                    this.val$dialogoPrincipal = alertDialog2;
                }

                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    if (!this.val$verificandoCodigo[0]) {
                        String strTrim = this.val$campoSenha.getText().toString().trim();
                        if (strTrim.equals("")) {
                            this.val$mensagem.mostrar("DIGITE O CÓDIGO", "Digite ou cole o código antes de conectar.");
                            return;
                        }
                        this.val$verificandoCodigo[0] = true;
                        this.val$campoSenha.setEnabled(false);
                        this.val$colarCodigo.setEnabled(false);
                        this.val$pegarCodigo.setEnabled(false);
                        this.val$fecharCodigo.setEnabled(false);
                        this.val$validarSenha.setEnabled(false);
                        this.val$colarCodigo.setAlpha(0.45f);
                        this.val$pegarCodigo.setAlpha(0.45f);
                        this.val$fecharCodigo.setAlpha(0.45f);
                        this.val$validarSenha.setAlpha(0.72f);
                        this.val$validarSenha.setText(this.val$JATO_TEXT.get("desban_key_checking", "VERIFICANDO..."));
                        this.val$areaValidando.setVisibility(0);
                        this.val$areaValidando.setAlpha(0.0f);
                        this.val$areaValidando.setTranslationY(-this.val$visual.dp(4.0f));
                        this.val$areaValidando.animate().alpha(1.0f).translationY(0.0f).setDuration(180L).start();
                        InputMethodManager inputMethodManager = (InputMethodManager) this.val$activity.getSystemService("input_method");
                        if (inputMethodManager != null) {
                            inputMethodManager.hideSoftInputFromWindow(this.val$campoSenha.getWindowToken(), 0);
                        }
                        new Thread(new AnonymousClass1(this.val$JATO_DEVICE_TOKEN, strTrim, this.val$verificandoCodigo, this.val$campoSenha, this.val$colarCodigo, this.val$pegarCodigo, this.val$fecharCodigo, this.val$validarSenha, this.val$JATO_TEXT, this.val$areaValidando, this.val$mensagem, this.val$dialogoSenha, this.val$JATO_KEY_SESSION, this.val$JATO_API_SESSION_TOKEN, this.val$JATO_KEY_EXPIRES_AT_MS, this.val$textoValidando, this.val$COR_VERDE, this.val$conectado, this.val$alterandoSwitch, this.val$switchConectar, this.val$statusConexao, this.val$COR_VERMELHO_CLARO, this.val$botaoIniciar, this.val$visual, this.val$COR_VERMELHO, this.val$A, this.val$D, this.val$COR_BRANCO, this.val$COR_CINZA, this.val$dialogoPrincipal)).start();
                    }
                }

                /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.DesbanidActivity$6$5$5$1, reason: invalid class name */
                class AnonymousClass1 implements Runnable {
                    private final /* synthetic */ Activity val$A;
                    private final /* synthetic */ int val$COR_BRANCO;
                    private final /* synthetic */ int val$COR_CINZA;
                    private final /* synthetic */ int val$COR_VERDE;
                    private final /* synthetic */ int val$COR_VERMELHO;
                    private final /* synthetic */ int val$COR_VERMELHO_CLARO;
                    private final /* synthetic */ float val$D;
                    private final /* synthetic */ String[] val$JATO_API_SESSION_TOKEN;
                    private final /* synthetic */ String val$JATO_DEVICE_TOKEN;
                    private final /* synthetic */ long[] val$JATO_KEY_EXPIRES_AT_MS;
                    private final /* synthetic */ SharedPreferences val$JATO_KEY_SESSION;
                    private final /* synthetic */ C1JatoRemoteText val$JATO_TEXT;
                    private final /* synthetic */ boolean[] val$alterandoSwitch;
                    private final /* synthetic */ LinearLayout val$areaValidando;
                    private final /* synthetic */ TextView val$botaoIniciar;
                    private final /* synthetic */ EditText val$campoSenha;
                    private final /* synthetic */ TextView val$colarCodigo;
                    private final /* synthetic */ boolean[] val$conectado;
                    private final /* synthetic */ AlertDialog val$dialogoPrincipal;
                    private final /* synthetic */ AlertDialog val$dialogoSenha;
                    private final /* synthetic */ String val$digitada;
                    private final /* synthetic */ TextView val$fecharCodigo;
                    private final /* synthetic */ C1Mensagem val$mensagem;
                    private final /* synthetic */ TextView val$pegarCodigo;
                    private final /* synthetic */ TextView val$statusConexao;
                    private final /* synthetic */ Switch val$switchConectar;
                    private final /* synthetic */ TextView val$textoValidando;
                    private final /* synthetic */ TextView val$validarSenha;
                    private final /* synthetic */ boolean[] val$verificandoCodigo;
                    private final /* synthetic */ C1Visual val$visual;

                    AnonymousClass1(String str, String str2, boolean[] zArr, EditText editText, TextView textView, TextView textView2, TextView textView3, TextView textView4, C1JatoRemoteText c1JatoRemoteText, LinearLayout linearLayout, C1Mensagem c1Mensagem, AlertDialog alertDialog, SharedPreferences sharedPreferences, String[] strArr, long[] jArr, TextView textView5, int i, boolean[] zArr2, boolean[] zArr3, Switch r22, TextView textView6, int i2, TextView textView7, C1Visual c1Visual, int i3, Activity activity, float f, int i4, int i5, AlertDialog alertDialog2) {
                        this.val$JATO_DEVICE_TOKEN = str;
                        this.val$digitada = str2;
                        this.val$verificandoCodigo = zArr;
                        this.val$campoSenha = editText;
                        this.val$colarCodigo = textView;
                        this.val$pegarCodigo = textView2;
                        this.val$fecharCodigo = textView3;
                        this.val$validarSenha = textView4;
                        this.val$JATO_TEXT = c1JatoRemoteText;
                        this.val$areaValidando = linearLayout;
                        this.val$mensagem = c1Mensagem;
                        this.val$dialogoSenha = alertDialog;
                        this.val$JATO_KEY_SESSION = sharedPreferences;
                        this.val$JATO_API_SESSION_TOKEN = strArr;
                        this.val$JATO_KEY_EXPIRES_AT_MS = jArr;
                        this.val$textoValidando = textView5;
                        this.val$COR_VERDE = i;
                        this.val$conectado = zArr2;
                        this.val$alterandoSwitch = zArr3;
                        this.val$switchConectar = r22;
                        this.val$statusConexao = textView6;
                        this.val$COR_VERMELHO_CLARO = i2;
                        this.val$botaoIniciar = textView7;
                        this.val$visual = c1Visual;
                        this.val$COR_VERMELHO = i3;
                        this.val$A = activity;
                        this.val$D = f;
                        this.val$COR_BRANCO = i4;
                        this.val$COR_CINZA = i5;
                        this.val$dialogoPrincipal = alertDialog2;
                    }

                    /* JADX WARN: Code duplicated, block: B:43:0x0203  */
                    /* JADX WARN: Code duplicated, block: B:61:0x01fe A[EXC_TOP_SPLITTER, SYNTHETIC] */
                    /* JADX WARN: Code duplicated, block: B:76:? A[SYNTHETIC] */
                    @Override // java.lang.Runnable
                    public void run() throws Throwable {
                        Throwable th;
                        BufferedReader bufferedReader;
                        HttpURLConnection httpURLConnection;
                        BufferedReader bufferedReader2;
                        try {
                            HttpURLConnection httpURLConnection2 = (HttpURLConnection) new URL("https://jatodosmods.com/wp-json/jato-key/v1/validate").openConnection();
                            try {
                                httpURLConnection2.setRequestMethod("POST");
                                httpURLConnection2.setConnectTimeout(12000);
                                httpURLConnection2.setReadTimeout(18000);
                                httpURLConnection2.setDoOutput(true);
                                httpURLConnection2.setUseCaches(false);
                                httpURLConnection2.setRequestProperty(HTTP.CONTENT_TYPE, "application/json; charset=UTF-8");
                                httpURLConnection2.setRequestProperty("Accept", "application/json");
                                JSONObject jSONObject = new JSONObject();
                                jSONObject.put("device", this.val$JATO_DEVICE_TOKEN);
                                jSONObject.put("key", this.val$digitada.toUpperCase(Locale.US));
                                OutputStream outputStream = httpURLConnection2.getOutputStream();
                                outputStream.write(jSONObject.toString().getBytes("UTF-8"));
                                outputStream.flush();
                                outputStream.close();
                                int responseCode = httpURLConnection2.getResponseCode();
                                InputStream errorStream = (responseCode < 200 || responseCode >= 300) ? httpURLConnection2.getErrorStream() : httpURLConnection2.getInputStream();
                                if (errorStream == null) {
                                    throw new Exception("empty_key_response");
                                }
                                bufferedReader = new BufferedReader(new InputStreamReader(errorStream, "UTF-8"));
                                try {
                                    StringBuilder sb = new StringBuilder();
                                    while (true) {
                                        String line = bufferedReader.readLine();
                                        if (line == null) {
                                            break;
                                        } else {
                                            sb.append(line);
                                        }
                                    }
                                    JSONObject jSONObject2 = new JSONObject(sb.toString());
                                    final boolean zOptBoolean = jSONObject2.optBoolean("ok", false);
                                    final String strOptString = jSONObject2.optString("message", zOptBoolean ? "Key validada." : "Key inválida ou expirada.");
                                    final long jOptLong = jSONObject2.optLong("expires_at", 0L);
                                    final long jOptLong2 = jSONObject2.optLong("expires_in", 0L);
                                    final String strTrim = jSONObject2.optString("api_token", "").trim();
                                    DesbanidActivity desbanidActivity = DesbanidActivity.this;
                                    final AlertDialog alertDialog = this.val$dialogoSenha;
                                    final boolean[] zArr = this.val$verificandoCodigo;
                                    final SharedPreferences sharedPreferences = this.val$JATO_KEY_SESSION;
                                    final String str = this.val$JATO_DEVICE_TOKEN;
                                    final String[] strArr = this.val$JATO_API_SESSION_TOKEN;
                                    final long[] jArr = this.val$JATO_KEY_EXPIRES_AT_MS;
                                    final TextView textView = this.val$textoValidando;
                                    final C1JatoRemoteText c1JatoRemoteText = this.val$JATO_TEXT;
                                    final int i = this.val$COR_VERDE;
                                    final boolean[] zArr2 = this.val$conectado;
                                    final boolean[] zArr3 = this.val$alterandoSwitch;
                                    final Switch r0 = this.val$switchConectar;
                                    final TextView textView2 = this.val$statusConexao;
                                    final int i2 = this.val$COR_VERMELHO_CLARO;
                                    final TextView textView3 = this.val$botaoIniciar;
                                    final EditText editText = this.val$campoSenha;
                                    final TextView textView4 = this.val$colarCodigo;
                                    final TextView textView5 = this.val$pegarCodigo;
                                    final TextView textView6 = this.val$fecharCodigo;
                                    final TextView textView7 = this.val$validarSenha;
                                    final C1Mensagem c1Mensagem = this.val$mensagem;
                                    final C1Visual c1Visual = this.val$visual;
                                    final int i3 = this.val$COR_VERMELHO;
                                    final Activity activity = this.val$A;
                                    final float f = this.val$D;
                                    final int i4 = this.val$COR_BRANCO;
                                    final int i5 = this.val$COR_CINZA;
                                    final AlertDialog alertDialog2 = this.val$dialogoPrincipal;
                                    desbanidActivity.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.6.5.5.1.1
                                        @Override // java.lang.Runnable
                                        public void run() {
                                            long jCurrentTimeMillis;
                                            String str2;
                                            if (alertDialog.isShowing()) {
                                                zArr[0] = false;
                                                if (zOptBoolean) {
                                                    if (jOptLong > 0) {
                                                        jCurrentTimeMillis = jOptLong * 1000;
                                                    } else {
                                                        jCurrentTimeMillis = System.currentTimeMillis() + (Math.max(1L, jOptLong2) * 1000);
                                                    }
                                                    SharedPreferences.Editor editorPutLong = sharedPreferences.edit().putString("device", str).putLong("expires_at_ms", jCurrentTimeMillis);
                                                    if (strTrim.matches("[a-fA-F0-9]{64}")) {
                                                        str2 = strTrim;
                                                    } else {
                                                        str2 = strArr[0];
                                                    }
                                                    editorPutLong.putString("api_token", str2).apply();
                                                    if (strTrim.matches("[a-fA-F0-9]{64}")) {
                                                        strArr[0] = strTrim;
                                                    }
                                                    jArr[0] = jCurrentTimeMillis;
                                                    textView.setText(c1JatoRemoteText.get("desban_key_valid_text", "KEY VÁLIDA • CONECTANDO..."));
                                                    textView.setTextColor(i);
                                                    Handler handler = new Handler(Looper.getMainLooper());
                                                    final AlertDialog alertDialog3 = alertDialog;
                                                    final boolean[] zArr4 = zArr2;
                                                    final boolean[] zArr5 = zArr3;
                                                    final Switch r7 = r0;
                                                    final TextView textView8 = textView2;
                                                    final C1JatoRemoteText c1JatoRemoteText2 = c1JatoRemoteText;
                                                    final int i6 = i;
                                                    final TextView textView9 = textView3;
                                                    final C1Visual c1Visual2 = c1Visual;
                                                    final int i7 = i3;
                                                    final int i8 = i2;
                                                    final Activity activity2 = activity;
                                                    final float f2 = f;
                                                    final int i9 = i4;
                                                    final int i10 = i5;
                                                    final AlertDialog alertDialog4 = alertDialog2;
                                                    handler.postDelayed(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.6.5.5.1.1.1
                                                        @Override // java.lang.Runnable
                                                        public void run() {
                                                            if (alertDialog3.isShowing()) {
                                                                zArr4[0] = true;
                                                                zArr5[0] = true;
                                                                r7.setChecked(true);
                                                                zArr5[0] = false;
                                                                textView8.setText(c1JatoRemoteText2.get("desban_connected", "STATUS: CONECTADO • CARREGANDO"));
                                                                textView8.setTextColor(i6);
                                                                textView9.setAlpha(1.0f);
                                                                textView9.setBackground(c1Visual2.fundo(i7, 13.0f, 1, i8));
                                                                alertDialog3.dismiss();
                                                                final Dialog dialog = new Dialog(activity2);
                                                                dialog.requestWindowFeature(1);
                                                                dialog.setCancelable(true);
                                                                dialog.setCanceledOnTouchOutside(false);
                                                                LinearLayout linearLayout = new LinearLayout(activity2);
                                                                linearLayout.setOrientation(1);
                                                                linearLayout.setPadding((int) (20.0f * f2), (int) (18.0f * f2), (int) (20.0f * f2), (int) (18.0f * f2));
                                                                GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{Color.parseColor("#1B2438"), Color.parseColor("#101626")});
                                                                gradientDrawable.setCornerRadius(22.0f * f2);
                                                                gradientDrawable.setStroke((int) (f2 * 1.0f), i8);
                                                                linearLayout.setBackground(gradientDrawable);
                                                                TextView textView10 = new TextView(activity2);
                                                                textView10.setText("MODO COMPATÍVEL");
                                                                textView10.setTextColor(i8);
                                                                textView10.setTextSize(9.0f);
                                                                textView10.setTypeface(Typeface.DEFAULT, 1);
                                                                linearLayout.addView(textView10);
                                                                TextView textView11 = new TextView(activity2);
                                                                textView11.setText("USAR VIA JATO ADB PROXY");
                                                                textView11.setTextColor(i9);
                                                                textView11.setTextSize(17.0f);
                                                                textView11.setTypeface(Typeface.DEFAULT, 1);
                                                                textView11.setPadding(0, (int) (5.0f * f2), 0, 0);
                                                                linearLayout.addView(textView11);
                                                                TextView textView12 = new TextView(activity2);
                                                                textView12.setText("Esta função direta não é compatível com o Android " + Build.VERSION.RELEASE + " deste aparelho. Para continuar com segurança, use a tela JATO ADB PROXY.");
                                                                textView12.setTextColor(i10);
                                                                textView12.setTextSize(12.0f);
                                                                textView12.setLineSpacing(0.0f, 1.14f);
                                                                textView12.setPadding(0, (int) (10.0f * f2), 0, (int) (14.0f * f2));
                                                                linearLayout.addView(textView12);
                                                                TextView textView13 = new TextView(activity2);
                                                                textView13.setText("IR PARA O PROXY");
                                                                textView13.setTextColor(i9);
                                                                textView13.setTextSize(12.0f);
                                                                textView13.setGravity(17);
                                                                textView13.setTypeface(Typeface.DEFAULT, 1);
                                                                GradientDrawable gradientDrawable2 = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{i7, Color.parseColor("#D20E27")});
                                                                gradientDrawable2.setCornerRadius(13.0f * f2);
                                                                textView13.setBackground(gradientDrawable2);
                                                                linearLayout.addView(textView13, new LinearLayout.LayoutParams(-1, (int) (50.0f * f2)));
                                                                final AlertDialog alertDialog5 = alertDialog3;
                                                                final AlertDialog alertDialog6 = alertDialog4;
                                                                final Activity activity3 = activity2;
                                                                textView13.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.6.5.5.1.1.1.1
                                                                    @Override // android.view.View.OnClickListener
                                                                    public void onClick(View view) {
                                                                        Iterator it;
                                                                        boolean z;
                                                                        try {
                                                                            dialog.dismiss();
                                                                        } catch (Exception e) {
                                                                        }
                                                                        try {
                                                                            try {
                                                                                if (alertDialog5.isShowing()) {
                                                                                    alertDialog5.dismiss();
                                                                                }
                                                                                while (true) {
                                                                                    if (!it.hasNext()) {
                                                                                        z = false;
                                                                                        break;
                                                                                    }
                                                                                    try {
                                                                                        Class<?> cls = Class.forName((String) it.next());
                                                                                        if (cls != activity3.getClass()) {
                                                                                            Intent intent = new Intent(activity3, cls);
                                                                                            intent.addFlags(603979776);
                                                                                            activity3.startActivity(intent);
                                                                                            z = true;
                                                                                            break;
                                                                                        }
                                                                                        continue;
                                                                                    } catch (Exception e2) {
                                                                                    }
                                                                                }
                                                                            } catch (Exception e3) {
                                                                            }
                                                                            if (alertDialog6.isShowing()) {
                                                                                alertDialog6.dismiss();
                                                                            }
                                                                        } catch (Exception e4) {
                                                                        }
                                                                        LinkedHashSet linkedHashSet = new LinkedHashSet();
                                                                        linkedHashSet.add(String.valueOf(activity3.getPackageName()) + ".JatoAdbActivity");
                                                                        linkedHashSet.add(String.valueOf(activity3.getPackageName()) + ".JatoAdbActivityActivity");
                                                                        linkedHashSet.add(String.valueOf(activity3.getPackageName()) + ".JatoADBActivity");
                                                                        it = linkedHashSet.iterator();
                                                                        if (!z) {
                                                                            try {
                                                                                PackageInfo packageInfo = activity3.getPackageManager().getPackageInfo(activity3.getPackageName(), 1);
                                                                                if (packageInfo != null && packageInfo.activities != null) {
                                                                                    for (ActivityInfo activityInfo : packageInfo.activities) {
                                                                                        if (activityInfo != null && activityInfo.name != null) {
                                                                                            String lowerCase = activityInfo.name.toLowerCase(Locale.US);
                                                                                            if ((lowerCase.contains("jatoadb") || lowerCase.contains("adbproxy")) && !activityInfo.name.equals(activity3.getClass().getName())) {
                                                                                                Intent intent2 = new Intent();
                                                                                                intent2.setClassName(activity3.getPackageName(), activityInfo.name);
                                                                                                intent2.addFlags(603979776);
                                                                                                activity3.startActivity(intent2);
                                                                                                z = true;
                                                                                                break;
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            } catch (Exception e5) {
                                                                            }
                                                                        }
                                                                        if (!z) {
                                                                            Toast.makeText(activity3, "Tela JATO ADB PROXY não encontrada no projeto.", 1).show();
                                                                        }
                                                                    }
                                                                });
                                                                dialog.setContentView(linearLayout);
                                                                dialog.show();
                                                                Window window = dialog.getWindow();
                                                                if (window != null) {
                                                                    window.setBackgroundDrawable(new ColorDrawable(0));
                                                                    window.setDimAmount(0.92f);
                                                                    window.addFlags(2);
                                                                    WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams();
                                                                    layoutParams.copyFrom(window.getAttributes());
                                                                    layoutParams.width = (int) (DesbanidActivity.this.getResources().getDisplayMetrics().widthPixels * 0.9f);
                                                                    layoutParams.height = -2;
                                                                    layoutParams.gravity = 17;
                                                                    window.setAttributes(layoutParams);
                                                                }
                                                                linearLayout.setAlpha(0.0f);
                                                                linearLayout.setScaleX(0.92f);
                                                                linearLayout.setScaleY(0.92f);
                                                                linearLayout.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).setDuration(240L).start();
                                                            }
                                                        }
                                                    }, 450L);
                                                    return;
                                                }
                                                zArr2[0] = false;
                                                zArr3[0] = true;
                                                r0.setChecked(false);
                                                zArr3[0] = false;
                                                textView2.setText(c1JatoRemoteText.get("desban_status_key_invalid", "STATUS: KEY INVÁLIDA"));
                                                textView2.setTextColor(i2);
                                                textView3.setAlpha(0.48f);
                                                textView.setText(c1JatoRemoteText.get("desban_key_invalid_text", "KEY INVÁLIDA OU EXPIRADA"));
                                                textView.setTextColor(i2);
                                                editText.setEnabled(true);
                                                textView4.setEnabled(true);
                                                textView5.setEnabled(true);
                                                textView6.setEnabled(true);
                                                textView7.setEnabled(true);
                                                textView4.setAlpha(1.0f);
                                                textView5.setAlpha(1.0f);
                                                textView6.setAlpha(1.0f);
                                                textView7.setAlpha(1.0f);
                                                textView7.setText(c1JatoRemoteText.get("desban_validate_button", "VALIDAR E CONECTAR"));
                                                c1Mensagem.mostrar("KEY NÃO AUTORIZADA", strOptString);
                                            }
                                        }
                                    });
                                    if (bufferedReader != null) {
                                        try {
                                            bufferedReader.close();
                                        } catch (Exception e) {
                                        }
                                    }
                                    if (httpURLConnection2 != null) {
                                        httpURLConnection2.disconnect();
                                    }
                                } catch (Exception e2) {
                                    bufferedReader2 = bufferedReader;
                                    httpURLConnection = httpURLConnection2;
                                    try {
                                        DesbanidActivity desbanidActivity2 = DesbanidActivity.this;
                                        final boolean[] zArr4 = this.val$verificandoCodigo;
                                        final EditText editText2 = this.val$campoSenha;
                                        final TextView textView8 = this.val$colarCodigo;
                                        final TextView textView9 = this.val$pegarCodigo;
                                        final TextView textView10 = this.val$fecharCodigo;
                                        final TextView textView11 = this.val$validarSenha;
                                        final C1JatoRemoteText c1JatoRemoteText2 = this.val$JATO_TEXT;
                                        final LinearLayout linearLayout = this.val$areaValidando;
                                        final C1Mensagem c1Mensagem2 = this.val$mensagem;
                                        desbanidActivity2.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.6.5.5.1.2
                                            @Override // java.lang.Runnable
                                            public void run() {
                                                zArr4[0] = false;
                                                editText2.setEnabled(true);
                                                textView8.setEnabled(true);
                                                textView9.setEnabled(true);
                                                textView10.setEnabled(true);
                                                textView11.setEnabled(true);
                                                textView8.setAlpha(1.0f);
                                                textView9.setAlpha(1.0f);
                                                textView10.setAlpha(1.0f);
                                                textView11.setAlpha(1.0f);
                                                textView11.setText(c1JatoRemoteText2.get("desban_validate_button", "VALIDAR E CONECTAR"));
                                                linearLayout.setVisibility(8);
                                                c1Mensagem2.mostrar("ERRO AO VALIDAR", "Não foi possível validar a Key agora. Verifique sua internet.");
                                            }
                                        });
                                        if (bufferedReader2 != null) {
                                            try {
                                                bufferedReader2.close();
                                            } catch (Exception e3) {
                                            }
                                        }
                                        if (httpURLConnection != null) {
                                            httpURLConnection.disconnect();
                                        }
                                    } catch (Throwable th2) {
                                        th = th2;
                                        bufferedReader = bufferedReader2;
                                        if (bufferedReader != null) {
                                            try {
                                                bufferedReader.close();
                                            } catch (Exception e4) {
                                            }
                                        }
                                        if (httpURLConnection != null) {
                                            throw th;
                                        }
                                        httpURLConnection.disconnect();
                                        throw th;
                                    }
                                } catch (Throwable th3) {
                                    th = th3;
                                    httpURLConnection = httpURLConnection2;
                                    if (bufferedReader != null) {
                                        bufferedReader.close();
                                    }
                                    if (httpURLConnection != null) {
                                        throw th;
                                    }
                                    httpURLConnection.disconnect();
                                    throw th;
                                }
                            } catch (Exception e5) {
                                bufferedReader2 = null;
                                httpURLConnection = httpURLConnection2;
                            } catch (Throwable th4) {
                                th = th4;
                                bufferedReader = null;
                                httpURLConnection = httpURLConnection2;
                            }
                        } catch (Exception e6) {
                            bufferedReader2 = null;
                            httpURLConnection = null;
                        } catch (Throwable th5) {
                            th = th5;
                            bufferedReader = null;
                            httpURLConnection = null;
                        }
                    }
                }
            }
        }
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.DesbanidActivity$1JatoIconLoader, reason: invalid class name */
    final class C1JatoIconLoader {
        private final /* synthetic */ Runnable val$JATO_STARTUP_IMAGE_DONE;
        private final /* synthetic */ ProgressBar val$drawerIconProgress;
        private final /* synthetic */ ImageView val$drawerOnlineIcon;
        private final /* synthetic */ ProgressBar val$heroIconProgress;
        private final /* synthetic */ ImageView val$heroLogo;

        C1JatoIconLoader(ImageView imageView, ProgressBar progressBar, ImageView imageView2, ProgressBar progressBar2, Runnable runnable) {
            this.val$heroLogo = imageView;
            this.val$heroIconProgress = progressBar;
            this.val$drawerOnlineIcon = imageView2;
            this.val$drawerIconProgress = progressBar2;
            this.val$JATO_STARTUP_IMAGE_DONE = runnable;
        }

        void load(final String str, final ImageView imageView, final View view) {
            if (str == null || str.trim().length() == 0) {
                imageView.setVisibility(8);
                if (view != null) {
                    view.setVisibility(0);
                }
                if (imageView == this.val$heroLogo) {
                    this.val$heroIconProgress.setVisibility(8);
                }
                if (imageView == this.val$drawerOnlineIcon) {
                    this.val$drawerIconProgress.setVisibility(8);
                }
                if (imageView == this.val$heroLogo || imageView == this.val$drawerOnlineIcon) {
                    this.val$JATO_STARTUP_IMAGE_DONE.run();
                    return;
                }
                return;
            }
            final ImageView imageView2 = this.val$heroLogo;
            final ProgressBar progressBar = this.val$heroIconProgress;
            final ImageView imageView3 = this.val$drawerOnlineIcon;
            final ProgressBar progressBar2 = this.val$drawerIconProgress;
            final Runnable runnable = this.val$JATO_STARTUP_IMAGE_DONE;
            new Thread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.1JatoIconLoader.1
                /* JADX WARN: Code duplicated, block: B:36:0x00ae  */
                /* JADX WARN: Code duplicated, block: B:54:0x00a9 A[EXC_TOP_SPLITTER, SYNTHETIC] */
                /* JADX WARN: Code duplicated, block: B:67:? A[SYNTHETIC] */
                @Override // java.lang.Runnable
                public void run() throws Throwable {
                    InputStream inputStream;
                    HttpURLConnection httpURLConnection;
                    InputStream inputStream2;
                    try {
                        httpURLConnection = (HttpURLConnection) new URL(str.trim()).openConnection();
                        try {
                            httpURLConnection.setConnectTimeout(9000);
                            httpURLConnection.setReadTimeout(12000);
                            httpURLConnection.setUseCaches(true);
                            httpURLConnection.connect();
                            if (httpURLConnection.getResponseCode() < 200 || httpURLConnection.getResponseCode() >= 300) {
                                throw new Exception("icon_http");
                            }
                            inputStream = httpURLConnection.getInputStream();
                            try {
                                final Bitmap bitmapDecodeStream = BitmapFactory.decodeStream(inputStream);
                                if (bitmapDecodeStream != null) {
                                    DesbanidActivity desbanidActivity = DesbanidActivity.this;
                                    final ImageView imageView4 = imageView;
                                    final ImageView imageView5 = imageView2;
                                    final ProgressBar progressBar3 = progressBar;
                                    final ImageView imageView6 = imageView3;
                                    final ProgressBar progressBar4 = progressBar2;
                                    final View view2 = view;
                                    final Runnable runnable2 = runnable;
                                    desbanidActivity.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.1JatoIconLoader.1.1
                                        @Override // java.lang.Runnable
                                        public void run() {
                                            imageView4.setImageBitmap(bitmapDecodeStream);
                                            imageView4.setVisibility(0);
                                            if (imageView4 == imageView5) {
                                                progressBar3.setVisibility(8);
                                            }
                                            if (imageView4 == imageView6) {
                                                progressBar4.setVisibility(8);
                                            }
                                            imageView4.setAlpha(0.0f);
                                            imageView4.setScaleX(0.85f);
                                            imageView4.setScaleY(0.85f);
                                            if (view2 != null) {
                                                view2.setVisibility(8);
                                            }
                                            imageView4.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).setDuration(220L).start();
                                            if (imageView4 == imageView5 || imageView4 == imageView6) {
                                                runnable2.run();
                                            }
                                        }
                                    });
                                    if (inputStream != null) {
                                        try {
                                            inputStream.close();
                                        } catch (Exception e) {
                                        }
                                    }
                                    if (httpURLConnection != null) {
                                        httpURLConnection.disconnect();
                                        return;
                                    }
                                    return;
                                }
                                throw new Exception("icon_decode");
                            } catch (Exception e2) {
                                inputStream2 = inputStream;
                                try {
                                    DesbanidActivity desbanidActivity2 = DesbanidActivity.this;
                                    final ImageView imageView7 = imageView;
                                    final ImageView imageView8 = imageView2;
                                    final ProgressBar progressBar5 = progressBar;
                                    final ImageView imageView9 = imageView3;
                                    final ProgressBar progressBar6 = progressBar2;
                                    final View view3 = view;
                                    final Runnable runnable3 = runnable;
                                    desbanidActivity2.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.1JatoIconLoader.1.2
                                        @Override // java.lang.Runnable
                                        public void run() {
                                            imageView7.setVisibility(8);
                                            if (imageView7 == imageView8) {
                                                progressBar5.setVisibility(8);
                                            }
                                            if (imageView7 == imageView9) {
                                                progressBar6.setVisibility(8);
                                            }
                                            if (view3 != null) {
                                                view3.setVisibility(0);
                                            }
                                            if (imageView7 == imageView8 || imageView7 == imageView9) {
                                                runnable3.run();
                                            }
                                        }
                                    });
                                    if (inputStream2 != null) {
                                        try {
                                            inputStream2.close();
                                        } catch (Exception e3) {
                                        }
                                    }
                                    if (httpURLConnection != null) {
                                        httpURLConnection.disconnect();
                                    }
                                } catch (Throwable th) {
                                    th = th;
                                    inputStream = inputStream2;
                                    if (inputStream != null) {
                                        try {
                                            inputStream.close();
                                        } catch (Exception e4) {
                                        }
                                    }
                                    if (httpURLConnection != null) {
                                        httpURLConnection.disconnect();
                                        throw th;
                                    }
                                    throw th;
                                }
                            } catch (Throwable th2) {
                                th = th2;
                                if (inputStream != null) {
                                    inputStream.close();
                                }
                                if (httpURLConnection != null) {
                                    httpURLConnection.disconnect();
                                    throw th;
                                }
                                throw th;
                            }
                        } catch (Exception e5) {
                            inputStream2 = null;
                        } catch (Throwable th3) {
                            th = th3;
                            inputStream = null;
                        }
                    } catch (Exception e6) {
                        inputStream2 = null;
                        httpURLConnection = null;
                    } catch (Throwable th4) {
                        th = th4;
                        inputStream = null;
                        httpURLConnection = null;
                    }
                }
            }).start();
        }
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.DesbanidActivity$19, reason: invalid class name */
    class AnonymousClass19 implements Runnable {
        private final /* synthetic */ Activity val$A;
        private final /* synthetic */ float val$D;
        private final /* synthetic */ CountDownLatch val$JATO_CONFIG_READY;
        private final /* synthetic */ int[] val$JATO_CURRENT_ACCENT;
        private final /* synthetic */ int[] val$JATO_CURRENT_INPUT;
        private final /* synthetic */ int[] val$JATO_CURRENT_LINE;
        private final /* synthetic */ int[] val$JATO_CURRENT_MUTED;
        private final /* synthetic */ int[] val$JATO_CURRENT_TEXT;
        private final /* synthetic */ JSONArray[] val$JATO_CUSTOM_RESOURCES;
        private final /* synthetic */ String[] val$JATO_DEVICE_COUNTRY_CODE;
        private final /* synthetic */ boolean[] val$JATO_DEVICE_FULL_ALLOWED;
        private final /* synthetic */ String[] val$JATO_DEVICE_LANGUAGE_NAME;
        private final /* synthetic */ String[] val$JATO_DRAWER_HEADER_ICON_REMOTE;
        private final /* synthetic */ String[] val$JATO_DRAWER_SITE_ICON_REMOTE;
        private final /* synthetic */ String[] val$JATO_DRAWER_VERIFIER_ICON_REMOTE;
        private final /* synthetic */ String[] val$JATO_DRAWER_WHATSAPP_ICON_REMOTE;
        private final /* synthetic */ String[] val$JATO_GAME_ICON_URL_REMOTE;
        private final /* synthetic */ C1JatoIconLoader val$JATO_ICON_LOADER;
        private final /* synthetic */ String[] val$JATO_ICON_URL_REMOTE;
        private final /* synthetic */ String[] val$JATO_KEY_PAGE_URL_REMOTE;
        private final /* synthetic */ JSONObject[] val$JATO_REMOTE_CONFIG;
        private final /* synthetic */ String[] val$JATO_SITE_URL_REMOTE;
        private final /* synthetic */ boolean[] val$JATO_STARTUP_FINISHED;
        private final /* synthetic */ TextView val$JATO_STARTUP_PERCENT;
        private final /* synthetic */ ProgressBar val$JATO_STARTUP_PROGRESS;
        private final /* synthetic */ TextView val$JATO_STARTUP_STATUS;
        private final /* synthetic */ TextView val$JATO_STARTUP_TERMINAL;
        private final /* synthetic */ TextView val$JATO_STARTUP_TITLE;
        private final /* synthetic */ C1JatoRemoteText val$JATO_TEXT;
        private final /* synthetic */ String[] val$JATO_TOOLBAR_WHATSAPP_ICON_REMOTE;
        private final /* synthetic */ String[] val$JATO_VERIFIER_API_REMOTE;
        private final /* synthetic */ String[] val$JATO_VERIFIER_FALLBACK_API_REMOTE;
        private final /* synthetic */ String[] val$JATO_WHATSAPP_URL_REMOTE;
        private final /* synthetic */ TextView val$checkLabel;
        private final /* synthetic */ LinearLayout val$confirmRow;
        private final /* synthetic */ View val$customLineLeft;
        private final /* synthetic */ View val$customLineRight;
        private final /* synthetic */ LinearLayout val$customResourcesContainer;
        private final /* synthetic */ LinearLayout val$customSection;
        private final /* synthetic */ TextView val$customSectionTitle;
        private final /* synthetic */ TextView val$d1;
        private final /* synthetic */ TextView val$d2;
        private final /* synthetic */ LinearLayout val$device;
        private final /* synthetic */ TextView val$deviceGlyph;
        private final /* synthetic */ TextView val$dhs;
        private final /* synthetic */ TextView val$dht;
        private final /* synthetic */ TextView val$drFooter;
        private final /* synthetic */ LinearLayout val$drHead;
        private final /* synthetic */ TextView val$drSIcon;
        private final /* synthetic */ ImageView val$drSRemoteIcon;
        private final /* synthetic */ TextView val$drST;
        private final /* synthetic */ LinearLayout val$drSite;
        private final /* synthetic */ TextView val$drVIcon;
        private final /* synthetic */ ImageView val$drVRemoteIcon;
        private final /* synthetic */ TextView val$drVT;
        private final /* synthetic */ LinearLayout val$drVerify;
        private final /* synthetic */ TextView val$drWIcon;
        private final /* synthetic */ ImageView val$drWRemoteIcon;
        private final /* synthetic */ TextView val$drWT;
        private final /* synthetic */ LinearLayout val$drWhats;
        private final /* synthetic */ LinearLayout val$drawer;
        private final /* synthetic */ TextView val$drawerIconFallback;
        private final /* synthetic */ ImageView val$drawerOnlineIcon;
        private final /* synthetic */ LinearLayout val$gameCard;
        private final /* synthetic */ ImageView val$gameRemoteImage;
        private final /* synthetic */ ProgressBar val$gameRemoteProgress;
        private final /* synthetic */ TextView val$gameTitle;
        private final /* synthetic */ TextView val$gameVersion;
        private final /* synthetic */ LinearLayout val$hero;
        private final /* synthetic */ TextView val$heroBadge;
        private final /* synthetic */ TextView val$heroFallback;
        private final /* synthetic */ FrameLayout val$heroIconHolder;
        private final /* synthetic */ ImageView val$heroLogo;
        private final /* synthetic */ TextView val$heroMini;
        private final /* synthetic */ TextView val$heroS;
        private final /* synthetic */ TextView val$heroT;
        private final /* synthetic */ View val$l1;
        private final /* synthetic */ View val$l2;
        private final /* synthetic */ View val$l3;
        private final /* synthetic */ TextView val$menu;
        private final /* synthetic */ TextView val$notice;
        private final /* synthetic */ TextView val$openGame;
        private final /* synthetic */ TextView val$openVerifier;
        private final /* synthetic */ LinearLayout val$page;
        private final /* synthetic */ View val$r1;
        private final /* synthetic */ View val$r2;
        private final /* synthetic */ View val$r3;
        private final /* synthetic */ FrameLayout val$root;
        private final /* synthetic */ LinearLayout val$sec1;
        private final /* synthetic */ LinearLayout val$sec2;
        private final /* synthetic */ LinearLayout val$sec3;
        private final /* synthetic */ TextView val$secT1;
        private final /* synthetic */ TextView val$secT2;
        private final /* synthetic */ TextView val$secT3;
        private final /* synthetic */ FrameLayout val$themeTop;
        private final /* synthetic */ TextView val$title;
        private final /* synthetic */ LinearLayout val$toolbar;
        private final /* synthetic */ LinearLayout val$unbanCard;
        private final /* synthetic */ TextView val$unbanSub;
        private final /* synthetic */ FrameLayout val$unbanSwitch;
        private final /* synthetic */ TextView val$unbanTitle;
        private final /* synthetic */ TextView val$vdesc;
        private final /* synthetic */ LinearLayout val$verifierCard;
        private final /* synthetic */ boolean[] val$verifierKeyAccepted;
        private final /* synthetic */ FrameLayout val$verifierSwitch;
        private final /* synthetic */ boolean[] val$verifierSwitchState;
        private final /* synthetic */ TextView val$version;
        private final /* synthetic */ TextView val$vs;
        private final /* synthetic */ TextView val$vt;
        private final /* synthetic */ TextView val$whatsappGlyph;
        private final /* synthetic */ ImageView val$whatsappRemoteIcon;
        private final /* synthetic */ FrameLayout val$whatsappTop;

        AnonymousClass19(JSONObject[] jSONObjectArr, String[] strArr, String[] strArr2, String[] strArr3, String[] strArr4, String[] strArr5, String[] strArr6, String[] strArr7, String[] strArr8, String[] strArr9, String[] strArr10, String[] strArr11, String[] strArr12, JSONArray[] jSONArrayArr, CountDownLatch countDownLatch, int[] iArr, int[] iArr2, int[] iArr3, int[] iArr4, int[] iArr5, TextView textView, TextView textView2, ProgressBar progressBar, Activity activity, FrameLayout frameLayout, LinearLayout linearLayout, LinearLayout linearLayout2, float f, FrameLayout frameLayout2, FrameLayout frameLayout3, TextView textView3, TextView textView4, TextView textView5, TextView textView6, TextView textView7, TextView textView8, String[] strArr13, String[] strArr14, boolean[] zArr, TextView textView9, TextView textView10, TextView textView11, TextView textView12, TextView textView13, TextView textView14, TextView textView15, TextView textView16, TextView textView17, TextView textView18, TextView textView19, TextView textView20, TextView textView21, TextView textView22, TextView textView23, TextView textView24, TextView textView25, TextView textView26, TextView textView27, TextView textView28, boolean[] zArr2, TextView textView29, TextView textView30, C1JatoIconLoader c1JatoIconLoader, ImageView imageView, TextView textView31, ImageView imageView2, TextView textView32, ImageView imageView3, TextView textView33, ImageView imageView4, TextView textView34, ImageView imageView5, TextView textView35, ImageView imageView6, TextView textView36, TextView textView37, TextView textView38, TextView textView39, TextView textView40, LinearLayout linearLayout3, FrameLayout frameLayout4, TextView textView41, LinearLayout linearLayout4, View view, View view2, View view3, View view4, View view5, View view6, View view7, View view8, LinearLayout linearLayout5, LinearLayout linearLayout6, LinearLayout linearLayout7, LinearLayout linearLayout8, LinearLayout linearLayout9, LinearLayout linearLayout10, LinearLayout linearLayout11, LinearLayout linearLayout12, LinearLayout linearLayout13, FrameLayout frameLayout5, boolean[] zArr3, boolean[] zArr4, LinearLayout linearLayout14, FrameLayout frameLayout6, LinearLayout linearLayout15, LinearLayout linearLayout16, LinearLayout linearLayout17, LinearLayout linearLayout18, C1JatoRemoteText c1JatoRemoteText, ProgressBar progressBar2, ImageView imageView7) {
            this.val$JATO_REMOTE_CONFIG = jSONObjectArr;
            this.val$JATO_ICON_URL_REMOTE = strArr;
            this.val$JATO_GAME_ICON_URL_REMOTE = strArr2;
            this.val$JATO_TOOLBAR_WHATSAPP_ICON_REMOTE = strArr3;
            this.val$JATO_DRAWER_HEADER_ICON_REMOTE = strArr4;
            this.val$JATO_DRAWER_WHATSAPP_ICON_REMOTE = strArr5;
            this.val$JATO_DRAWER_VERIFIER_ICON_REMOTE = strArr6;
            this.val$JATO_DRAWER_SITE_ICON_REMOTE = strArr7;
            this.val$JATO_WHATSAPP_URL_REMOTE = strArr8;
            this.val$JATO_SITE_URL_REMOTE = strArr9;
            this.val$JATO_KEY_PAGE_URL_REMOTE = strArr10;
            this.val$JATO_VERIFIER_API_REMOTE = strArr11;
            this.val$JATO_VERIFIER_FALLBACK_API_REMOTE = strArr12;
            this.val$JATO_CUSTOM_RESOURCES = jSONArrayArr;
            this.val$JATO_CONFIG_READY = countDownLatch;
            this.val$JATO_CURRENT_ACCENT = iArr;
            this.val$JATO_CURRENT_INPUT = iArr2;
            this.val$JATO_CURRENT_LINE = iArr3;
            this.val$JATO_CURRENT_TEXT = iArr4;
            this.val$JATO_CURRENT_MUTED = iArr5;
            this.val$JATO_STARTUP_TITLE = textView;
            this.val$JATO_STARTUP_STATUS = textView2;
            this.val$JATO_STARTUP_PROGRESS = progressBar;
            this.val$A = activity;
            this.val$root = frameLayout;
            this.val$page = linearLayout;
            this.val$toolbar = linearLayout2;
            this.val$D = f;
            this.val$whatsappTop = frameLayout2;
            this.val$themeTop = frameLayout3;
            this.val$title = textView3;
            this.val$version = textView4;
            this.val$heroT = textView5;
            this.val$heroS = textView6;
            this.val$d1 = textView7;
            this.val$d2 = textView8;
            this.val$JATO_DEVICE_LANGUAGE_NAME = strArr13;
            this.val$JATO_DEVICE_COUNTRY_CODE = strArr14;
            this.val$JATO_DEVICE_FULL_ALLOWED = zArr;
            this.val$secT1 = textView9;
            this.val$vt = textView10;
            this.val$vs = textView11;
            this.val$vdesc = textView12;
            this.val$openVerifier = textView13;
            this.val$secT2 = textView14;
            this.val$unbanTitle = textView15;
            this.val$unbanSub = textView16;
            this.val$secT3 = textView17;
            this.val$gameTitle = textView18;
            this.val$gameVersion = textView19;
            this.val$openGame = textView20;
            this.val$dht = textView21;
            this.val$dhs = textView22;
            this.val$drWT = textView23;
            this.val$drVT = textView24;
            this.val$drST = textView25;
            this.val$notice = textView26;
            this.val$drFooter = textView27;
            this.val$customSectionTitle = textView28;
            this.val$JATO_STARTUP_FINISHED = zArr2;
            this.val$JATO_STARTUP_PERCENT = textView29;
            this.val$JATO_STARTUP_TERMINAL = textView30;
            this.val$JATO_ICON_LOADER = c1JatoIconLoader;
            this.val$heroLogo = imageView;
            this.val$heroFallback = textView31;
            this.val$whatsappRemoteIcon = imageView2;
            this.val$whatsappGlyph = textView32;
            this.val$drWRemoteIcon = imageView3;
            this.val$drWIcon = textView33;
            this.val$drVRemoteIcon = imageView4;
            this.val$drVIcon = textView34;
            this.val$drSRemoteIcon = imageView5;
            this.val$drSIcon = textView35;
            this.val$drawerOnlineIcon = imageView6;
            this.val$drawerIconFallback = textView36;
            this.val$checkLabel = textView37;
            this.val$heroMini = textView38;
            this.val$heroBadge = textView39;
            this.val$deviceGlyph = textView40;
            this.val$hero = linearLayout3;
            this.val$heroIconHolder = frameLayout4;
            this.val$menu = textView41;
            this.val$device = linearLayout4;
            this.val$l1 = view;
            this.val$r1 = view2;
            this.val$l2 = view3;
            this.val$r2 = view4;
            this.val$l3 = view5;
            this.val$r3 = view6;
            this.val$customLineLeft = view7;
            this.val$customLineRight = view8;
            this.val$verifierCard = linearLayout5;
            this.val$unbanCard = linearLayout6;
            this.val$gameCard = linearLayout7;
            this.val$drawer = linearLayout8;
            this.val$drHead = linearLayout9;
            this.val$drWhats = linearLayout10;
            this.val$drVerify = linearLayout11;
            this.val$drSite = linearLayout12;
            this.val$sec1 = linearLayout13;
            this.val$verifierSwitch = frameLayout5;
            this.val$verifierSwitchState = zArr3;
            this.val$verifierKeyAccepted = zArr4;
            this.val$sec2 = linearLayout14;
            this.val$unbanSwitch = frameLayout6;
            this.val$confirmRow = linearLayout15;
            this.val$sec3 = linearLayout16;
            this.val$customResourcesContainer = linearLayout17;
            this.val$customSection = linearLayout18;
            this.val$JATO_TEXT = c1JatoRemoteText;
            this.val$gameRemoteProgress = progressBar2;
            this.val$gameRemoteImage = imageView7;
        }

        /* JADX WARN: Code duplicated, block: B:122:0x0554 A[EXC_TOP_SPLITTER, SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:129:0x00f5 A[EXC_TOP_SPLITTER, SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:141:? A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:142:? A[Catch: Exception -> 0x00e9, all -> 0x00f2, SYNTHETIC, TRY_LEAVE, TryCatch #2 {Exception -> 0x00e9, blocks: (B:21:0x00c8, B:22:0x00cd, B:24:0x00d3, B:26:0x00e1, B:27:0x00e8, B:38:0x00fe, B:40:0x010c, B:41:0x0113, B:42:0x0114, B:44:0x0123, B:46:0x013a, B:47:0x0141, B:48:0x01b3, B:50:0x01bb, B:52:0x01e5, B:53:0x01ec, B:55:0x0203, B:56:0x020a, B:58:0x0221, B:59:0x0228, B:61:0x023f, B:62:0x0246, B:64:0x024e, B:65:0x0255, B:67:0x04c7, B:77:0x0521, B:95:0x0559, B:96:0x055c, B:88:0x054b, B:30:0x00ee), top: B:119:0x00c8 }] */
        /* JADX WARN: Code duplicated, block: B:36:0x00fa  */
        /* JADX WARN: Code duplicated, block: B:95:0x0559 A[Catch: Exception -> 0x00e9, all -> 0x00f2, TRY_ENTER, TryCatch #2 {Exception -> 0x00e9, blocks: (B:21:0x00c8, B:22:0x00cd, B:24:0x00d3, B:26:0x00e1, B:27:0x00e8, B:38:0x00fe, B:40:0x010c, B:41:0x0113, B:42:0x0114, B:44:0x0123, B:46:0x013a, B:47:0x0141, B:48:0x01b3, B:50:0x01bb, B:52:0x01e5, B:53:0x01ec, B:55:0x0203, B:56:0x020a, B:58:0x0221, B:59:0x0228, B:61:0x023f, B:62:0x0246, B:64:0x024e, B:65:0x0255, B:67:0x04c7, B:77:0x0521, B:95:0x0559, B:96:0x055c, B:88:0x054b, B:30:0x00ee), top: B:119:0x00c8 }] */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r5v2 */
        /* JADX WARN: Type inference failed for: r5v3, types: [java.net.HttpURLConnection] */
        /* JADX WARN: Type inference failed for: r5v4 */
        @Override // java.lang.Runnable
        public void run() throws Throwable {
            BufferedReader bufferedReader;
            BufferedReader bufferedReader2;
            InputStream errorStream;
            Throwable th;
            ?? r5;
            HttpURLConnection httpURLConnection;
            HttpURLConnection httpURLConnection2 = null;
            try {
                httpURLConnection2 = (HttpURLConnection) new URL("https://jatodosmods.com/wp-json/jato-app/v1/config").openConnection();
                httpURLConnection2.setRequestMethod("GET");
                httpURLConnection2.setConnectTimeout(10000);
                httpURLConnection2.setReadTimeout(15000);
                httpURLConnection2.setUseCaches(false);
                httpURLConnection2.setRequestProperty("Accept", "application/json");
                httpURLConnection2.setRequestProperty("Cache-Control", "no-cache");
                httpURLConnection2.setRequestProperty("User-Agent", "JatoADB/15.0 Android");
                int responseCode = httpURLConnection2.getResponseCode();
                if (responseCode >= 200 && responseCode < 300) {
                    errorStream = httpURLConnection2.getInputStream();
                } else {
                    errorStream = httpURLConnection2.getErrorStream();
                }
                if (errorStream == null) {
                    throw new Exception("config_empty");
                }
                bufferedReader = new BufferedReader(new InputStreamReader(errorStream, "UTF-8"));
                try {
                    try {
                        StringBuilder sb = new StringBuilder();
                        while (true) {
                            String line = bufferedReader.readLine();
                            if (line == null) {
                                break;
                            } else {
                                sb.append(line);
                            }
                        }
                        String strTrim = sb.toString().trim();
                        if (strTrim.length() == 0) {
                            throw new Exception("config_json_empty");
                        }
                        final JSONObject jSONObject = new JSONObject(strTrim);
                        if (!jSONObject.optBoolean("ok", false)) {
                            throw new Exception("config_not_ok");
                        }
                        this.val$JATO_REMOTE_CONFIG[0] = jSONObject;
                        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("images");
                        if (jSONObjectOptJSONObject != null) {
                            String strTrim2 = jSONObjectOptJSONObject.optString("app_icon", this.val$JATO_ICON_URL_REMOTE[0]).trim();
                            if (strTrim2.length() > 0) {
                                this.val$JATO_ICON_URL_REMOTE[0] = strTrim2;
                            }
                            this.val$JATO_GAME_ICON_URL_REMOTE[0] = jSONObjectOptJSONObject.optString("game_icon", "").trim();
                            this.val$JATO_TOOLBAR_WHATSAPP_ICON_REMOTE[0] = jSONObjectOptJSONObject.optString("toolbar_whatsapp_icon", "").trim();
                            this.val$JATO_DRAWER_HEADER_ICON_REMOTE[0] = jSONObjectOptJSONObject.optString("drawer_header_icon", "").trim();
                            this.val$JATO_DRAWER_WHATSAPP_ICON_REMOTE[0] = jSONObjectOptJSONObject.optString("drawer_whatsapp_icon", "").trim();
                            this.val$JATO_DRAWER_VERIFIER_ICON_REMOTE[0] = jSONObjectOptJSONObject.optString("drawer_verifier_icon", "").trim();
                            this.val$JATO_DRAWER_SITE_ICON_REMOTE[0] = jSONObjectOptJSONObject.optString("drawer_site_icon", "").trim();
                        }
                        JSONObject jSONObjectOptJSONObject2 = jSONObject.optJSONObject("links");
                        if (jSONObjectOptJSONObject2 != null) {
                            this.val$JATO_WHATSAPP_URL_REMOTE[0] = jSONObjectOptJSONObject2.optString("whatsapp", "").trim();
                            String strTrim3 = jSONObjectOptJSONObject2.optString("site", this.val$JATO_SITE_URL_REMOTE[0]).trim();
                            if (strTrim3.length() > 0) {
                                this.val$JATO_SITE_URL_REMOTE[0] = strTrim3;
                            }
                            String strTrim4 = jSONObjectOptJSONObject2.optString("key_page", this.val$JATO_KEY_PAGE_URL_REMOTE[0]).trim();
                            if (strTrim4.length() > 0) {
                                this.val$JATO_KEY_PAGE_URL_REMOTE[0] = strTrim4;
                            }
                            String strTrim5 = jSONObjectOptJSONObject2.optString("verifier_api", this.val$JATO_VERIFIER_API_REMOTE[0]).trim();
                            if (strTrim5.length() > 0) {
                                this.val$JATO_VERIFIER_API_REMOTE[0] = strTrim5;
                            }
                            String strTrim6 = jSONObjectOptJSONObject2.optString("verifier_fallback_api", this.val$JATO_VERIFIER_FALLBACK_API_REMOTE[0]).trim();
                            if (strTrim6.length() > 0) {
                                this.val$JATO_VERIFIER_FALLBACK_API_REMOTE[0] = strTrim6;
                            }
                        }
                        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("custom_resources");
                        if (jSONArrayOptJSONArray != null) {
                            this.val$JATO_CUSTOM_RESOURCES[0] = jSONArrayOptJSONArray;
                        }
                        this.val$JATO_CONFIG_READY.countDown();
                        DesbanidActivity desbanidActivity = DesbanidActivity.this;
                        final int[] iArr = this.val$JATO_CURRENT_ACCENT;
                        final int[] iArr2 = this.val$JATO_CURRENT_INPUT;
                        final int[] iArr3 = this.val$JATO_CURRENT_LINE;
                        final int[] iArr4 = this.val$JATO_CURRENT_TEXT;
                        final int[] iArr5 = this.val$JATO_CURRENT_MUTED;
                        final TextView textView = this.val$JATO_STARTUP_TITLE;
                        final TextView textView2 = this.val$JATO_STARTUP_STATUS;
                        final ProgressBar progressBar = this.val$JATO_STARTUP_PROGRESS;
                        final Activity activity = this.val$A;
                        final FrameLayout frameLayout = this.val$root;
                        final LinearLayout linearLayout = this.val$page;
                        final LinearLayout linearLayout2 = this.val$toolbar;
                        final float f = this.val$D;
                        final FrameLayout frameLayout2 = this.val$whatsappTop;
                        final FrameLayout frameLayout3 = this.val$themeTop;
                        final TextView textView3 = this.val$title;
                        final TextView textView4 = this.val$version;
                        final TextView textView5 = this.val$heroT;
                        final TextView textView6 = this.val$heroS;
                        final TextView textView7 = this.val$d1;
                        final TextView textView8 = this.val$d2;
                        final String[] strArr = this.val$JATO_DEVICE_LANGUAGE_NAME;
                        final String[] strArr2 = this.val$JATO_DEVICE_COUNTRY_CODE;
                        final boolean[] zArr = this.val$JATO_DEVICE_FULL_ALLOWED;
                        final TextView textView9 = this.val$secT1;
                        final TextView textView10 = this.val$vt;
                        final TextView textView11 = this.val$vs;
                        final TextView textView12 = this.val$vdesc;
                        final TextView textView13 = this.val$openVerifier;
                        final TextView textView14 = this.val$secT2;
                        final TextView textView15 = this.val$unbanTitle;
                        final TextView textView16 = this.val$unbanSub;
                        final TextView textView17 = this.val$secT3;
                        final TextView textView18 = this.val$gameTitle;
                        final TextView textView19 = this.val$gameVersion;
                        final TextView textView20 = this.val$openGame;
                        final TextView textView21 = this.val$dht;
                        final TextView textView22 = this.val$dhs;
                        final TextView textView23 = this.val$drWT;
                        final TextView textView24 = this.val$drVT;
                        final TextView textView25 = this.val$drST;
                        final TextView textView26 = this.val$notice;
                        final TextView textView27 = this.val$drFooter;
                        final TextView textView28 = this.val$customSectionTitle;
                        final boolean[] zArr2 = this.val$JATO_STARTUP_FINISHED;
                        final TextView textView29 = this.val$JATO_STARTUP_PERCENT;
                        final TextView textView30 = this.val$JATO_STARTUP_TERMINAL;
                        final C1JatoIconLoader c1JatoIconLoader = this.val$JATO_ICON_LOADER;
                        final String[] strArr3 = this.val$JATO_ICON_URL_REMOTE;
                        final ImageView imageView = this.val$heroLogo;
                        final TextView textView31 = this.val$heroFallback;
                        final String[] strArr4 = this.val$JATO_TOOLBAR_WHATSAPP_ICON_REMOTE;
                        final ImageView imageView2 = this.val$whatsappRemoteIcon;
                        final TextView textView32 = this.val$whatsappGlyph;
                        final String[] strArr5 = this.val$JATO_DRAWER_WHATSAPP_ICON_REMOTE;
                        final ImageView imageView3 = this.val$drWRemoteIcon;
                        final TextView textView33 = this.val$drWIcon;
                        final String[] strArr6 = this.val$JATO_DRAWER_VERIFIER_ICON_REMOTE;
                        final ImageView imageView4 = this.val$drVRemoteIcon;
                        final TextView textView34 = this.val$drVIcon;
                        final String[] strArr7 = this.val$JATO_DRAWER_SITE_ICON_REMOTE;
                        final ImageView imageView5 = this.val$drSRemoteIcon;
                        final TextView textView35 = this.val$drSIcon;
                        final String[] strArr8 = this.val$JATO_DRAWER_HEADER_ICON_REMOTE;
                        final ImageView imageView6 = this.val$drawerOnlineIcon;
                        final TextView textView36 = this.val$drawerIconFallback;
                        final TextView textView37 = this.val$checkLabel;
                        final TextView textView38 = this.val$heroMini;
                        final TextView textView39 = this.val$heroBadge;
                        final TextView textView40 = this.val$deviceGlyph;
                        final LinearLayout linearLayout3 = this.val$hero;
                        final FrameLayout frameLayout4 = this.val$heroIconHolder;
                        final TextView textView41 = this.val$menu;
                        final LinearLayout linearLayout4 = this.val$device;
                        final View view = this.val$l1;
                        final View view2 = this.val$r1;
                        final View view3 = this.val$l2;
                        final View view4 = this.val$r2;
                        final View view5 = this.val$l3;
                        final View view6 = this.val$r3;
                        final View view7 = this.val$customLineLeft;
                        final View view8 = this.val$customLineRight;
                        final LinearLayout linearLayout5 = this.val$verifierCard;
                        final LinearLayout linearLayout6 = this.val$unbanCard;
                        final LinearLayout linearLayout7 = this.val$gameCard;
                        final LinearLayout linearLayout8 = this.val$drawer;
                        final LinearLayout linearLayout9 = this.val$drHead;
                        final LinearLayout linearLayout10 = this.val$drWhats;
                        final LinearLayout linearLayout11 = this.val$drVerify;
                        final LinearLayout linearLayout12 = this.val$drSite;
                        final LinearLayout linearLayout13 = this.val$sec1;
                        final FrameLayout frameLayout5 = this.val$verifierSwitch;
                        final boolean[] zArr3 = this.val$verifierSwitchState;
                        final boolean[] zArr4 = this.val$verifierKeyAccepted;
                        final LinearLayout linearLayout14 = this.val$sec2;
                        final FrameLayout frameLayout6 = this.val$unbanSwitch;
                        final LinearLayout linearLayout15 = this.val$confirmRow;
                        final LinearLayout linearLayout16 = this.val$sec3;
                        final LinearLayout linearLayout17 = this.val$customResourcesContainer;
                        final JSONArray[] jSONArrayArr = this.val$JATO_CUSTOM_RESOURCES;
                        final LinearLayout linearLayout18 = this.val$customSection;
                        final C1JatoRemoteText c1JatoRemoteText = this.val$JATO_TEXT;
                        desbanidActivity.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.19.1
                            @Override // java.lang.Runnable
                            public void run() {
                                JSONObject jSONObject2;
                                JSONObject jSONObject3;
                                JSONObject jSONObject4;
                                String str;
                                String str2;
                                String str3;
                                int i;
                                float f2;
                                int i2;
                                int i3;
                                float f3;
                                float f4;
                                int i4;
                                float f5;
                                int i5;
                                float f6;
                                int i6;
                                int i7;
                                float f7;
                                int i8;
                                float f8;
                                int i9;
                                int i10;
                                float f9;
                                int i11;
                                int i12;
                                float f10;
                                int i13;
                                int i14;
                                float f11;
                                try {
                                    if (jSONObject.optJSONObject("theme") != null) {
                                        jSONObject2 = jSONObject.optJSONObject("theme");
                                    } else {
                                        jSONObject2 = new JSONObject();
                                    }
                                    if (jSONObject.optJSONObject("texts") != null) {
                                        jSONObject3 = jSONObject.optJSONObject("texts");
                                    } else {
                                        jSONObject3 = new JSONObject();
                                    }
                                    if (jSONObject.optJSONObject("features") != null) {
                                        jSONObject4 = jSONObject.optJSONObject("features");
                                    } else {
                                        jSONObject4 = new JSONObject();
                                    }
                                    int color = Color.parseColor(jSONObject2.optString("status_bar", "#0B0F1B"));
                                    int color2 = Color.parseColor(jSONObject2.optString("background", "#0E1220"));
                                    int color3 = Color.parseColor(jSONObject2.optString("toolbar", "#15192B"));
                                    int color4 = Color.parseColor(jSONObject2.optString("card", "#171E32"));
                                    int color5 = Color.parseColor(jSONObject2.optString("card_alt", "#1C243A"));
                                    int color6 = Color.parseColor(jSONObject2.optString("input", "#101827"));
                                    int color7 = Color.parseColor(jSONObject2.optString("line", "#2A3A52"));
                                    int color8 = Color.parseColor(jSONObject2.optString(TextBundle.TEXT_ENTRY, "#F7F8FC"));
                                    int color9 = Color.parseColor(jSONObject2.optString("muted", "#95A1B8"));
                                    int color10 = Color.parseColor(jSONObject2.optString("accent", "#FF1E36"));
                                    int color11 = Color.parseColor(jSONObject2.optString("success", "#28D17C"));
                                    int color12 = Color.parseColor(jSONObject2.optString("drawer", "#0B111E"));
                                    int color13 = Color.parseColor(jSONObject2.optString("drawer_header", "#1B2942"));
                                    iArr[0] = color10;
                                    iArr2[0] = color6;
                                    iArr3[0] = color7;
                                    iArr4[0] = color8;
                                    iArr5[0] = color9;
                                    textView.setTextColor(color8);
                                    textView2.setTextColor(color9);
                                    if (Build.VERSION.SDK_INT >= 21) {
                                        progressBar.setIndeterminateTintList(ColorStateList.valueOf(color10));
                                    }
                                    if (Build.VERSION.SDK_INT >= 21) {
                                        activity.getWindow().setStatusBarColor(color);
                                    }
                                    frameLayout.setBackgroundColor(color2);
                                    linearLayout.setBackgroundColor(color2);
                                    linearLayout2.setBackgroundColor(color3);
                                    GradientDrawable gradientDrawable = new GradientDrawable();
                                    gradientDrawable.setColor(color5);
                                    gradientDrawable.setCornerRadius(13.0f * f);
                                    gradientDrawable.setStroke((int) (1.0f * f), color7);
                                    frameLayout2.setBackground(gradientDrawable);
                                    GradientDrawable gradientDrawable2 = new GradientDrawable();
                                    gradientDrawable2.setColor(color5);
                                    gradientDrawable2.setCornerRadius(13.0f * f);
                                    gradientDrawable2.setStroke((int) (1.0f * f), color7);
                                    frameLayout3.setBackground(gradientDrawable2);
                                    textView3.setText(jSONObject3.optString("toolbar_title", "JATO ADB"));
                                    textView4.setText(jSONObject3.optString("toolbar_subtitle", "Versão atualizada"));
                                    textView5.setText(jSONObject3.optString("hero_title", "JATO ADB PROXY"));
                                    textView6.setText(jSONObject3.optString("hero_status", "●  SISTEMA ONLINE"));
                                    textView7.setText(String.valueOf(jSONObject3.optString("device_android_label", "Versão do seu Android:")) + " " + Build.VERSION.RELEASE);
                                    TextView textView42 = textView8;
                                    StringBuilder sbAppend = new StringBuilder(String.valueOf(jSONObject3.optString("device_language_prefix", "Idioma:"))).append(" ").append(strArr[0]);
                                    if (strArr2[0].length() > 0) {
                                        str = " • " + strArr2[0];
                                    } else {
                                        str = "";
                                    }
                                    StringBuilder sbAppend2 = sbAppend.append(str);
                                    if (zArr[0]) {
                                        str2 = " • acesso completo";
                                    } else {
                                        str2 = " • modo básico";
                                    }
                                    textView42.setText(sbAppend2.append(str2).toString());
                                    textView9.setText(jSONObject3.optString("verifier_section", "VERIFICADOR"));
                                    textView10.setText(jSONObject3.optString("verifier_title", "Verificador de Conta"));
                                    textView11.setText(jSONObject3.optString("verifier_subtitle", "Consultar pelo ID do jogador"));
                                    textView12.setText(jSONObject3.optString("verifier_description", "Gere uma Key de 1 hora vinculada a este aparelho para liberar o Verificador."));
                                    textView13.setText(jSONObject3.optString("verifier_button", "ABRIR VERIFICADOR"));
                                    textView14.setText(jSONObject3.optString("functions_section", "FUNÇÕES"));
                                    textView15.setText(jSONObject3.optString("unban_title", "Desbanir Contas"));
                                    textView16.setText(jSONObject3.optString("unban_subtitle", "Ativar função"));
                                    textView17.setText(jSONObject3.optString("game_section", "START GAME"));
                                    textView18.setText(jSONObject3.optString("game_title", "Garena Free Fire"));
                                    textView19.setText(jSONObject3.optString("game_version", "Versão v1.130.X"));
                                    textView20.setText(jSONObject3.optString("game_button", "ABRIR JOGO"));
                                    textView21.setText(jSONObject3.optString("drawer_title", "JATO ADB PROXY"));
                                    textView22.setText(jSONObject3.optString("drawer_status", "●  ONLINE"));
                                    textView23.setText(jSONObject3.optString("drawer_whatsapp", "Grupo no WhatsApp"));
                                    textView24.setText(jSONObject3.optString("drawer_verifier", "Verificador de contas"));
                                    textView25.setText(jSONObject3.optString("drawer_site", "Site Jato dos Mods"));
                                    textView26.setText(jSONObject3.optString("drawer_section", "NAVEGAÇÃO"));
                                    textView27.setText(jSONObject3.optString("drawer_footer", "JATODOSMODS.COM  •  2026"));
                                    textView28.setText(jSONObject3.optString("custom_section", "RECURSOS ONLINE"));
                                    if (!zArr2[0]) {
                                        progressBar.setProgress(55);
                                        textView29.setText("55%");
                                        textView2.setText("Servidor conectado • carregando imagens...");
                                        textView30.setText("> SERVER RESPONSE: 200 OK\n> CONFIG SYNCED\n> LOADING IMAGES_");
                                    }
                                    c1JatoIconLoader.load(strArr3[0], imageView, textView31);
                                    c1JatoIconLoader.load(strArr4[0], imageView2, textView32);
                                    c1JatoIconLoader.load(strArr5[0], imageView3, textView33);
                                    c1JatoIconLoader.load(strArr6[0], imageView4, textView34);
                                    c1JatoIconLoader.load(strArr7[0], imageView5, textView35);
                                    if (strArr8[0].length() > 0) {
                                        str3 = strArr8[0];
                                    } else {
                                        str3 = strArr3[0];
                                    }
                                    c1JatoIconLoader.load(str3, imageView6, textView36);
                                    textView3.setTextColor(color8);
                                    textView5.setTextColor(color8);
                                    textView10.setTextColor(color8);
                                    textView15.setTextColor(color8);
                                    textView37.setTextColor(color8);
                                    textView18.setTextColor(color8);
                                    textView21.setTextColor(color8);
                                    textView4.setTextColor(color10);
                                    textView6.setTextColor(color10);
                                    textView19.setTextColor(color10);
                                    textView11.setTextColor(color9);
                                    textView12.setTextColor(color9);
                                    textView16.setTextColor(color9);
                                    textView7.setTextColor(color8);
                                    textView8.setTextColor(color9);
                                    textView38.setTextColor(color9);
                                    textView39.setTextColor(color8);
                                    textView40.setTextColor(color8);
                                    textView26.setTextColor(color9);
                                    textView23.setTextColor(color8);
                                    textView24.setTextColor(color8);
                                    textView25.setTextColor(color8);
                                    textView22.setTextColor(color11);
                                    GradientDrawable gradientDrawable3 = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{color5, color4});
                                    gradientDrawable3.setCornerRadius(22.0f * f);
                                    gradientDrawable3.setStroke((int) (1.0f * f), color7);
                                    linearLayout3.setBackground(gradientDrawable3);
                                    GradientDrawable gradientDrawable4 = new GradientDrawable();
                                    gradientDrawable4.setColor(color6);
                                    gradientDrawable4.setCornerRadius(20.0f * f);
                                    gradientDrawable4.setStroke((int) (1.0f * f), color7);
                                    frameLayout4.setBackground(gradientDrawable4);
                                    GradientDrawable gradientDrawable5 = new GradientDrawable();
                                    gradientDrawable5.setColor(color5);
                                    gradientDrawable5.setCornerRadius(14.0f * f);
                                    gradientDrawable5.setStroke((int) (1.0f * f), color7);
                                    textView41.setBackground(gradientDrawable5);
                                    GradientDrawable gradientDrawable6 = new GradientDrawable();
                                    gradientDrawable6.setColor(color10);
                                    gradientDrawable6.setCornerRadius(12.0f * f);
                                    textView39.setBackground(gradientDrawable6);
                                    GradientDrawable gradientDrawable7 = new GradientDrawable();
                                    gradientDrawable7.setColor(color5);
                                    gradientDrawable7.setCornerRadius(15.0f * f);
                                    gradientDrawable7.setStroke((int) (1.0f * f), color7);
                                    linearLayout4.setBackground(gradientDrawable7);
                                    view.setBackgroundColor(color10);
                                    view2.setBackgroundColor(color10);
                                    view3.setBackgroundColor(color10);
                                    view4.setBackgroundColor(color10);
                                    view5.setBackgroundColor(color10);
                                    view6.setBackgroundColor(color10);
                                    view7.setBackgroundColor(color10);
                                    view8.setBackgroundColor(color10);
                                    TextView[] textViewArr = {textView9, textView14, textView17, textView28};
                                    for (int i15 = 0; i15 < textViewArr.length; i15++) {
                                        GradientDrawable gradientDrawable8 = new GradientDrawable();
                                        gradientDrawable8.setColor(color5);
                                        gradientDrawable8.setCornerRadius(8.0f * f);
                                        gradientDrawable8.setStroke((int) (1.0f * f), color10);
                                        textViewArr[i15].setBackground(gradientDrawable8);
                                        textViewArr[i15].setTextColor(color8);
                                    }
                                    for (LinearLayout linearLayout19 : new LinearLayout[]{linearLayout5, linearLayout6, linearLayout7}) {
                                        GradientDrawable gradientDrawable9 = new GradientDrawable();
                                        gradientDrawable9.setColor(color4);
                                        gradientDrawable9.setCornerRadius(16.0f * f);
                                        gradientDrawable9.setStroke((int) (1.0f * f), color7);
                                        linearLayout19.setBackground(gradientDrawable9);
                                    }
                                    GradientDrawable gradientDrawable10 = new GradientDrawable();
                                    gradientDrawable10.setColor(color10);
                                    gradientDrawable10.setCornerRadius(11.0f * f);
                                    textView13.setBackground(gradientDrawable10);
                                    textView13.setTextColor(color8);
                                    GradientDrawable gradientDrawable11 = new GradientDrawable();
                                    gradientDrawable11.setColor(color5);
                                    gradientDrawable11.setCornerRadius(9.0f * f);
                                    gradientDrawable11.setStroke((int) (1.0f * f), color10);
                                    textView20.setBackground(gradientDrawable11);
                                    textView20.setTextColor(color8);
                                    GradientDrawable gradientDrawable12 = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{color12, color2});
                                    gradientDrawable12.setCornerRadii(new float[]{0.0f, 0.0f, 28.0f * f, 28.0f * f, 28.0f * f, 28.0f * f, 0.0f, 0.0f});
                                    linearLayout8.setBackground(gradientDrawable12);
                                    GradientDrawable gradientDrawable13 = new GradientDrawable();
                                    gradientDrawable13.setColor(color13);
                                    gradientDrawable13.setCornerRadius(24.0f * f);
                                    gradientDrawable13.setStroke((int) (1.0f * f), color7);
                                    linearLayout9.setBackground(gradientDrawable13);
                                    for (LinearLayout linearLayout20 : new LinearLayout[]{linearLayout10, linearLayout11, linearLayout12}) {
                                        GradientDrawable gradientDrawable14 = new GradientDrawable();
                                        gradientDrawable14.setColor(color4);
                                        gradientDrawable14.setCornerRadius(17.0f * f);
                                        gradientDrawable14.setStroke((int) (1.0f * f), color7);
                                        linearLayout20.setBackground(gradientDrawable14);
                                    }
                                    JSONObject jSONObjectOptJSONObject3 = jSONObject4.optJSONObject("drawer");
                                    JSONObject jSONObjectOptJSONObject4 = jSONObject4.optJSONObject("whatsapp");
                                    JSONObject jSONObjectOptJSONObject5 = jSONObject4.optJSONObject("theme_switch");
                                    JSONObject jSONObjectOptJSONObject6 = jSONObject4.optJSONObject("site");
                                    JSONObject jSONObjectOptJSONObject7 = jSONObject4.optJSONObject("verifier");
                                    JSONObject jSONObjectOptJSONObject8 = jSONObject4.optJSONObject("unban");
                                    JSONObject jSONObjectOptJSONObject9 = jSONObject4.optJSONObject("game");
                                    boolean z = jSONObjectOptJSONObject3 == null || jSONObjectOptJSONObject3.optBoolean("visible", true);
                                    boolean z2 = jSONObjectOptJSONObject3 == null || jSONObjectOptJSONObject3.optBoolean("enabled", true);
                                    TextView textView43 = textView41;
                                    if (z) {
                                        i = 0;
                                    } else {
                                        i = 8;
                                    }
                                    textView43.setVisibility(i);
                                    textView41.setEnabled(z2);
                                    TextView textView44 = textView41;
                                    if (z2) {
                                        f2 = 1.0f;
                                    } else {
                                        f2 = 0.38f;
                                    }
                                    textView44.setAlpha(f2);
                                    boolean z3 = jSONObjectOptJSONObject4 == null || jSONObjectOptJSONObject4.optBoolean("visible", true);
                                    boolean z4 = jSONObjectOptJSONObject4 == null || jSONObjectOptJSONObject4.optBoolean("enabled", true);
                                    FrameLayout frameLayout7 = frameLayout2;
                                    if (z3) {
                                        i2 = 0;
                                    } else {
                                        i2 = 8;
                                    }
                                    frameLayout7.setVisibility(i2);
                                    LinearLayout linearLayout21 = linearLayout10;
                                    if (z3) {
                                        i3 = 0;
                                    } else {
                                        i3 = 8;
                                    }
                                    linearLayout21.setVisibility(i3);
                                    frameLayout2.setEnabled(z4);
                                    linearLayout10.setEnabled(z4);
                                    FrameLayout frameLayout8 = frameLayout2;
                                    if (z4) {
                                        f3 = 1.0f;
                                    } else {
                                        f3 = 0.38f;
                                    }
                                    frameLayout8.setAlpha(f3);
                                    LinearLayout linearLayout22 = linearLayout10;
                                    if (z4) {
                                        f4 = 1.0f;
                                    } else {
                                        f4 = 0.38f;
                                    }
                                    linearLayout22.setAlpha(f4);
                                    boolean z5 = jSONObjectOptJSONObject6 == null || jSONObjectOptJSONObject6.optBoolean("visible", true);
                                    boolean z6 = jSONObjectOptJSONObject6 == null || jSONObjectOptJSONObject6.optBoolean("enabled", true);
                                    LinearLayout linearLayout23 = linearLayout12;
                                    if (z5) {
                                        i4 = 0;
                                    } else {
                                        i4 = 8;
                                    }
                                    linearLayout23.setVisibility(i4);
                                    linearLayout12.setEnabled(z6);
                                    LinearLayout linearLayout24 = linearLayout12;
                                    if (z6) {
                                        f5 = 1.0f;
                                    } else {
                                        f5 = 0.38f;
                                    }
                                    linearLayout24.setAlpha(f5);
                                    boolean z7 = jSONObjectOptJSONObject5 == null || jSONObjectOptJSONObject5.optBoolean("visible", true);
                                    boolean z8 = jSONObjectOptJSONObject5 == null || jSONObjectOptJSONObject5.optBoolean("enabled", true);
                                    FrameLayout frameLayout9 = frameLayout3;
                                    if (z7) {
                                        i5 = 0;
                                    } else {
                                        i5 = 8;
                                    }
                                    frameLayout9.setVisibility(i5);
                                    frameLayout3.setEnabled(z8);
                                    FrameLayout frameLayout10 = frameLayout3;
                                    if (z8) {
                                        f6 = 1.0f;
                                    } else {
                                        f6 = 0.38f;
                                    }
                                    frameLayout10.setAlpha(f6);
                                    boolean z9 = jSONObjectOptJSONObject7 == null || jSONObjectOptJSONObject7.optBoolean("visible", true);
                                    boolean z10 = jSONObjectOptJSONObject7 == null || jSONObjectOptJSONObject7.optBoolean("enabled", true);
                                    LinearLayout linearLayout25 = linearLayout13;
                                    if (z9) {
                                        i6 = 0;
                                    } else {
                                        i6 = 8;
                                    }
                                    linearLayout25.setVisibility(i6);
                                    LinearLayout linearLayout26 = linearLayout5;
                                    if (z9) {
                                        i7 = 0;
                                    } else {
                                        i7 = 8;
                                    }
                                    linearLayout26.setVisibility(i7);
                                    LinearLayout linearLayout27 = linearLayout5;
                                    if (z10) {
                                        f7 = 1.0f;
                                    } else {
                                        f7 = 0.42f;
                                    }
                                    linearLayout27.setAlpha(f7);
                                    LinearLayout linearLayout28 = linearLayout11;
                                    if (z9) {
                                        i8 = 0;
                                    } else {
                                        i8 = 8;
                                    }
                                    linearLayout28.setVisibility(i8);
                                    linearLayout11.setEnabled(z10);
                                    LinearLayout linearLayout29 = linearLayout11;
                                    if (z10) {
                                        f8 = 1.0f;
                                    } else {
                                        f8 = 0.38f;
                                    }
                                    linearLayout29.setAlpha(f8);
                                    frameLayout5.setEnabled(z10);
                                    linearLayout5.setEnabled(z10);
                                    textView13.setEnabled(z10 && zArr3[0] && zArr4[0]);
                                    boolean z11 = jSONObjectOptJSONObject8 == null || jSONObjectOptJSONObject8.optBoolean("visible", true);
                                    boolean z12 = jSONObjectOptJSONObject8 == null || jSONObjectOptJSONObject8.optBoolean("enabled", true);
                                    LinearLayout linearLayout30 = linearLayout14;
                                    if (z11) {
                                        i9 = 0;
                                    } else {
                                        i9 = 8;
                                    }
                                    linearLayout30.setVisibility(i9);
                                    LinearLayout linearLayout31 = linearLayout6;
                                    if (z11) {
                                        i10 = 0;
                                    } else {
                                        i10 = 8;
                                    }
                                    linearLayout31.setVisibility(i10);
                                    LinearLayout linearLayout32 = linearLayout6;
                                    if (z12) {
                                        f9 = 1.0f;
                                    } else {
                                        f9 = 0.42f;
                                    }
                                    linearLayout32.setAlpha(f9);
                                    frameLayout6.setEnabled(z12);
                                    linearLayout15.setEnabled(z12);
                                    boolean z13 = jSONObjectOptJSONObject9 == null || jSONObjectOptJSONObject9.optBoolean("visible", true);
                                    boolean z14 = jSONObjectOptJSONObject9 == null || jSONObjectOptJSONObject9.optBoolean("enabled", true);
                                    LinearLayout linearLayout33 = linearLayout16;
                                    if (z13) {
                                        i11 = 0;
                                    } else {
                                        i11 = 8;
                                    }
                                    linearLayout33.setVisibility(i11);
                                    LinearLayout linearLayout34 = linearLayout7;
                                    if (z13) {
                                        i12 = 0;
                                    } else {
                                        i12 = 8;
                                    }
                                    linearLayout34.setVisibility(i12);
                                    LinearLayout linearLayout35 = linearLayout7;
                                    if (z14) {
                                        f10 = 1.0f;
                                    } else {
                                        f10 = 0.42f;
                                    }
                                    linearLayout35.setAlpha(f10);
                                    textView20.setEnabled(z14);
                                    linearLayout17.removeAllViews();
                                    int i16 = 0;
                                    for (int i17 = 0; i17 < jSONArrayArr[0].length(); i17++) {
                                        JSONObject jSONObjectOptJSONObject10 = jSONArrayArr[0].optJSONObject(i17);
                                        if (jSONObjectOptJSONObject10 != null && jSONObjectOptJSONObject10.optBoolean("visible", true)) {
                                            int i18 = i16 + 1;
                                            final boolean zOptBoolean = jSONObjectOptJSONObject10.optBoolean("enabled", true);
                                            String strOptString = jSONObjectOptJSONObject10.optString(MessageBundle.TITLE_ENTRY, "Recurso");
                                            String strOptString2 = jSONObjectOptJSONObject10.optString("subtitle", "");
                                            String strOptString3 = jSONObjectOptJSONObject10.optString("button_text", "ABRIR");
                                            final String strOptString4 = jSONObjectOptJSONObject10.optString("action_url", "");
                                            final String strOptString5 = jSONObjectOptJSONObject10.optString("image_url", "");
                                            LinearLayout linearLayout36 = new LinearLayout(activity);
                                            linearLayout36.setOrientation(0);
                                            linearLayout36.setGravity(16);
                                            linearLayout36.setPadding((int) (14.0f * f), (int) (13.0f * f), (int) (14.0f * f), (int) (13.0f * f));
                                            if (zOptBoolean) {
                                                f11 = 1.0f;
                                            } else {
                                                f11 = 0.42f;
                                            }
                                            linearLayout36.setAlpha(f11);
                                            GradientDrawable gradientDrawable15 = new GradientDrawable();
                                            gradientDrawable15.setColor(color4);
                                            gradientDrawable15.setCornerRadius(16.0f * f);
                                            gradientDrawable15.setStroke((int) (1.0f * f), color7);
                                            linearLayout36.setBackground(gradientDrawable15);
                                            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
                                            layoutParams.setMargins(0, 0, 0, (int) (11.0f * f));
                                            linearLayout17.addView(linearLayout36, layoutParams);
                                            FrameLayout frameLayout11 = new FrameLayout(activity);
                                            GradientDrawable gradientDrawable16 = new GradientDrawable();
                                            gradientDrawable16.setColor(color5);
                                            gradientDrawable16.setCornerRadius(11.0f * f);
                                            gradientDrawable16.setStroke((int) (1.0f * f), color7);
                                            frameLayout11.setBackground(gradientDrawable16);
                                            linearLayout36.addView(frameLayout11, new LinearLayout.LayoutParams((int) (54.0f * f), (int) (54.0f * f)));
                                            TextView textView45 = new TextView(activity);
                                            textView45.setText("↗");
                                            textView45.setTextColor(color8);
                                            textView45.setTextSize(21.0f);
                                            textView45.setGravity(17);
                                            frameLayout11.addView(textView45, new FrameLayout.LayoutParams(-1, -1));
                                            final ImageView imageView7 = new ImageView(activity);
                                            imageView7.setScaleType(ImageView.ScaleType.CENTER_CROP);
                                            imageView7.setVisibility(8);
                                            frameLayout11.addView(imageView7, new FrameLayout.LayoutParams(-1, -1));
                                            LinearLayout linearLayout37 = new LinearLayout(activity);
                                            linearLayout37.setOrientation(1);
                                            linearLayout37.setPadding((int) (12.0f * f), 0, (int) (8.0f * f), 0);
                                            linearLayout36.addView(linearLayout37, new LinearLayout.LayoutParams(0, -2, 1.0f));
                                            TextView textView46 = new TextView(activity);
                                            textView46.setText(strOptString);
                                            textView46.setTextColor(color8);
                                            textView46.setTextSize(14.0f);
                                            textView46.setTypeface(Typeface.DEFAULT, 1);
                                            linearLayout37.addView(textView46);
                                            TextView textView47 = new TextView(activity);
                                            textView47.setText(strOptString2);
                                            textView47.setTextColor(color9);
                                            textView47.setTextSize(10.0f);
                                            textView47.setPadding(0, (int) (4.0f * f), 0, 0);
                                            linearLayout37.addView(textView47);
                                            TextView textView48 = new TextView(activity);
                                            textView48.setText(strOptString3);
                                            textView48.setTextColor(color8);
                                            textView48.setTextSize(10.0f);
                                            textView48.setGravity(17);
                                            textView48.setTypeface(Typeface.DEFAULT, 1);
                                            GradientDrawable gradientDrawable17 = new GradientDrawable();
                                            gradientDrawable17.setColor(zOptBoolean ? color10 : color5);
                                            gradientDrawable17.setCornerRadius(10.0f * f);
                                            textView48.setBackground(gradientDrawable17);
                                            linearLayout36.addView(textView48, new LinearLayout.LayoutParams((int) (82.0f * f), (int) (44.0f * f)));
                                            final Activity activity2 = activity;
                                            final C1JatoRemoteText c1JatoRemoteText2 = c1JatoRemoteText;
                                            textView48.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.19.1.1
                                                @Override // android.view.View.OnClickListener
                                                public void onClick(View view9) {
                                                    if (!zOptBoolean) {
                                                        Toast.makeText(activity2, c1JatoRemoteText2.get("toast_resource_blocked", "Recurso temporariamente bloqueado."), 0).show();
                                                    } else {
                                                        if (strOptString4.length() == 0) {
                                                            Toast.makeText(activity2, c1JatoRemoteText2.get("toast_resource_missing", "Este recurso ainda não possui um link."), 0).show();
                                                            return;
                                                        }
                                                        try {
                                                            DesbanidActivity.this.startActivity(new Intent("android.intent.action.VIEW", Uri.parse(strOptString4)));
                                                        } catch (Exception e) {
                                                            Toast.makeText(activity2, c1JatoRemoteText2.get("toast_resource_open_error", "Não foi possível abrir este recurso."), 0).show();
                                                        }
                                                    }
                                                }
                                            });
                                            if (strOptString5.length() > 0) {
                                                new Thread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.19.1.2
                                                    @Override // java.lang.Runnable
                                                    public void run() throws Throwable {
                                                        Throwable th2;
                                                        InputStream inputStream;
                                                        HttpURLConnection httpURLConnection3;
                                                        InputStream inputStream2;
                                                        HttpURLConnection httpURLConnection4;
                                                        try {
                                                            httpURLConnection4 = (HttpURLConnection) new URL(strOptString5).openConnection();
                                                            try {
                                                                httpURLConnection4.setConnectTimeout(9000);
                                                                httpURLConnection4.setReadTimeout(12000);
                                                                httpURLConnection4.connect();
                                                                inputStream2 = httpURLConnection4.getInputStream();
                                                                try {
                                                                    final Bitmap bitmapDecodeStream = BitmapFactory.decodeStream(inputStream2);
                                                                    if (bitmapDecodeStream != null) {
                                                                        DesbanidActivity desbanidActivity2 = DesbanidActivity.this;
                                                                        final ImageView imageView8 = imageView7;
                                                                        desbanidActivity2.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.19.1.2.1
                                                                            @Override // java.lang.Runnable
                                                                            public void run() {
                                                                                imageView8.setImageBitmap(bitmapDecodeStream);
                                                                                imageView8.setVisibility(0);
                                                                                imageView8.setAlpha(0.0f);
                                                                                imageView8.animate().alpha(1.0f).setDuration(180L).start();
                                                                            }
                                                                        });
                                                                    }
                                                                    if (inputStream2 != null) {
                                                                        try {
                                                                            inputStream2.close();
                                                                        } catch (Exception e) {
                                                                        }
                                                                    }
                                                                    if (httpURLConnection4 != null) {
                                                                        httpURLConnection4.disconnect();
                                                                    }
                                                                } catch (Exception e2) {
                                                                    if (inputStream2 != null) {
                                                                        try {
                                                                            inputStream2.close();
                                                                        } catch (Exception e3) {
                                                                        }
                                                                    }
                                                                    if (httpURLConnection4 != null) {
                                                                        httpURLConnection4.disconnect();
                                                                    }
                                                                } catch (Throwable th3) {
                                                                    th2 = th3;
                                                                    inputStream = inputStream2;
                                                                    httpURLConnection3 = httpURLConnection4;
                                                                    if (inputStream != null) {
                                                                        try {
                                                                            inputStream.close();
                                                                        } catch (Exception e4) {
                                                                        }
                                                                    }
                                                                    if (httpURLConnection3 != null) {
                                                                        httpURLConnection3.disconnect();
                                                                        throw th2;
                                                                    }
                                                                    throw th2;
                                                                }
                                                            } catch (Exception e5) {
                                                                inputStream2 = null;
                                                            } catch (Throwable th4) {
                                                                th2 = th4;
                                                                inputStream = null;
                                                                httpURLConnection3 = httpURLConnection4;
                                                            }
                                                        } catch (Exception e6) {
                                                            inputStream2 = null;
                                                            httpURLConnection4 = null;
                                                        } catch (Throwable th5) {
                                                            th2 = th5;
                                                            inputStream = null;
                                                            httpURLConnection3 = null;
                                                        }
                                                    }
                                                }).start();
                                            }
                                            i16 = i18;
                                        }
                                    }
                                    LinearLayout linearLayout38 = linearLayout18;
                                    if (i16 > 0) {
                                        i13 = 0;
                                    } else {
                                        i13 = 8;
                                    }
                                    linearLayout38.setVisibility(i13);
                                    LinearLayout linearLayout39 = linearLayout17;
                                    if (i16 > 0) {
                                        i14 = 0;
                                    } else {
                                        i14 = 8;
                                    }
                                    linearLayout39.setVisibility(i14);
                                    JSONObject jSONObjectOptJSONObject11 = jSONObject.optJSONObject("maintenance");
                                    if (jSONObjectOptJSONObject11 != null && jSONObjectOptJSONObject11.optBoolean("enabled", false)) {
                                        Dialog dialog = new Dialog(activity);
                                        dialog.requestWindowFeature(1);
                                        dialog.setCancelable(false);
                                        dialog.setCanceledOnTouchOutside(false);
                                        LinearLayout linearLayout40 = new LinearLayout(activity);
                                        linearLayout40.setOrientation(1);
                                        linearLayout40.setGravity(17);
                                        linearLayout40.setPadding((int) (22.0f * f), (int) (22.0f * f), (int) (22.0f * f), (int) (22.0f * f));
                                        int color14 = Color.parseColor(jSONObject2.optString("dialog", "#151E31"));
                                        Color.parseColor(jSONObject2.optString("dialog_alt", "#1C2941"));
                                        GradientDrawable gradientDrawable18 = new GradientDrawable();
                                        gradientDrawable18.setColor(color14);
                                        gradientDrawable18.setCornerRadius(23.0f * f);
                                        gradientDrawable18.setStroke((int) (1.0f * f), color7);
                                        linearLayout40.setBackground(gradientDrawable18);
                                        TextView textView49 = new TextView(activity);
                                        textView49.setText("!");
                                        textView49.setTextColor(color8);
                                        textView49.setTextSize(25.0f);
                                        textView49.setGravity(17);
                                        GradientDrawable gradientDrawable19 = new GradientDrawable();
                                        gradientDrawable19.setColor(color10);
                                        gradientDrawable19.setShape(1);
                                        textView49.setBackground(gradientDrawable19);
                                        linearLayout40.addView(textView49, new LinearLayout.LayoutParams((int) (58.0f * f), (int) (58.0f * f)));
                                        TextView textView50 = new TextView(activity);
                                        textView50.setText(jSONObjectOptJSONObject11.optString(MessageBundle.TITLE_ENTRY, "JATO ADB EM MANUTENÇÃO"));
                                        textView50.setTextColor(color8);
                                        textView50.setTextSize(19.0f);
                                        textView50.setGravity(17);
                                        textView50.setTypeface(Typeface.DEFAULT, 1);
                                        textView50.setPadding(0, (int) (15.0f * f), 0, 0);
                                        linearLayout40.addView(textView50);
                                        TextView textView51 = new TextView(activity);
                                        textView51.setText(jSONObjectOptJSONObject11.optString("message", "Estamos realizando uma atualização."));
                                        textView51.setTextColor(color9);
                                        textView51.setTextSize(12.0f);
                                        textView51.setGravity(17);
                                        textView51.setLineSpacing(0.0f, 1.15f);
                                        textView51.setPadding((int) (4.0f * f), (int) (9.0f * f), (int) (4.0f * f), (int) (17.0f * f));
                                        linearLayout40.addView(textView51);
                                        TextView textView52 = new TextView(activity);
                                        textView52.setText(jSONObjectOptJSONObject11.optString("button", "FECHAR APLICATIVO"));
                                        textView52.setTextColor(color8);
                                        textView52.setTextSize(12.0f);
                                        textView52.setGravity(17);
                                        textView52.setTypeface(Typeface.DEFAULT, 1);
                                        GradientDrawable gradientDrawable20 = new GradientDrawable();
                                        gradientDrawable20.setColor(color10);
                                        gradientDrawable20.setCornerRadius(12.0f * f);
                                        textView52.setBackground(gradientDrawable20);
                                        linearLayout40.addView(textView52, new LinearLayout.LayoutParams(-1, (int) (52.0f * f)));
                                        final boolean zOptBoolean2 = jSONObjectOptJSONObject11.optBoolean("close_app", true);
                                        final Activity activity3 = activity;
                                        textView52.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.19.1.3
                                            @Override // android.view.View.OnClickListener
                                            public void onClick(View view9) {
                                                if (Build.VERSION.SDK_INT >= 16) {
                                                    activity3.finishAffinity();
                                                } else {
                                                    activity3.finish();
                                                }
                                                if (zOptBoolean2) {
                                                    activity3.moveTaskToBack(true);
                                                }
                                            }
                                        });
                                        dialog.setContentView(linearLayout40);
                                        dialog.show();
                                        Window window = dialog.getWindow();
                                        if (window != null) {
                                            window.setBackgroundDrawable(new ColorDrawable(0));
                                            window.setDimAmount(0.92f);
                                            window.addFlags(2);
                                            WindowManager.LayoutParams layoutParams2 = new WindowManager.LayoutParams();
                                            layoutParams2.copyFrom(window.getAttributes());
                                            layoutParams2.width = (int) (DesbanidActivity.this.getResources().getDisplayMetrics().widthPixels * 0.9f);
                                            layoutParams2.height = -2;
                                            layoutParams2.gravity = 17;
                                            window.setAttributes(layoutParams2);
                                        }
                                        linearLayout40.setAlpha(0.0f);
                                        linearLayout40.setScaleX(0.95f);
                                        linearLayout40.setScaleY(0.95f);
                                        linearLayout40.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).setDuration(220L).start();
                                    }
                                } catch (Exception e) {
                                    Log.e("JATO_REMOTE", "Erro aplicando config: " + e.toString());
                                }
                            }
                        });
                        if (this.val$JATO_GAME_ICON_URL_REMOTE[0].length() > 0) {
                            DesbanidActivity desbanidActivity2 = DesbanidActivity.this;
                            final ProgressBar progressBar2 = this.val$gameRemoteProgress;
                            desbanidActivity2.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.19.2
                                @Override // java.lang.Runnable
                                public void run() {
                                    progressBar2.setVisibility(0);
                                }
                            });
                            InputStream inputStream = null;
                            try {
                                try {
                                    httpURLConnection = (HttpURLConnection) new URL(this.val$JATO_GAME_ICON_URL_REMOTE[0]).openConnection();
                                    try {
                                        httpURLConnection.setConnectTimeout(10000);
                                        httpURLConnection.setReadTimeout(15000);
                                        httpURLConnection.connect();
                                        inputStream = httpURLConnection.getInputStream();
                                        final Bitmap bitmapDecodeStream = BitmapFactory.decodeStream(inputStream);
                                        if (bitmapDecodeStream != null) {
                                            DesbanidActivity desbanidActivity3 = DesbanidActivity.this;
                                            final ProgressBar progressBar3 = this.val$gameRemoteProgress;
                                            final ImageView imageView7 = this.val$gameRemoteImage;
                                            desbanidActivity3.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.19.3
                                                @Override // java.lang.Runnable
                                                public void run() {
                                                    progressBar3.setVisibility(8);
                                                    imageView7.setImageBitmap(bitmapDecodeStream);
                                                    imageView7.setVisibility(0);
                                                    imageView7.setAlpha(0.0f);
                                                    imageView7.animate().alpha(1.0f).setDuration(230L).start();
                                                }
                                            });
                                        }
                                        if (inputStream != null) {
                                            try {
                                                inputStream.close();
                                            } catch (Exception e) {
                                            }
                                        }
                                        if (httpURLConnection != null) {
                                            httpURLConnection.disconnect();
                                        }
                                    } catch (Exception e2) {
                                        DesbanidActivity desbanidActivity4 = DesbanidActivity.this;
                                        final ProgressBar progressBar4 = this.val$gameRemoteProgress;
                                        desbanidActivity4.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.19.4
                                            @Override // java.lang.Runnable
                                            public void run() {
                                                progressBar4.setVisibility(8);
                                            }
                                        });
                                        if (inputStream != null) {
                                            try {
                                                inputStream.close();
                                            } catch (Exception e3) {
                                            }
                                        }
                                        if (httpURLConnection != null) {
                                            httpURLConnection.disconnect();
                                        }
                                    }
                                } catch (Throwable th2) {
                                    th = th2;
                                    r5 = desbanidActivity2;
                                    if (0 != 0) {
                                        try {
                                            inputStream.close();
                                        } catch (Exception e4) {
                                        }
                                    }
                                    if (r5 != 0) {
                                        r5.disconnect();
                                        throw th;
                                    }
                                    throw th;
                                }
                            } catch (Exception e5) {
                                httpURLConnection = null;
                            } catch (Throwable th3) {
                                th = th3;
                                r5 = 0;
                                if (0 != 0) {
                                    inputStream.close();
                                }
                                if (r5 != 0) {
                                    r5.disconnect();
                                    throw th;
                                }
                                throw th;
                            }
                        }
                        if (bufferedReader != null) {
                            try {
                                bufferedReader.close();
                            } catch (Exception e6) {
                            }
                        }
                        if (httpURLConnection2 != null) {
                            httpURLConnection2.disconnect();
                        }
                    } catch (Exception e7) {
                        e = e7;
                        bufferedReader2 = bufferedReader;
                        try {
                            Log.e("JATO_REMOTE", "Falha config remota: " + e.toString());
                            this.val$JATO_CONFIG_READY.countDown();
                            DesbanidActivity desbanidActivity5 = DesbanidActivity.this;
                            final C1JatoIconLoader c1JatoIconLoader2 = this.val$JATO_ICON_LOADER;
                            final String[] strArr9 = this.val$JATO_ICON_URL_REMOTE;
                            final ImageView imageView8 = this.val$heroLogo;
                            final TextView textView42 = this.val$heroFallback;
                            final ImageView imageView9 = this.val$drawerOnlineIcon;
                            final TextView textView43 = this.val$drawerIconFallback;
                            desbanidActivity5.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.19.5
                                @Override // java.lang.Runnable
                                public void run() {
                                    c1JatoIconLoader2.load(strArr9[0], imageView8, textView42);
                                    c1JatoIconLoader2.load(strArr9[0], imageView9, textView43);
                                }
                            });
                            if (bufferedReader2 != null) {
                                try {
                                    bufferedReader2.close();
                                } catch (Exception e8) {
                                }
                            }
                            if (httpURLConnection2 != null) {
                                httpURLConnection2.disconnect();
                            }
                        } catch (Throwable th4) {
                            th = th4;
                            bufferedReader = bufferedReader2;
                            if (bufferedReader != null) {
                                try {
                                    bufferedReader.close();
                                } catch (Exception e9) {
                                }
                            }
                            if (httpURLConnection2 != null) {
                                httpURLConnection2.disconnect();
                                throw th;
                            }
                            throw th;
                        }
                    }
                } catch (Throwable th5) {
                    th = th5;
                    if (bufferedReader != null) {
                        bufferedReader.close();
                    }
                    if (httpURLConnection2 != null) {
                        httpURLConnection2.disconnect();
                        throw th;
                    }
                    throw th;
                }
            } catch (Exception e10) {
                e = e10;
                bufferedReader2 = null;
            } catch (Throwable th6) {
                th = th6;
                bufferedReader = null;
            }
        }
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.DesbanidActivity$23, reason: invalid class name */
    class AnonymousClass23 implements View.OnClickListener {
        private final /* synthetic */ Activity val$A;
        private final /* synthetic */ float val$D;
        private final /* synthetic */ int val$GREEN;
        private final /* synthetic */ String[] val$JATO_API_SESSION_TOKEN;
        private final /* synthetic */ boolean[] val$JATO_DEVICE_FULL_ALLOWED;
        private final /* synthetic */ String[] val$JATO_DEVICE_LANGUAGE_CODE;
        private final /* synthetic */ String val$JATO_DEVICE_TOKEN;
        private final /* synthetic */ long[] val$JATO_KEY_EXPIRES_AT_MS;
        private final /* synthetic */ SharedPreferences val$JATO_KEY_SESSION;
        private final /* synthetic */ JSONObject[] val$JATO_REMOTE_CONFIG;
        private final /* synthetic */ String[] val$JATO_VERIFIER_API_REMOTE;
        private final /* synthetic */ String[] val$JATO_VERIFIER_FALLBACK_API_REMOTE;
        private final /* synthetic */ View.OnClickListener val$OPEN_DESBAN_DIALOG;
        private final /* synthetic */ int val$RED;
        private final /* synthetic */ int val$SUB;
        private final /* synthetic */ int val$WHITE;
        private final /* synthetic */ boolean[] val$blackTheme;
        private final /* synthetic */ Runnable val$disableVerifierSwitch;
        private final /* synthetic */ boolean[] val$verifierKeyAccepted;
        private final /* synthetic */ boolean[] val$verifierSwitchState;

        AnonymousClass23(JSONObject[] jSONObjectArr, Activity activity, boolean[] zArr, boolean[] zArr2, long[] jArr, String[] strArr, SharedPreferences sharedPreferences, Runnable runnable, boolean[] zArr3, float f, int i, int i2, int i3, boolean[] zArr4, String[] strArr2, String[] strArr3, String str, String[] strArr4, View.OnClickListener onClickListener, int i4) {
            this.val$JATO_REMOTE_CONFIG = jSONObjectArr;
            this.val$A = activity;
            this.val$verifierSwitchState = zArr;
            this.val$verifierKeyAccepted = zArr2;
            this.val$JATO_KEY_EXPIRES_AT_MS = jArr;
            this.val$JATO_API_SESSION_TOKEN = strArr;
            this.val$JATO_KEY_SESSION = sharedPreferences;
            this.val$disableVerifierSwitch = runnable;
            this.val$blackTheme = zArr3;
            this.val$D = f;
            this.val$SUB = i;
            this.val$WHITE = i2;
            this.val$RED = i3;
            this.val$JATO_DEVICE_FULL_ALLOWED = zArr4;
            this.val$JATO_VERIFIER_FALLBACK_API_REMOTE = strArr2;
            this.val$JATO_VERIFIER_API_REMOTE = strArr3;
            this.val$JATO_DEVICE_TOKEN = str;
            this.val$JATO_DEVICE_LANGUAGE_CODE = strArr4;
            this.val$OPEN_DESBAN_DIALOG = onClickListener;
            this.val$GREEN = i4;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            JSONObject jSONObjectOptJSONObject;
            String strOptString;
            String strOptString2;
            String strOptString3;
            String strOptString4;
            String strOptString5;
            String strOptString6;
            String strOptString7;
            String strOptString8;
            final JSONObject jSONObject;
            int[] iArr;
            int color;
            JSONObject jSONObjectOptJSONObject2;
            boolean zOptBoolean = true;
            try {
                if (this.val$JATO_REMOTE_CONFIG[0] != null) {
                    JSONObject jSONObjectOptJSONObject3 = this.val$JATO_REMOTE_CONFIG[0].optJSONObject("features");
                    if (jSONObjectOptJSONObject3 != null) {
                        jSONObjectOptJSONObject2 = jSONObjectOptJSONObject3.optJSONObject("verifier");
                    } else {
                        jSONObjectOptJSONObject2 = null;
                    }
                    if (jSONObjectOptJSONObject2 != null) {
                        zOptBoolean = jSONObjectOptJSONObject2.optBoolean("enabled", true);
                    }
                }
            } catch (Exception e) {
            }
            if (!zOptBoolean) {
                Toast.makeText(this.val$A, "Verificador temporariamente bloqueado.", 0).show();
                return;
            }
            if (!this.val$verifierSwitchState[0] || !this.val$verifierKeyAccepted[0] || this.val$JATO_KEY_EXPIRES_AT_MS[0] <= System.currentTimeMillis() || this.val$JATO_API_SESSION_TOKEN[0] == null || !this.val$JATO_API_SESSION_TOKEN[0].matches("[a-fA-F0-9]{64}")) {
                if (this.val$JATO_KEY_EXPIRES_AT_MS[0] > 0 && this.val$JATO_KEY_EXPIRES_AT_MS[0] <= System.currentTimeMillis()) {
                    this.val$verifierKeyAccepted[0] = false;
                    this.val$JATO_KEY_EXPIRES_AT_MS[0] = 0;
                    this.val$JATO_API_SESSION_TOKEN[0] = "";
                    this.val$JATO_KEY_SESSION.edit().clear().apply();
                    this.val$disableVerifierSwitch.run();
                }
                if (this.val$JATO_API_SESSION_TOKEN[0] == null || !this.val$JATO_API_SESSION_TOKEN[0].matches("[a-fA-F0-9]{64}")) {
                    this.val$verifierKeyAccepted[0] = false;
                    this.val$JATO_API_SESSION_TOKEN[0] = "";
                    this.val$JATO_KEY_SESSION.edit().clear().apply();
                    this.val$disableVerifierSwitch.run();
                }
                Toast.makeText(this.val$A, "Ative o Verificador com uma Key válida de 1 hora.", 0).show();
                return;
            }
            try {
                if (this.val$JATO_REMOTE_CONFIG[0] == null) {
                    jSONObjectOptJSONObject = null;
                } else {
                    jSONObjectOptJSONObject = this.val$JATO_REMOTE_CONFIG[0].optJSONObject("theme");
                }
            } catch (Exception e2) {
            }
            if (jSONObjectOptJSONObject != null) {
                strOptString = jSONObjectOptJSONObject.optString(this.val$blackTheme[0] ? "alt_dialog" : "dialog", this.val$blackTheme[0] ? "#171C24" : "#151E31");
            } else {
                strOptString = this.val$blackTheme[0] ? "#171C24" : "#151E31";
            }
            Color.parseColor(strOptString);
            if (jSONObjectOptJSONObject != null) {
                strOptString2 = jSONObjectOptJSONObject.optString(this.val$blackTheme[0] ? "alt_dialog_alt" : "dialog_alt", this.val$blackTheme[0] ? "#20262F" : "#1C2941");
            } else {
                strOptString2 = this.val$blackTheme[0] ? "#20262F" : "#1C2941";
            }
            int color2 = Color.parseColor(strOptString2);
            if (jSONObjectOptJSONObject != null) {
                strOptString3 = jSONObjectOptJSONObject.optString(this.val$blackTheme[0] ? "alt_input" : "input", this.val$blackTheme[0] ? "#0F1217" : "#101827");
            } else {
                strOptString3 = this.val$blackTheme[0] ? "#0F1217" : "#101827";
            }
            int color3 = Color.parseColor(strOptString3);
            if (jSONObjectOptJSONObject != null) {
                strOptString4 = jSONObjectOptJSONObject.optString(this.val$blackTheme[0] ? "alt_line" : "line", this.val$blackTheme[0] ? "#343B46" : "#2A3A52");
            } else {
                strOptString4 = this.val$blackTheme[0] ? "#343B46" : "#2A3A52";
            }
            int color4 = Color.parseColor(strOptString4);
            if (jSONObjectOptJSONObject != null) {
                strOptString5 = jSONObjectOptJSONObject.optString("accent", "#FF1E36");
            } else {
                strOptString5 = "#FF1E36";
            }
            final int color5 = Color.parseColor(strOptString5);
            if (jSONObjectOptJSONObject != null) {
                strOptString6 = jSONObjectOptJSONObject.optString("success", "#28D17C");
            } else {
                strOptString6 = "#28D17C";
            }
            final int color6 = Color.parseColor(strOptString6);
            if (jSONObjectOptJSONObject != null) {
                strOptString7 = jSONObjectOptJSONObject.optString(TextBundle.TEXT_ENTRY, "#F7F8FC");
            } else {
                strOptString7 = "#F7F8FC";
            }
            int color7 = Color.parseColor(strOptString7);
            if (jSONObjectOptJSONObject != null) {
                strOptString8 = jSONObjectOptJSONObject.optString("muted", "#95A1B8");
            } else {
                strOptString8 = "#95A1B8";
            }
            int color8 = Color.parseColor(strOptString8);
            if (this.val$JATO_REMOTE_CONFIG[0] != null && this.val$JATO_REMOTE_CONFIG[0].optJSONObject("texts") != null) {
                jSONObject = this.val$JATO_REMOTE_CONFIG[0].optJSONObject("texts");
            } else {
                jSONObject = new JSONObject();
            }
            final Dialog dialog = new Dialog(this.val$A);
            dialog.requestWindowFeature(1);
            dialog.setCancelable(true);
            dialog.setCanceledOnTouchOutside(true);
            LinearLayout linearLayout = new LinearLayout(this.val$A);
            linearLayout.setOrientation(1);
            linearLayout.setPadding((int) (20.0f * this.val$D), (int) (20.0f * this.val$D), (int) (20.0f * this.val$D), (int) (20.0f * this.val$D));
            GradientDrawable.Orientation orientation = GradientDrawable.Orientation.TL_BR;
            if (this.val$blackTheme[0]) {
                iArr = new int[]{Color.parseColor("#1F252E"), Color.parseColor("#12161C")};
            } else {
                iArr = new int[]{Color.parseColor("#1B2942"), Color.parseColor("#111A2C")};
            }
            GradientDrawable gradientDrawable = new GradientDrawable(orientation, iArr);
            gradientDrawable.setCornerRadius(24.0f * this.val$D);
            gradientDrawable.setStroke((int) (1.0f * this.val$D), color4);
            linearLayout.setBackground(gradientDrawable);
            if (Build.VERSION.SDK_INT >= 21) {
                linearLayout.setElevation(16.0f * this.val$D);
            }
            LinearLayout linearLayout2 = new LinearLayout(this.val$A);
            linearLayout2.setOrientation(0);
            linearLayout2.setGravity(16);
            linearLayout.addView(linearLayout2);
            FrameLayout frameLayout = new FrameLayout(this.val$A);
            GradientDrawable gradientDrawable2 = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{Color.parseColor("#FF3048"), Color.parseColor("#C80C22")});
            gradientDrawable2.setCornerRadius(15.0f * this.val$D);
            frameLayout.setBackground(gradientDrawable2);
            linearLayout2.addView(frameLayout, new LinearLayout.LayoutParams((int) (50.0f * this.val$D), (int) (50.0f * this.val$D)));
            Activity activity = this.val$A;
            final int i = this.val$WHITE;
            final float f = this.val$D;
            frameLayout.addView(new View(activity) { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.23.1
                final Paint p = new Paint(1);

                @Override // android.view.View
                protected void onDraw(Canvas canvas) {
                    super.onDraw(canvas);
                    float width = getWidth() / 2.0f;
                    float height = getHeight() / 2.0f;
                    this.p.setColor(i);
                    this.p.setStyle(Paint.Style.STROKE);
                    this.p.setStrokeWidth(2.8f * f);
                    this.p.setStrokeCap(Paint.Cap.ROUND);
                    canvas.drawCircle(width, height - (7.0f * f), 6.0f * f, this.p);
                    canvas.drawArc(new RectF(width - (f * 12.0f), (f * 2.0f) + height, width + (f * 12.0f), height + (19.0f * f)), 190.0f, 160.0f, false, this.p);
                }
            }, new FrameLayout.LayoutParams(-1, -1));
            LinearLayout linearLayout3 = new LinearLayout(this.val$A);
            linearLayout3.setOrientation(1);
            linearLayout3.setPadding((int) (12.0f * this.val$D), 0, 0, 0);
            linearLayout2.addView(linearLayout3, new LinearLayout.LayoutParams(0, -2, 1.0f));
            TextView textView = new TextView(this.val$A);
            textView.setText(jSONObject.optString("dialog_title", "Consultar Conta BR"));
            textView.setTextColor(color7);
            textView.setTextSize(19.0f);
            textView.setTypeface(Typeface.DEFAULT, 1);
            linearLayout3.addView(textView);
            TextView textView2 = new TextView(this.val$A);
            textView2.setText(jSONObject.optString("dialog_status", "●  JATO ADB • VERIFICADOR ONLINE"));
            textView2.setTextColor(color6);
            textView2.setTextSize(9.0f);
            textView2.setTypeface(Typeface.DEFAULT, 1);
            textView2.setPadding(0, (int) (4.0f * this.val$D), 0, 0);
            linearLayout3.addView(textView2);
            TextView textView3 = new TextView(this.val$A);
            textView3.setText("×");
            textView3.setTextColor(this.val$SUB);
            textView3.setTextSize(25.0f);
            textView3.setGravity(17);
            GradientDrawable gradientDrawable3 = new GradientDrawable();
            gradientDrawable3.setColor(color2);
            gradientDrawable3.setCornerRadius(12.0f * this.val$D);
            gradientDrawable3.setStroke((int) (1.0f * this.val$D), color4);
            textView3.setBackground(gradientDrawable3);
            linearLayout2.addView(textView3, new LinearLayout.LayoutParams((int) (42.0f * this.val$D), (int) (42.0f * this.val$D)));
            LinearLayout linearLayout4 = new LinearLayout(this.val$A);
            linearLayout4.setOrientation(1);
            linearLayout4.setPadding((int) (14.0f * this.val$D), (int) (12.0f * this.val$D), (int) (14.0f * this.val$D), (int) (12.0f * this.val$D));
            GradientDrawable gradientDrawable4 = new GradientDrawable();
            gradientDrawable4.setColor(color2);
            gradientDrawable4.setCornerRadius(14.0f * this.val$D);
            gradientDrawable4.setStroke((int) (1.0f * this.val$D), color4);
            linearLayout4.setBackground(gradientDrawable4);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.setMargins(0, (int) (17.0f * this.val$D), 0, (int) (12.0f * this.val$D));
            linearLayout.addView(linearLayout4, layoutParams);
            TextView textView4 = new TextView(this.val$A);
            textView4.setText(jSONObject.optString("dialog_intro", "Digite o ID do jogador para verificar o status da conta. O servidor é identificado automaticamente."));
            textView4.setTextColor(color8);
            textView4.setTextSize(12.0f);
            textView4.setLineSpacing(0.0f, 1.12f);
            linearLayout4.addView(textView4);
            LinearLayout linearLayout5 = new LinearLayout(this.val$A);
            linearLayout5.setOrientation(0);
            linearLayout5.setGravity(16);
            linearLayout5.setPadding((int) (8.0f * this.val$D), (int) (5.0f * this.val$D), (int) (10.0f * this.val$D), (int) (5.0f * this.val$D));
            GradientDrawable gradientDrawable5 = new GradientDrawable();
            gradientDrawable5.setColor(color3);
            gradientDrawable5.setCornerRadius(14.0f * this.val$D);
            gradientDrawable5.setStroke((int) (1.0f * this.val$D), color4);
            linearLayout5.setBackground(gradientDrawable5);
            linearLayout.addView(linearLayout5, new LinearLayout.LayoutParams(-1, (int) (60.0f * this.val$D)));
            TextView textView5 = new TextView(this.val$A);
            textView5.setText("ID");
            textView5.setTextColor(this.val$WHITE);
            textView5.setTextSize(11.0f);
            textView5.setGravity(17);
            textView5.setTypeface(Typeface.DEFAULT, 1);
            GradientDrawable gradientDrawable6 = new GradientDrawable();
            if (this.val$blackTheme[0]) {
                color = Color.parseColor("#272D36");
            } else {
                color = Color.parseColor("#263754");
            }
            gradientDrawable6.setColor(color);
            gradientDrawable6.setCornerRadius(10.0f * this.val$D);
            textView5.setBackground(gradientDrawable6);
            linearLayout5.addView(textView5, new LinearLayout.LayoutParams((int) (42.0f * this.val$D), (int) (42.0f * this.val$D)));
            final EditText editText = new EditText(this.val$A);
            editText.setHint(jSONObject.optString("dialog_input_hint", "Digite o ID da conta BR"));
            editText.setHintTextColor(Color.parseColor("#71809A"));
            editText.setTextColor(color7);
            editText.setTextSize(15.0f);
            editText.setSingleLine(true);
            editText.setInputType(2);
            editText.setPadding((int) (12.0f * this.val$D), 0, 0, 0);
            editText.setBackgroundColor(0);
            linearLayout5.addView(editText, new LinearLayout.LayoutParams(0, -1, 1.0f));
            final TextView textView6 = new TextView(this.val$A);
            textView6.setText(jSONObject.optString("dialog_button", "BUSCAR CONTA"));
            textView6.setTextColor(color7);
            textView6.setTextSize(13.0f);
            textView6.setGravity(17);
            textView6.setTypeface(Typeface.DEFAULT, 1);
            GradientDrawable gradientDrawable7 = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{color5, color5});
            gradientDrawable7.setCornerRadius(14.0f * this.val$D);
            textView6.setBackground(gradientDrawable7);
            if (Build.VERSION.SDK_INT >= 21) {
                textView6.setElevation(3.0f * this.val$D);
            }
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, (int) (54.0f * this.val$D));
            layoutParams2.setMargins(0, (int) (11.0f * this.val$D), 0, 0);
            linearLayout.addView(textView6, layoutParams2);
            final LinearLayout linearLayout6 = new LinearLayout(this.val$A);
            linearLayout6.setOrientation(1);
            linearLayout6.setGravity(17);
            linearLayout6.setPadding((int) (14.0f * this.val$D), (int) (17.0f * this.val$D), (int) (14.0f * this.val$D), (int) (17.0f * this.val$D));
            linearLayout6.setVisibility(8);
            GradientDrawable gradientDrawable8 = new GradientDrawable();
            gradientDrawable8.setColor(color2);
            gradientDrawable8.setCornerRadius(16.0f * this.val$D);
            gradientDrawable8.setStroke((int) (1.0f * this.val$D), color4);
            linearLayout6.setBackground(gradientDrawable8);
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams3.setMargins(0, (int) (13.0f * this.val$D), 0, 0);
            linearLayout.addView(linearLayout6, layoutParams3);
            FrameLayout frameLayout2 = new FrameLayout(this.val$A);
            linearLayout6.addView(frameLayout2, new LinearLayout.LayoutParams((int) (84.0f * this.val$D), (int) (84.0f * this.val$D)));
            View view2 = new View(this.val$A);
            GradientDrawable gradientDrawable9 = new GradientDrawable();
            gradientDrawable9.setColor(0);
            gradientDrawable9.setShape(1);
            gradientDrawable9.setStroke((int) (2.0f * this.val$D), color4);
            view2.setBackground(gradientDrawable9);
            FrameLayout.LayoutParams layoutParams4 = new FrameLayout.LayoutParams((int) (70.0f * this.val$D), (int) (70.0f * this.val$D));
            layoutParams4.gravity = 17;
            frameLayout2.addView(view2, layoutParams4);
            Activity activity2 = this.val$A;
            final float f2 = this.val$D;
            final int i2 = this.val$RED;
            View view3 = new View(activity2) { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.23.2
                final Paint p = new Paint(1);

                @Override // android.view.View
                protected void onDraw(Canvas canvas) {
                    super.onDraw(canvas);
                    float f3 = 3.3f * f2;
                    this.p.setStyle(Paint.Style.STROKE);
                    this.p.setStrokeWidth(f3);
                    this.p.setStrokeCap(Paint.Cap.ROUND);
                    this.p.setColor(i2);
                    float f4 = f3 + (2.0f * f2);
                    canvas.drawArc(new RectF(f4, f4, getWidth() - f4, getHeight() - f4), -65.0f, 230.0f, false, this.p);
                }
            };
            FrameLayout.LayoutParams layoutParams5 = new FrameLayout.LayoutParams((int) (77.0f * this.val$D), (int) (77.0f * this.val$D));
            layoutParams5.gravity = 17;
            frameLayout2.addView(view3, layoutParams5);
            View view4 = new View(this.val$A);
            GradientDrawable gradientDrawable10 = new GradientDrawable();
            gradientDrawable10.setColor(this.val$RED);
            gradientDrawable10.setShape(1);
            view4.setBackground(gradientDrawable10);
            FrameLayout.LayoutParams layoutParams6 = new FrameLayout.LayoutParams((int) (10.0f * this.val$D), (int) (10.0f * this.val$D));
            layoutParams6.gravity = 17;
            frameLayout2.addView(view4, layoutParams6);
            View view5 = new View(this.val$A);
            GradientDrawable gradientDrawable11 = new GradientDrawable();
            gradientDrawable11.setColor(Color.parseColor("#66FF1E36"));
            gradientDrawable11.setCornerRadius(2.0f * this.val$D);
            view5.setBackground(gradientDrawable11);
            FrameLayout.LayoutParams layoutParams7 = new FrameLayout.LayoutParams((int) (42.0f * this.val$D), (int) (2.0f * this.val$D));
            layoutParams7.gravity = 17;
            frameLayout2.addView(view5, layoutParams7);
            TextView textView7 = new TextView(this.val$A);
            textView7.setText(jSONObject.optString("dialog_loading_title", "BUSCANDO CONTA"));
            textView7.setTextColor(color7);
            textView7.setTextSize(12.0f);
            textView7.setGravity(17);
            textView7.setTypeface(Typeface.DEFAULT, 1);
            textView7.setPadding(0, (int) (9.0f * this.val$D), 0, 0);
            linearLayout6.addView(textView7);
            TextView textView8 = new TextView(this.val$A);
            textView8.setText(jSONObject.optString("dialog_loading_subtitle", "Consultando ID no servidor..."));
            textView8.setTextColor(color8);
            textView8.setTextSize(10.0f);
            textView8.setGravity(17);
            textView8.setPadding(0, (int) (4.0f * this.val$D), 0, 0);
            linearLayout6.addView(textView8);
            final ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(view3, Key.ROTATION, 0.0f, 360.0f);
            objectAnimatorOfFloat.setDuration(780L);
            objectAnimatorOfFloat.setRepeatCount(-1);
            objectAnimatorOfFloat.setInterpolator(new LinearInterpolator());
            final ObjectAnimator objectAnimatorOfFloat2 = ObjectAnimator.ofFloat(view4, "scaleX", 0.65f, 1.55f, 0.65f);
            objectAnimatorOfFloat2.setDuration(880L);
            objectAnimatorOfFloat2.setRepeatCount(-1);
            final ObjectAnimator objectAnimatorOfFloat3 = ObjectAnimator.ofFloat(view4, "scaleY", 0.65f, 1.55f, 0.65f);
            objectAnimatorOfFloat3.setDuration(880L);
            objectAnimatorOfFloat3.setRepeatCount(-1);
            final ObjectAnimator objectAnimatorOfFloat4 = ObjectAnimator.ofFloat(view5, "translationY", (-18.0f) * this.val$D, 18.0f * this.val$D, (-18.0f) * this.val$D);
            objectAnimatorOfFloat4.setDuration(1120L);
            objectAnimatorOfFloat4.setRepeatCount(-1);
            final LinearLayout linearLayout7 = new LinearLayout(this.val$A);
            linearLayout7.setOrientation(1);
            linearLayout7.setGravity(17);
            linearLayout7.setPadding((int) (14.0f * this.val$D), (int) (16.0f * this.val$D), (int) (14.0f * this.val$D), (int) (16.0f * this.val$D));
            linearLayout7.setVisibility(8);
            LinearLayout.LayoutParams layoutParams8 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams8.setMargins(0, (int) (13.0f * this.val$D), 0, 0);
            linearLayout.addView(linearLayout7, layoutParams8);
            FrameLayout frameLayout3 = new FrameLayout(this.val$A);
            linearLayout7.addView(frameLayout3, new LinearLayout.LayoutParams((int) (58.0f * this.val$D), (int) (58.0f * this.val$D)));
            final TextView textView9 = new TextView(this.val$A);
            textView9.setText("!");
            textView9.setTextSize(22.0f);
            textView9.setGravity(17);
            textView9.setTypeface(Typeface.DEFAULT, 1);
            frameLayout3.addView(textView9, new FrameLayout.LayoutParams(-1, -1));
            Activity activity3 = this.val$A;
            final int i3 = this.val$GREEN;
            final float f3 = this.val$D;
            final View view6 = new View(activity3) { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.23.3
                final Paint p = new Paint(1);

                @Override // android.view.View
                protected void onDraw(Canvas canvas) {
                    super.onDraw(canvas);
                    float width = getWidth() / 2.0f;
                    float height = getHeight() / 2.0f;
                    this.p.setColor(i3);
                    this.p.setStyle(Paint.Style.STROKE);
                    this.p.setStrokeWidth(2.8f * f3);
                    this.p.setStrokeCap(Paint.Cap.ROUND);
                    canvas.drawCircle(width, height, 22.0f * f3, this.p);
                    this.p.setStyle(Paint.Style.FILL);
                    canvas.drawCircle(width - (f3 * 7.0f), height - (f3 * 5.0f), f3 * 2.2f, this.p);
                    canvas.drawCircle((f3 * 7.0f) + width, height - (f3 * 5.0f), f3 * 2.2f, this.p);
                    this.p.setStyle(Paint.Style.STROKE);
                    canvas.drawArc(new RectF(width - (f3 * 10.0f), height - (1.0f * f3), width + (f3 * 10.0f), height + (13.0f * f3)), 15.0f, 150.0f, false, this.p);
                }
            };
            view6.setVisibility(8);
            frameLayout3.addView(view6, new FrameLayout.LayoutParams(-1, -1));
            final TextView textView10 = new TextView(this.val$A);
            textView10.setTextColor(this.val$WHITE);
            textView10.setTextSize(15.0f);
            textView10.setGravity(17);
            textView10.setTypeface(Typeface.DEFAULT, 1);
            textView10.setPadding(0, (int) (7.0f * this.val$D), 0, 0);
            linearLayout7.addView(textView10);
            final TextView textView11 = new TextView(this.val$A);
            textView11.setTextColor(color8);
            textView11.setTextSize(11.0f);
            textView11.setGravity(17);
            textView11.setLineSpacing(0.0f, 1.1f);
            textView11.setPadding((int) (8.0f * this.val$D), (int) (5.0f * this.val$D), (int) (8.0f * this.val$D), 0);
            linearLayout7.addView(textView11);
            final TextView textView12 = new TextView(this.val$A);
            textView12.setText(jSONObject.optString("details_button", "Detalhes"));
            textView12.setTextColor(this.val$WHITE);
            textView12.setTextSize(12.0f);
            textView12.setGravity(17);
            textView12.setTypeface(Typeface.DEFAULT, 1);
            GradientDrawable gradientDrawable12 = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{Color.parseColor("#FF3048"), Color.parseColor("#C80C22")});
            gradientDrawable12.setCornerRadius(11.0f * this.val$D);
            textView12.setBackground(gradientDrawable12);
            textView12.setVisibility(8);
            LinearLayout.LayoutParams layoutParams9 = new LinearLayout.LayoutParams((int) (150.0f * this.val$D), (int) (44.0f * this.val$D));
            layoutParams9.setMargins(0, (int) (13.0f * this.val$D), 0, 0);
            linearLayout7.addView(textView12, layoutParams9);
            final JSONObject[] jSONObjectArr = new JSONObject[1];
            textView12.setOnClickListener(new AnonymousClass4(jSONObjectArr, objectAnimatorOfFloat, objectAnimatorOfFloat2, objectAnimatorOfFloat3, objectAnimatorOfFloat4, dialog, this.val$A, this.val$D, this.val$OPEN_DESBAN_DIALOG, textView12, new ConcurrentHashMap(), new ConcurrentHashMap()));
            textView3.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.23.5
                @Override // android.view.View.OnClickListener
                public void onClick(View view7) {
                    try {
                        objectAnimatorOfFloat.cancel();
                        objectAnimatorOfFloat2.cancel();
                        objectAnimatorOfFloat3.cancel();
                        objectAnimatorOfFloat4.cancel();
                    } catch (Exception e3) {
                    }
                    dialog.dismiss();
                }
            });
            final String[] strArr = this.val$JATO_API_SESSION_TOKEN;
            final Activity activity4 = this.val$A;
            final float f4 = this.val$D;
            final boolean[] zArr = this.val$JATO_DEVICE_FULL_ALLOWED;
            final String[] strArr2 = this.val$JATO_VERIFIER_FALLBACK_API_REMOTE;
            final String[] strArr3 = this.val$JATO_VERIFIER_API_REMOTE;
            final String str = this.val$JATO_DEVICE_TOKEN;
            final String[] strArr4 = this.val$JATO_DEVICE_LANGUAGE_CODE;
            final long[] jArr = this.val$JATO_KEY_EXPIRES_AT_MS;
            final boolean[] zArr2 = this.val$verifierKeyAccepted;
            final SharedPreferences sharedPreferences = this.val$JATO_KEY_SESSION;
            final Runnable runnable = this.val$disableVerifierSwitch;
            textView6.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.23.6
                @Override // android.view.View.OnClickListener
                public void onClick(View view7) {
                    final String strTrim = editText.getText().toString().trim();
                    if (!strTrim.matches("\\d{5,15}")) {
                        editText.setError("Digite um ID válido");
                        editText.requestFocus();
                        return;
                    }
                    if (strArr[0] == null || !strArr[0].matches("[a-fA-F0-9]{64}")) {
                        Toast.makeText(activity4, "Ative novamente o Verificador com sua Key.", 0).show();
                        return;
                    }
                    jSONObjectArr[0] = null;
                    try {
                        ((InputMethodManager) DesbanidActivity.this.getSystemService("input_method")).hideSoftInputFromWindow(editText.getWindowToken(), 0);
                    } catch (Exception e3) {
                    }
                    editText.setEnabled(false);
                    textView6.setEnabled(false);
                    textView6.setAlpha(0.48f);
                    textView6.setText("VERIFICANDO...");
                    linearLayout7.setVisibility(8);
                    view6.setVisibility(8);
                    textView9.setVisibility(0);
                    textView12.setVisibility(8);
                    linearLayout6.setVisibility(0);
                    linearLayout6.setAlpha(0.0f);
                    linearLayout6.setTranslationY(8.0f * f4);
                    linearLayout6.animate().alpha(1.0f).translationY(0.0f).setDuration(200L).start();
                    objectAnimatorOfFloat.start();
                    objectAnimatorOfFloat2.start();
                    objectAnimatorOfFloat3.start();
                    objectAnimatorOfFloat4.start();
                    final boolean[] zArr3 = zArr;
                    final String[] strArr5 = strArr2;
                    final String[] strArr6 = strArr3;
                    final String str2 = str;
                    final String[] strArr7 = strArr;
                    final String[] strArr8 = strArr4;
                    final ObjectAnimator objectAnimator = objectAnimatorOfFloat;
                    final ObjectAnimator objectAnimator2 = objectAnimatorOfFloat2;
                    final ObjectAnimator objectAnimator3 = objectAnimatorOfFloat3;
                    final ObjectAnimator objectAnimator4 = objectAnimatorOfFloat4;
                    final LinearLayout linearLayout8 = linearLayout6;
                    final EditText editText2 = editText;
                    final TextView textView13 = textView6;
                    final JSONObject[] jSONObjectArr2 = jSONObjectArr;
                    final TextView textView14 = textView12;
                    final View view8 = view6;
                    final TextView textView15 = textView9;
                    final float f5 = f4;
                    final int i4 = color5;
                    final LinearLayout linearLayout9 = linearLayout7;
                    final TextView textView16 = textView10;
                    final JSONObject jSONObject2 = jSONObject;
                    final TextView textView17 = textView11;
                    final long[] jArr2 = jArr;
                    final boolean[] zArr4 = zArr2;
                    final SharedPreferences sharedPreferences2 = sharedPreferences;
                    final Runnable runnable2 = runnable;
                    final Dialog dialog2 = dialog;
                    final Activity activity5 = activity4;
                    final int i5 = color6;
                    new Thread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.23.6.1
                        /* JADX WARN: Code duplicated, block: B:111:0x0424 A[Catch: Exception -> 0x0428, all -> 0x04b9, TRY_ENTER, TryCatch #17 {Exception -> 0x0428, blocks: (B:3:0x0002, B:97:0x0401, B:167:0x0514, B:21:0x00b6, B:111:0x0424, B:112:0x0427), top: B:241:0x0002 }] */
                        /* JADX WARN: Code duplicated, block: B:119:0x049a  */
                        /* JADX WARN: Code duplicated, block: B:169:0x0519  */
                        /* JADX WARN: Code duplicated, block: B:223:0x0596  */
                        /* JADX WARN: Code duplicated, block: B:227:0x0495 A[EXC_TOP_SPLITTER, SYNTHETIC] */
                        /* JADX WARN: Code duplicated, block: B:231:0x0387 A[EXC_TOP_SPLITTER, SYNTHETIC] */
                        /* JADX WARN: Code duplicated, block: B:234:0x041f A[EXC_TOP_SPLITTER, SYNTHETIC] */
                        /* JADX WARN: Code duplicated, block: B:265:0x0297 A[EXC_TOP_SPLITTER, SYNTHETIC] */
                        /* JADX WARN: Code duplicated, block: B:272:? A[RETURN, SYNTHETIC] */
                        /* JADX WARN: Code duplicated, block: B:273:? A[RETURN, SYNTHETIC] */
                        /* JADX WARN: Code duplicated, block: B:275:? A[Catch: Exception -> 0x0428, all -> 0x04b9, SYNTHETIC, TRY_LEAVE, TryCatch #17 {Exception -> 0x0428, blocks: (B:3:0x0002, B:97:0x0401, B:167:0x0514, B:21:0x00b6, B:111:0x0424, B:112:0x0427), top: B:241:0x0002 }] */
                        /* JADX WARN: Code duplicated, block: B:77:0x038c  */
                        /* JADX WARN: Multi-variable type inference failed */
                        /* JADX WARN: Type inference failed for: r10v0 */
                        /* JADX WARN: Type inference failed for: r10v1, types: [java.net.HttpURLConnection] */
                        /* JADX WARN: Type inference failed for: r10v2 */
                        /* JADX WARN: Type inference failed for: r10v4 */
                        /* JADX WARN: Type inference failed for: r10v6 */
                        /* JADX WARN: Type inference failed for: r10v7 */
                        /* JADX WARN: Type inference failed for: r22v0 */
                        /* JADX WARN: Type inference failed for: r22v1, types: [java.net.HttpURLConnection] */
                        /* JADX WARN: Type inference failed for: r22v2 */
                        /* JADX WARN: Type inference failed for: r22v4 */
                        /* JADX WARN: Type inference failed for: r22v5 */
                        /* JADX WARN: Type inference failed for: r3v101 */
                        /* JADX WARN: Type inference failed for: r3v102 */
                        /* JADX WARN: Type inference failed for: r3v103 */
                        /* JADX WARN: Type inference failed for: r3v104 */
                        /* JADX WARN: Type inference failed for: r3v105 */
                        /* JADX WARN: Type inference failed for: r3v106 */
                        /* JADX WARN: Type inference failed for: r3v107 */
                        /* JADX WARN: Type inference failed for: r3v2 */
                        /* JADX WARN: Type inference failed for: r3v3, types: [java.io.BufferedReader] */
                        /* JADX WARN: Type inference failed for: r3v4, types: [java.lang.Exception] */
                        /* JADX WARN: Type inference failed for: r3v5 */
                        /* JADX WARN: Type inference failed for: r3v6 */
                        /* JADX WARN: Type inference failed for: r3v7 */
                        /* JADX WARN: Type inference failed for: r3v79 */
                        /* JADX WARN: Type inference failed for: r3v87 */
                        /* JADX WARN: Type inference failed for: r3v89 */
                        /* JADX WARN: Type inference failed for: r6v19 */
                        /* JADX WARN: Type inference failed for: r6v2 */
                        /* JADX WARN: Type inference failed for: r6v20 */
                        /* JADX WARN: Type inference failed for: r6v3, types: [java.io.BufferedReader] */
                        /* JADX WARN: Type inference failed for: r6v4 */
                        /* JADX WARN: Type inference failed for: r9v0 */
                        /* JADX WARN: Type inference failed for: r9v1, types: [java.io.BufferedReader] */
                        /* JADX WARN: Type inference failed for: r9v12 */
                        /* JADX WARN: Type inference failed for: r9v2 */
                        /* JADX WARN: Type inference failed for: r9v4 */
                        /* JADX WARN: Type inference failed for: r9v6 */
                        @Override // java.lang.Runnable
                        public void run() throws Throwable {
                            Throwable th;
                            BufferedReader bufferedReader;
                            ?? r22;
                            Throwable th2;
                            ?? r6;
                            HttpURLConnection httpURLConnection;
                            HttpURLConnection httpURLConnection2;
                            boolean zOptBoolean2;
                            int i6;
                            final JSONObject jSONObject3;
                            JSONObject jSONObject4;
                            ?? r3;
                            ?? r4;
                            Object obj;
                            BufferedReader bufferedReader2;
                            HttpURLConnection httpURLConnection3;
                            final int i7;
                            final boolean z;
                            Throwable th3;
                            BufferedReader bufferedReader3;
                            HttpURLConnection httpURLConnection4;
                            int i8;
                            String str3;
                            ?? r10 = 0;
                            HttpURLConnection httpURLConnection5 = null;
                            ?? r9 = 0;
                            bufferedReader = null;
                            BufferedReader bufferedReader4 = null;
                            r9 = 0;
                            try {
                                try {
                                    boolean z2 = zArr3[0];
                                    boolean zOptBoolean3 = false;
                                    JSONObject jSONObject5 = null;
                                    ?? e4 = 0;
                                    e4 = 0;
                                    try {
                                        httpURLConnection2 = (HttpURLConnection) new URL(String.valueOf(strArr5[0]) + "?api=1&uid=" + URLEncoder.encode(strTrim, "UTF-8") + "&_=" + System.currentTimeMillis()).openConnection();
                                        try {
                                            httpURLConnection2.setRequestMethod("GET");
                                            httpURLConnection2.setConnectTimeout(10000);
                                            httpURLConnection2.setReadTimeout(18000);
                                            httpURLConnection2.setUseCaches(false);
                                            httpURLConnection2.setRequestProperty("Accept", "application/json");
                                            httpURLConnection2.setRequestProperty("Cache-Control", "no-cache, no-store");
                                            httpURLConnection2.setRequestProperty("User-Agent", "JatoADB/35.5 Android");
                                            int responseCode = httpURLConnection2.getResponseCode();
                                            InputStream errorStream = (responseCode < 200 || responseCode >= 300) ? httpURLConnection2.getErrorStream() : httpURLConnection2.getInputStream();
                                            if (errorStream == null) {
                                                throw new Exception("garena_empty");
                                            }
                                            BufferedReader bufferedReader5 = new BufferedReader(new InputStreamReader(errorStream, "UTF-8"));
                                            try {
                                                try {
                                                    StringBuilder sb = new StringBuilder();
                                                    while (true) {
                                                        String line = bufferedReader5.readLine();
                                                        if (line == null) {
                                                            break;
                                                        } else {
                                                            sb.append(line);
                                                        }
                                                    }
                                                    JSONObject jSONObject6 = new JSONObject(sb.toString().trim());
                                                    zOptBoolean3 = jSONObject6.optBoolean("ok", false);
                                                    zOptBoolean2 = jSONObject6.optBoolean("is_banned", false);
                                                    try {
                                                        JSONObject jSONObject7 = new JSONObject();
                                                        try {
                                                            jSONObject7.put("ok", zOptBoolean3);
                                                            jSONObject7.put("is_banned", zOptBoolean2);
                                                            jSONObject7.put("details_available", false);
                                                            jSONObject7.put("ban_text", zOptBoolean2 ? "Conta banida" : "Não banido");
                                                            jSONObject7.put("source_basic", true);
                                                            if (!zOptBoolean3) {
                                                                jSONObject7.put("code", "invalid_uid");
                                                            }
                                                            int i9 = zOptBoolean3 ? 200 : HttpStatus.SC_NOT_FOUND;
                                                            if (bufferedReader5 != null) {
                                                                try {
                                                                    bufferedReader5.close();
                                                                } catch (Exception e5) {
                                                                }
                                                            }
                                                            if (httpURLConnection2 != null) {
                                                                httpURLConnection2.disconnect();
                                                            }
                                                            jSONObject3 = jSONObject7;
                                                            i6 = i9;
                                                            jSONObject4 = jSONObject7;
                                                            r3 = i9;
                                                        } catch (Exception e6) {
                                                            e4 = bufferedReader5;
                                                            jSONObject5 = jSONObject7;
                                                            try {
                                                                JSONObject jSONObject8 = new JSONObject();
                                                                jSONObject8.put("ok", false);
                                                                jSONObject8.put("code", "verification_unavailable");
                                                                jSONObject8.put("message", "");
                                                                i6 = 503;
                                                                i6 = 503;
                                                                if (e4 != 0) {
                                                                    try {
                                                                        e4.close();
                                                                    } catch (Exception e7) {
                                                                        e4 = e7;
                                                                    }
                                                                }
                                                                if (httpURLConnection2 != null) {
                                                                    httpURLConnection2.disconnect();
                                                                    jSONObject3 = jSONObject5;
                                                                    jSONObject4 = jSONObject8;
                                                                    r3 = e4;
                                                                } else {
                                                                    jSONObject3 = jSONObject5;
                                                                    jSONObject4 = jSONObject8;
                                                                    r3 = e4;
                                                                }
                                                            } catch (Throwable th4) {
                                                                th2 = th4;
                                                                r6 = e4;
                                                                httpURLConnection = httpURLConnection2;
                                                                if (r6 != 0) {
                                                                    try {
                                                                        r6.close();
                                                                    } catch (Exception e8) {
                                                                    }
                                                                }
                                                                if (httpURLConnection != null) {
                                                                    httpURLConnection.disconnect();
                                                                    throw th2;
                                                                }
                                                                throw th2;
                                                            }
                                                        }
                                                    } catch (Exception e9) {
                                                        e4 = bufferedReader5;
                                                    }
                                                } catch (Throwable th5) {
                                                    th2 = th5;
                                                    r6 = bufferedReader5;
                                                    httpURLConnection = httpURLConnection2;
                                                    if (r6 != 0) {
                                                        r6.close();
                                                    }
                                                    if (httpURLConnection != null) {
                                                        httpURLConnection.disconnect();
                                                        throw th2;
                                                    }
                                                    throw th2;
                                                }
                                            } catch (Exception e10) {
                                                e4 = bufferedReader5;
                                                zOptBoolean2 = false;
                                            }
                                            try {
                                                String str4 = strArr6[0];
                                                HttpURLConnection httpURLConnection6 = (HttpURLConnection) new URL(str4.endsWith("/freefire") ? String.valueOf(str4.substring(0, str4.length() - 9)) + "/freefire-log" : "https://jatodosmods.com/wp-json/jato-private/v1/freefire-log").openConnection();
                                                httpURLConnection6.setRequestMethod("POST");
                                                httpURLConnection6.setConnectTimeout(4500);
                                                httpURLConnection6.setReadTimeout(4500);
                                                httpURLConnection6.setDoOutput(true);
                                                httpURLConnection6.setUseCaches(false);
                                                httpURLConnection6.setRequestProperty(HTTP.CONTENT_TYPE, "application/json; charset=UTF-8");
                                                httpURLConnection6.setRequestProperty("Accept", "application/json");
                                                httpURLConnection6.setRequestProperty("X-Jato-App", "JatoADB-Android");
                                                httpURLConnection6.setRequestProperty("X-Jato-Device", str2);
                                                httpURLConnection6.setRequestProperty("X-Jato-Token", strArr7[0]);
                                                JSONObject jSONObject9 = new JSONObject();
                                                jSONObject9.put("uid", strTrim);
                                                jSONObject9.put("garena_ok", zOptBoolean3);
                                                jSONObject9.put("is_banned", zOptBoolean2);
                                                if (zOptBoolean3) {
                                                    str3 = zOptBoolean2 ? "banned" : "safe";
                                                } else {
                                                    str3 = "invalid_or_error";
                                                }
                                                jSONObject9.put("result", str3);
                                                byte[] bytes = jSONObject9.toString().getBytes("UTF-8");
                                                httpURLConnection6.setFixedLengthStreamingMode(bytes.length);
                                                OutputStream outputStream = httpURLConnection6.getOutputStream();
                                                outputStream.write(bytes);
                                                outputStream.flush();
                                                outputStream.close();
                                                try {
                                                    httpURLConnection6.getResponseCode();
                                                } catch (Exception e11) {
                                                } finally {
                                                    httpURLConnection6.disconnect();
                                                }
                                            } catch (Exception e12) {
                                                obj = e12;
                                                r4 = r3;
                                            }
                                            if (!zOptBoolean3 || !zOptBoolean2) {
                                                jSONObject3 = jSONObject4;
                                                bufferedReader2 = null;
                                                httpURLConnection3 = null;
                                                i7 = i6;
                                                if (jSONObject3 == null) {
                                                    try {
                                                        jSONObject3 = new JSONObject();
                                                        jSONObject3.put("ok", false);
                                                        jSONObject3.put("code", "verification_unavailable");
                                                        jSONObject3.put("message", "");
                                                        i7 = 503;
                                                    } catch (Exception e13) {
                                                        bufferedReader = bufferedReader2;
                                                        r22 = httpURLConnection3;
                                                        try {
                                                            DesbanidActivity desbanidActivity = DesbanidActivity.this;
                                                            final ObjectAnimator objectAnimator5 = objectAnimator;
                                                            final ObjectAnimator objectAnimator6 = objectAnimator2;
                                                            final ObjectAnimator objectAnimator7 = objectAnimator3;
                                                            final ObjectAnimator objectAnimator8 = objectAnimator4;
                                                            final LinearLayout linearLayout10 = linearLayout8;
                                                            final EditText editText3 = editText2;
                                                            final TextView textView18 = textView13;
                                                            final JSONObject[] jSONObjectArr3 = jSONObjectArr2;
                                                            final TextView textView19 = textView14;
                                                            final View view9 = view8;
                                                            final TextView textView20 = textView15;
                                                            final float f6 = f5;
                                                            final int i10 = i4;
                                                            final LinearLayout linearLayout11 = linearLayout9;
                                                            final TextView textView21 = textView16;
                                                            final JSONObject jSONObject10 = jSONObject2;
                                                            final TextView textView22 = textView17;
                                                            desbanidActivity.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.23.6.1.2
                                                                @Override // java.lang.Runnable
                                                                public void run() {
                                                                    try {
                                                                        objectAnimator5.cancel();
                                                                        objectAnimator6.cancel();
                                                                        objectAnimator7.cancel();
                                                                        objectAnimator8.cancel();
                                                                    } catch (Exception e14) {
                                                                    }
                                                                    linearLayout10.setVisibility(8);
                                                                    editText3.setEnabled(true);
                                                                    textView18.setEnabled(true);
                                                                    textView18.setAlpha(1.0f);
                                                                    textView18.setText("TENTAR DE NOVO");
                                                                    jSONObjectArr3[0] = null;
                                                                    textView19.setVisibility(8);
                                                                    view9.setVisibility(8);
                                                                    textView20.setVisibility(0);
                                                                    int color9 = Color.parseColor("#35161E");
                                                                    GradientDrawable gradientDrawable13 = new GradientDrawable();
                                                                    gradientDrawable13.setColor(color9);
                                                                    gradientDrawable13.setCornerRadius(15.0f * f6);
                                                                    gradientDrawable13.setStroke((int) (f6 * 1.0f), i10);
                                                                    linearLayout11.setBackground(gradientDrawable13);
                                                                    textView20.setText("!");
                                                                    textView20.setTextColor(i10);
                                                                    textView21.setText(jSONObject10.optString("error_title", "ERRO AO CONSULTAR"));
                                                                    textView21.setTextColor(i10);
                                                                    textView22.setText(jSONObject10.optString("error_message", "Não foi possível verificar esta conta agora. Tente novamente."));
                                                                    linearLayout11.setVisibility(0);
                                                                    linearLayout11.setAlpha(0.0f);
                                                                    linearLayout11.animate().alpha(1.0f).setDuration(220L).start();
                                                                }
                                                            });
                                                            if (bufferedReader != null) {
                                                                try {
                                                                    bufferedReader.close();
                                                                } catch (Exception e14) {
                                                                }
                                                            }
                                                            if (r22 != 0) {
                                                                r22.disconnect();
                                                                return;
                                                            }
                                                            return;
                                                        } catch (Throwable th6) {
                                                            th = th6;
                                                            r9 = bufferedReader;
                                                            r10 = r22;
                                                        }
                                                    } catch (Throwable th7) {
                                                        th = th7;
                                                        r9 = bufferedReader2;
                                                        r10 = httpURLConnection3;
                                                    }
                                                }
                                                final boolean zOptBoolean4 = jSONObject3.optBoolean("ok", false);
                                                final boolean zOptBoolean5 = jSONObject3.optBoolean("is_banned", false);
                                                if (zArr3[0] || !jSONObject3.optBoolean("details_available", false)) {
                                                    z = false;
                                                } else {
                                                    z = true;
                                                }
                                                jSONObject3.optString("message", "").trim();
                                                DesbanidActivity desbanidActivity2 = DesbanidActivity.this;
                                                final ObjectAnimator objectAnimator9 = objectAnimator;
                                                final ObjectAnimator objectAnimator10 = objectAnimator2;
                                                final ObjectAnimator objectAnimator11 = objectAnimator3;
                                                final ObjectAnimator objectAnimator12 = objectAnimator4;
                                                final LinearLayout linearLayout12 = linearLayout8;
                                                final EditText editText4 = editText2;
                                                final TextView textView23 = textView13;
                                                final String[] strArr9 = strArr7;
                                                final long[] jArr3 = jArr2;
                                                final boolean[] zArr5 = zArr4;
                                                final SharedPreferences sharedPreferences3 = sharedPreferences2;
                                                final Runnable runnable3 = runnable2;
                                                final Dialog dialog3 = dialog2;
                                                final Activity activity6 = activity5;
                                                final int i11 = i5;
                                                final JSONObject jSONObject11 = jSONObject2;
                                                final int i12 = i4;
                                                final float f7 = f5;
                                                final LinearLayout linearLayout13 = linearLayout9;
                                                final TextView textView24 = textView15;
                                                final View view10 = view8;
                                                final TextView textView25 = textView14;
                                                final JSONObject[] jSONObjectArr4 = jSONObjectArr2;
                                                final TextView textView26 = textView16;
                                                final TextView textView27 = textView17;
                                                desbanidActivity2.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.23.6.1.1
                                                    @Override // java.lang.Runnable
                                                    public void run() {
                                                        try {
                                                            objectAnimator9.cancel();
                                                            objectAnimator10.cancel();
                                                            objectAnimator11.cancel();
                                                            objectAnimator12.cancel();
                                                        } catch (Exception e15) {
                                                        }
                                                        linearLayout12.setVisibility(8);
                                                        editText4.setEnabled(true);
                                                        textView23.setEnabled(true);
                                                        textView23.setAlpha(1.0f);
                                                        textView23.setText("CONSULTAR NOVAMENTE");
                                                        if (i7 == 401 || i7 == 403) {
                                                            strArr9[0] = "";
                                                            jArr3[0] = 0;
                                                            zArr5[0] = false;
                                                            sharedPreferences3.edit().clear().apply();
                                                            runnable3.run();
                                                            try {
                                                                dialog3.dismiss();
                                                            } catch (Exception e16) {
                                                            }
                                                            Toast.makeText(activity6, "Sua sessão expirou. Ative novamente com sua Key.", 1).show();
                                                            return;
                                                        }
                                                        int i13 = i11;
                                                        int color9 = Color.parseColor("#123226");
                                                        String str5 = "✓";
                                                        String strOptString9 = jSONObject11.optString("safe_title", "SUA CONTA NÃO ESTÁ BANIDA");
                                                        String strOptString10 = jSONObject11.optString("safe_message", "Pode ficar tranquilo. Nenhuma suspensão foi encontrada para esta conta.");
                                                        if (!zOptBoolean4) {
                                                            i13 = i12;
                                                            color9 = Color.parseColor("#35161E");
                                                            str5 = "!";
                                                            if (jSONObject3.optString("code", "").equals("invalid_uid") || i7 == 400 || i7 == 404) {
                                                                strOptString9 = jSONObject11.optString("invalid_title", "ID INVÁLIDO OU NÃO LOCALIZADO");
                                                                strOptString10 = "Este ID é inválido ou não foi localizado. Confira os números e tente novamente.";
                                                            } else {
                                                                strOptString9 = jSONObject11.optString("error_title", "ERRO AO CONSULTAR");
                                                                strOptString10 = jSONObject11.optString("error_message", "Não foi possível verificar esta conta agora. Tente novamente.");
                                                            }
                                                        } else if (zOptBoolean5) {
                                                            i13 = i12;
                                                            color9 = Color.parseColor("#35161E");
                                                            str5 = "×";
                                                            strOptString9 = jSONObject11.optString("banned_title", "CONTA SUSPENSA");
                                                            strOptString10 = jSONObject11.optString("banned_message", "Foi identificada uma suspensão nesta conta. Toque em Detalhes para concluir.");
                                                        }
                                                        GradientDrawable gradientDrawable13 = new GradientDrawable();
                                                        gradientDrawable13.setColor(color9);
                                                        gradientDrawable13.setCornerRadius(15.0f * f7);
                                                        gradientDrawable13.setStroke((int) (f7 * 1.0f), i13);
                                                        linearLayout13.setBackground(gradientDrawable13);
                                                        GradientDrawable gradientDrawable14 = new GradientDrawable();
                                                        gradientDrawable14.setColor(color9);
                                                        gradientDrawable14.setShape(1);
                                                        gradientDrawable14.setStroke((int) (f7 * 1.0f), i13);
                                                        textView24.setBackground(gradientDrawable14);
                                                        if (zOptBoolean4 && !zOptBoolean5) {
                                                            textView24.setVisibility(8);
                                                            view10.setVisibility(0);
                                                            textView25.setVisibility(8);
                                                            jSONObjectArr4[0] = null;
                                                            textView26.setText(strOptString9);
                                                            textView26.setTextColor(i11);
                                                            textView27.setText(strOptString10);
                                                            view10.setScaleX(0.35f);
                                                            view10.setScaleY(0.35f);
                                                            view10.setAlpha(0.0f);
                                                            view10.setRotation(-12.0f);
                                                            ViewPropertyAnimator duration = view10.animate().alpha(1.0f).scaleX(1.14f).scaleY(1.14f).rotation(8.0f).setDuration(240L);
                                                            final View view11 = view10;
                                                            duration.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.23.6.1.1.1
                                                                @Override // java.lang.Runnable
                                                                public void run() {
                                                                    view11.animate().scaleX(1.0f).scaleY(1.0f).rotation(0.0f).setDuration(150L).start();
                                                                }
                                                            }).start();
                                                        } else {
                                                            view10.setVisibility(8);
                                                            textView24.setVisibility(0);
                                                            textView24.setText(str5);
                                                            textView24.setTextColor(i13);
                                                            textView26.setText(strOptString9);
                                                            textView26.setTextColor(i13);
                                                            textView27.setText(strOptString10);
                                                            if (zOptBoolean4 && zOptBoolean5) {
                                                                if (z) {
                                                                    jSONObjectArr4[0] = jSONObject3;
                                                                } else {
                                                                    jSONObjectArr4[0] = null;
                                                                }
                                                                textView25.setVisibility(0);
                                                            } else {
                                                                jSONObjectArr4[0] = null;
                                                                textView25.setVisibility(8);
                                                            }
                                                        }
                                                        linearLayout13.setVisibility(0);
                                                        linearLayout13.setAlpha(0.0f);
                                                        linearLayout13.setScaleX(0.93f);
                                                        linearLayout13.setScaleY(0.93f);
                                                        linearLayout13.setTranslationY(7.0f * f7);
                                                        linearLayout13.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).translationY(0.0f).setDuration(280L).start();
                                                    }
                                                });
                                                if (bufferedReader2 != null) {
                                                    try {
                                                        bufferedReader2.close();
                                                    } catch (Exception e15) {
                                                    }
                                                }
                                                if (httpURLConnection3 != null) {
                                                    httpURLConnection3.disconnect();
                                                    return;
                                                }
                                                return;
                                            }
                                            try {
                                                try {
                                                    if (!z2) {
                                                        jSONObject3 = jSONObject4;
                                                        bufferedReader2 = null;
                                                        httpURLConnection3 = null;
                                                        i7 = i6;
                                                    } else {
                                                        try {
                                                            httpURLConnection4 = (HttpURLConnection) new URL(strArr6[0]).openConnection();
                                                            try {
                                                                httpURLConnection4.setRequestMethod("POST");
                                                                httpURLConnection4.setConnectTimeout(12000);
                                                                httpURLConnection4.setReadTimeout(35000);
                                                                httpURLConnection4.setDoOutput(true);
                                                                httpURLConnection4.setUseCaches(false);
                                                                httpURLConnection4.setRequestProperty(HTTP.CONTENT_TYPE, "application/json; charset=UTF-8");
                                                                httpURLConnection4.setRequestProperty("Accept", "application/json");
                                                                httpURLConnection4.setRequestProperty("Cache-Control", "no-cache, no-store");
                                                                httpURLConnection4.setRequestProperty("User-Agent", "JatoADB/35.5 Android");
                                                                httpURLConnection4.setRequestProperty("X-Jato-App", "JatoADB-Android");
                                                                httpURLConnection4.setRequestProperty("X-Jato-Device", str2);
                                                                httpURLConnection4.setRequestProperty("X-Jato-Token", strArr7[0]);
                                                                httpURLConnection4.setRequestProperty("X-Jato-Language", strArr8[0]);
                                                                httpURLConnection4.setRequestProperty("X-Jato-Country", "BR");
                                                                JSONObject jSONObject12 = new JSONObject();
                                                                jSONObject12.put("uid", strTrim);
                                                                jSONObject12.put("ban_confirmed", true);
                                                                byte[] bytes2 = jSONObject12.toString().getBytes("UTF-8");
                                                                httpURLConnection4.setFixedLengthStreamingMode(bytes2.length);
                                                                OutputStream outputStream2 = httpURLConnection4.getOutputStream();
                                                                outputStream2.write(bytes2);
                                                                outputStream2.flush();
                                                                outputStream2.close();
                                                                int responseCode2 = httpURLConnection4.getResponseCode();
                                                                InputStream errorStream2 = (responseCode2 < 200 || responseCode2 >= 300) ? httpURLConnection4.getErrorStream() : httpURLConnection4.getInputStream();
                                                                JSONObject jSONObject13 = null;
                                                                if (errorStream2 == null) {
                                                                    bufferedReader3 = null;
                                                                } else {
                                                                    bufferedReader3 = new BufferedReader(new InputStreamReader(errorStream2, "UTF-8"));
                                                                    try {
                                                                        StringBuilder sb2 = new StringBuilder();
                                                                        while (true) {
                                                                            String line2 = bufferedReader3.readLine();
                                                                            if (line2 == null) {
                                                                                break;
                                                                            } else {
                                                                                sb2.append(line2);
                                                                            }
                                                                        }
                                                                        String strTrim2 = sb2.toString().trim();
                                                                        if (strTrim2.length() > 0) {
                                                                            jSONObject13 = new JSONObject(strTrim2);
                                                                        }
                                                                    } catch (Exception e16) {
                                                                        i7 = 200;
                                                                        if (bufferedReader3 != null) {
                                                                            try {
                                                                                bufferedReader3.close();
                                                                            } catch (Exception e17) {
                                                                            }
                                                                        }
                                                                        if (httpURLConnection4 != null) {
                                                                            httpURLConnection4.disconnect();
                                                                        }
                                                                        bufferedReader2 = null;
                                                                        httpURLConnection3 = null;
                                                                    } catch (Throwable th8) {
                                                                        th3 = th8;
                                                                        bufferedReader4 = bufferedReader3;
                                                                        httpURLConnection5 = httpURLConnection4;
                                                                        if (bufferedReader4 != null) {
                                                                            try {
                                                                                bufferedReader4.close();
                                                                            } catch (Exception e18) {
                                                                            }
                                                                        }
                                                                        if (httpURLConnection5 != null) {
                                                                            try {
                                                                                httpURLConnection5.disconnect();
                                                                            } catch (Exception e19) {
                                                                                bufferedReader = null;
                                                                                r22 = httpURLConnection5;
                                                                                DesbanidActivity desbanidActivity3 = DesbanidActivity.this;
                                                                                final ObjectAnimator objectAnimator13 = objectAnimator;
                                                                                final ObjectAnimator objectAnimator14 = objectAnimator2;
                                                                                final ObjectAnimator objectAnimator15 = objectAnimator3;
                                                                                final ObjectAnimator objectAnimator16 = objectAnimator4;
                                                                                final LinearLayout linearLayout14 = linearLayout8;
                                                                                final EditText editText5 = editText2;
                                                                                final TextView textView110 = textView13;
                                                                                final JSONObject[] jSONObjectArr5 = jSONObjectArr2;
                                                                                final TextView textView111 = textView14;
                                                                                final View view11 = view8;
                                                                                final TextView textView28 = textView15;
                                                                                final float f8 = f5;
                                                                                final int i13 = i4;
                                                                                final LinearLayout linearLayout15 = linearLayout9;
                                                                                final TextView textView29 = textView16;
                                                                                final JSONObject jSONObject14 = jSONObject2;
                                                                                final TextView textView210 = textView17;
                                                                                desbanidActivity3.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.23.6.1.2
                                                                                    @Override // java.lang.Runnable
                                                                                    public void run() {
                                                                                        try {
                                                                                            objectAnimator13.cancel();
                                                                                            objectAnimator14.cancel();
                                                                                            objectAnimator15.cancel();
                                                                                            objectAnimator16.cancel();
                                                                                        } catch (Exception e110) {
                                                                                        }
                                                                                        linearLayout14.setVisibility(8);
                                                                                        editText5.setEnabled(true);
                                                                                        textView110.setEnabled(true);
                                                                                        textView110.setAlpha(1.0f);
                                                                                        textView110.setText("TENTAR DE NOVO");
                                                                                        jSONObjectArr5[0] = null;
                                                                                        textView111.setVisibility(8);
                                                                                        view11.setVisibility(8);
                                                                                        textView28.setVisibility(0);
                                                                                        int color9 = Color.parseColor("#35161E");
                                                                                        GradientDrawable gradientDrawable13 = new GradientDrawable();
                                                                                        gradientDrawable13.setColor(color9);
                                                                                        gradientDrawable13.setCornerRadius(15.0f * f8);
                                                                                        gradientDrawable13.setStroke((int) (f8 * 1.0f), i13);
                                                                                        linearLayout15.setBackground(gradientDrawable13);
                                                                                        textView28.setText("!");
                                                                                        textView28.setTextColor(i13);
                                                                                        textView29.setText(jSONObject14.optString("error_title", "ERRO AO CONSULTAR"));
                                                                                        textView29.setTextColor(i13);
                                                                                        textView210.setText(jSONObject14.optString("error_message", "Não foi possível verificar esta conta agora. Tente novamente."));
                                                                                        linearLayout15.setVisibility(0);
                                                                                        linearLayout15.setAlpha(0.0f);
                                                                                        linearLayout15.animate().alpha(1.0f).setDuration(220L).start();
                                                                                    }
                                                                                });
                                                                                if (bufferedReader != null) {
                                                                                    bufferedReader.close();
                                                                                }
                                                                                if (r22 != 0) {
                                                                                    r22.disconnect();
                                                                                    return;
                                                                                }
                                                                                return;
                                                                            }
                                                                        }
                                                                        throw th3;
                                                                    }
                                                                }
                                                                if (responseCode2 >= 200 && responseCode2 < 300 && jSONObject13 != null && jSONObject13.optBoolean("ok", false)) {
                                                                    jSONObject13.put("is_banned", true);
                                                                    jSONObject13.put("ban_text", "Conta banida");
                                                                    i8 = 200;
                                                                    jSONObject3 = jSONObject13;
                                                                } else if (responseCode2 == 401 || responseCode2 == 403 || responseCode2 == 429) {
                                                                    if (jSONObject13 == null) {
                                                                        jSONObject13 = new JSONObject();
                                                                    }
                                                                    jSONObject13.put("ok", false);
                                                                    jSONObject3 = jSONObject13;
                                                                    i8 = responseCode2;
                                                                } else {
                                                                    i8 = 200;
                                                                }
                                                                if (bufferedReader3 != null) {
                                                                    try {
                                                                        bufferedReader3.close();
                                                                    } catch (Exception e20) {
                                                                    }
                                                                }
                                                                if (httpURLConnection4 != null) {
                                                                    httpURLConnection4.disconnect();
                                                                }
                                                                bufferedReader2 = null;
                                                                httpURLConnection3 = null;
                                                                i7 = i8;
                                                            } catch (Exception e21) {
                                                                bufferedReader3 = null;
                                                            } catch (Throwable th9) {
                                                                th3 = th9;
                                                                httpURLConnection5 = httpURLConnection4;
                                                            }
                                                        } catch (Exception e22) {
                                                            bufferedReader3 = null;
                                                            httpURLConnection4 = null;
                                                        } catch (Throwable th10) {
                                                            th3 = th10;
                                                        }
                                                    }
                                                    if (jSONObject3 == null) {
                                                        jSONObject3 = new JSONObject();
                                                        jSONObject3.put("ok", false);
                                                        jSONObject3.put("code", "verification_unavailable");
                                                        jSONObject3.put("message", "");
                                                        i7 = 503;
                                                    }
                                                    final boolean zOptBoolean6 = jSONObject3.optBoolean("ok", false);
                                                    final boolean zOptBoolean7 = jSONObject3.optBoolean("is_banned", false);
                                                    if (zArr3[0]) {
                                                        z = false;
                                                    } else {
                                                        z = false;
                                                    }
                                                    jSONObject3.optString("message", "").trim();
                                                    DesbanidActivity desbanidActivity4 = DesbanidActivity.this;
                                                    final ObjectAnimator objectAnimator17 = objectAnimator;
                                                    final ObjectAnimator objectAnimator18 = objectAnimator2;
                                                    final ObjectAnimator objectAnimator19 = objectAnimator3;
                                                    final ObjectAnimator objectAnimator110 = objectAnimator4;
                                                    final LinearLayout linearLayout16 = linearLayout8;
                                                    final EditText editText6 = editText2;
                                                    final TextView textView211 = textView13;
                                                    final String[] strArr10 = strArr7;
                                                    final long[] jArr4 = jArr2;
                                                    final boolean[] zArr6 = zArr4;
                                                    final SharedPreferences sharedPreferences4 = sharedPreferences2;
                                                    final Runnable runnable4 = runnable2;
                                                    final Dialog dialog4 = dialog2;
                                                    final Activity activity7 = activity5;
                                                    final int i14 = i5;
                                                    final JSONObject jSONObject15 = jSONObject2;
                                                    final int i15 = i4;
                                                    final float f9 = f5;
                                                    final LinearLayout linearLayout17 = linearLayout9;
                                                    final TextView textView212 = textView15;
                                                    final View view12 = view8;
                                                    final TextView textView213 = textView14;
                                                    final JSONObject[] jSONObjectArr6 = jSONObjectArr2;
                                                    final TextView textView214 = textView16;
                                                    final TextView textView215 = textView17;
                                                    desbanidActivity4.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.23.6.1.1
                                                        @Override // java.lang.Runnable
                                                        public void run() {
                                                            try {
                                                                objectAnimator17.cancel();
                                                                objectAnimator18.cancel();
                                                                objectAnimator19.cancel();
                                                                objectAnimator110.cancel();
                                                            } catch (Exception e110) {
                                                            }
                                                            linearLayout16.setVisibility(8);
                                                            editText6.setEnabled(true);
                                                            textView211.setEnabled(true);
                                                            textView211.setAlpha(1.0f);
                                                            textView211.setText("CONSULTAR NOVAMENTE");
                                                            if (i7 == 401 || i7 == 403) {
                                                                strArr10[0] = "";
                                                                jArr4[0] = 0;
                                                                zArr6[0] = false;
                                                                sharedPreferences4.edit().clear().apply();
                                                                runnable4.run();
                                                                try {
                                                                    dialog4.dismiss();
                                                                } catch (Exception e111) {
                                                                }
                                                                Toast.makeText(activity7, "Sua sessão expirou. Ative novamente com sua Key.", 1).show();
                                                                return;
                                                            }
                                                            int i16 = i14;
                                                            int color9 = Color.parseColor("#123226");
                                                            String str5 = "✓";
                                                            String strOptString9 = jSONObject15.optString("safe_title", "SUA CONTA NÃO ESTÁ BANIDA");
                                                            String strOptString10 = jSONObject15.optString("safe_message", "Pode ficar tranquilo. Nenhuma suspensão foi encontrada para esta conta.");
                                                            if (!zOptBoolean6) {
                                                                i16 = i15;
                                                                color9 = Color.parseColor("#35161E");
                                                                str5 = "!";
                                                                if (jSONObject3.optString("code", "").equals("invalid_uid") || i7 == 400 || i7 == 404) {
                                                                    strOptString9 = jSONObject15.optString("invalid_title", "ID INVÁLIDO OU NÃO LOCALIZADO");
                                                                    strOptString10 = "Este ID é inválido ou não foi localizado. Confira os números e tente novamente.";
                                                                } else {
                                                                    strOptString9 = jSONObject15.optString("error_title", "ERRO AO CONSULTAR");
                                                                    strOptString10 = jSONObject15.optString("error_message", "Não foi possível verificar esta conta agora. Tente novamente.");
                                                                }
                                                            } else if (zOptBoolean7) {
                                                                i16 = i15;
                                                                color9 = Color.parseColor("#35161E");
                                                                str5 = "×";
                                                                strOptString9 = jSONObject15.optString("banned_title", "CONTA SUSPENSA");
                                                                strOptString10 = jSONObject15.optString("banned_message", "Foi identificada uma suspensão nesta conta. Toque em Detalhes para concluir.");
                                                            }
                                                            GradientDrawable gradientDrawable13 = new GradientDrawable();
                                                            gradientDrawable13.setColor(color9);
                                                            gradientDrawable13.setCornerRadius(15.0f * f9);
                                                            gradientDrawable13.setStroke((int) (f9 * 1.0f), i16);
                                                            linearLayout17.setBackground(gradientDrawable13);
                                                            GradientDrawable gradientDrawable14 = new GradientDrawable();
                                                            gradientDrawable14.setColor(color9);
                                                            gradientDrawable14.setShape(1);
                                                            gradientDrawable14.setStroke((int) (f9 * 1.0f), i16);
                                                            textView212.setBackground(gradientDrawable14);
                                                            if (zOptBoolean6 && !zOptBoolean7) {
                                                                textView212.setVisibility(8);
                                                                view12.setVisibility(0);
                                                                textView213.setVisibility(8);
                                                                jSONObjectArr6[0] = null;
                                                                textView214.setText(strOptString9);
                                                                textView214.setTextColor(i14);
                                                                textView215.setText(strOptString10);
                                                                view12.setScaleX(0.35f);
                                                                view12.setScaleY(0.35f);
                                                                view12.setAlpha(0.0f);
                                                                view12.setRotation(-12.0f);
                                                                ViewPropertyAnimator duration = view12.animate().alpha(1.0f).scaleX(1.14f).scaleY(1.14f).rotation(8.0f).setDuration(240L);
                                                                final View view13 = view12;
                                                                duration.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.23.6.1.1.1
                                                                    @Override // java.lang.Runnable
                                                                    public void run() {
                                                                        view13.animate().scaleX(1.0f).scaleY(1.0f).rotation(0.0f).setDuration(150L).start();
                                                                    }
                                                                }).start();
                                                            } else {
                                                                view12.setVisibility(8);
                                                                textView212.setVisibility(0);
                                                                textView212.setText(str5);
                                                                textView212.setTextColor(i16);
                                                                textView214.setText(strOptString9);
                                                                textView214.setTextColor(i16);
                                                                textView215.setText(strOptString10);
                                                                if (zOptBoolean6 && zOptBoolean7) {
                                                                    if (z) {
                                                                        jSONObjectArr6[0] = jSONObject3;
                                                                    } else {
                                                                        jSONObjectArr6[0] = null;
                                                                    }
                                                                    textView213.setVisibility(0);
                                                                } else {
                                                                    jSONObjectArr6[0] = null;
                                                                    textView213.setVisibility(8);
                                                                }
                                                            }
                                                            linearLayout17.setVisibility(0);
                                                            linearLayout17.setAlpha(0.0f);
                                                            linearLayout17.setScaleX(0.93f);
                                                            linearLayout17.setScaleY(0.93f);
                                                            linearLayout17.setTranslationY(7.0f * f9);
                                                            linearLayout17.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).translationY(0.0f).setDuration(280L).start();
                                                        }
                                                    });
                                                    if (bufferedReader2 != null) {
                                                        bufferedReader2.close();
                                                    }
                                                    if (httpURLConnection3 != null) {
                                                        httpURLConnection3.disconnect();
                                                        return;
                                                    }
                                                    return;
                                                } catch (Throwable th11) {
                                                    th = th11;
                                                    r9 = r4;
                                                    r10 = obj;
                                                }
                                            } catch (Exception e23) {
                                                bufferedReader = null;
                                                r22 = obj;
                                            } catch (Throwable th12) {
                                                th = th12;
                                                r10 = obj;
                                            }
                                            if (r9 != 0) {
                                                try {
                                                    r9.close();
                                                } catch (Exception e24) {
                                                }
                                            }
                                            if (r10 != 0) {
                                                r10.disconnect();
                                                throw th;
                                            }
                                            throw th;
                                        } catch (Exception e25) {
                                            zOptBoolean2 = false;
                                        } catch (Throwable th13) {
                                            th2 = th13;
                                            r6 = 0;
                                            httpURLConnection = httpURLConnection2;
                                        }
                                    } catch (Exception e26) {
                                        httpURLConnection2 = null;
                                        zOptBoolean2 = false;
                                    } catch (Throwable th14) {
                                        th2 = th14;
                                        r6 = 0;
                                        httpURLConnection = null;
                                    }
                                } catch (Exception e27) {
                                    bufferedReader = null;
                                    r22 = 0;
                                }
                            } catch (Throwable th15) {
                                th = th15;
                            }
                        }
                    }).start();
                }
            });
            dialog.setContentView(linearLayout);
            dialog.show();
            Window window = dialog.getWindow();
            if (window != null) {
                window.setBackgroundDrawable(new ColorDrawable(0));
                window.setDimAmount(0.87f);
                window.addFlags(2);
                WindowManager.LayoutParams layoutParams10 = new WindowManager.LayoutParams();
                layoutParams10.copyFrom(window.getAttributes());
                layoutParams10.width = (int) (DesbanidActivity.this.getResources().getDisplayMetrics().widthPixels * 0.92f);
                layoutParams10.height = -2;
                layoutParams10.gravity = 17;
                window.setAttributes(layoutParams10);
            }
            linearLayout.setAlpha(0.0f);
            linearLayout.setScaleX(0.95f);
            linearLayout.setScaleY(0.95f);
            linearLayout.setTranslationY(12.0f * this.val$D);
            linearLayout.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).translationY(0.0f).setDuration(230L).start();
            editText.clearFocus();
        }

        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.DesbanidActivity$23$4, reason: invalid class name */
        class AnonymousClass4 implements View.OnClickListener {
            private final /* synthetic */ Activity val$A;
            private final /* synthetic */ float val$D;
            private final /* synthetic */ JSONObject[] val$JATO_BANNED_DETAILS;
            private final /* synthetic */ ConcurrentHashMap val$JATO_FF_BITMAP_CACHE;
            private final /* synthetic */ ConcurrentHashMap val$JATO_FF_FAILED_IMAGE_CACHE;
            private final /* synthetic */ View.OnClickListener val$OPEN_DESBAN_DIALOG;
            private final /* synthetic */ ObjectAnimator val$beamMove;
            private final /* synthetic */ TextView val$detailsButton;
            private final /* synthetic */ Dialog val$dg;
            private final /* synthetic */ ObjectAnimator val$pulseX;
            private final /* synthetic */ ObjectAnimator val$pulseY;
            private final /* synthetic */ ObjectAnimator val$rotate;

            AnonymousClass4(JSONObject[] jSONObjectArr, ObjectAnimator objectAnimator, ObjectAnimator objectAnimator2, ObjectAnimator objectAnimator3, ObjectAnimator objectAnimator4, Dialog dialog, Activity activity, float f, View.OnClickListener onClickListener, TextView textView, ConcurrentHashMap concurrentHashMap, ConcurrentHashMap concurrentHashMap2) {
                this.val$JATO_BANNED_DETAILS = jSONObjectArr;
                this.val$rotate = objectAnimator;
                this.val$pulseX = objectAnimator2;
                this.val$pulseY = objectAnimator3;
                this.val$beamMove = objectAnimator4;
                this.val$dg = dialog;
                this.val$A = activity;
                this.val$D = f;
                this.val$OPEN_DESBAN_DIALOG = onClickListener;
                this.val$detailsButton = textView;
                this.val$JATO_FF_BITMAP_CACHE = concurrentHashMap;
                this.val$JATO_FF_FAILED_IMAGE_CACHE = concurrentHashMap2;
            }

            /* JADX WARN: Code duplicated, block: B:105:0x0821 A[Catch: Exception -> 0x101a, TryCatch #2 {Exception -> 0x101a, blocks: (B:103:0x0819, B:105:0x0821, B:106:0x0827, B:108:0x0839, B:109:0x0850, B:111:0x0862, B:112:0x0879, B:114:0x08a2, B:115:0x08c2, B:117:0x08d9, B:118:0x08e8, B:120:0x08f2, B:121:0x08fb, B:123:0x0927, B:125:0x095b, B:126:0x0992, B:128:0x09ae, B:129:0x09cb, B:131:0x09d1, B:132:0x09ec, B:134:0x0a01, B:183:0x0fd6, B:185:0x0fe8, B:186:0x0ff7, B:188:0x1009), top: B:213:0x0819 }] */
            /* JADX WARN: Code duplicated, block: B:108:0x0839 A[Catch: Exception -> 0x101a, TryCatch #2 {Exception -> 0x101a, blocks: (B:103:0x0819, B:105:0x0821, B:106:0x0827, B:108:0x0839, B:109:0x0850, B:111:0x0862, B:112:0x0879, B:114:0x08a2, B:115:0x08c2, B:117:0x08d9, B:118:0x08e8, B:120:0x08f2, B:121:0x08fb, B:123:0x0927, B:125:0x095b, B:126:0x0992, B:128:0x09ae, B:129:0x09cb, B:131:0x09d1, B:132:0x09ec, B:134:0x0a01, B:183:0x0fd6, B:185:0x0fe8, B:186:0x0ff7, B:188:0x1009), top: B:213:0x0819 }] */
            /* JADX WARN: Code duplicated, block: B:111:0x0862 A[Catch: Exception -> 0x101a, TryCatch #2 {Exception -> 0x101a, blocks: (B:103:0x0819, B:105:0x0821, B:106:0x0827, B:108:0x0839, B:109:0x0850, B:111:0x0862, B:112:0x0879, B:114:0x08a2, B:115:0x08c2, B:117:0x08d9, B:118:0x08e8, B:120:0x08f2, B:121:0x08fb, B:123:0x0927, B:125:0x095b, B:126:0x0992, B:128:0x09ae, B:129:0x09cb, B:131:0x09d1, B:132:0x09ec, B:134:0x0a01, B:183:0x0fd6, B:185:0x0fe8, B:186:0x0ff7, B:188:0x1009), top: B:213:0x0819 }] */
            /* JADX WARN: Code duplicated, block: B:114:0x08a2 A[Catch: Exception -> 0x101a, TryCatch #2 {Exception -> 0x101a, blocks: (B:103:0x0819, B:105:0x0821, B:106:0x0827, B:108:0x0839, B:109:0x0850, B:111:0x0862, B:112:0x0879, B:114:0x08a2, B:115:0x08c2, B:117:0x08d9, B:118:0x08e8, B:120:0x08f2, B:121:0x08fb, B:123:0x0927, B:125:0x095b, B:126:0x0992, B:128:0x09ae, B:129:0x09cb, B:131:0x09d1, B:132:0x09ec, B:134:0x0a01, B:183:0x0fd6, B:185:0x0fe8, B:186:0x0ff7, B:188:0x1009), top: B:213:0x0819 }] */
            /* JADX WARN: Code duplicated, block: B:117:0x08d9 A[Catch: Exception -> 0x101a, TryCatch #2 {Exception -> 0x101a, blocks: (B:103:0x0819, B:105:0x0821, B:106:0x0827, B:108:0x0839, B:109:0x0850, B:111:0x0862, B:112:0x0879, B:114:0x08a2, B:115:0x08c2, B:117:0x08d9, B:118:0x08e8, B:120:0x08f2, B:121:0x08fb, B:123:0x0927, B:125:0x095b, B:126:0x0992, B:128:0x09ae, B:129:0x09cb, B:131:0x09d1, B:132:0x09ec, B:134:0x0a01, B:183:0x0fd6, B:185:0x0fe8, B:186:0x0ff7, B:188:0x1009), top: B:213:0x0819 }] */
            /* JADX WARN: Code duplicated, block: B:120:0x08f2 A[Catch: Exception -> 0x101a, TryCatch #2 {Exception -> 0x101a, blocks: (B:103:0x0819, B:105:0x0821, B:106:0x0827, B:108:0x0839, B:109:0x0850, B:111:0x0862, B:112:0x0879, B:114:0x08a2, B:115:0x08c2, B:117:0x08d9, B:118:0x08e8, B:120:0x08f2, B:121:0x08fb, B:123:0x0927, B:125:0x095b, B:126:0x0992, B:128:0x09ae, B:129:0x09cb, B:131:0x09d1, B:132:0x09ec, B:134:0x0a01, B:183:0x0fd6, B:185:0x0fe8, B:186:0x0ff7, B:188:0x1009), top: B:213:0x0819 }] */
            /* JADX WARN: Code duplicated, block: B:123:0x0927 A[Catch: Exception -> 0x101a, TryCatch #2 {Exception -> 0x101a, blocks: (B:103:0x0819, B:105:0x0821, B:106:0x0827, B:108:0x0839, B:109:0x0850, B:111:0x0862, B:112:0x0879, B:114:0x08a2, B:115:0x08c2, B:117:0x08d9, B:118:0x08e8, B:120:0x08f2, B:121:0x08fb, B:123:0x0927, B:125:0x095b, B:126:0x0992, B:128:0x09ae, B:129:0x09cb, B:131:0x09d1, B:132:0x09ec, B:134:0x0a01, B:183:0x0fd6, B:185:0x0fe8, B:186:0x0ff7, B:188:0x1009), top: B:213:0x0819 }] */
            /* JADX WARN: Code duplicated, block: B:125:0x095b A[Catch: Exception -> 0x101a, TryCatch #2 {Exception -> 0x101a, blocks: (B:103:0x0819, B:105:0x0821, B:106:0x0827, B:108:0x0839, B:109:0x0850, B:111:0x0862, B:112:0x0879, B:114:0x08a2, B:115:0x08c2, B:117:0x08d9, B:118:0x08e8, B:120:0x08f2, B:121:0x08fb, B:123:0x0927, B:125:0x095b, B:126:0x0992, B:128:0x09ae, B:129:0x09cb, B:131:0x09d1, B:132:0x09ec, B:134:0x0a01, B:183:0x0fd6, B:185:0x0fe8, B:186:0x0ff7, B:188:0x1009), top: B:213:0x0819 }] */
            /* JADX WARN: Code duplicated, block: B:128:0x09ae A[Catch: Exception -> 0x101a, TryCatch #2 {Exception -> 0x101a, blocks: (B:103:0x0819, B:105:0x0821, B:106:0x0827, B:108:0x0839, B:109:0x0850, B:111:0x0862, B:112:0x0879, B:114:0x08a2, B:115:0x08c2, B:117:0x08d9, B:118:0x08e8, B:120:0x08f2, B:121:0x08fb, B:123:0x0927, B:125:0x095b, B:126:0x0992, B:128:0x09ae, B:129:0x09cb, B:131:0x09d1, B:132:0x09ec, B:134:0x0a01, B:183:0x0fd6, B:185:0x0fe8, B:186:0x0ff7, B:188:0x1009), top: B:213:0x0819 }] */
            /* JADX WARN: Code duplicated, block: B:131:0x09d1 A[Catch: Exception -> 0x101a, TryCatch #2 {Exception -> 0x101a, blocks: (B:103:0x0819, B:105:0x0821, B:106:0x0827, B:108:0x0839, B:109:0x0850, B:111:0x0862, B:112:0x0879, B:114:0x08a2, B:115:0x08c2, B:117:0x08d9, B:118:0x08e8, B:120:0x08f2, B:121:0x08fb, B:123:0x0927, B:125:0x095b, B:126:0x0992, B:128:0x09ae, B:129:0x09cb, B:131:0x09d1, B:132:0x09ec, B:134:0x0a01, B:183:0x0fd6, B:185:0x0fe8, B:186:0x0ff7, B:188:0x1009), top: B:213:0x0819 }] */
            /* JADX WARN: Code duplicated, block: B:134:0x0a01 A[Catch: Exception -> 0x101a, TRY_LEAVE, TryCatch #2 {Exception -> 0x101a, blocks: (B:103:0x0819, B:105:0x0821, B:106:0x0827, B:108:0x0839, B:109:0x0850, B:111:0x0862, B:112:0x0879, B:114:0x08a2, B:115:0x08c2, B:117:0x08d9, B:118:0x08e8, B:120:0x08f2, B:121:0x08fb, B:123:0x0927, B:125:0x095b, B:126:0x0992, B:128:0x09ae, B:129:0x09cb, B:131:0x09d1, B:132:0x09ec, B:134:0x0a01, B:183:0x0fd6, B:185:0x0fe8, B:186:0x0ff7, B:188:0x1009), top: B:213:0x0819 }] */
            /* JADX WARN: Code duplicated, block: B:139:0x0b27 A[Catch: Exception -> 0x107b, TryCatch #1 {Exception -> 0x107b, blocks: (B:137:0x0b21, B:145:0x0b62, B:147:0x0b68, B:149:0x0b80, B:139:0x0b27, B:141:0x0b47), top: B:211:0x0b21 }] */
            /* JADX WARN: Code duplicated, block: B:141:0x0b47 A[Catch: Exception -> 0x107b, TRY_LEAVE, TryCatch #1 {Exception -> 0x107b, blocks: (B:137:0x0b21, B:145:0x0b62, B:147:0x0b68, B:149:0x0b80, B:139:0x0b27, B:141:0x0b47), top: B:211:0x0b21 }] */
            /* JADX WARN: Code duplicated, block: B:144:0x0b60 A[DONT_INVERT, PHI: r6
              0x0b60: PHI (r6v114 org.json.JSONObject) = (r6v112 org.json.JSONObject), (r6v112 org.json.JSONObject), (r6v143 org.json.JSONObject) binds: [B:138:0x0b25, B:140:0x0b45, B:143:0x0b5f] A[DONT_GENERATE, DONT_INLINE]] */
            /* JADX WARN: Code duplicated, block: B:145:0x0b62 A[Catch: Exception -> 0x107b, TRY_ENTER, TryCatch #1 {Exception -> 0x107b, blocks: (B:137:0x0b21, B:145:0x0b62, B:147:0x0b68, B:149:0x0b80, B:139:0x0b27, B:141:0x0b47), top: B:211:0x0b21 }] */
            /* JADX WARN: Code duplicated, block: B:147:0x0b68 A[Catch: Exception -> 0x107b, TryCatch #1 {Exception -> 0x107b, blocks: (B:137:0x0b21, B:145:0x0b62, B:147:0x0b68, B:149:0x0b80, B:139:0x0b27, B:141:0x0b47), top: B:211:0x0b21 }] */
            /* JADX WARN: Code duplicated, block: B:149:0x0b80 A[Catch: Exception -> 0x107b, TRY_LEAVE, TryCatch #1 {Exception -> 0x107b, blocks: (B:137:0x0b21, B:145:0x0b62, B:147:0x0b68, B:149:0x0b80, B:139:0x0b27, B:141:0x0b47), top: B:211:0x0b21 }] */
            /* JADX WARN: Code duplicated, block: B:183:0x0fd6 A[Catch: Exception -> 0x101a, TRY_ENTER, TryCatch #2 {Exception -> 0x101a, blocks: (B:103:0x0819, B:105:0x0821, B:106:0x0827, B:108:0x0839, B:109:0x0850, B:111:0x0862, B:112:0x0879, B:114:0x08a2, B:115:0x08c2, B:117:0x08d9, B:118:0x08e8, B:120:0x08f2, B:121:0x08fb, B:123:0x0927, B:125:0x095b, B:126:0x0992, B:128:0x09ae, B:129:0x09cb, B:131:0x09d1, B:132:0x09ec, B:134:0x0a01, B:183:0x0fd6, B:185:0x0fe8, B:186:0x0ff7, B:188:0x1009), top: B:213:0x0819 }] */
            /* JADX WARN: Code duplicated, block: B:185:0x0fe8 A[Catch: Exception -> 0x101a, TryCatch #2 {Exception -> 0x101a, blocks: (B:103:0x0819, B:105:0x0821, B:106:0x0827, B:108:0x0839, B:109:0x0850, B:111:0x0862, B:112:0x0879, B:114:0x08a2, B:115:0x08c2, B:117:0x08d9, B:118:0x08e8, B:120:0x08f2, B:121:0x08fb, B:123:0x0927, B:125:0x095b, B:126:0x0992, B:128:0x09ae, B:129:0x09cb, B:131:0x09d1, B:132:0x09ec, B:134:0x0a01, B:183:0x0fd6, B:185:0x0fe8, B:186:0x0ff7, B:188:0x1009), top: B:213:0x0819 }] */
            /* JADX WARN: Code duplicated, block: B:188:0x1009 A[Catch: Exception -> 0x101a, TRY_LEAVE, TryCatch #2 {Exception -> 0x101a, blocks: (B:103:0x0819, B:105:0x0821, B:106:0x0827, B:108:0x0839, B:109:0x0850, B:111:0x0862, B:112:0x0879, B:114:0x08a2, B:115:0x08c2, B:117:0x08d9, B:118:0x08e8, B:120:0x08f2, B:121:0x08fb, B:123:0x0927, B:125:0x095b, B:126:0x0992, B:128:0x09ae, B:129:0x09cb, B:131:0x09d1, B:132:0x09ec, B:134:0x0a01, B:183:0x0fd6, B:185:0x0fe8, B:186:0x0ff7, B:188:0x1009), top: B:213:0x0819 }] */
            /* JADX WARN: Code duplicated, block: B:207:0x108c  */
            /* JADX WARN: Code duplicated, block: B:208:0x108f  */
            /* JADX WARN: Type inference failed for: r11v38, types: [com.jatodoshackers.returnsffh4v151.DesbanidActivity$23$4$1SmallCard] */
            /* JADX WARN: Type inference failed for: r12v27, types: [com.jatodoshackers.returnsffh4v151.DesbanidActivity$23$4$1RankValueReader] */
            /* JADX WARN: Type inference failed for: r13v13, types: [com.jatodoshackers.returnsffh4v151.DesbanidActivity$23$4$1InvMerge] */
            /* JADX WARN: Type inference failed for: r21v4, types: [com.jatodoshackers.returnsffh4v151.DesbanidActivity$23$4$1RankMaker] */
            /* JADX WARN: Type inference failed for: r4v56, types: [com.jatodoshackers.returnsffh4v151.DesbanidActivity$23$4$1ChipMaker] */
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                String strReplaceAll;
                JSONArray jSONArray;
                String strReplaceAll2;
                JSONObject jSONObject;
                int i;
                JSONObject jSONObjectOptJSONObject;
                JSONObject jSONObjectOptJSONObject2;
                int i2;
                int i3;
                String string;
                String[] strArrCsFromCode;
                JSONObject jSONObject2 = this.val$JATO_BANNED_DETAILS[0];
                if (jSONObject2 == null) {
                    try {
                        this.val$rotate.cancel();
                        this.val$pulseX.cancel();
                        this.val$pulseY.cancel();
                        this.val$beamMove.cancel();
                    } catch (Exception e) {
                    }
                    try {
                        this.val$dg.dismiss();
                    } catch (Exception e2) {
                    }
                    Handler handler = new Handler(Looper.getMainLooper());
                    final View.OnClickListener onClickListener = this.val$OPEN_DESBAN_DIALOG;
                    final TextView textView = this.val$detailsButton;
                    handler.postDelayed(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.23.4.1
                        @Override // java.lang.Runnable
                        public void run() {
                            onClickListener.onClick(textView);
                        }
                    }, 120L);
                    return;
                }
                JSONObject jSONObjectOptJSONObject3 = jSONObject2.optJSONObject("display");
                boolean z = jSONObjectOptJSONObject3 == null || jSONObjectOptJSONObject3.optBoolean("nickname", true);
                boolean z2 = jSONObjectOptJSONObject3 == null || jSONObjectOptJSONObject3.optBoolean("avatar", true);
                boolean z3 = jSONObjectOptJSONObject3 == null || jSONObjectOptJSONObject3.optBoolean("banner", true);
                boolean z4 = jSONObjectOptJSONObject3 == null || jSONObjectOptJSONObject3.optBoolean("region", true);
                boolean z5 = jSONObjectOptJSONObject3 == null || jSONObjectOptJSONObject3.optBoolean("level", true);
                boolean z6 = jSONObjectOptJSONObject3 == null || jSONObjectOptJSONObject3.optBoolean("likes", true);
                boolean z7 = jSONObjectOptJSONObject3 == null || jSONObjectOptJSONObject3.optBoolean("signature", true);
                boolean z8 = jSONObjectOptJSONObject3 == null || jSONObjectOptJSONObject3.optBoolean("ban_status", true);
                boolean z9 = jSONObjectOptJSONObject3 == null || jSONObjectOptJSONObject3.optBoolean("account_created", true);
                boolean z10 = jSONObjectOptJSONObject3 == null || jSONObjectOptJSONObject3.optBoolean("last_login", true);
                Color.parseColor("#0B111E");
                int color = Color.parseColor("#111A2B");
                final int color2 = Color.parseColor("#151F34");
                final int color3 = Color.parseColor("#2B3B58");
                final int color4 = Color.parseColor("#26344D");
                final int color5 = Color.parseColor("#FF293F");
                int color6 = Color.parseColor("#C80D24");
                final int color7 = Color.parseColor("#F5F7FF");
                final int color8 = Color.parseColor("#9AA8C1");
                Color.parseColor("#6D86B9");
                final int i4 = DesbanidActivity.this.getResources().getDisplayMetrics().widthPixels;
                final int i5 = DesbanidActivity.this.getResources().getDisplayMetrics().heightPixels;
                final Dialog dialog = new Dialog(this.val$A);
                dialog.requestWindowFeature(1);
                dialog.setCancelable(true);
                dialog.setCanceledOnTouchOutside(true);
                final ExecutorService executorServiceNewFixedThreadPool = Executors.newFixedThreadPool(5);
                final C1JatoImageLoader c1JatoImageLoader = new C1JatoImageLoader(this.val$JATO_FF_BITMAP_CACHE, this.val$JATO_FF_FAILED_IMAGE_CACHE, executorServiceNewFixedThreadPool);
                C1JatoMaxHeightFrame c1JatoMaxHeightFrame = new C1JatoMaxHeightFrame(this.val$A, (int) (i5 * 0.92f));
                GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{Color.parseColor("#121C31"), Color.parseColor("#0B111E")});
                gradientDrawable.setCornerRadius(22.0f * this.val$D);
                gradientDrawable.setStroke((int) (1.0f * this.val$D), Color.parseColor("#C93A4D"));
                c1JatoMaxHeightFrame.setBackground(gradientDrawable);
                if (Build.VERSION.SDK_INT >= 21) {
                    c1JatoMaxHeightFrame.setClipToOutline(true);
                }
                ScrollView scrollView = new ScrollView(this.val$A);
                scrollView.setFillViewport(false);
                scrollView.setVerticalScrollBarEnabled(false);
                scrollView.setOverScrollMode(2);
                c1JatoMaxHeightFrame.addView(scrollView, new FrameLayout.LayoutParams(-1, -2));
                final LinearLayout linearLayout = new LinearLayout(this.val$A);
                linearLayout.setOrientation(1);
                linearLayout.setPadding((int) (13.0f * this.val$D), (int) (12.0f * this.val$D), (int) (13.0f * this.val$D), (int) (12.0f * this.val$D));
                scrollView.addView(linearLayout, new FrameLayout.LayoutParams(-1, -2));
                c1JatoMaxHeightFrame.addView(new C1JatoRainView(this.val$A, this.val$D), new FrameLayout.LayoutParams(-1, -1));
                LinearLayout linearLayout2 = new LinearLayout(this.val$A);
                linearLayout2.setOrientation(0);
                linearLayout2.setGravity(16);
                linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(-1, -2));
                LinearLayout linearLayout3 = new LinearLayout(this.val$A);
                linearLayout3.setOrientation(1);
                linearLayout2.addView(linearLayout3, new LinearLayout.LayoutParams(0, -2, 1.0f));
                TextView textView2 = new TextView(this.val$A);
                textView2.setText("CONTA SUSPENSA");
                textView2.setTextColor(color5);
                textView2.setTextSize(9.0f);
                textView2.setLetterSpacing(0.1f);
                textView2.setTypeface(Typeface.DEFAULT, 1);
                linearLayout3.addView(textView2);
                TextView textView3 = new TextView(this.val$A);
                textView3.setText("DETALHES DO JOGADOR");
                textView3.setTextColor(color7);
                textView3.setTextSize(16.0f);
                textView3.setTypeface(Typeface.DEFAULT, 1);
                textView3.setPadding(0, (int) (2.0f * this.val$D), 0, 0);
                linearLayout3.addView(textView3);
                TextView textView4 = new TextView(this.val$A);
                textView4.setText("×");
                textView4.setTextColor(color8);
                textView4.setTextSize(24.0f);
                textView4.setGravity(17);
                GradientDrawable gradientDrawable2 = new GradientDrawable();
                gradientDrawable2.setColor(color2);
                gradientDrawable2.setCornerRadius(12.0f * this.val$D);
                gradientDrawable2.setStroke((int) (1.0f * this.val$D), color3);
                textView4.setBackground(gradientDrawable2);
                linearLayout2.addView(textView4, new LinearLayout.LayoutParams((int) (40.0f * this.val$D), (int) (40.0f * this.val$D)));
                FrameLayout frameLayout = new FrameLayout(this.val$A);
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, (int) (102.0f * this.val$D));
                layoutParams.setMargins(0, (int) (8.0f * this.val$D), 0, 0);
                linearLayout.addView(frameLayout, layoutParams);
                GradientDrawable gradientDrawable3 = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{Color.parseColor("#241421"), color});
                gradientDrawable3.setCornerRadius(17.0f * this.val$D);
                gradientDrawable3.setStroke((int) (1.0f * this.val$D), color4);
                frameLayout.setBackground(gradientDrawable3);
                if (Build.VERSION.SDK_INT >= 21) {
                    frameLayout.setClipToOutline(true);
                }
                ImageView imageView = new ImageView(this.val$A);
                imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
                imageView.setAlpha(1.0f);
                frameLayout.addView(imageView, new FrameLayout.LayoutParams(-1, -1));
                View view2 = new View(this.val$A);
                view2.setBackground(new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{Color.parseColor("#B50B111E"), Color.parseColor("#700B111E"), Color.parseColor("#180B111E")}));
                frameLayout.addView(view2, new FrameLayout.LayoutParams(-1, -1));
                ProgressBar progressBar = new ProgressBar(this.val$A, null, android.R.attr.progressBarStyleSmall);
                if (Build.VERSION.SDK_INT >= 21) {
                    progressBar.setIndeterminateTintList(ColorStateList.valueOf(color5));
                }
                FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams((int) (28.0f * this.val$D), (int) (28.0f * this.val$D));
                layoutParams2.gravity = 17;
                frameLayout.addView(progressBar, layoutParams2);
                View view3 = new View(this.val$A);
                view3.setBackgroundColor(color5);
                FrameLayout.LayoutParams layoutParams3 = new FrameLayout.LayoutParams(-1, (int) (3.0f * this.val$D));
                layoutParams3.gravity = 48;
                frameLayout.addView(view3, layoutParams3);
                LinearLayout linearLayout4 = new LinearLayout(this.val$A);
                linearLayout4.setOrientation(0);
                linearLayout4.setGravity(16);
                linearLayout4.setPadding((int) (12.0f * this.val$D), (int) (10.0f * this.val$D), (int) (12.0f * this.val$D), (int) (8.0f * this.val$D));
                frameLayout.addView(linearLayout4, new FrameLayout.LayoutParams(-1, -1));
                FrameLayout frameLayout2 = new FrameLayout(this.val$A);
                GradientDrawable gradientDrawable4 = new GradientDrawable();
                gradientDrawable4.setColor(Color.parseColor("#10192A"));
                gradientDrawable4.setCornerRadius(18.0f * this.val$D);
                gradientDrawable4.setStroke((int) (2.0f * this.val$D), color5);
                frameLayout2.setBackground(gradientDrawable4);
                if (Build.VERSION.SDK_INT >= 21) {
                    frameLayout2.setClipToOutline(true);
                }
                linearLayout4.addView(frameLayout2, new LinearLayout.LayoutParams((int) (72.0f * this.val$D), (int) (72.0f * this.val$D)));
                ImageView imageView2 = new ImageView(this.val$A);
                imageView2.setScaleType(ImageView.ScaleType.CENTER_CROP);
                GradientDrawable gradientDrawable5 = new GradientDrawable();
                gradientDrawable5.setColor(0);
                gradientDrawable5.setCornerRadius(15.0f * this.val$D);
                imageView2.setBackground(gradientDrawable5);
                FrameLayout.LayoutParams layoutParams4 = new FrameLayout.LayoutParams((int) (66.0f * this.val$D), (int) (66.0f * this.val$D));
                layoutParams4.gravity = 17;
                frameLayout2.addView(imageView2, layoutParams4);
                if (Build.VERSION.SDK_INT >= 21) {
                    imageView2.setClipToOutline(true);
                    frameLayout2.setClipToOutline(true);
                }
                ProgressBar progressBar2 = new ProgressBar(this.val$A, null, android.R.attr.progressBarStyleSmall);
                if (Build.VERSION.SDK_INT >= 21) {
                    progressBar2.setIndeterminateTintList(ColorStateList.valueOf(color5));
                }
                FrameLayout.LayoutParams layoutParams5 = new FrameLayout.LayoutParams((int) (24.0f * this.val$D), (int) (24.0f * this.val$D));
                layoutParams5.gravity = 17;
                frameLayout2.addView(progressBar2, layoutParams5);
                LinearLayout linearLayout5 = new LinearLayout(this.val$A);
                linearLayout5.setOrientation(1);
                linearLayout5.setPadding((int) (12.0f * this.val$D), 0, 0, 0);
                linearLayout4.addView(linearLayout5, new LinearLayout.LayoutParams(0, -2, 1.0f));
                TextView textView5 = new TextView(this.val$A);
                textView5.setText(jSONObject2.optString("nickname", "Jogador"));
                textView5.setTextColor(color7);
                textView5.setTextSize(17.0f);
                textView5.setSingleLine(true);
                textView5.setEllipsize(TextUtils.TruncateAt.END);
                textView5.setTypeface(Typeface.DEFAULT, 1);
                linearLayout5.addView(textView5);
                TextView textView6 = new TextView(this.val$A);
                textView6.setText("●  BANIMENTO CONFIRMADO");
                textView6.setTextColor(Color.parseColor("#FF8190"));
                textView6.setTextSize(9.0f);
                textView6.setTypeface(Typeface.DEFAULT, 1);
                textView6.setPadding(0, (int) (3.0f * this.val$D), 0, 0);
                linearLayout5.addView(textView6);
                LinearLayout linearLayout6 = new LinearLayout(this.val$A);
                linearLayout6.setOrientation(0);
                linearLayout6.setPadding(0, (int) (6.0f * this.val$D), 0, 0);
                linearLayout5.addView(linearLayout6);
                final Activity activity = this.val$A;
                final float f = this.val$D;
                ?? r4 = new Object() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.23.4.1ChipMaker
                    TextView make(String str, boolean z11) {
                        TextView textView7 = new TextView(activity);
                        textView7.setText(str);
                        textView7.setTextColor(color7);
                        textView7.setTextSize(8.0f);
                        textView7.setTypeface(Typeface.DEFAULT, 1);
                        textView7.setGravity(17);
                        textView7.setPadding((int) (f * 8.0f), (int) (f * 4.0f), (int) (f * 8.0f), (int) (f * 4.0f));
                        GradientDrawable gradientDrawable6 = new GradientDrawable();
                        gradientDrawable6.setColor(z11 ? Color.parseColor("#4A1720") : Color.parseColor("#3A4A6E"));
                        gradientDrawable6.setCornerRadius(999.0f * f);
                        if (z11) {
                            gradientDrawable6.setStroke((int) (1.0f * f), color5);
                        }
                        textView7.setBackground(gradientDrawable6);
                        return textView7;
                    }
                };
                TextView textViewMake = r4.make(jSONObject2.optString("region", "BR").toUpperCase(Locale.US), false);
                linearLayout6.addView(textViewMake);
                TextView textViewMake2 = r4.make("LV " + jSONObject2.optString("level", "?"), true);
                LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(-2, -2);
                layoutParams6.setMargins((int) (6.0f * this.val$D), 0, 0, 0);
                linearLayout6.addView(textViewMake2, layoutParams6);
                if (!z) {
                    textView5.setVisibility(8);
                }
                if (!z4) {
                    textViewMake.setVisibility(8);
                }
                if (!z5) {
                    textViewMake2.setVisibility(8);
                }
                if (!z8) {
                    textView2.setVisibility(8);
                    textView6.setVisibility(8);
                }
                if (z2) {
                    c1JatoImageLoader.put(imageView2, progressBar2, jSONObject2.optString("avatar_base64", ""), jSONObject2.optString("avatar_url", ""), jSONObject2.optString("avatar_id", ""));
                } else {
                    frameLayout2.setVisibility(8);
                    progressBar2.setVisibility(8);
                }
                if (z3) {
                    c1JatoImageLoader.put(imageView, progressBar, jSONObject2.optString("banner_base64", ""), jSONObject2.optString("banner_url", ""), jSONObject2.optString("banner_id", ""));
                } else {
                    imageView.setVisibility(8);
                    progressBar.setVisibility(8);
                }
                final Activity activity2 = this.val$A;
                final float f2 = this.val$D;
                ?? r11 = new Object() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.23.4.1SmallCard
                    LinearLayout card(String str, String str2, boolean z11) {
                        LinearLayout linearLayout7 = new LinearLayout(activity2);
                        linearLayout7.setOrientation(1);
                        linearLayout7.setGravity(16);
                        linearLayout7.setPadding((int) (f2 * 8.0f), (int) (f2 * 4.0f), (int) (f2 * 8.0f), (int) (f2 * 4.0f));
                        GradientDrawable gradientDrawable6 = new GradientDrawable();
                        gradientDrawable6.setColor(color2);
                        gradientDrawable6.setCornerRadius(12.0f * f2);
                        gradientDrawable6.setStroke((int) (f2 * 1.0f), z11 ? color5 : color4);
                        linearLayout7.setBackground(gradientDrawable6);
                        TextView textView7 = new TextView(activity2);
                        textView7.setText(str);
                        textView7.setTextColor(color8);
                        textView7.setTextSize(7.1f);
                        textView7.setTypeface(Typeface.DEFAULT, 1);
                        linearLayout7.addView(textView7);
                        TextView textView8 = new TextView(activity2);
                        String strTrim = str2 == null ? "" : str2.trim();
                        if (strTrim.length() == 0) {
                            strTrim = "—";
                        }
                        textView8.setText(strTrim);
                        textView8.setTextColor(z11 ? color5 : color7);
                        textView8.setTextSize(10.2f);
                        textView8.setMaxLines(2);
                        textView8.setEllipsize(TextUtils.TruncateAt.END);
                        textView8.setTypeface(Typeface.DEFAULT, z11 ? 1 : 0);
                        textView8.setPadding(0, (int) (f2 * 1.0f), 0, 0);
                        linearLayout7.addView(textView8);
                        return linearLayout7;
                    }

                    void add3(String str, String str2, boolean z11, String str3, String str4, boolean z12, String str5, String str6, boolean z13) {
                        LinearLayout linearLayout7 = new LinearLayout(activity2);
                        linearLayout7.setOrientation(0);
                        LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(-1, -2);
                        layoutParams7.setMargins(0, (int) (5.0f * f2), 0, 0);
                        linearLayout.addView(linearLayout7, layoutParams7);
                        LinearLayout.LayoutParams layoutParams8 = new LinearLayout.LayoutParams(0, (int) (48.0f * f2), 1.0f);
                        LinearLayout.LayoutParams layoutParams9 = new LinearLayout.LayoutParams(0, (int) (48.0f * f2), 1.0f);
                        LinearLayout.LayoutParams layoutParams10 = new LinearLayout.LayoutParams(0, (int) (48.0f * f2), 1.0f);
                        layoutParams9.setMargins((int) (6.0f * f2), 0, 0, 0);
                        layoutParams10.setMargins((int) (6.0f * f2), 0, 0, 0);
                        linearLayout7.addView(card(str, str2, z11), layoutParams8);
                        linearLayout7.addView(card(str3, str4, z12), layoutParams9);
                        linearLayout7.addView(card(str5, str6, z13), layoutParams10);
                    }
                };
                String strTrim = jSONObject2.optString("signature", "").trim();
                if (strTrim.equalsIgnoreCase("Sem descrição definida.")) {
                    strTrim = "";
                }
                r11.add3("NÍVEL", z5 ? jSONObject2.optString("level", "") : "—", false, "CURTIDAS", z6 ? jSONObject2.optString("likes", "") : "—", false, "DESCRIÇÃO", z7 ? strTrim : "—", false);
                r11.add3("STATUS", z8 ? jSONObject2.optString("ban_text", "Conta banida") : "—", z8, "CONTA CRIADA", z9 ? jSONObject2.optString("account_created", "") : "—", false, "ÚLTIMO LOGIN", z10 ? jSONObject2.optString("last_login", "") : "—", false);
                JSONObject jSONObjectOptJSONObject4 = jSONObject2.optJSONObject("rank_br");
                JSONObject jSONObjectOptJSONObject5 = jSONObject2.optJSONObject("rank_cs");
                ?? r12 = new Object() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.23.4.1RankValueReader
                    int readInt(JSONObject jSONObject3, String[] strArr) {
                        if (jSONObject3 == null || strArr == null) {
                            return 0;
                        }
                        for (String str : strArr) {
                            try {
                                if (jSONObject3.has(str) && !jSONObject3.isNull(str)) {
                                    Object objOpt = jSONObject3.opt(str);
                                    if (objOpt instanceof Number) {
                                        return ((Number) objOpt).intValue();
                                    }
                                    String strReplace = String.valueOf(objOpt).trim().replace(",", "");
                                    if (strReplace.matches("-?\\d+")) {
                                        return Integer.parseInt(strReplace);
                                    }
                                }
                            } catch (Exception e3) {
                            }
                        }
                        return 0;
                    }

                    String readString(JSONObject jSONObject3, String[] strArr) {
                        if (jSONObject3 == null || strArr == null) {
                            return "";
                        }
                        for (String str : strArr) {
                            try {
                                String strTrim2 = jSONObject3.optString(str, "").trim();
                                if (strTrim2.length() > 0 && !strTrim2.equalsIgnoreCase("null")) {
                                    return strTrim2;
                                }
                            } catch (Exception e3) {
                            }
                        }
                        return "";
                    }

                    /* JADX WARN: Code restructure failed: missing block: B:47:0x0011, code lost:
                    
                        r0 = 0;
                     */
                    /*
                        Code decompiled incorrectly, please refer to instructions dump.
                        To view partially-correct code enable 'Show inconsistent code' option in preferences
                    */
                    java.lang.String[] csFromCode(java.lang.String r6) {
                        /*
                            Method dump skipped, instruction units count: 448
                            To view this dump change 'Code comments level' option to 'DEBUG'
                        */
                        throw new UnsupportedOperationException("Method not decompiled: com.jatodoshackers.returnsffh4v151.DesbanidActivity.AnonymousClass23.AnonymousClass4.C1RankValueReader.csFromCode(java.lang.String):java.lang.String[]");
                    }
                };
                if (jSONObjectOptJSONObject4 == null) {
                    try {
                        jSONObjectOptJSONObject4 = new JSONObject();
                        if (jSONObjectOptJSONObject5 == null) {
                            jSONObjectOptJSONObject5 = new JSONObject();
                        }
                        if (jSONObjectOptJSONObject4.optString("name", "").trim().length() == 0) {
                            jSONObjectOptJSONObject4.put("name", jSONObject2.optString("rank_name", jSONObject2.optString("br_rank_name", "")));
                        }
                        if (jSONObjectOptJSONObject4.optString("code", "").trim().length() == 0) {
                            jSONObjectOptJSONObject4.put("code", jSONObject2.optString("rank_code", jSONObject2.optString("rank", "")));
                        }
                        i = r12.readInt(jSONObject2, new String[]{"rankingPoints", "ranking_points", "rankPoints", "rank_points", "brRankingPoints", "br_ranking_points"});
                        if (i <= 0) {
                            i = r12.readInt(jSONObjectOptJSONObject4, new String[]{"points", "rankingPoints", "ranking_points", "rankPoints", "rank_points"});
                        }
                        jSONObjectOptJSONObject4.put("points", i);
                        if (jSONObjectOptJSONObject4.optString("image_url", "").trim().length() == 0) {
                            jSONObjectOptJSONObject4.put("image_url", jSONObject2.optString("rank_image_url", ""));
                        }
                        jSONObjectOptJSONObject = jSONObject2.optJSONObject("basicInfo");
                        if (jSONObjectOptJSONObject == null) {
                            jSONObjectOptJSONObject2 = jSONObject2.optJSONObject("basic_info");
                        } else {
                            jSONObjectOptJSONObject2 = jSONObjectOptJSONObject;
                        }
                        i2 = r12.readInt(jSONObjectOptJSONObject2, new String[]{"csRankingPoints", "csrankingpoints", "csRankPoints", "csrankpoints", "cs_rank_points", "csPoints", "cs_points"});
                        if (i2 <= 0) {
                            i2 = r12.readInt(jSONObject2, new String[]{"csRankingPoints", "csrankingpoints", "csRankPoints", "csrankpoints", "cs_ranking_points", "cs_rank_points", "csPoints", "cs_points"});
                        }
                        if (i2 <= 0) {
                            i3 = r12.readInt(jSONObjectOptJSONObject5, new String[]{"csRankingPoints", "csrankingpoints", "csRankPoints", "csrankpoints", "cs_ranking_points", "cs_rank_points", "points", "csPoints", "cs_points"});
                        } else {
                            i3 = i2;
                        }
                        string = r12.readString(jSONObjectOptJSONObject2, new String[]{"csRank", "csrank", "cs_rank"});
                        if (string.length() == 0) {
                            string = r12.readString(jSONObject2, new String[]{"cs_rank_code", "csRank", "csrank", "cs_rank"});
                        }
                        if (string.length() == 0) {
                            string = r12.readString(jSONObjectOptJSONObject5, new String[]{"code", "csRank", "csrank", "cs_rank"});
                        }
                        jSONObjectOptJSONObject5.put("code", string);
                        jSONObjectOptJSONObject5.put("points", Math.max(0, i3));
                        strArrCsFromCode = r12.csFromCode(string);
                        if (strArrCsFromCode != null) {
                            jSONObjectOptJSONObject5.put("name", strArrCsFromCode[0]);
                            jSONObjectOptJSONObject5.put("file", strArrCsFromCode[1]);
                            jSONObjectOptJSONObject5.put("image_url", "https://cdn.jsdelivr.net/gh/DarkForceFREEFIRE/FreeFire_Info_Web@main/Free%20Fire%20Rank/CS/" + URLEncoder.encode(strArrCsFromCode[1], "UTF-8").replace("+", "%20"));
                            jSONObjectOptJSONObject5.put("image_base64", "");
                        } else {
                            if (jSONObjectOptJSONObject5.optString("name", "").trim().length() == 0) {
                                jSONObjectOptJSONObject5.put("name", jSONObject2.optString("cs_rank_name", ""));
                            }
                            if (jSONObjectOptJSONObject5.optString("image_url", "").trim().length() == 0) {
                                jSONObjectOptJSONObject5.put("image_url", jSONObject2.optString("cs_rank_image_url", ""));
                            }
                        }
                    } catch (Exception e3) {
                    }
                } else {
                    if (jSONObjectOptJSONObject5 == null) {
                        jSONObjectOptJSONObject5 = new JSONObject();
                    }
                    if (jSONObjectOptJSONObject4.optString("name", "").trim().length() == 0) {
                        jSONObjectOptJSONObject4.put("name", jSONObject2.optString("rank_name", jSONObject2.optString("br_rank_name", "")));
                    }
                    if (jSONObjectOptJSONObject4.optString("code", "").trim().length() == 0) {
                        jSONObjectOptJSONObject4.put("code", jSONObject2.optString("rank_code", jSONObject2.optString("rank", "")));
                    }
                    i = r12.readInt(jSONObject2, new String[]{"rankingPoints", "ranking_points", "rankPoints", "rank_points", "brRankingPoints", "br_ranking_points"});
                    if (i <= 0) {
                        i = r12.readInt(jSONObjectOptJSONObject4, new String[]{"points", "rankingPoints", "ranking_points", "rankPoints", "rank_points"});
                    }
                    jSONObjectOptJSONObject4.put("points", i);
                    if (jSONObjectOptJSONObject4.optString("image_url", "").trim().length() == 0) {
                        jSONObjectOptJSONObject4.put("image_url", jSONObject2.optString("rank_image_url", ""));
                    }
                    jSONObjectOptJSONObject = jSONObject2.optJSONObject("basicInfo");
                    if (jSONObjectOptJSONObject == null) {
                        jSONObjectOptJSONObject2 = jSONObject2.optJSONObject("basic_info");
                    } else {
                        jSONObjectOptJSONObject2 = jSONObjectOptJSONObject;
                    }
                    i2 = r12.readInt(jSONObjectOptJSONObject2, new String[]{"csRankingPoints", "csrankingpoints", "csRankPoints", "csrankpoints", "cs_rank_points", "csPoints", "cs_points"});
                    if (i2 <= 0) {
                        i2 = r12.readInt(jSONObject2, new String[]{"csRankingPoints", "csrankingpoints", "csRankPoints", "csrankpoints", "cs_ranking_points", "cs_rank_points", "csPoints", "cs_points"});
                    }
                    if (i2 <= 0) {
                        i3 = r12.readInt(jSONObjectOptJSONObject5, new String[]{"csRankingPoints", "csrankingpoints", "csRankPoints", "csrankpoints", "cs_ranking_points", "cs_rank_points", "points", "csPoints", "cs_points"});
                    } else {
                        i3 = i2;
                    }
                    string = r12.readString(jSONObjectOptJSONObject2, new String[]{"csRank", "csrank", "cs_rank"});
                    if (string.length() == 0) {
                        string = r12.readString(jSONObject2, new String[]{"cs_rank_code", "csRank", "csrank", "cs_rank"});
                    }
                    if (string.length() == 0) {
                        string = r12.readString(jSONObjectOptJSONObject5, new String[]{"code", "csRank", "csrank", "cs_rank"});
                    }
                    jSONObjectOptJSONObject5.put("code", string);
                    jSONObjectOptJSONObject5.put("points", Math.max(0, i3));
                    strArrCsFromCode = r12.csFromCode(string);
                    if (strArrCsFromCode != null) {
                        jSONObjectOptJSONObject5.put("name", strArrCsFromCode[0]);
                        jSONObjectOptJSONObject5.put("file", strArrCsFromCode[1]);
                        jSONObjectOptJSONObject5.put("image_url", "https://cdn.jsdelivr.net/gh/DarkForceFREEFIRE/FreeFire_Info_Web@main/Free%20Fire%20Rank/CS/" + URLEncoder.encode(strArrCsFromCode[1], "UTF-8").replace("+", "%20"));
                        jSONObjectOptJSONObject5.put("image_base64", "");
                    } else {
                        if (jSONObjectOptJSONObject5.optString("name", "").trim().length() == 0) {
                            jSONObjectOptJSONObject5.put("name", jSONObject2.optString("cs_rank_name", ""));
                        }
                        if (jSONObjectOptJSONObject5.optString("image_url", "").trim().length() == 0) {
                            jSONObjectOptJSONObject5.put("image_url", jSONObject2.optString("cs_rank_image_url", ""));
                        }
                    }
                }
                TextView textView7 = new TextView(this.val$A);
                textView7.setText("PATENTES ATUAIS");
                textView7.setTextColor(color8);
                textView7.setTextSize(9.0f);
                textView7.setTypeface(Typeface.DEFAULT, 1);
                textView7.setPadding((int) (2.0f * this.val$D), (int) (8.0f * this.val$D), 0, (int) (5.0f * this.val$D));
                linearLayout.addView(textView7);
                LinearLayout linearLayout7 = new LinearLayout(this.val$A);
                linearLayout7.setOrientation(0);
                linearLayout.addView(linearLayout7, new LinearLayout.LayoutParams(-1, -2));
                final Activity activity3 = this.val$A;
                final float f3 = this.val$D;
                ?? r21 = new Object() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.23.4.1RankMaker
                    /* JADX WARN: Type inference fix 'apply assigned field type' failed
                    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
                    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
                    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
                    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
                    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
                    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
                    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
                    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
                     */
                    LinearLayout make(JSONObject jSONObject3, String str) {
                        String str2;
                        LinearLayout linearLayout8 = new LinearLayout(activity3);
                        linearLayout8.setOrientation(0);
                        linearLayout8.setGravity(16);
                        linearLayout8.setPadding((int) (7.0f * f3), (int) (f3 * 6.0f), (int) (7.0f * f3), (int) (f3 * 6.0f));
                        GradientDrawable gradientDrawable6 = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{Color.parseColor("#101A2D"), Color.parseColor("#0C1525")});
                        gradientDrawable6.setCornerRadius(14.0f * f3);
                        gradientDrawable6.setStroke((int) (f3 * 1.0f), color3);
                        linearLayout8.setBackground(gradientDrawable6);
                        FrameLayout frameLayout3 = new FrameLayout(activity3);
                        GradientDrawable gradientDrawable7 = new GradientDrawable();
                        gradientDrawable7.setColor(Color.parseColor("#091221"));
                        gradientDrawable7.setCornerRadius(11.0f * f3);
                        gradientDrawable7.setStroke((int) (f3 * 1.0f), Color.parseColor("#1E3150"));
                        frameLayout3.setBackground(gradientDrawable7);
                        linearLayout8.addView(frameLayout3, new LinearLayout.LayoutParams((int) (64.0f * f3), (int) (64.0f * f3)));
                        ImageView imageView3 = new ImageView(activity3);
                        imageView3.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
                        imageView3.setPadding((int) (f3 * 3.0f), (int) (f3 * 3.0f), (int) (f3 * 3.0f), (int) (f3 * 3.0f));
                        frameLayout3.addView(imageView3, new FrameLayout.LayoutParams(-1, -1));
                        ProgressBar progressBar3 = new ProgressBar(activity3, null, android.R.attr.progressBarStyleSmall);
                        if (Build.VERSION.SDK_INT >= 21) {
                            progressBar3.setIndeterminateTintList(ColorStateList.valueOf(color5));
                        }
                        FrameLayout.LayoutParams layoutParams7 = new FrameLayout.LayoutParams((int) (24.0f * f3), (int) (24.0f * f3));
                        layoutParams7.gravity = 17;
                        frameLayout3.addView(progressBar3, layoutParams7);
                        LinearLayout linearLayout9 = new LinearLayout(activity3);
                        linearLayout9.setOrientation(1);
                        linearLayout9.setPadding((int) (8.0f * f3), 0, 0, 0);
                        linearLayout8.addView(linearLayout9, new LinearLayout.LayoutParams(0, -2, 1.0f));
                        TextView textView8 = new TextView(activity3);
                        textView8.setText(str);
                        textView8.setTextColor(color8);
                        textView8.setTextSize(7.4f);
                        textView8.setTypeface(Typeface.DEFAULT, 1);
                        linearLayout9.addView(textView8);
                        String strTrim2 = jSONObject3 != null ? jSONObject3.optString("name", "").trim() : "";
                        int iOptInt = jSONObject3 != null ? jSONObject3.optInt("points", 0) : 0;
                        String strTrim3 = jSONObject3 != null ? jSONObject3.optString("code", "").trim() : "";
                        TextView textView9 = new TextView(activity3);
                        if (strTrim2.length() <= 0) {
                            strTrim2 = strTrim3.length() > 0 ? "Patente #" + strTrim3 : "Patente indisponível";
                        }
                        textView9.setText(strTrim2);
                        textView9.setTextColor(Color.parseColor("#FFD05A"));
                        textView9.setTextSize(10.5f);
                        textView9.setTypeface(Typeface.DEFAULT, 1);
                        textView9.setMaxLines(1);
                        textView9.setEllipsize(TextUtils.TruncateAt.END);
                        linearLayout9.addView(textView9);
                        TextView textView10 = new TextView(activity3);
                        if (iOptInt > 0) {
                            str2 = str.startsWith("CS") ? String.valueOf(iOptInt) + " pontos / estrelas" : String.valueOf(iOptInt) + " pontos";
                        } else {
                            str2 = strTrim3.length() > 0 ? "Código #" + strTrim3 : "Patente atual";
                        }
                        textView10.setText(str2);
                        textView10.setTextColor(color7);
                        textView10.setTextSize(7.8f);
                        textView10.setMaxLines(1);
                        textView10.setEllipsize(TextUtils.TruncateAt.END);
                        linearLayout9.addView(textView10);
                        if (jSONObject3 != null) {
                            String strTrim4 = jSONObject3.optString("image_url", jSONObject3.optString("image", "")).trim();
                            if (strTrim4.length() == 0) {
                                try {
                                    String strTrim5 = jSONObject3.optString("file", "").trim();
                                    if (strTrim5.endsWith(".png")) {
                                        strTrim4 = "https://raw.githubusercontent.com/DarkForceFREEFIRE/FreeFire_Info_Web/main/Free%20Fire%20Rank/" + (str.startsWith("CS") ? "CS" : "BR") + "/" + URLEncoder.encode(strTrim5, "UTF-8").replace("+", "%20");
                                    }
                                } catch (Exception e4) {
                                }
                            }
                            c1JatoImageLoader.put(imageView3, progressBar3, jSONObject3.optString("image_base64", ""), strTrim4, "", frameLayout3);
                        } else {
                            progressBar3.setVisibility(8);
                        }
                        return linearLayout8;
                    }
                };
                LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(0, (int) (70.0f * this.val$D), 1.0f);
                LinearLayout.LayoutParams layoutParams8 = new LinearLayout.LayoutParams(0, (int) (70.0f * this.val$D), 1.0f);
                layoutParams8.setMargins((int) (6.0f * this.val$D), 0, 0, 0);
                linearLayout7.addView(r21.make(jSONObjectOptJSONObject4, "RANQUEADA"), layoutParams7);
                linearLayout7.addView(r21.make(jSONObjectOptJSONObject5, "CS RANQUEADA"), layoutParams8);
                JSONArray jSONArrayOptJSONArray = jSONObject2.optJSONArray("inventory_assets");
                final JSONArray jSONArray2 = new JSONArray();
                final HashSet hashSet = new HashSet();
                ?? r13 = new Object() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.23.4.1InvMerge
                    void addArray(JSONArray jSONArray3) {
                        if (jSONArray3 == null) {
                            return;
                        }
                        for (int i6 = 0; i6 < jSONArray3.length(); i6++) {
                            JSONObject jSONObjectOptJSONObject6 = jSONArray3.optJSONObject(i6);
                            if (jSONObjectOptJSONObject6 != null) {
                                String strReplaceAll3 = jSONObjectOptJSONObject6.optString("id", "").replaceAll("\\D+", "");
                                if (strReplaceAll3.length() <= 0) {
                                    strReplaceAll3 = String.valueOf(jSONObjectOptJSONObject6.optString(AnnotatedPrivateKey.LABEL, "")) + "|" + i6;
                                }
                                if (!hashSet.contains(strReplaceAll3)) {
                                    hashSet.add(strReplaceAll3);
                                    jSONArray2.put(jSONObjectOptJSONObject6);
                                }
                            }
                        }
                    }

                    void addObj(JSONObject jSONObject3) {
                        if (jSONObject3 == null || jSONObject3.length() == 0) {
                            return;
                        }
                        String strReplaceAll3 = jSONObject3.optString("id", "").replaceAll("\\D+", "");
                        if (strReplaceAll3.length() <= 0) {
                            strReplaceAll3 = jSONObject3.optString(AnnotatedPrivateKey.LABEL, "obj");
                        }
                        if (hashSet.contains(strReplaceAll3)) {
                            return;
                        }
                        hashSet.add(strReplaceAll3);
                        jSONArray2.put(jSONObject3);
                    }
                };
                JSONObject jSONObjectOptJSONObject6 = jSONObject2.optJSONObject("character_asset");
                JSONArray jSONArrayOptJSONArray2 = jSONObject2.optJSONArray("weapon_assets");
                if (jSONObjectOptJSONObject6 != null) {
                    try {
                        if (jSONObjectOptJSONObject6.length() == 0) {
                            strReplaceAll2 = jSONObject2.optString("equipped_character_id", jSONObject2.optString("character_id", "")).replaceAll("\\D+", "");
                            if (strReplaceAll2.length() > 0) {
                                jSONObject = new JSONObject();
                                try {
                                    jSONObject.put("id", strReplaceAll2);
                                    jSONObject.put(AnnotatedPrivateKey.LABEL, "Personagem atual");
                                    jSONObject.put("category", "personagem");
                                    jSONObjectOptJSONObject6 = jSONObject;
                                    if (jSONArrayOptJSONArray2 != null || jSONArrayOptJSONArray2.length() == 0) {
                                        strReplaceAll = jSONObject2.optString("equipped_weapon_id", "").replaceAll("\\D+", "");
                                        if (strReplaceAll.length() > 0) {
                                            jSONArray = new JSONArray();
                                            try {
                                                JSONObject jSONObject3 = new JSONObject();
                                                jSONObject3.put("id", strReplaceAll);
                                                jSONObject3.put(AnnotatedPrivateKey.LABEL, "Arma principal equipada");
                                                jSONObject3.put("category", "arma");
                                                jSONArray.put(jSONObject3);
                                                jSONArrayOptJSONArray2 = jSONArray;
                                            } catch (Exception e4) {
                                                jSONArrayOptJSONArray2 = jSONArray;
                                            }
                                        }
                                    }
                                } catch (Exception e5) {
                                    jSONObjectOptJSONObject6 = jSONObject;
                                }
                            } else if (jSONArrayOptJSONArray2 != null) {
                                strReplaceAll = jSONObject2.optString("equipped_weapon_id", "").replaceAll("\\D+", "");
                                if (strReplaceAll.length() > 0) {
                                    jSONArray = new JSONArray();
                                    JSONObject jSONObject4 = new JSONObject();
                                    jSONObject4.put("id", strReplaceAll);
                                    jSONObject4.put(AnnotatedPrivateKey.LABEL, "Arma principal equipada");
                                    jSONObject4.put("category", "arma");
                                    jSONArray.put(jSONObject4);
                                    jSONArrayOptJSONArray2 = jSONArray;
                                }
                            } else {
                                strReplaceAll = jSONObject2.optString("equipped_weapon_id", "").replaceAll("\\D+", "");
                                if (strReplaceAll.length() > 0) {
                                    jSONArray = new JSONArray();
                                    JSONObject jSONObject5 = new JSONObject();
                                    jSONObject5.put("id", strReplaceAll);
                                    jSONObject5.put(AnnotatedPrivateKey.LABEL, "Arma principal equipada");
                                    jSONObject5.put("category", "arma");
                                    jSONArray.put(jSONObject5);
                                    jSONArrayOptJSONArray2 = jSONArray;
                                }
                            }
                        } else if (jSONArrayOptJSONArray2 != null) {
                            strReplaceAll = jSONObject2.optString("equipped_weapon_id", "").replaceAll("\\D+", "");
                            if (strReplaceAll.length() > 0) {
                                jSONArray = new JSONArray();
                                JSONObject jSONObject6 = new JSONObject();
                                jSONObject6.put("id", strReplaceAll);
                                jSONObject6.put(AnnotatedPrivateKey.LABEL, "Arma principal equipada");
                                jSONObject6.put("category", "arma");
                                jSONArray.put(jSONObject6);
                                jSONArrayOptJSONArray2 = jSONArray;
                            }
                        } else {
                            strReplaceAll = jSONObject2.optString("equipped_weapon_id", "").replaceAll("\\D+", "");
                            if (strReplaceAll.length() > 0) {
                                jSONArray = new JSONArray();
                                JSONObject jSONObject7 = new JSONObject();
                                jSONObject7.put("id", strReplaceAll);
                                jSONObject7.put(AnnotatedPrivateKey.LABEL, "Arma principal equipada");
                                jSONObject7.put("category", "arma");
                                jSONArray.put(jSONObject7);
                                jSONArrayOptJSONArray2 = jSONArray;
                            }
                        }
                    } catch (Exception e6) {
                    }
                } else {
                    strReplaceAll2 = jSONObject2.optString("equipped_character_id", jSONObject2.optString("character_id", "")).replaceAll("\\D+", "");
                    if (strReplaceAll2.length() > 0) {
                        jSONObject = new JSONObject();
                        jSONObject.put("id", strReplaceAll2);
                        jSONObject.put(AnnotatedPrivateKey.LABEL, "Personagem atual");
                        jSONObject.put("category", "personagem");
                        jSONObjectOptJSONObject6 = jSONObject;
                        if (jSONArrayOptJSONArray2 != null) {
                            strReplaceAll = jSONObject2.optString("equipped_weapon_id", "").replaceAll("\\D+", "");
                            if (strReplaceAll.length() > 0) {
                                jSONArray = new JSONArray();
                                JSONObject jSONObject8 = new JSONObject();
                                jSONObject8.put("id", strReplaceAll);
                                jSONObject8.put(AnnotatedPrivateKey.LABEL, "Arma principal equipada");
                                jSONObject8.put("category", "arma");
                                jSONArray.put(jSONObject8);
                                jSONArrayOptJSONArray2 = jSONArray;
                            }
                        } else {
                            strReplaceAll = jSONObject2.optString("equipped_weapon_id", "").replaceAll("\\D+", "");
                            if (strReplaceAll.length() > 0) {
                                jSONArray = new JSONArray();
                                JSONObject jSONObject9 = new JSONObject();
                                jSONObject9.put("id", strReplaceAll);
                                jSONObject9.put(AnnotatedPrivateKey.LABEL, "Arma principal equipada");
                                jSONObject9.put("category", "arma");
                                jSONArray.put(jSONObject9);
                                jSONArrayOptJSONArray2 = jSONArray;
                            }
                        }
                    } else if (jSONArrayOptJSONArray2 != null) {
                        strReplaceAll = jSONObject2.optString("equipped_weapon_id", "").replaceAll("\\D+", "");
                        if (strReplaceAll.length() > 0) {
                            jSONArray = new JSONArray();
                            JSONObject jSONObject10 = new JSONObject();
                            jSONObject10.put("id", strReplaceAll);
                            jSONObject10.put(AnnotatedPrivateKey.LABEL, "Arma principal equipada");
                            jSONObject10.put("category", "arma");
                            jSONArray.put(jSONObject10);
                            jSONArrayOptJSONArray2 = jSONArray;
                        }
                    } else {
                        strReplaceAll = jSONObject2.optString("equipped_weapon_id", "").replaceAll("\\D+", "");
                        if (strReplaceAll.length() > 0) {
                            jSONArray = new JSONArray();
                            JSONObject jSONObject11 = new JSONObject();
                            jSONObject11.put("id", strReplaceAll);
                            jSONObject11.put(AnnotatedPrivateKey.LABEL, "Arma principal equipada");
                            jSONObject11.put("category", "arma");
                            jSONArray.put(jSONObject11);
                            jSONArrayOptJSONArray2 = jSONArray;
                        }
                    }
                }
                r13.addObj(jSONObjectOptJSONObject6);
                r13.addArray(jSONArrayOptJSONArray2);
                r13.addArray(jSONObject2.optJSONArray("skin_assets"));
                r13.addArray(jSONObject2.optJSONArray("extra_assets"));
                r13.addArray(jSONArrayOptJSONArray);
                TextView textView8 = new TextView(this.val$A);
                textView8.setText("ITENS EQUIPADOS AGORA");
                textView8.setTextColor(color8);
                textView8.setTextSize(9.0f);
                textView8.setTypeface(Typeface.DEFAULT, 1);
                textView8.setPadding((int) (2.0f * this.val$D), (int) (8.0f * this.val$D), 0, (int) (5.0f * this.val$D));
                linearLayout.addView(textView8);
                HorizontalScrollView horizontalScrollView = new HorizontalScrollView(this.val$A);
                horizontalScrollView.setHorizontalScrollBarEnabled(false);
                horizontalScrollView.setOverScrollMode(2);
                linearLayout.addView(horizontalScrollView, new LinearLayout.LayoutParams(-1, (int) (99.0f * this.val$D)));
                LinearLayout linearLayout8 = new LinearLayout(this.val$A);
                linearLayout8.setOrientation(0);
                horizontalScrollView.addView(linearLayout8, new FrameLayout.LayoutParams(-2, -1));
                final C1ItemCard c1ItemCard = new C1ItemCard(this.val$A, this.val$D, color3, color5, color7, c1JatoImageLoader);
                int iMin = Math.min(8, jSONArray2.length());
                int i6 = 0;
                for (int i7 = 0; i7 < iMin && i6 < 5; i7++) {
                    LinearLayout linearLayoutMake = c1ItemCard.make(jSONArray2.optJSONObject(i7), (int) (78.0f * this.val$D), true);
                    if (linearLayoutMake.getVisibility() != 8) {
                        LinearLayout.LayoutParams layoutParams9 = new LinearLayout.LayoutParams((int) (78.0f * this.val$D), (int) (96.0f * this.val$D));
                        layoutParams9.setMargins((int) (3.0f * this.val$D), 0, (int) (3.0f * this.val$D), 0);
                        linearLayout8.addView(linearLayoutMake, layoutParams9);
                        i6++;
                    }
                }
                if (i6 == 0) {
                    TextView textView9 = new TextView(this.val$A);
                    textView9.setText("Nenhum item visual disponível.");
                    textView9.setTextColor(color8);
                    textView9.setTextSize(10.0f);
                    textView9.setGravity(17);
                    linearLayout8.addView(textView9, new LinearLayout.LayoutParams((int) (i4 * 0.78f), (int) (96.0f * this.val$D)));
                }
                TextView textView10 = new TextView(this.val$A);
                textView10.setText("▣   VER INVENTÁRIO" + (jSONArray2.length() > 0 ? "   •   " + jSONArray2.length() + " ITENS" : ""));
                textView10.setTextColor(color7);
                textView10.setTextSize(11.0f);
                textView10.setGravity(17);
                textView10.setTypeface(Typeface.DEFAULT, 1);
                GradientDrawable gradientDrawable6 = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{Color.parseColor("#7F1727"), color6});
                gradientDrawable6.setCornerRadius(12.0f * this.val$D);
                gradientDrawable6.setStroke((int) (1.0f * this.val$D), Color.parseColor("#E64A5A"));
                textView10.setBackground(gradientDrawable6);
                LinearLayout.LayoutParams layoutParams10 = new LinearLayout.LayoutParams(-1, (int) (44.0f * this.val$D));
                layoutParams10.setMargins(0, (int) (7.0f * this.val$D), 0, 0);
                linearLayout.addView(textView10, layoutParams10);
                final Activity activity4 = this.val$A;
                final float f4 = this.val$D;
                textView10.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.23.4.2
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view4) {
                        try {
                            final Dialog dialog2 = new Dialog(activity4);
                            dialog2.requestWindowFeature(1);
                            dialog2.setCancelable(true);
                            dialog2.setCanceledOnTouchOutside(true);
                            int i8 = ((float) i4) / f4 >= 430.0f ? 4 : 3;
                            int i9 = (int) (6.0f * f4);
                            int iMin2 = Math.min(Math.max(1, ((jSONArray2.length() + i8) - 1) / i8), 4);
                            int i10 = (int) (122.0f * f4);
                            C1JatoMaxHeightFrame c1JatoMaxHeightFrame2 = AnonymousClass4.this.new C1JatoMaxHeightFrame(activity4, (int) (i5 * 0.9f));
                            GradientDrawable gradientDrawable7 = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{Color.parseColor("#111B2F"), Color.parseColor("#090F1B")});
                            gradientDrawable7.setCornerRadius(22.0f * f4);
                            gradientDrawable7.setStroke((int) (1.0f * f4), Color.parseColor("#D23B4E"));
                            c1JatoMaxHeightFrame2.setBackground(gradientDrawable7);
                            if (Build.VERSION.SDK_INT >= 21) {
                                c1JatoMaxHeightFrame2.setClipToOutline(true);
                            }
                            LinearLayout linearLayout9 = new LinearLayout(activity4);
                            linearLayout9.setOrientation(1);
                            linearLayout9.setPadding((int) (12.0f * f4), (int) (11.0f * f4), (int) (12.0f * f4), (int) (11.0f * f4));
                            c1JatoMaxHeightFrame2.addView(linearLayout9, new FrameLayout.LayoutParams(-1, -2));
                            LinearLayout linearLayout10 = new LinearLayout(activity4);
                            linearLayout10.setOrientation(0);
                            linearLayout10.setGravity(16);
                            linearLayout9.addView(linearLayout10, new LinearLayout.LayoutParams(-1, -2));
                            LinearLayout linearLayout11 = new LinearLayout(activity4);
                            linearLayout11.setOrientation(1);
                            linearLayout10.addView(linearLayout11, new LinearLayout.LayoutParams(0, -2, 1.0f));
                            TextView textView11 = new TextView(activity4);
                            textView11.setText("CONTA BANIDA • VISUAIS EQUIPADOS");
                            textView11.setTextColor(color5);
                            textView11.setTextSize(7.7f);
                            textView11.setTypeface(Typeface.DEFAULT, 1);
                            linearLayout11.addView(textView11);
                            TextView textView12 = new TextView(activity4);
                            textView12.setText("INVENTÁRIO EQUIPADO");
                            textView12.setTextColor(color7);
                            textView12.setTextSize(15.5f);
                            textView12.setTypeface(Typeface.DEFAULT, 1);
                            textView12.setPadding(0, (int) (2.0f * f4), 0, 0);
                            linearLayout11.addView(textView12);
                            TextView textView13 = new TextView(activity4);
                            textView13.setText("Itens equipados da conta");
                            textView13.setTextColor(color8);
                            textView13.setTextSize(8.2f);
                            textView13.setPadding(0, (int) (2.0f * f4), 0, 0);
                            linearLayout11.addView(textView13);
                            TextView textView14 = new TextView(activity4);
                            textView14.setText("×");
                            textView14.setTextColor(color8);
                            textView14.setTextSize(23.0f);
                            textView14.setGravity(17);
                            GradientDrawable gradientDrawable8 = new GradientDrawable();
                            gradientDrawable8.setColor(color2);
                            gradientDrawable8.setCornerRadius(11.0f * f4);
                            gradientDrawable8.setStroke((int) (1.0f * f4), color3);
                            textView14.setBackground(gradientDrawable8);
                            linearLayout10.addView(textView14, new LinearLayout.LayoutParams((int) (39.0f * f4), (int) (39.0f * f4)));
                            View view5 = new View(activity4);
                            view5.setBackgroundColor(color5);
                            LinearLayout.LayoutParams layoutParams11 = new LinearLayout.LayoutParams((int) (78.0f * f4), (int) (2.0f * f4));
                            layoutParams11.setMargins(0, (int) (8.0f * f4), 0, (int) (8.0f * f4));
                            linearLayout9.addView(view5, layoutParams11);
                            int iMin3 = Math.min((int) (i5 * 0.61f), (Math.max(0, iMin2 - 1) * i9) + (iMin2 * i10));
                            if (iMin3 < ((int) (112.0f * f4))) {
                                iMin3 = (int) (112.0f * f4);
                            }
                            ScrollView scrollView2 = new ScrollView(activity4);
                            scrollView2.setVerticalScrollBarEnabled(false);
                            scrollView2.setOverScrollMode(2);
                            linearLayout9.addView(scrollView2, new LinearLayout.LayoutParams(-1, iMin3));
                            GridLayout gridLayout = new GridLayout(activity4);
                            gridLayout.setColumnCount(i8);
                            gridLayout.setAlignmentMode(0);
                            gridLayout.setUseDefaultMargins(false);
                            scrollView2.addView(gridLayout, new FrameLayout.LayoutParams(-1, -2));
                            int i11 = ((int) (i4 * 0.91f)) - ((int) (24.0f * f4));
                            int iMax = Math.max((int) (82.0f * f4), (i11 - (i9 * i8)) / i8);
                            int i12 = 0;
                            for (int i13 = 0; i13 < jSONArray2.length(); i13++) {
                                JSONObject jSONObjectOptJSONObject7 = jSONArray2.optJSONObject(i13);
                                if (jSONObjectOptJSONObject7 != null) {
                                    LinearLayout linearLayoutMake2 = c1ItemCard.make(jSONObjectOptJSONObject7, iMax, true);
                                    if (linearLayoutMake2.getVisibility() != 8) {
                                        GridLayout.LayoutParams layoutParams12 = new GridLayout.LayoutParams();
                                        layoutParams12.width = iMax;
                                        layoutParams12.height = i10;
                                        layoutParams12.setMargins(i9 / 2, i9 / 2, i9 / 2, i9 / 2);
                                        gridLayout.addView(linearLayoutMake2, layoutParams12);
                                        linearLayoutMake2.setAlpha(0.0f);
                                        linearLayoutMake2.setScaleX(0.95f);
                                        linearLayoutMake2.setScaleY(0.95f);
                                        linearLayoutMake2.setTranslationY(8.0f * f4);
                                        linearLayoutMake2.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).translationY(0.0f).setDuration(210L).setStartDelay(Math.min(520, i12 * 28)).start();
                                        i12++;
                                    }
                                }
                            }
                            if (i12 == 0) {
                                TextView textView15 = new TextView(activity4);
                                textView15.setText("Nenhuma imagem de item disponível.");
                                textView15.setTextColor(color8);
                                textView15.setTextSize(10.0f);
                                textView15.setGravity(17);
                                GridLayout.LayoutParams layoutParams13 = new GridLayout.LayoutParams();
                                layoutParams13.width = i11;
                                layoutParams13.height = (int) (92.0f * f4);
                                gridLayout.addView(textView15, layoutParams13);
                            }
                            c1JatoMaxHeightFrame2.addView(AnonymousClass4.this.new C1JatoRainView(activity4, f4), new FrameLayout.LayoutParams(-1, -1));
                            textView14.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.23.4.2.1
                                @Override // android.view.View.OnClickListener
                                public void onClick(View view6) {
                                    dialog2.dismiss();
                                }
                            });
                            dialog2.setContentView(c1JatoMaxHeightFrame2);
                            dialog2.show();
                            Window window = dialog2.getWindow();
                            if (window != null) {
                                window.setBackgroundDrawable(new ColorDrawable(0));
                                window.setDimAmount(0.93f);
                                window.addFlags(2);
                                WindowManager.LayoutParams layoutParams14 = new WindowManager.LayoutParams();
                                layoutParams14.copyFrom(window.getAttributes());
                                layoutParams14.width = (int) (i4 * 0.92f);
                                layoutParams14.height = -2;
                                layoutParams14.gravity = 17;
                                window.setAttributes(layoutParams14);
                            }
                            c1JatoMaxHeightFrame2.setAlpha(0.0f);
                            c1JatoMaxHeightFrame2.setScaleX(0.95f);
                            c1JatoMaxHeightFrame2.setScaleY(0.95f);
                            c1JatoMaxHeightFrame2.setTranslationY(10.0f * f4);
                            c1JatoMaxHeightFrame2.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).translationY(0.0f).setDuration(245L).setInterpolator(new DecelerateInterpolator()).start();
                        } catch (Exception e7) {
                            Toast.makeText(activity4, "Não foi possível abrir o inventário agora.", 0).show();
                        }
                    }
                });
                TextView textView11 = new TextView(this.val$A);
                textView11.setText("CONTINUAR   ›");
                textView11.setTextColor(color7);
                textView11.setTextSize(13.0f);
                textView11.setGravity(17);
                textView11.setTypeface(Typeface.DEFAULT, 1);
                GradientDrawable gradientDrawable7 = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{color5, Color.parseColor("#D50824")});
                gradientDrawable7.setCornerRadius(13.0f * this.val$D);
                textView11.setBackground(gradientDrawable7);
                LinearLayout.LayoutParams layoutParams11 = new LinearLayout.LayoutParams(-1, (int) (48.0f * this.val$D));
                layoutParams11.setMargins(0, (int) (8.0f * this.val$D), 0, 0);
                linearLayout.addView(textView11, layoutParams11);
                textView4.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.23.4.3
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view4) {
                        dialog.dismiss();
                    }
                });
                final Dialog dialog2 = this.val$dg;
                final View.OnClickListener onClickListener2 = this.val$OPEN_DESBAN_DIALOG;
                textView11.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.23.4.4
                    @Override // android.view.View.OnClickListener
                    public void onClick(final View view4) {
                        try {
                            dialog.dismiss();
                        } catch (Exception e7) {
                        }
                        try {
                            dialog2.dismiss();
                        } catch (Exception e8) {
                        }
                        Handler handler2 = new Handler(Looper.getMainLooper());
                        final View.OnClickListener onClickListener3 = onClickListener2;
                        handler2.postDelayed(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.23.4.4.1
                            @Override // java.lang.Runnable
                            public void run() {
                                onClickListener3.onClick(view4);
                            }
                        }, 110L);
                    }
                });
                dialog.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.23.4.5
                    @Override // android.content.DialogInterface.OnDismissListener
                    public void onDismiss(DialogInterface dialogInterface) {
                        try {
                            executorServiceNewFixedThreadPool.shutdownNow();
                        } catch (Exception e7) {
                        }
                    }
                });
                dialog.setContentView(c1JatoMaxHeightFrame);
                dialog.show();
                Window window = dialog.getWindow();
                if (window != null) {
                    window.setBackgroundDrawable(new ColorDrawable(0));
                    window.setDimAmount(0.91f);
                    window.addFlags(2);
                    WindowManager.LayoutParams layoutParams12 = new WindowManager.LayoutParams();
                    layoutParams12.copyFrom(window.getAttributes());
                    layoutParams12.width = (int) (i4 * 0.94f);
                    layoutParams12.height = -2;
                    layoutParams12.gravity = 17;
                    window.setAttributes(layoutParams12);
                }
                c1JatoMaxHeightFrame.setAlpha(0.0f);
                c1JatoMaxHeightFrame.setScaleX(0.94f);
                c1JatoMaxHeightFrame.setScaleY(0.94f);
                c1JatoMaxHeightFrame.setTranslationY(14.0f * this.val$D);
                c1JatoMaxHeightFrame.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).translationY(0.0f).setDuration(260L).setInterpolator(new OvershootInterpolator(0.35f)).start();
                frameLayout.setAlpha(0.0f);
                frameLayout.setTranslationY(10.0f * this.val$D);
                frameLayout.animate().alpha(1.0f).translationY(0.0f).setDuration(260L).setStartDelay(70L).start();
                linearLayout7.setAlpha(0.0f);
                linearLayout7.setTranslationY(8.0f * this.val$D);
                linearLayout7.animate().alpha(1.0f).translationY(0.0f).setDuration(250L).setStartDelay(140L).start();
                linearLayout8.setAlpha(0.0f);
                linearLayout8.setTranslationY(8.0f * this.val$D);
                linearLayout8.animate().alpha(1.0f).translationY(0.0f).setDuration(250L).setStartDelay(200L).start();
                textView10.setAlpha(0.0f);
                textView10.setTranslationY(9.0f * this.val$D);
                textView10.animate().alpha(1.0f).translationY(0.0f).setDuration(240L).setStartDelay(250L).start();
                textView11.setAlpha(0.0f);
                textView11.setTranslationY(9.0f * this.val$D);
                textView11.animate().alpha(1.0f).translationY(0.0f).setDuration(240L).setStartDelay(310L).start();
            }

            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.DesbanidActivity$23$4$1JatoImageLoader, reason: invalid class name */
            final class C1JatoImageLoader {
                private final /* synthetic */ ConcurrentHashMap val$JATO_FF_BITMAP_CACHE;
                private final /* synthetic */ ConcurrentHashMap val$JATO_FF_FAILED_IMAGE_CACHE;
                private final /* synthetic */ ExecutorService val$JATO_IMG_POOL;

                C1JatoImageLoader(ConcurrentHashMap concurrentHashMap, ConcurrentHashMap concurrentHashMap2, ExecutorService executorService) {
                    this.val$JATO_FF_BITMAP_CACHE = concurrentHashMap;
                    this.val$JATO_FF_FAILED_IMAGE_CACHE = concurrentHashMap2;
                    this.val$JATO_IMG_POOL = executorService;
                }

                int bright(int i) {
                    return (((Color.red(i) * 30) + (Color.green(i) * 59)) + (Color.blue(i) * 11)) / 100;
                }

                boolean nearWhite(int i) {
                    return Color.alpha(i) > 18 && Color.red(i) >= 235 && Color.green(i) >= 235 && Color.blue(i) >= 235;
                }

                boolean similarLight(int i, int i2, int i3, int i4) {
                    if (Color.alpha(i) <= 18) {
                        return false;
                    }
                    int iRed = Color.red(i);
                    int iGreen = Color.green(i);
                    int iBlue = Color.blue(i);
                    if (nearWhite(i)) {
                        return true;
                    }
                    return bright(i) >= 155 && (Math.abs(iRed - i2) + Math.abs(iGreen - i3)) + Math.abs(iBlue - i4) <= 132;
                }

                Bitmap transparentEdgeBackground(Bitmap bitmap) {
                    int i;
                    int i2;
                    int i3;
                    if (bitmap == null) {
                        return null;
                    }
                    try {
                        int width = bitmap.getWidth();
                        int height = bitmap.getHeight();
                        if (width >= 4 && height >= 4 && ((long) width) * ((long) height) <= 1800000) {
                            int iRed = 0;
                            int iGreen = 0;
                            int iBlue = 0;
                            int i4 = 0;
                            for (int i5 : new int[]{bitmap.getPixel(0, 0), bitmap.getPixel(width - 1, 0), bitmap.getPixel(0, height - 1), bitmap.getPixel(width - 1, height - 1)}) {
                                if (Color.alpha(i5) > 18 && bright(i5) >= 155) {
                                    iRed += Color.red(i5);
                                    iGreen += Color.green(i5);
                                    iBlue += Color.blue(i5);
                                    i4++;
                                }
                            }
                            int i6 = 0;
                            int i7 = 0;
                            int iMax = Math.max(1, Math.min(width, height) / 36);
                            for (int i8 = 0; i8 < width; i8 += iMax) {
                                i6 += 2;
                                if (bright(bitmap.getPixel(i8, 0)) >= 170) {
                                    i7++;
                                }
                                if (bright(bitmap.getPixel(i8, height - 1)) >= 170) {
                                    i7++;
                                }
                            }
                            for (int i9 = 0; i9 < height; i9 += iMax) {
                                i6 += 2;
                                if (bright(bitmap.getPixel(0, i9)) >= 170) {
                                    i7++;
                                }
                                if (bright(bitmap.getPixel(width - 1, i9)) >= 170) {
                                    i7++;
                                }
                            }
                            if (i4 >= 2 || (i6 != 0 && i7 >= ((int) (i6 * 0.42f)))) {
                                if (i4 > 0) {
                                    i3 = iRed / i4;
                                    i2 = iGreen / i4;
                                    i = iBlue / i4;
                                } else {
                                    i = 238;
                                    i2 = 238;
                                    i3 = 238;
                                }
                                Bitmap bitmapCopy = bitmap.copy(Bitmap.Config.ARGB_8888, true);
                                if (bitmapCopy != null) {
                                    boolean[] zArr = new boolean[width * height];
                                    ArrayDeque arrayDeque = new ArrayDeque();
                                    for (int i10 = 0; i10 < width; i10++) {
                                        int i11 = ((height - 1) * width) + i10;
                                        if (similarLight(bitmapCopy.getPixel(i10, 0), i3, i2, i)) {
                                            zArr[i10] = true;
                                            arrayDeque.add(Integer.valueOf(i10));
                                        }
                                        if (similarLight(bitmapCopy.getPixel(i10, height - 1), i3, i2, i) && !zArr[i11]) {
                                            zArr[i11] = true;
                                            arrayDeque.add(Integer.valueOf(i11));
                                        }
                                    }
                                    for (int i12 = 0; i12 < height; i12++) {
                                        int i13 = i12 * width;
                                        int i14 = ((i12 * width) + width) - 1;
                                        if (similarLight(bitmapCopy.getPixel(0, i12), i3, i2, i) && !zArr[i13]) {
                                            zArr[i13] = true;
                                            arrayDeque.add(Integer.valueOf(i13));
                                        }
                                        if (similarLight(bitmapCopy.getPixel(width - 1, i12), i3, i2, i) && !zArr[i14]) {
                                            zArr[i14] = true;
                                            arrayDeque.add(Integer.valueOf(i14));
                                        }
                                    }
                                    int[] iArr = {1, -1, 0, 0};
                                    int[] iArr2 = {0, 0, 1, -1};
                                    while (!arrayDeque.isEmpty()) {
                                        int iIntValue = ((Integer) arrayDeque.removeFirst()).intValue();
                                        int i15 = iIntValue % width;
                                        int i16 = iIntValue / width;
                                        int pixel = bitmapCopy.getPixel(i15, i16);
                                        bitmapCopy.setPixel(i15, i16, Color.argb(0, Color.red(pixel), Color.green(pixel), Color.blue(pixel)));
                                        for (int i17 = 0; i17 < 4; i17++) {
                                            int i18 = iArr[i17] + i15;
                                            int i19 = iArr2[i17] + i16;
                                            if (i18 >= 0 && i19 >= 0 && i18 < width && i19 < height) {
                                                int i20 = (i19 * width) + i18;
                                                if (!zArr[i20] && similarLight(bitmapCopy.getPixel(i18, i19), i3, i2, i)) {
                                                    zArr[i20] = true;
                                                    arrayDeque.add(Integer.valueOf(i20));
                                                }
                                            }
                                        }
                                    }
                                    return bitmapCopy;
                                }
                                return bitmap;
                            }
                            return bitmap;
                        }
                        return bitmap;
                    } catch (Exception e) {
                        return bitmap;
                    }
                }

                Bitmap decode(String str) {
                    if (str == null) {
                        return null;
                    }
                    try {
                        if (str.trim().length() < 20) {
                            return null;
                        }
                        byte[] bArrDecode = Base64.decode(str, 0);
                        return transparentEdgeBackground(BitmapFactory.decodeByteArray(bArrDecode, 0, bArrDecode.length));
                    } catch (Exception e) {
                        return null;
                    }
                }

                String cacheKey(String str, String str2, String str3) {
                    String strTrim = str3 == null ? "" : str3.replaceAll("\\D+", "").trim();
                    if (strTrim.length() > 0) {
                        return "id:" + strTrim;
                    }
                    String strTrim2 = str2 == null ? "" : str2.trim();
                    if (strTrim2.length() > 0) {
                        return "url:" + strTrim2;
                    }
                    String strTrim3 = str == null ? "" : str.trim();
                    return strTrim3.length() > 20 ? "b64:" + Integer.toHexString(strTrim3.hashCode()) : "";
                }

                void showLoading(ProgressBar progressBar, boolean z) {
                    if (progressBar != null) {
                        progressBar.setVisibility(z ? 0 : 8);
                        if (z) {
                            progressBar.setAlpha(0.0f);
                            progressBar.animate().alpha(1.0f).setDuration(140L).start();
                        }
                    }
                }

                void removeFailedView(View view) {
                    if (view != null) {
                        try {
                            view.animate().cancel();
                            view.setVisibility(8);
                            ViewParent parent = view.getParent();
                            if (parent instanceof ViewGroup) {
                                ViewGroup viewGroup = (ViewGroup) parent;
                                viewGroup.removeView(view);
                                viewGroup.requestLayout();
                                viewGroup.invalidate();
                            }
                        } catch (Exception e) {
                            try {
                                view.setVisibility(8);
                            } catch (Exception e2) {
                            }
                        }
                    }
                }

                void put(ImageView imageView, String str, String str2) {
                    put(imageView, null, str, str2, "", null);
                }

                void put(ImageView imageView, String str, String str2, String str3) {
                    put(imageView, null, str, str2, str3, null);
                }

                void put(ImageView imageView, ProgressBar progressBar, String str, String str2, String str3) {
                    put(imageView, progressBar, str, str2, str3, null);
                }

                /* JADX WARN: Code duplicated, block: B:20:0x004b  */
                /* JADX WARN: Code duplicated, block: B:22:0x005b  */
                /* JADX WARN: Code duplicated, block: B:24:0x0061  */
                /* JADX WARN: Code duplicated, block: B:27:0x0074  */
                /* JADX WARN: Code duplicated, block: B:28:0x007b  */
                /* JADX WARN: Code duplicated, block: B:30:0x0082  */
                /* JADX WARN: Code duplicated, block: B:32:0x0087  */
                /* JADX WARN: Code duplicated, block: B:35:0x0091  */
                /* JADX WARN: Code duplicated, block: B:38:0x009a  */
                /* JADX WARN: Code duplicated, block: B:40:0x00ca  */
                /* JADX WARN: Code duplicated, block: B:43:0x00d3  */
                /* JADX WARN: Code duplicated, block: B:46:0x00dc  */
                /* JADX WARN: Code duplicated, block: B:48:0x00e2  */
                /* JADX WARN: Code duplicated, block: B:51:0x00f4  */
                /* JADX WARN: Code duplicated, block: B:52:0x00fb  */
                /* JADX WARN: Code duplicated, block: B:53:0x0101  */
                /* JADX WARN: Code duplicated, block: B:54:0x0111  */
                /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:26:0x0072 -> B:55:0x0030). Please report as a decompilation issue!!! */
                /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:27:0x0074 -> B:55:0x0030). Please report as a decompilation issue!!! */
                /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:50:0x00f2 -> B:55:0x0030). Please report as a decompilation issue!!! */
                /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:51:0x00f4 -> B:55:0x0030). Please report as a decompilation issue!!! */
                /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:54:0x0111 -> B:55:0x0030). Please report as a decompilation issue!!! */
                void put(final ImageView imageView, final ProgressBar progressBar, String str, String str2, String str3, final View view) {
                    Bitmap bitmapDecode;
                    final ArrayList arrayList;
                    String strTrim;
                    String strTrim2;
                    String str4;
                    String str5;
                    final String strCacheKey = cacheKey(str, str2, str3);
                    try {
                        if (strCacheKey.length() > 0) {
                            Bitmap bitmap = (Bitmap) this.val$JATO_FF_BITMAP_CACHE.get(strCacheKey);
                            if (bitmap != null && !bitmap.isRecycled()) {
                                imageView.setImageBitmap(bitmap);
                                imageView.setAlpha(1.0f);
                                showLoading(progressBar, false);
                                if (view != null) {
                                    view.setVisibility(0);
                                }
                            } else if (this.val$JATO_FF_FAILED_IMAGE_CACHE.containsKey(strCacheKey)) {
                                showLoading(progressBar, false);
                                imageView.setAlpha(1.0f);
                                if (view != null) {
                                    removeFailedView(view);
                                }
                            } else {
                                showLoading(progressBar, true);
                                imageView.setAlpha(0.18f);
                                bitmapDecode = decode(str);
                                if (bitmapDecode != null) {
                                    if (strCacheKey.length() > 0) {
                                        this.val$JATO_FF_BITMAP_CACHE.put(strCacheKey, bitmapDecode);
                                    }
                                    imageView.setImageBitmap(bitmapDecode);
                                    imageView.setAlpha(1.0f);
                                    showLoading(progressBar, false);
                                    if (view != null) {
                                        view.setVisibility(0);
                                    }
                                } else {
                                    arrayList = new ArrayList();
                                    if (str2 == null) {
                                        strTrim = "";
                                    } else {
                                        strTrim = str2.trim();
                                    }
                                    if (str3 == null) {
                                        strTrim2 = "";
                                    } else {
                                        strTrim2 = str3.replaceAll("\\D+", "").trim();
                                    }
                                    if (strTrim.startsWith("https://")) {
                                        arrayList.add(strTrim);
                                    }
                                    if (strTrim2.length() > 0) {
                                        str4 = "https://cdn.jsdelivr.net/gh/ShahGCreator/icon@main/PNG/" + strTrim2 + ".png";
                                        str5 = "https://www.dl.cdn.freefireofficial.com/icons/" + strTrim2 + ".png";
                                        if (!arrayList.contains(str4)) {
                                            arrayList.add(str4);
                                        }
                                        if (!arrayList.contains(str5)) {
                                            arrayList.add(str5);
                                        }
                                    }
                                    if (arrayList.size() == 0) {
                                        if (strCacheKey.length() > 0) {
                                            this.val$JATO_FF_FAILED_IMAGE_CACHE.put(strCacheKey, Boolean.TRUE);
                                        }
                                        showLoading(progressBar, false);
                                        imageView.setAlpha(1.0f);
                                        if (view != null) {
                                            removeFailedView(view);
                                        }
                                    } else {
                                        ExecutorService executorService = this.val$JATO_IMG_POOL;
                                        final ConcurrentHashMap concurrentHashMap = this.val$JATO_FF_BITMAP_CACHE;
                                        final ConcurrentHashMap concurrentHashMap2 = this.val$JATO_FF_FAILED_IMAGE_CACHE;
                                        executorService.submit(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.23.4.1JatoImageLoader.1
                                            @Override // java.lang.Runnable
                                            public void run() throws Throwable {
                                                final Bitmap bitmap2;
                                                Throwable th;
                                                InputStream inputStream;
                                                HttpURLConnection httpURLConnection;
                                                HttpURLConnection httpURLConnection2;
                                                Iterator it = arrayList.iterator();
                                                Bitmap bitmapTransparentEdgeBackground = null;
                                                while (true) {
                                                    if (it.hasNext()) {
                                                        try {
                                                            httpURLConnection2 = (HttpURLConnection) new URL((String) it.next()).openConnection();
                                                            try {
                                                                httpURLConnection2.setConnectTimeout(8000);
                                                                httpURLConnection2.setReadTimeout(15000);
                                                                httpURLConnection2.setUseCaches(true);
                                                                httpURLConnection2.setRequestProperty("Accept", "image/*");
                                                                httpURLConnection2.setRequestProperty("User-Agent", "JatoADB/35.6 PNG");
                                                                int responseCode = httpURLConnection2.getResponseCode();
                                                                if (responseCode < 200 || responseCode >= 300) {
                                                                    inputStream = null;
                                                                } else {
                                                                    inputStream = httpURLConnection2.getInputStream();
                                                                    try {
                                                                        bitmapTransparentEdgeBackground = C1JatoImageLoader.this.transparentEdgeBackground(BitmapFactory.decodeStream(inputStream));
                                                                        if (bitmapTransparentEdgeBackground != null) {
                                                                            if (inputStream != null) {
                                                                                try {
                                                                                    inputStream.close();
                                                                                } catch (Exception e) {
                                                                                }
                                                                            }
                                                                            if (httpURLConnection2 != null) {
                                                                                httpURLConnection2.disconnect();
                                                                                bitmap2 = bitmapTransparentEdgeBackground;
                                                                                break;
                                                                            }
                                                                        }
                                                                    } catch (Exception e2) {
                                                                        if (inputStream != null) {
                                                                            try {
                                                                                inputStream.close();
                                                                            } catch (Exception e3) {
                                                                            }
                                                                        }
                                                                        if (httpURLConnection2 != null) {
                                                                            httpURLConnection2.disconnect();
                                                                        }
                                                                    } catch (Throwable th2) {
                                                                        th = th2;
                                                                        httpURLConnection = httpURLConnection2;
                                                                        if (inputStream != null) {
                                                                            try {
                                                                                inputStream.close();
                                                                            } catch (Exception e4) {
                                                                            }
                                                                        }
                                                                        if (httpURLConnection == null) {
                                                                            throw th;
                                                                        }
                                                                        httpURLConnection.disconnect();
                                                                        throw th;
                                                                    }
                                                                }
                                                                if (inputStream != null) {
                                                                    try {
                                                                        inputStream.close();
                                                                    } catch (Exception e5) {
                                                                    }
                                                                }
                                                                if (httpURLConnection2 != null) {
                                                                    httpURLConnection2.disconnect();
                                                                }
                                                            } catch (Exception e6) {
                                                                inputStream = null;
                                                            } catch (Throwable th3) {
                                                                th = th3;
                                                                inputStream = null;
                                                                httpURLConnection = httpURLConnection2;
                                                            }
                                                        } catch (Exception e7) {
                                                            inputStream = null;
                                                            httpURLConnection2 = null;
                                                        } catch (Throwable th4) {
                                                            th = th4;
                                                            inputStream = null;
                                                            httpURLConnection = null;
                                                        }
                                                    }
                                                    bitmap2 = bitmapTransparentEdgeBackground;
                                                    break;
                                                }
                                                if (bitmap2 != null && strCacheKey.length() > 0) {
                                                    concurrentHashMap.put(strCacheKey, bitmap2);
                                                }
                                                if (bitmap2 == null && strCacheKey.length() > 0) {
                                                    concurrentHashMap2.put(strCacheKey, Boolean.TRUE);
                                                }
                                                DesbanidActivity desbanidActivity = DesbanidActivity.this;
                                                final View view2 = view;
                                                final ImageView imageView2 = imageView;
                                                final ProgressBar progressBar2 = progressBar;
                                                desbanidActivity.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.23.4.1JatoImageLoader.1.1
                                                    @Override // java.lang.Runnable
                                                    public void run() {
                                                        try {
                                                            if (bitmap2 != null) {
                                                                if (view2 != null) {
                                                                    view2.setVisibility(0);
                                                                }
                                                                imageView2.setImageBitmap(bitmap2);
                                                                imageView2.setAlpha(0.0f);
                                                                imageView2.animate().alpha(1.0f).setDuration(180L).start();
                                                            } else {
                                                                imageView2.setAlpha(1.0f);
                                                                if (view2 != null) {
                                                                    C1JatoImageLoader.this.removeFailedView(view2);
                                                                }
                                                            }
                                                            C1JatoImageLoader.this.showLoading(progressBar2, false);
                                                        } catch (Exception e8) {
                                                        }
                                                    }
                                                });
                                            }
                                        });
                                    }
                                }
                            }
                        } else {
                            showLoading(progressBar, true);
                            imageView.setAlpha(0.18f);
                            bitmapDecode = decode(str);
                            if (bitmapDecode != null) {
                                if (strCacheKey.length() > 0) {
                                    this.val$JATO_FF_BITMAP_CACHE.put(strCacheKey, bitmapDecode);
                                }
                                imageView.setImageBitmap(bitmapDecode);
                                imageView.setAlpha(1.0f);
                                showLoading(progressBar, false);
                                if (view != null) {
                                    view.setVisibility(0);
                                }
                            } else {
                                arrayList = new ArrayList();
                                if (str2 == null) {
                                    strTrim = "";
                                } else {
                                    strTrim = str2.trim();
                                }
                                if (str3 == null) {
                                    strTrim2 = "";
                                } else {
                                    strTrim2 = str3.replaceAll("\\D+", "").trim();
                                }
                                if (strTrim.startsWith("https://")) {
                                    arrayList.add(strTrim);
                                }
                                if (strTrim2.length() > 0) {
                                    str4 = "https://cdn.jsdelivr.net/gh/ShahGCreator/icon@main/PNG/" + strTrim2 + ".png";
                                    str5 = "https://www.dl.cdn.freefireofficial.com/icons/" + strTrim2 + ".png";
                                    if (!arrayList.contains(str4)) {
                                        arrayList.add(str4);
                                    }
                                    if (!arrayList.contains(str5)) {
                                        arrayList.add(str5);
                                    }
                                }
                                if (arrayList.size() == 0) {
                                    if (strCacheKey.length() > 0) {
                                        this.val$JATO_FF_FAILED_IMAGE_CACHE.put(strCacheKey, Boolean.TRUE);
                                    }
                                    showLoading(progressBar, false);
                                    imageView.setAlpha(1.0f);
                                    if (view != null) {
                                        removeFailedView(view);
                                    }
                                } else {
                                    ExecutorService executorService2 = this.val$JATO_IMG_POOL;
                                    final ConcurrentHashMap concurrentHashMap3 = this.val$JATO_FF_BITMAP_CACHE;
                                    final ConcurrentHashMap concurrentHashMap4 = this.val$JATO_FF_FAILED_IMAGE_CACHE;
                                    executorService2.submit(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.23.4.1JatoImageLoader.1
                                        @Override // java.lang.Runnable
                                        public void run() throws Throwable {
                                            final Bitmap bitmap2;
                                            Throwable th;
                                            InputStream inputStream;
                                            HttpURLConnection httpURLConnection;
                                            HttpURLConnection httpURLConnection2;
                                            Iterator it = arrayList.iterator();
                                            Bitmap bitmapTransparentEdgeBackground = null;
                                            while (true) {
                                                if (it.hasNext()) {
                                                    try {
                                                        httpURLConnection2 = (HttpURLConnection) new URL((String) it.next()).openConnection();
                                                        try {
                                                            httpURLConnection2.setConnectTimeout(8000);
                                                            httpURLConnection2.setReadTimeout(15000);
                                                            httpURLConnection2.setUseCaches(true);
                                                            httpURLConnection2.setRequestProperty("Accept", "image/*");
                                                            httpURLConnection2.setRequestProperty("User-Agent", "JatoADB/35.6 PNG");
                                                            int responseCode = httpURLConnection2.getResponseCode();
                                                            if (responseCode < 200 || responseCode >= 300) {
                                                                inputStream = null;
                                                            } else {
                                                                inputStream = httpURLConnection2.getInputStream();
                                                                try {
                                                                    bitmapTransparentEdgeBackground = C1JatoImageLoader.this.transparentEdgeBackground(BitmapFactory.decodeStream(inputStream));
                                                                    if (bitmapTransparentEdgeBackground != null) {
                                                                        if (inputStream != null) {
                                                                            try {
                                                                                inputStream.close();
                                                                            } catch (Exception e) {
                                                                            }
                                                                        }
                                                                        if (httpURLConnection2 != null) {
                                                                            httpURLConnection2.disconnect();
                                                                            bitmap2 = bitmapTransparentEdgeBackground;
                                                                            break;
                                                                        }
                                                                    }
                                                                } catch (Exception e2) {
                                                                    if (inputStream != null) {
                                                                        try {
                                                                            inputStream.close();
                                                                        } catch (Exception e3) {
                                                                        }
                                                                    }
                                                                    if (httpURLConnection2 != null) {
                                                                        httpURLConnection2.disconnect();
                                                                    }
                                                                } catch (Throwable th2) {
                                                                    th = th2;
                                                                    httpURLConnection = httpURLConnection2;
                                                                    if (inputStream != null) {
                                                                        try {
                                                                            inputStream.close();
                                                                        } catch (Exception e4) {
                                                                        }
                                                                    }
                                                                    if (httpURLConnection == null) {
                                                                        throw th;
                                                                    }
                                                                    httpURLConnection.disconnect();
                                                                    throw th;
                                                                }
                                                            }
                                                            if (inputStream != null) {
                                                                try {
                                                                    inputStream.close();
                                                                } catch (Exception e5) {
                                                                }
                                                            }
                                                            if (httpURLConnection2 != null) {
                                                                httpURLConnection2.disconnect();
                                                            }
                                                        } catch (Exception e6) {
                                                            inputStream = null;
                                                        } catch (Throwable th3) {
                                                            th = th3;
                                                            inputStream = null;
                                                            httpURLConnection = httpURLConnection2;
                                                        }
                                                    } catch (Exception e7) {
                                                        inputStream = null;
                                                        httpURLConnection2 = null;
                                                    } catch (Throwable th4) {
                                                        th = th4;
                                                        inputStream = null;
                                                        httpURLConnection = null;
                                                    }
                                                }
                                                bitmap2 = bitmapTransparentEdgeBackground;
                                                break;
                                            }
                                            if (bitmap2 != null && strCacheKey.length() > 0) {
                                                concurrentHashMap3.put(strCacheKey, bitmap2);
                                            }
                                            if (bitmap2 == null && strCacheKey.length() > 0) {
                                                concurrentHashMap4.put(strCacheKey, Boolean.TRUE);
                                            }
                                            DesbanidActivity desbanidActivity = DesbanidActivity.this;
                                            final View view2 = view;
                                            final ImageView imageView2 = imageView;
                                            final ProgressBar progressBar2 = progressBar;
                                            desbanidActivity.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.23.4.1JatoImageLoader.1.1
                                                @Override // java.lang.Runnable
                                                public void run() {
                                                    try {
                                                        if (bitmap2 != null) {
                                                            if (view2 != null) {
                                                                view2.setVisibility(0);
                                                            }
                                                            imageView2.setImageBitmap(bitmap2);
                                                            imageView2.setAlpha(0.0f);
                                                            imageView2.animate().alpha(1.0f).setDuration(180L).start();
                                                        } else {
                                                            imageView2.setAlpha(1.0f);
                                                            if (view2 != null) {
                                                                C1JatoImageLoader.this.removeFailedView(view2);
                                                            }
                                                        }
                                                        C1JatoImageLoader.this.showLoading(progressBar2, false);
                                                    } catch (Exception e8) {
                                                    }
                                                }
                                            });
                                        }
                                    });
                                }
                            }
                        }
                    } catch (Exception e) {
                    }
                }
            }

            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.DesbanidActivity$23$4$1JatoRainView, reason: invalid class name */
            final class C1JatoRainView extends View {
                final Paint p;
                private final /* synthetic */ float val$D;

                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                C1JatoRainView(Context context, float f) {
                    super(context);
                    this.val$D = f;
                    this.p = new Paint(1);
                    setClickable(false);
                    setFocusable(false);
                }

                @Override // android.view.View
                protected void onMeasure(int i, int i2) {
                    int mode = View.MeasureSpec.getMode(i2);
                    int mode2 = View.MeasureSpec.getMode(i);
                    if (mode != 1073741824) {
                        setMeasuredDimension(mode2 == 1073741824 ? View.MeasureSpec.getSize(i) : 0, 0);
                    } else {
                        super.onMeasure(i, i2);
                    }
                }

                @Override // android.view.View
                protected void onDraw(Canvas canvas) {
                    super.onDraw(canvas);
                    int width = getWidth();
                    int height = getHeight();
                    if (width > 0 && height > 0) {
                        long jUptimeMillis = SystemClock.uptimeMillis();
                        int i = 0;
                        while (true) {
                            int i2 = i;
                            if (i2 >= 22) {
                                break;
                            }
                            float f = ((((0.0048f + ((i2 % 6) * 5.5E-4f)) * jUptimeMillis) + ((i2 * 91) * this.val$D)) % (height + (120.0f * this.val$D))) - (60.0f * this.val$D);
                            float fMax = ((i2 * 113) + ((i2 * i2) * 17)) % Math.max(1, width);
                            float f2 = (5.0f + ((i2 % 4) * 2.4f)) * this.val$D;
                            this.p.setColor(Color.argb(((i2 % 5) * 6) + 16, 218, 231, 255));
                            this.p.setStrokeWidth((0.55f + ((i2 % 3) * 0.16f)) * this.val$D);
                            this.p.setStrokeCap(Paint.Cap.ROUND);
                            canvas.drawLine(fMax, f, (2.4f * this.val$D) + fMax, f + f2, this.p);
                            i = i2 + 1;
                        }
                        int i3 = 0;
                        while (true) {
                            int i4 = i3;
                            if (i4 < 13) {
                                float f3 = ((((0.0024f + ((i4 % 4) * 3.2E-4f)) * jUptimeMillis) + ((i4 * 137) * this.val$D)) % (height + (80.0f * this.val$D))) - (40.0f * this.val$D);
                                float fMax2 = ((i4 * 157) + ((i4 * i4) * 29)) % Math.max(1, width);
                                float f4 = (0.8f + ((i4 % 3) * 0.22f)) * this.val$D;
                                this.p.setColor(Color.argb(((i4 % 4) * 7) + 24, 238, 245, 255));
                                this.p.setStrokeWidth(0.55f * this.val$D);
                                canvas.drawLine(fMax2 - f4, f3, fMax2 + f4, f3, this.p);
                                canvas.drawLine(fMax2, f3 - f4, fMax2, f3 + f4, this.p);
                                i3 = i4 + 1;
                            } else {
                                postInvalidateDelayed(48L);
                                return;
                            }
                        }
                    }
                }
            }

            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.DesbanidActivity$23$4$1JatoMaxHeightFrame, reason: invalid class name */
            final class C1JatoMaxHeightFrame extends FrameLayout {
                final int maxH;

                C1JatoMaxHeightFrame(Context context, int i) {
                    super(context);
                    this.maxH = i;
                }

                @Override // android.widget.FrameLayout, android.view.View
                protected void onMeasure(int i, int i2) {
                    int iMin = this.maxH;
                    int size = View.MeasureSpec.getSize(i2);
                    if (View.MeasureSpec.getMode(i2) != 0 && size > 0) {
                        iMin = Math.min(iMin, size);
                    }
                    super.onMeasure(i, View.MeasureSpec.makeMeasureSpec(iMin, Integer.MIN_VALUE));
                }
            }

            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.DesbanidActivity$23$4$1ItemCard, reason: invalid class name */
            final class C1ItemCard {
                private final /* synthetic */ Activity val$A;
                private final /* synthetic */ int val$C_LINE;
                private final /* synthetic */ int val$C_RED;
                private final /* synthetic */ int val$C_TEXT;
                private final /* synthetic */ float val$D;
                private final /* synthetic */ C1JatoImageLoader val$imageLoader;

                C1ItemCard(Activity activity, float f, int i, int i2, int i3, C1JatoImageLoader c1JatoImageLoader) {
                    this.val$A = activity;
                    this.val$D = f;
                    this.val$C_LINE = i;
                    this.val$C_RED = i2;
                    this.val$C_TEXT = i3;
                    this.val$imageLoader = c1JatoImageLoader;
                }

                /* JADX WARN: Type inference fix 'apply assigned field type' failed
                java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
                	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
                	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
                	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
                 */
                LinearLayout make(JSONObject jSONObject, int i, boolean z) {
                    LinearLayout linearLayout = new LinearLayout(this.val$A);
                    linearLayout.setOrientation(1);
                    linearLayout.setGravity(1);
                    linearLayout.setPadding((int) (this.val$D * 3.0f), (int) (this.val$D * 3.0f), (int) (this.val$D * 3.0f), (int) (this.val$D * 3.0f));
                    GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{Color.parseColor("#111C31"), Color.parseColor("#0A1322")});
                    gradientDrawable.setCornerRadius(12.0f * this.val$D);
                    gradientDrawable.setStroke((int) (1.0f * this.val$D), this.val$C_LINE);
                    linearLayout.setBackground(gradientDrawable);
                    int i2 = i <= ((int) (this.val$D * 82.0f)) ? (int) (61.0f * this.val$D) : (int) (78.0f * this.val$D);
                    FrameLayout frameLayout = new FrameLayout(this.val$A);
                    GradientDrawable gradientDrawable2 = new GradientDrawable();
                    gradientDrawable2.setColor(Color.parseColor("#08111F"));
                    gradientDrawable2.setCornerRadius(9.0f * this.val$D);
                    frameLayout.setBackground(gradientDrawable2);
                    linearLayout.addView(frameLayout, new LinearLayout.LayoutParams(-1, i2));
                    ImageView imageView = new ImageView(this.val$A);
                    imageView.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
                    imageView.setPadding((int) (this.val$D * 3.0f), (int) (this.val$D * 3.0f), (int) (this.val$D * 3.0f), (int) (this.val$D * 3.0f));
                    frameLayout.addView(imageView, new FrameLayout.LayoutParams(-1, -1));
                    ProgressBar progressBar = new ProgressBar(this.val$A, null, android.R.attr.progressBarStyleSmall);
                    if (Build.VERSION.SDK_INT >= 21) {
                        progressBar.setIndeterminateTintList(ColorStateList.valueOf(this.val$C_RED));
                    }
                    FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams((int) (this.val$D * 21.0f), (int) (this.val$D * 21.0f));
                    layoutParams.gravity = 17;
                    frameLayout.addView(progressBar, layoutParams);
                    String strOptString = jSONObject != null ? jSONObject.optString(AnnotatedPrivateKey.LABEL, "Item") : "Item";
                    String strOptString2 = jSONObject != null ? jSONObject.optString("id", "") : "";
                    String strOptString3 = jSONObject != null ? jSONObject.optString("category", "") : "";
                    if (z) {
                        if (strOptString3.equals("personagem")) {
                            strOptString = "PERSONAGEM";
                        } else if (strOptString3.equals("arma")) {
                            strOptString = "ARMA EQUIPADA";
                        } else if (strOptString3.equals("roupa")) {
                            strOptString = "ROUPA";
                        } else if (strOptString3.equals("emblema")) {
                            strOptString = "EMBLEMA";
                        } else if (strOptString3.equals("pet")) {
                            strOptString = "PET";
                        }
                        TextView textView = new TextView(this.val$A);
                        textView.setText(String.valueOf(strOptString) + (strOptString2.trim().length() > 0 ? "\n#" + strOptString2.trim() : ""));
                        textView.setTextColor((strOptString3.equals("personagem") || strOptString3.equals("arma")) ? this.val$C_TEXT : Color.parseColor("#B9C5D8"));
                        textView.setTextSize(i <= ((int) (this.val$D * 82.0f)) ? 6.8f : 7.5f);
                        textView.setTypeface(Typeface.DEFAULT, (strOptString3.equals("personagem") || strOptString3.equals("arma")) ? 1 : 0);
                        textView.setGravity(17);
                        textView.setMaxLines(2);
                        textView.setEllipsize(TextUtils.TruncateAt.END);
                        textView.setLineSpacing(0.0f, 0.92f);
                        linearLayout.addView(textView, new LinearLayout.LayoutParams(-1, i <= ((int) (this.val$D * 82.0f)) ? (int) (27.0f * this.val$D) : (int) (29.0f * this.val$D)));
                    }
                    if (jSONObject != null) {
                        this.val$imageLoader.put(imageView, progressBar, jSONObject.optString("base64", ""), jSONObject.optString(ImagesContract.URL, jSONObject.optString("fallback_url", "")), strOptString2, linearLayout);
                    } else {
                        progressBar.setVisibility(8);
                        linearLayout.setVisibility(8);
                    }
                    return linearLayout;
                }
            }
        }
    }

    @Override // androidx.activity.ComponentActivity, android.app.Activity
    public void onBackPressed() {
        this.JATO.setTitle("Atenção");
        this.JATO.setMessage("Tem certeza que deseja sair?");
        this.JATO.setPositiveButton("Sim", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.25
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                DesbanidActivity.this.finish();
            }
        });
        this.JATO.setNegativeButton("Cancelar", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.DesbanidActivity.26
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
            }
        });
        this.JATO.create().show();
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
