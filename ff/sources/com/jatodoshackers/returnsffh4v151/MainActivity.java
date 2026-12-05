package com.jatodoshackers.returnsffh4v151;

import android.animation.ObjectAnimator;
import android.animation.ValueAnimator;
import android.app.Activity;
import android.app.AlertDialog;
import android.app.Dialog;
import android.app.DownloadManager;
import android.app.ProgressDialog;
import android.app.WallpaperManager;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.ContentResolver;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.content.res.ColorStateList;
import android.database.Cursor;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.ComposeShader;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PathMeasure;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.ClipDrawable;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.LayerDrawable;
import android.graphics.drawable.RippleDrawable;
import android.media.MediaPlayer;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.net.Uri;
import android.os.AsyncTask;
import android.os.BatteryManager;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.os.StrictMode;
import android.provider.DocumentsContract;
import android.provider.MediaStore;
import android.provider.Settings;
import android.text.Html;
import android.text.InputFilter;
import android.text.SpannableString;
import android.text.Spanned;
import android.text.TextPaint;
import android.text.TextUtils;
import android.text.style.ForegroundColorSpan;
import android.text.style.StyleSpan;
import android.text.util.Linkify;
import android.util.DisplayMetrics;
import android.util.SparseBooleanArray;
import android.util.TypedValue;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import android.view.ViewPropertyAnimator;
import android.view.Window;
import android.view.WindowManager;
import android.view.animation.AccelerateDecelerateInterpolator;
import android.view.animation.AlphaAnimation;
import android.view.animation.AnimationSet;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.LinearInterpolator;
import android.view.animation.OvershootInterpolator;
import android.view.inputmethod.InputMethodManager;
import android.webkit.CookieManager;
import android.webkit.MimeTypeMap;
import android.webkit.URLUtil;
import android.webkit.WebChromeClient;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.Button;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.ProgressBar;
import android.widget.RadioButton;
import android.widget.RadioGroup;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.Space;
import android.widget.Switch;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;
import androidx.core.app.ActivityCompat;
import androidx.core.app.NotificationCompat;
import androidx.core.content.ContextCompat;
import androidx.core.internal.view.SupportMenu;
import androidx.core.view.ViewCompat;
import androidx.core.view.accessibility.AccessibilityEventCompat;
import androidx.documentfile.provider.DocumentFile;
import androidx.exifinterface.media.ExifInterface;
import com.bumptech.glide.Glide;
import com.google.android.gms.tasks.OnCompleteListener;
import com.google.android.gms.tasks.Task;
import com.google.firebase.FirebaseApp;
import com.google.firebase.database.ChildEventListener;
import com.google.firebase.database.DataSnapshot;
import com.google.firebase.database.DatabaseError;
import com.google.firebase.database.DatabaseReference;
import com.google.firebase.database.FirebaseDatabase;
import com.google.firebase.database.GenericTypeIndicator;
import com.google.firebase.iid.FirebaseInstanceId;
import com.google.firebase.iid.InstanceIdResult;
import com.google.gson.Gson;
import com.google.gson.reflect.TypeToken;
import com.sdsmdg.tastytoast.TastyToast;
import de.hdodenhof.circleimageview.CircleImageView;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.MalformedURLException;
import java.net.URL;
import java.net.URLConnection;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.HashMap;
import java.util.Locale;
import java.util.Random;
import java.util.Timer;
import java.util.TimerTask;
import java.util.concurrent.atomic.AtomicBoolean;
import kotlinx.coroutines.DebugKt;
import org.apache.http.HttpHost;
import org.apache.http.cookie.SM;

/* JADX INFO: loaded from: classes88.dex */
public class MainActivity extends AppCompatActivity {
    static final int OLD_REQUEST = 2000;
    static final int REQUEST_CODE = 333;
    private static final int new_folder = 43;
    private AlertDialog.Builder AlertaPermissao;
    private AlertDialog.Builder AlertaSair;
    private AlertDialog.Builder AlertaUpdate;
    private AlertDialog.Builder AlertaWallPaper;
    private AlertDialog.Builder Desabilitado;
    private AlertDialog.Builder Dialog;
    private LinearLayout Hours;
    private ImageView ImgBotao;
    private ImageView ImgFFH4X;
    private ImageView ImgFreeFire;
    private AlertDialog.Builder JatoDosHackers;
    private LinearLayout L;
    private LinearLayout Linear;
    private double PermissionNumber;
    private LinearLayout PmmLayout;
    private SharedPreferences SP;
    private AlertDialog.Builder Tet;
    private TextView TxtData;
    private TextView TxtFFH4X;
    private TextView TxtFreeFire;
    private OnCompleteListener YourCouldMessage_onCompleteListener;
    private ChildEventListener _feedb_child_listener;
    private RequestNetwork.RequestListener _net_request_listener;
    private ChildEventListener _notifications_child_listener;
    private RequestNetwork.RequestListener _vvvv_request_listener;
    private AlertDialog.Builder a;
    private AlertDialog.Builder aceitar;
    private AlertDialog.Builder apk;
    private AlertDialog.Builder arwu;
    private AlertDialog.Builder backs;
    private AlertDialog.Builder brasileiro;
    private AlertDialog.Builder bs;
    private Button btnTutorial;
    private Button button1;
    private Button button10;
    private Button button11;
    private Button button3;
    private Button button4;
    private Button button7;
    private Button button8;
    private Button button9;
    private AlertDialog.Builder bvs;
    private AlertDialog.Builder canais;
    private AlertDialog.Builder cf;
    private CircleImageView circleimageview3;
    private CircleImageView circleimageview4;
    private TextView concat;
    private SharedPreferences country;
    private AlertDialog.Builder ct;
    private TimerTask d;
    private DocumentFile dFile;
    private AlertDialog.Builder dgescuro;
    private AlertDialog.Builder dgobb;
    private AlertDialog.Builder dialogupdate;
    private AlertDialog.Builder diminha;
    private View displayView;
    private AlertDialog.Builder dvip;
    private AlertDialog.Builder eii;
    private LinearLayout expandedmods;
    private AlertDialog.Builder falhou;
    private SharedPreferences fd;
    private AlertDialog.Builder fdd;
    private AlertDialog.Builder fechar;
    private AlertDialog.Builder fecharv;
    private AlertDialog.Builder fecharx;
    private AlertDialog.Builder ffmanager;
    private LinearLayout freefire;
    private AlertDialog.Builder fundosold;
    private AlertDialog.Builder fundosoldd;
    private AlertDialog.Builder fwd;
    private AlertDialog.Builder gle;
    private AlertDialog.Builder gods;
    private HorizontalScrollView hscroll1;
    private ImageView imageview1;
    private ImageView imageview11;
    private ImageView imageview12;
    private ImageView imageview13;
    private ImageView imageview14;
    private ImageView imageview15;
    private ImageView imageview16;
    private ImageView imageview17;
    private ImageView imageview18_diamantes;
    private ImageView imageview19;
    private ImageView imageview2;
    private ImageView imageview20;
    private ImageView imageview21;
    private ImageView imageview3;
    private ImageView imageview4;
    private ImageView imageview5;
    private WindowManager.LayoutParams layoutParams;
    private LinearLayout linear1;
    private LinearLayout linear10;
    private LinearLayout linear11;
    private LinearLayout linear12;
    private LinearLayout linear13;
    private LinearLayout linear14;
    private LinearLayout linear15;
    private LinearLayout linear19;
    private LinearLayout linear20;
    private LinearLayout linear22;
    private LinearLayout linear26;
    private LinearLayout linear28;
    private LinearLayout linear29;
    private LinearLayout linear3;
    private LinearLayout linear30;
    private LinearLayout linear31;
    private LinearLayout linear34;
    private LinearLayout linear35;
    private LinearLayout linear36;
    private LinearLayout linear37;
    private LinearLayout linear4;
    private LinearLayout linear40;
    private LinearLayout linear41;
    private LinearLayout linear42;
    private LinearLayout linear43;
    private LinearLayout linear44;
    private LinearLayout linear45;
    private LinearLayout linear46;
    private LinearLayout linear5;
    private LinearLayout linear51;
    private LinearLayout linear52;
    private LinearLayout linear53;
    private LinearLayout linear54;
    private LinearLayout linear56;
    private LinearLayout linear6;
    private LinearLayout linear7;
    private LinearLayout linear8;
    private LinearLayout linear9;
    private LinearLayout linearObb;
    private LinearLayout linearPSTeam;
    private LinearLayout linear_diamantes;
    private LinearLayout linearapk;
    private LinearLayout linearmidss;
    private LinearLayout linearmod;
    private AlertDialog.Builder menu;
    private AlertDialog.Builder mews;
    private MediaPlayer mk;
    private AlertDialog.Builder mtg;
    private Uri muri;
    private RequestNetwork net;
    private AlertDialog.Builder obbhds;
    private TimerTask odio;
    private AlertDialog.Builder open;
    private SharedPreferences osso;
    private AlertDialog.Builder pm;
    private AlertDialog.Builder pmm;
    private AlertDialog.Builder pontos;
    private AlertDialog.Builder pqps;
    private AlertDialog.Builder prgs;
    private ProgressDialog prog;
    private AlertDialog.Builder progmoew;
    private ProgressBar progressbar1;
    private ProgressBar progressbar2;
    private ProgressBar progressbar3;
    private ProgressDialog progressdialog;
    private AlertDialog.Builder progs;
    private AlertDialog.Builder psdialog;
    private AlertDialog.Builder psdialogz;
    private AlertDialog.Builder psteamm;
    private AlertDialog.Builder psteamms;
    private AlertDialog.Builder pxt;
    private AlertDialog.Builder q;
    private AlertDialog.Builder recev;
    private AlertDialog.Builder rel;
    private AlertDialog.Builder salg;
    private TimerTask segundos;
    private SharedPreferences sha;
    private AlertDialog.Builder skxb;
    private TimerTask t;
    private AlertDialog.Builder teste;
    private TextView textview1;
    private TextView textview12;
    private TextView textview13;
    private TextView textview14;
    private TextView textview15;
    private TextView textview16;
    private TextView textview17;
    private TextView textview2;
    private TextView textview22;
    private TextView textview24;
    private TextView textview26;
    private TextView textview27;
    private TextView textview36;
    private TextView textview38;
    private TextView textview39;
    private TextView textview4;
    private TextView textview40;
    private TextView textview41;
    private TextView textview42;
    private TextView textview43;
    private TextView textview44;
    private TextView textview45;
    private TextView textview46;
    private TextView textview47;
    private TextView textview49;
    private TextView textview5;
    private TextView textview50;
    private TextView textview51;
    private TextView textview52;
    private TextView textview52_diamantes;
    private TextView textview55;
    private TextView textview56;
    private TextView textview59;
    private TextView textview61;
    private TextView textview62;
    private TextView textview7;
    private TextView textview8;
    private TextView textview9;
    private TimerTask time;
    private TimerTask timer;
    private AlertDialog.Builder tt;
    private TextView txtFonts;
    private TextView txtModelo;
    private AlertDialog.Builder v;
    private AlertDialog.Builder vc;
    private AlertDialog.Builder vers;
    private AlertDialog.Builder vip;
    private AlertDialog.Builder vipjato;
    private ScrollView vscroll1;
    private ScrollView vscroll3;
    private AlertDialog.Builder vtem;
    private AlertDialog.Builder vv;
    private RequestNetwork vvvv;
    private SharedPreferences wallpaper;
    private WebView webview1;
    private OnCompleteListener whenAppISClosed_onCompleteListener;
    private WindowManager windowManager;
    private AlertDialog.Builder zs;
    private Timer _timer = new Timer();
    private FirebaseDatabase _firebase = FirebaseDatabase.getInstance();
    private String model = "";
    private String padrao = "";
    private String novo = "";
    private String latest_version = "";
    private String versao = "";
    private double aimbot = 0.0d;
    private double name = 0.0d;
    private double IconeAlpha = 0.0d;
    private double NewAikbot = 0.0d;
    private double ShowPass = 0.0d;
    private String out = "";
    private double gelo = 0.0d;
    private double wukong = 0.0d;
    private double localizar = 0.0d;
    private double moedas = 0.0d;
    private String Anonymousxc = "";
    private double psEsp = 0.0d;
    private double psAimbot = 0.0d;
    private double Andar = 0.0d;
    private double Bolha = 0.0d;
    private double Atirar = 0.0d;
    private double psWukong = 0.0d;
    private double psWalll = 0.0d;
    private double lcGelo = 0.0d;
    private double lcMoedas = 0.0d;
    private double icVisivel = 0.0d;
    private String release = "";
    private HashMap<String, Object> m = new HashMap<>();
    private HashMap<String, Object> m1 = new HashMap<>();
    private double SelectedPosition = 0.0d;
    private boolean cc = false;
    private String id = "";
    private double onPsAim = 0.0d;
    private double OnPsV2 = 0.0d;
    private double Kbn = 0.0d;
    private double vh = 0.0d;
    private double EspV2 = 0.0d;
    private double kqdb = 0.0d;
    private double wallGelV2 = 0.0d;
    private double ca = 0.0d;
    private double ksz = 0.0d;
    private double kX = 0.0d;
    private double kznx = 0.0d;
    private double url = 0.0d;
    private String uri = "";
    private String Chave = "";
    private HashMap<String, Object> map = new HashMap<>();
    private String currentTime = "";
    private String currentDate = "";
    private double n = 0.0d;
    private String pathOut = "";
    private double headshot = 0.0d;
    private double balamagica = 0.0d;
    private double x = 0.0d;
    private String language = "";
    private String YourPath = "";
    private ArrayList<HashMap<String, Object>> maplist = new ArrayList<>();
    private ArrayList<String> Items = new ArrayList<>();
    private ArrayList<String> pegarapido = new ArrayList<>();
    private ArrayList<HashMap<String, Object>> listmap = new ArrayList<>();
    private ArrayList<String> jf = new ArrayList<>();
    private Calendar horas = Calendar.getInstance();
    private Intent yt = new Intent();
    private Intent links = new Intent();
    private Intent b = new Intent();
    private Intent newapks = new Intent();
    private Calendar rastro = Calendar.getInstance();
    private Intent mp = new Intent();
    private Intent hat = new Intent();
    private Intent sed = new Intent();
    private Intent intent = new Intent();
    private Intent telanova = new Intent();
    private Intent menusZ = new Intent();
    private Intent Jato_Mods = new Intent();
    private Intent dix = new Intent();
    private Intent mond = new Intent();
    private Intent pd = new Intent();
    private Intent men = new Intent();
    private DatabaseReference notifications = this._firebase.getReference("notifications");
    private Intent down = new Intent();
    private Intent testes = new Intent();
    private Intent rato = new Intent();
    private Intent det = new Intent();
    private Intent siturl = new Intent();
    private Intent papel = new Intent();
    private Intent btt = new Intent();
    private DatabaseReference feedb = this._firebase.getReference("feedb");
    private boolean fromStorage = false;
    private Intent i = new Intent();
    private String uriFor1 = "";
    private String uriFor2 = "";

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) throws Throwable {
        super.onCreate(bundle);
        setContentView(R.layout.main);
        initialize(bundle);
        FirebaseApp.initializeApp(this);
        if (ContextCompat.checkSelfPermission(this, "android.permission.READ_EXTERNAL_STORAGE") == -1 || ContextCompat.checkSelfPermission(this, "android.permission.WRITE_EXTERNAL_STORAGE") == -1) {
            ActivityCompat.requestPermissions(this, new String[]{"android.permission.READ_EXTERNAL_STORAGE", "android.permission.WRITE_EXTERNAL_STORAGE"}, 1000);
        } else {
            initializeLogic();
        }
    }

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, android.app.Activity
    public void onRequestPermissionsResult(int i, String[] strArr, int[] iArr) throws Throwable {
        super.onRequestPermissionsResult(i, strArr, iArr);
        if (i == 1000) {
            initializeLogic();
        }
    }

    private void initialize(Bundle bundle) {
        this.linearmidss = (LinearLayout) findViewById(R.id.linearmidss);
        this.linear46 = (LinearLayout) findViewById(R.id.linear46);
        this.Linear = (LinearLayout) findViewById(R.id.Linear);
        this.linearapk = (LinearLayout) findViewById(R.id.linearapk);
        this.linear30 = (LinearLayout) findViewById(R.id.linear30);
        this.linear29 = (LinearLayout) findViewById(R.id.linear29);
        this.linear15 = (LinearLayout) findViewById(R.id.linear15);
        this.imageview13 = (ImageView) findViewById(R.id.imageview13);
        this.textview1 = (TextView) findViewById(R.id.textview1);
        this.linear3 = (LinearLayout) findViewById(R.id.linear3);
        this.linear4 = (LinearLayout) findViewById(R.id.linear4);
        this.linear1 = (LinearLayout) findViewById(R.id.linear1);
        this.linear10 = (LinearLayout) findViewById(R.id.linear10);
        this.linear11 = (LinearLayout) findViewById(R.id.linear11);
        this.linear12 = (LinearLayout) findViewById(R.id.linear12);
        this.linear5 = (LinearLayout) findViewById(R.id.linear5);
        this.linear6 = (LinearLayout) findViewById(R.id.linear6);
        this.linear7 = (LinearLayout) findViewById(R.id.linear7);
        this.linear8 = (LinearLayout) findViewById(R.id.linear8);
        this.linear9 = (LinearLayout) findViewById(R.id.linear9);
        this.textview9 = (TextView) findViewById(R.id.textview9);
        this.button1 = (Button) findViewById(R.id.button1);
        this.btnTutorial = (Button) findViewById(R.id.btnTutorial);
        this.button3 = (Button) findViewById(R.id.button3);
        this.textview17 = (TextView) findViewById(R.id.textview17);
        this.textview5 = (TextView) findViewById(R.id.textview5);
        this.txtModelo = (TextView) findViewById(R.id.txtModelo);
        this.textview7 = (TextView) findViewById(R.id.textview7);
        this.textview8 = (TextView) findViewById(R.id.textview8);
        this.vscroll1 = (ScrollView) findViewById(R.id.vscroll1);
        this.textview12 = (TextView) findViewById(R.id.textview12);
        this.progressbar1 = (ProgressBar) findViewById(R.id.progressbar1);
        this.textview4 = (TextView) findViewById(R.id.textview4);
        this.textview56 = (TextView) findViewById(R.id.textview56);
        this.imageview20 = (ImageView) findViewById(R.id.imageview20);
        this.concat = (TextView) findViewById(R.id.concat);
        this.linear34 = (LinearLayout) findViewById(R.id.linear34);
        this.linear51 = (LinearLayout) findViewById(R.id.linear51);
        this.linear36 = (LinearLayout) findViewById(R.id.linear36);
        this.L = (LinearLayout) findViewById(R.id.L);
        this.TxtData = (TextView) findViewById(R.id.TxtData);
        this.linear56 = (LinearLayout) findViewById(R.id.linear56);
        this.textview62 = (TextView) findViewById(R.id.textview62);
        this.textview36 = (TextView) findViewById(R.id.textview36);
        this.imageview4 = (ImageView) findViewById(R.id.imageview4);
        this.textview59 = (TextView) findViewById(R.id.textview59);
        this.imageview21 = (ImageView) findViewById(R.id.imageview21);
        this.textview61 = (TextView) findViewById(R.id.textview61);
        this.hscroll1 = (HorizontalScrollView) findViewById(R.id.hscroll1);
        this.linear52 = (LinearLayout) findViewById(R.id.linear52);
        this.expandedmods = (LinearLayout) findViewById(R.id.expandedmods);
        this.freefire = (LinearLayout) findViewById(R.id.freefire);
        this.linearmod = (LinearLayout) findViewById(R.id.linearmod);
        this.PmmLayout = (LinearLayout) findViewById(R.id.PmmLayout);
        this.linear35 = (LinearLayout) findViewById(R.id.linear35);
        this.linear37 = (LinearLayout) findViewById(R.id.linear37);
        this.linear28 = (LinearLayout) findViewById(R.id.linear28);
        this.linear14 = (LinearLayout) findViewById(R.id.linear14);
        this.linearPSTeam = (LinearLayout) findViewById(R.id.linearPSTeam);
        this.linear_diamantes = (LinearLayout) findViewById(R.id.linear_diamantes);
        this.linearObb = (LinearLayout) findViewById(R.id.linearObb);
        this.linear45 = (LinearLayout) findViewById(R.id.linear45);
        this.linear13 = (LinearLayout) findViewById(R.id.linear13);
        this.ImgFreeFire = (ImageView) findViewById(R.id.ImgFreeFire);
        this.TxtFreeFire = (TextView) findViewById(R.id.TxtFreeFire);
        this.ImgFFH4X = (ImageView) findViewById(R.id.ImgFFH4X);
        this.TxtFFH4X = (TextView) findViewById(R.id.TxtFFH4X);
        this.imageview1 = (ImageView) findViewById(R.id.imageview1);
        this.textview2 = (TextView) findViewById(R.id.textview2);
        this.imageview15 = (ImageView) findViewById(R.id.imageview15);
        this.textview41 = (TextView) findViewById(R.id.textview41);
        this.imageview16 = (ImageView) findViewById(R.id.imageview16);
        this.textview42 = (TextView) findViewById(R.id.textview42);
        this.imageview11 = (ImageView) findViewById(R.id.imageview11);
        this.textview26 = (TextView) findViewById(R.id.textview26);
        this.imageview5 = (ImageView) findViewById(R.id.imageview5);
        this.textview16 = (TextView) findViewById(R.id.textview16);
        this.imageview2 = (ImageView) findViewById(R.id.imageview2);
        this.textview13 = (TextView) findViewById(R.id.textview13);
        this.imageview18_diamantes = (ImageView) findViewById(R.id.imageview18_diamantes);
        this.textview52_diamantes = (TextView) findViewById(R.id.textview52_diamantes);
        this.imageview19 = (ImageView) findViewById(R.id.imageview19);
        this.textview55 = (TextView) findViewById(R.id.textview55);
        this.imageview17 = (ImageView) findViewById(R.id.imageview17);
        this.textview52 = (TextView) findViewById(R.id.textview52);
        this.imageview3 = (ImageView) findViewById(R.id.imageview3);
        this.textview14 = (TextView) findViewById(R.id.textview14);
        this.vscroll3 = (ScrollView) findViewById(R.id.vscroll3);
        this.linear53 = (LinearLayout) findViewById(R.id.linear53);
        this.linear54 = (LinearLayout) findViewById(R.id.linear54);
        this.linear20 = (LinearLayout) findViewById(R.id.linear20);
        this.txtFonts = (TextView) findViewById(R.id.txtFonts);
        this.linear26 = (LinearLayout) findViewById(R.id.linear26);
        this.textview24 = (TextView) findViewById(R.id.textview24);
        this.textview43 = (TextView) findViewById(R.id.textview43);
        this.progressbar3 = (ProgressBar) findViewById(R.id.progressbar3);
        this.button4 = (Button) findViewById(R.id.button4);
        this.linear31 = (LinearLayout) findViewById(R.id.linear31);
        this.linear22 = (LinearLayout) findViewById(R.id.linear22);
        this.linear40 = (LinearLayout) findViewById(R.id.linear40);
        this.linear43 = (LinearLayout) findViewById(R.id.linear43);
        this.textview50 = (TextView) findViewById(R.id.textview50);
        this.linear44 = (LinearLayout) findViewById(R.id.linear44);
        this.button11 = (Button) findViewById(R.id.button11);
        this.circleimageview3 = (CircleImageView) findViewById(R.id.circleimageview3);
        this.webview1 = (WebView) findViewById(R.id.webview1);
        this.webview1.getSettings().setJavaScriptEnabled(true);
        this.webview1.getSettings().setSupportZoom(true);
        this.textview22 = (TextView) findViewById(R.id.textview22);
        this.circleimageview4 = (CircleImageView) findViewById(R.id.circleimageview4);
        this.imageview12 = (ImageView) findViewById(R.id.imageview12);
        this.textview27 = (TextView) findViewById(R.id.textview27);
        this.linear19 = (LinearLayout) findViewById(R.id.linear19);
        this.linear41 = (LinearLayout) findViewById(R.id.linear41);
        this.linear42 = (LinearLayout) findViewById(R.id.linear42);
        this.textview44 = (TextView) findViewById(R.id.textview44);
        this.textview45 = (TextView) findViewById(R.id.textview45);
        this.textview46 = (TextView) findViewById(R.id.textview46);
        this.textview47 = (TextView) findViewById(R.id.textview47);
        this.textview49 = (TextView) findViewById(R.id.textview49);
        this.textview15 = (TextView) findViewById(R.id.textview15);
        this.ImgBotao = (ImageView) findViewById(R.id.ImgBotao);
        this.button8 = (Button) findViewById(R.id.button8);
        this.imageview14 = (ImageView) findViewById(R.id.imageview14);
        this.textview38 = (TextView) findViewById(R.id.textview38);
        this.Hours = (LinearLayout) findViewById(R.id.Hours);
        this.progressbar2 = (ProgressBar) findViewById(R.id.progressbar2);
        this.textview39 = (TextView) findViewById(R.id.textview39);
        this.button7 = (Button) findViewById(R.id.button7);
        this.button9 = (Button) findViewById(R.id.button9);
        this.textview40 = (TextView) findViewById(R.id.textview40);
        this.button10 = (Button) findViewById(R.id.button10);
        this.textview51 = (TextView) findViewById(R.id.textview51);
        this.net = new RequestNetwork(this);
        this.AlertaPermissao = new AlertDialog.Builder(this);
        this.wallpaper = getSharedPreferences("wallpaper", 0);
        this.AlertaWallPaper = new AlertDialog.Builder(this);
        this.a = new AlertDialog.Builder(this);
        this.AlertaSair = new AlertDialog.Builder(this);
        this.JatoDosHackers = new AlertDialog.Builder(this);
        this.vc = new AlertDialog.Builder(this);
        this.rel = new AlertDialog.Builder(this);
        this.Desabilitado = new AlertDialog.Builder(this);
        this.menu = new AlertDialog.Builder(this);
        this.fechar = new AlertDialog.Builder(this);
        this.v = new AlertDialog.Builder(this);
        this.arwu = new AlertDialog.Builder(this);
        this.AlertaUpdate = new AlertDialog.Builder(this);
        this.falhou = new AlertDialog.Builder(this);
        this.fecharv = new AlertDialog.Builder(this);
        this.pmm = new AlertDialog.Builder(this);
        this.pm = new AlertDialog.Builder(this);
        this.mews = new AlertDialog.Builder(this);
        this.osso = getSharedPreferences("soos", 0);
        this.SP = getSharedPreferences("SP", 0);
        this.dialogupdate = new AlertDialog.Builder(this);
        this.apk = new AlertDialog.Builder(this);
        this.skxb = new AlertDialog.Builder(this);
        this.vers = new AlertDialog.Builder(this);
        this.psteamm = new AlertDialog.Builder(this);
        this.vv = new AlertDialog.Builder(this);
        this.brasileiro = new AlertDialog.Builder(this);
        this.country = getSharedPreferences("country", 0);
        this.diminha = new AlertDialog.Builder(this);
        this.q = new AlertDialog.Builder(this);
        this.vvvv = new RequestNetwork(this);
        this.cf = new AlertDialog.Builder(this);
        this.pxt = new AlertDialog.Builder(this);
        this.tt = new AlertDialog.Builder(this);
        this.salg = new AlertDialog.Builder(this);
        this.ffmanager = new AlertDialog.Builder(this);
        this.Dialog = new AlertDialog.Builder(this);
        this.bs = new AlertDialog.Builder(this);
        this.gods = new AlertDialog.Builder(this);
        this.fdd = new AlertDialog.Builder(this);
        this.teste = new AlertDialog.Builder(this);
        this.open = new AlertDialog.Builder(this);
        this.fecharx = new AlertDialog.Builder(this);
        this.gle = new AlertDialog.Builder(this);
        this.aceitar = new AlertDialog.Builder(this);
        this.bvs = new AlertDialog.Builder(this);
        this.Tet = new AlertDialog.Builder(this);
        this.pqps = new AlertDialog.Builder(this);
        this.progmoew = new AlertDialog.Builder(this);
        this.fwd = new AlertDialog.Builder(this);
        this.recev = new AlertDialog.Builder(this);
        this.pontos = new AlertDialog.Builder(this);
        this.prgs = new AlertDialog.Builder(this);
        this.backs = new AlertDialog.Builder(this);
        this.progs = new AlertDialog.Builder(this);
        this.dvip = new AlertDialog.Builder(this);
        this.obbhds = new AlertDialog.Builder(this);
        this.dgobb = new AlertDialog.Builder(this);
        this.psdialog = new AlertDialog.Builder(this);
        this.canais = new AlertDialog.Builder(this);
        this.eii = new AlertDialog.Builder(this);
        this.psdialogz = new AlertDialog.Builder(this);
        this.dgescuro = new AlertDialog.Builder(this);
        this.vipjato = new AlertDialog.Builder(this);
        this.psteamms = new AlertDialog.Builder(this);
        this.vip = new AlertDialog.Builder(this);
        this.zs = new AlertDialog.Builder(this);
        this.mtg = new AlertDialog.Builder(this);
        this.ct = new AlertDialog.Builder(this);
        this.vtem = new AlertDialog.Builder(this);
        this.fd = getSharedPreferences("fd", 0);
        this.fundosoldd = new AlertDialog.Builder(this);
        this.fundosold = new AlertDialog.Builder(this);
        this.button1.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.b.setAction("android.intent.action.VIEW");
                MainActivity.this.b.setData(Uri.parse(((HashMap) MainActivity.this.maplist.get(0)).get("linkdownload").toString()));
                MainActivity.this.startActivity(MainActivity.this.b);
            }
        });
        this.btnTutorial.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.b.setAction("android.intent.action.VIEW");
                MainActivity.this.b.setData(Uri.parse(((HashMap) MainActivity.this.maplist.get(0)).get("linktutorial").toString()));
                MainActivity.this.startActivity(MainActivity.this.b);
            }
        });
        this.button3.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.tt.setTitle("Atenção");
                MainActivity.this.tt.setMessage("Na próxima tela as funções não ira funciona, pos a versão do seu Android é ".concat(MainActivity.this.release.concat(". recomendo baixar a obb e seguir o tutorial, use o Free Fire Max!")));
                MainActivity.this.tt.setPositiveButton("ok!", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.3.1
                    @Override // android.content.DialogInterface.OnClickListener
                    public void onClick(DialogInterface dialogInterface, int i) {
                        MainActivity.this.Linear.setVisibility(0);
                        MainActivity.this.linearmidss.setVisibility(8);
                    }
                });
                MainActivity.this.tt.create().show();
            }
        });
        this.textview17.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
            }
        });
        this.textview5.setOnLongClickListener(new View.OnLongClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.5
            @Override // android.view.View.OnLongClickListener
            public boolean onLongClick(View view) {
                return true;
            }
        });
        this.textview36.setOnClickListener(new AnonymousClass6());
        this.imageview4.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.7
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
            }
        });
        this.textview59.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.8
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.papel.setClass(MainActivity.this.getApplicationContext(), TesteActivity.class);
                MainActivity.this.startActivity(MainActivity.this.papel);
            }
        });
        this.imageview21.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.9
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.btt.setClass(MainActivity.this.getApplicationContext(), H4xBotActivity.class);
                MainActivity.this.startActivity(MainActivity.this.btt);
            }
        });
        this.textview61.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.10
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.btt.setClass(MainActivity.this.getApplicationContext(), H4xBotActivity.class);
                MainActivity.this.startActivity(MainActivity.this.btt);
            }
        });
        this.freefire.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.11
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
            }
        });
        this.linear35.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.12
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
            }
        });
        this.linear37.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.13
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
            }
        });
        this.linearObb.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.14
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
            }
        });
        this.linear45.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.15
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
            }
        });
        this.linear13.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.16
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
            }
        });
        this.linear26.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.17
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
            }
        });
        this.button4.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.18
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
            }
        });
        this.linear31.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.19
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                try {
                    MainActivity.this.uri = "com.jatodoshackers.returnsffh4v151";
                    String str = "";
                    try {
                        str = MainActivity.this.getPackageManager().getPackageInfo(MainActivity.this.uri, 1).applicationInfo.publicSourceDir;
                    } catch (Exception e) {
                        Toast.makeText(MainActivity.this.getApplicationContext(), "Pacote não instalado, instale antes de compartilhar", 1).show();
                    }
                    StrictMode.setVmPolicy(new StrictMode.VmPolicy.Builder().build());
                    Intent intent = new Intent("android.intent.action.SEND");
                    intent.setType("*/*");
                    intent.putExtra("android.intent.extra.STREAM", Uri.fromFile(new File(str)));
                    MainActivity.this.startActivity(Intent.createChooser(intent, "FFH4X V151"));
                } catch (Exception e2) {
                    SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Falha ao compartilhar ");
                }
            }
        });
        this.button11.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.20
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
            }
        });
        this.webview1.setWebViewClient(new WebViewClient() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.21
            @Override // android.webkit.WebViewClient
            public void onPageStarted(WebView webView, String str, Bitmap bitmap) {
                super.onPageStarted(webView, str, bitmap);
            }

            @Override // android.webkit.WebViewClient
            public void onPageFinished(WebView webView, String str) {
                super.onPageFinished(webView, str);
            }
        });
        this.textview45.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.22
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity mainActivity = MainActivity.this;
                MainActivity.this.getApplicationContext();
                ((ClipboardManager) mainActivity.getSystemService("clipboard")).setPrimaryClip(ClipData.newPlainText("clipboard", MainActivity.this.textview45.getText().toString()));
                SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Copiado com sucesso.");
            }
        });
        this.textview15.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.23
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
            }
        });
        this.ImgBotao.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.24
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this._abrirDialogoFundos();
            }
        });
        this.button8.setOnClickListener(new AnonymousClass25());
        this.button7.setOnClickListener(new AnonymousClass26());
        this.button9.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.27
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                try {
                    MainActivity.this.b.setAction("android.intent.action.VIEW");
                    MainActivity.this.b.setData(Uri.parse(((HashMap) MainActivity.this.maplist.get(0)).get("linkdialogdesban").toString()));
                    MainActivity.this.startActivity(MainActivity.this.b);
                } catch (Exception e) {
                    MainActivity.this.hat.setAction("android.intent.action.VIEW");
                    MainActivity.this.hat.setData(Uri.parse(((HashMap) MainActivity.this.maplist.get(0)).get("linkdialogdesban").toString()));
                    MainActivity.this.startActivity(MainActivity.this.hat);
                }
            }
        });
        this.button10.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.28
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.b.setAction("android.intent.action.VIEW");
                MainActivity.this.b.setData(Uri.parse(((HashMap) MainActivity.this.maplist.get(0)).get("linkjatotutorial").toString()));
                MainActivity.this.startActivity(MainActivity.this.b);
            }
        });
        this._net_request_listener = new AnonymousClass29();
        this._vvvv_request_listener = new RequestNetwork.RequestListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.30
            @Override // com.jatodoshackers.returnsffh4v151.RequestNetwork.RequestListener
            public void onResponse(String str, String str2, HashMap<String, Object> map) {
            }

            @Override // com.jatodoshackers.returnsffh4v151.RequestNetwork.RequestListener
            public void onErrorResponse(String str, String str2) {
            }
        };
        this.YourCouldMessage_onCompleteListener = new OnCompleteListener<InstanceIdResult>() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.31
            @Override // com.google.android.gms.tasks.OnCompleteListener
            public void onComplete(Task<InstanceIdResult> task) {
                task.isSuccessful();
                task.getResult().getToken();
                if (task.getException() != null) {
                    task.getException().getMessage();
                }
            }
        };
        this._notifications_child_listener = new ChildEventListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.32
            @Override // com.google.firebase.database.ChildEventListener
            public void onChildAdded(DataSnapshot dataSnapshot, String str) {
                GenericTypeIndicator<HashMap<String, Object>> genericTypeIndicator = new GenericTypeIndicator<HashMap<String, Object>>() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.32.1
                };
                dataSnapshot.getKey();
            }

            @Override // com.google.firebase.database.ChildEventListener
            public void onChildChanged(DataSnapshot dataSnapshot, String str) {
                GenericTypeIndicator<HashMap<String, Object>> genericTypeIndicator = new GenericTypeIndicator<HashMap<String, Object>>() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.32.2
                };
                dataSnapshot.getKey();
            }

            @Override // com.google.firebase.database.ChildEventListener
            public void onChildMoved(DataSnapshot dataSnapshot, String str) {
            }

            @Override // com.google.firebase.database.ChildEventListener
            public void onChildRemoved(DataSnapshot dataSnapshot) {
                GenericTypeIndicator<HashMap<String, Object>> genericTypeIndicator = new GenericTypeIndicator<HashMap<String, Object>>() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.32.3
                };
                dataSnapshot.getKey();
            }

            @Override // com.google.firebase.database.ChildEventListener
            public void onCancelled(DatabaseError databaseError) {
                databaseError.getCode();
                databaseError.getMessage();
            }
        };
        this.notifications.addChildEventListener(this._notifications_child_listener);
        this._feedb_child_listener = new ChildEventListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.33
            @Override // com.google.firebase.database.ChildEventListener
            public void onChildAdded(DataSnapshot dataSnapshot, String str) {
                GenericTypeIndicator<HashMap<String, Object>> genericTypeIndicator = new GenericTypeIndicator<HashMap<String, Object>>() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.33.1
                };
                dataSnapshot.getKey();
            }

            @Override // com.google.firebase.database.ChildEventListener
            public void onChildChanged(DataSnapshot dataSnapshot, String str) {
                GenericTypeIndicator<HashMap<String, Object>> genericTypeIndicator = new GenericTypeIndicator<HashMap<String, Object>>() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.33.2
                };
                dataSnapshot.getKey();
            }

            @Override // com.google.firebase.database.ChildEventListener
            public void onChildMoved(DataSnapshot dataSnapshot, String str) {
            }

            @Override // com.google.firebase.database.ChildEventListener
            public void onChildRemoved(DataSnapshot dataSnapshot) {
                GenericTypeIndicator<HashMap<String, Object>> genericTypeIndicator = new GenericTypeIndicator<HashMap<String, Object>>() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.33.3
                };
                dataSnapshot.getKey();
            }

            @Override // com.google.firebase.database.ChildEventListener
            public void onCancelled(DatabaseError databaseError) {
                databaseError.getCode();
                databaseError.getMessage();
            }
        };
        this.feedb.addChildEventListener(this._feedb_child_listener);
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$6, reason: invalid class name */
    class AnonymousClass6 implements View.OnClickListener {
        AnonymousClass6() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            int intProperty;
            final float f = MainActivity.this.getResources().getDisplayMetrics().density;
            final SharedPreferences sharedPreferences = MainActivity.this.getSharedPreferences("jato_adb_config", 0);
            final Dialog dialog = new Dialog(MainActivity.this);
            dialog.requestWindowFeature(1);
            dialog.setCancelable(true);
            dialog.setCanceledOnTouchOutside(true);
            LinearLayout linearLayout = new LinearLayout(MainActivity.this);
            linearLayout.setOrientation(1);
            linearLayout.setPadding((int) (12.0f * f), (int) (11.0f * f), (int) (12.0f * f), (int) (11.0f * f));
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setColor(-16381677);
            gradientDrawable.setCornerRadius(20.0f * f);
            gradientDrawable.setStroke((int) f, -13156265);
            linearLayout.setBackground(gradientDrawable);
            if (Build.VERSION.SDK_INT >= 21) {
                linearLayout.setElevation(18.0f * f);
            }
            View view2 = new View(MainActivity.this);
            GradientDrawable gradientDrawable2 = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{15010068, -1767148, -52412, -1767148, 15010068});
            gradientDrawable2.setCornerRadius(4.0f * f);
            view2.setBackground(gradientDrawable2);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, (int) (2.0f * f));
            layoutParams.setMargins((int) (30.0f * f), 0, (int) (30.0f * f), (int) (9.0f * f));
            linearLayout.addView(view2, layoutParams);
            ScrollView scrollView = new ScrollView(MainActivity.this);
            scrollView.setFillViewport(false);
            scrollView.setVerticalScrollBarEnabled(false);
            scrollView.setOverScrollMode(2);
            LinearLayout linearLayout2 = new LinearLayout(MainActivity.this);
            linearLayout2.setOrientation(1);
            scrollView.addView(linearLayout2, new FrameLayout.LayoutParams(-1, -2));
            linearLayout.addView(scrollView, new LinearLayout.LayoutParams(-1, -2));
            LinearLayout linearLayout3 = new LinearLayout(MainActivity.this);
            linearLayout3.setOrientation(0);
            linearLayout3.setGravity(16);
            linearLayout3.setPadding((int) (11.0f * f), (int) (8.0f * f), (int) (8.0f * f), (int) (8.0f * f));
            GradientDrawable gradientDrawable3 = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{-15591382, -15920092, -16052196});
            gradientDrawable3.setCornerRadius(15.0f * f);
            gradientDrawable3.setStroke((int) f, -14274231);
            linearLayout3.setBackground(gradientDrawable3);
            TextView textView = new TextView(MainActivity.this);
            textView.setText("J");
            textView.setTextColor(-525825);
            textView.setTextSize(15.0f);
            textView.setGravity(17);
            textView.setTypeface(Typeface.DEFAULT, 1);
            GradientDrawable gradientDrawable4 = new GradientDrawable();
            gradientDrawable4.setColor(-7469296);
            gradientDrawable4.setCornerRadius(10.0f * f);
            gradientDrawable4.setStroke((int) f, -52412);
            textView.setBackground(gradientDrawable4);
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams((int) (34.0f * f), (int) (34.0f * f));
            layoutParams2.setMargins(0, 0, (int) (9.0f * f), 0);
            linearLayout3.addView(textView, layoutParams2);
            LinearLayout linearLayout4 = new LinearLayout(MainActivity.this);
            linearLayout4.setOrientation(1);
            TextView textView2 = new TextView(MainActivity.this);
            textView2.setText("JATO ADB");
            textView2.setTextColor(-52412);
            textView2.setTextSize(8.0f);
            textView2.setLetterSpacing(0.08f);
            textView2.setTypeface(Typeface.MONOSPACE, 1);
            linearLayout4.addView(textView2);
            TextView textView3 = new TextView(MainActivity.this);
            textView3.setText("Configurações");
            textView3.setTextColor(-525825);
            textView3.setTextSize(15.0f);
            textView3.setTypeface(Typeface.DEFAULT, 1);
            linearLayout4.addView(textView3);
            linearLayout3.addView(linearLayout4, new LinearLayout.LayoutParams(0, -2, 1.0f));
            TextView textView4 = new TextView(MainActivity.this);
            textView4.setText("×");
            textView4.setTextColor(-525825);
            textView4.setTextSize(19.0f);
            textView4.setGravity(17);
            textView4.setClickable(true);
            GradientDrawable gradientDrawable5 = new GradientDrawable();
            gradientDrawable5.setColor(-15459026);
            gradientDrawable5.setCornerRadius(9.0f * f);
            gradientDrawable5.setStroke((int) f, -14274231);
            textView4.setBackground(gradientDrawable5);
            linearLayout3.addView(textView4, new LinearLayout.LayoutParams((int) (32.0f * f), (int) (32.0f * f)));
            linearLayout2.addView(linearLayout3);
            try {
                intProperty = ((BatteryManager) MainActivity.this.getSystemService("batterymanager")).getIntProperty(4);
            } catch (Exception e) {
                intProperty = -1;
            }
            if (intProperty < 0) {
                intProperty = 0;
            }
            LinearLayout linearLayout5 = new LinearLayout(MainActivity.this);
            linearLayout5.setOrientation(0);
            linearLayout5.setGravity(16);
            linearLayout5.setPadding((int) (10.0f * f), (int) (7.0f * f), (int) (10.0f * f), (int) (7.0f * f));
            GradientDrawable gradientDrawable6 = new GradientDrawable();
            gradientDrawable6.setColor(-16052196);
            gradientDrawable6.setCornerRadius(12.0f * f);
            gradientDrawable6.setStroke((int) f, -14274231);
            linearLayout5.setBackground(gradientDrawable6);
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams3.setMargins(0, (int) (7.0f * f), 0, 0);
            String[] strArr = {"BAT " + intProperty + "%", "ANDROID " + Build.VERSION.RELEASE, "SDK " + Build.VERSION.SDK_INT};
            int i = 0;
            while (i < strArr.length) {
                TextView textView5 = new TextView(MainActivity.this);
                textView5.setText(strArr[i]);
                textView5.setTextColor(i == 0 ? -52412 : -5590072);
                textView5.setTextSize(8.0f);
                textView5.setGravity(17);
                textView5.setTypeface(Typeface.MONOSPACE, 1);
                textView5.setPadding((int) (5.0f * f), (int) (4.0f * f), (int) (5.0f * f), (int) (4.0f * f));
                GradientDrawable gradientDrawable7 = new GradientDrawable();
                gradientDrawable7.setColor(-15722714);
                gradientDrawable7.setCornerRadius(8.0f * f);
                gradientDrawable7.setStroke((int) f, -14274231);
                textView5.setBackground(gradientDrawable7);
                LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                if (i > 0) {
                    layoutParams4.setMargins((int) (5.0f * f), 0, 0, 0);
                }
                linearLayout5.addView(textView5, layoutParams4);
                i++;
            }
            linearLayout2.addView(linearLayout5, layoutParams3);
            LinearLayout linearLayout6 = new LinearLayout(MainActivity.this);
            linearLayout6.setOrientation(1);
            linearLayout6.setPadding((int) (10.0f * f), (int) (8.0f * f), (int) (10.0f * f), (int) (7.0f * f));
            GradientDrawable gradientDrawable8 = new GradientDrawable();
            gradientDrawable8.setColor(-16052196);
            gradientDrawable8.setCornerRadius(12.0f * f);
            gradientDrawable8.setStroke((int) f, -14274231);
            linearLayout6.setBackground(gradientDrawable8);
            LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams5.setMargins(0, (int) (7.0f * f), 0, 0);
            LinearLayout linearLayout7 = new LinearLayout(MainActivity.this);
            linearLayout7.setOrientation(0);
            linearLayout7.setGravity(16);
            TextView textView6 = new TextView(MainActivity.this);
            textView6.setText("Tamanho do texto");
            textView6.setTextColor(-525825);
            textView6.setTextSize(10.0f);
            textView6.setTypeface(Typeface.DEFAULT, 1);
            linearLayout7.addView(textView6, new LinearLayout.LayoutParams(0, -2, 1.0f));
            final TextView textView7 = new TextView(MainActivity.this);
            textView7.setTextColor(-525825);
            textView7.setTextSize(9.0f);
            textView7.setGravity(17);
            textView7.setTypeface(Typeface.MONOSPACE, 1);
            textView7.setPadding((int) (8.0f * f), (int) (3.0f * f), (int) (8.0f * f), (int) (3.0f * f));
            GradientDrawable gradientDrawable9 = new GradientDrawable();
            gradientDrawable9.setColor(-7469296);
            gradientDrawable9.setCornerRadius(14.0f * f);
            gradientDrawable9.setStroke((int) f, -52412);
            textView7.setBackground(gradientDrawable9);
            linearLayout7.addView(textView7);
            linearLayout6.addView(linearLayout7);
            final SeekBar seekBar = new SeekBar(MainActivity.this);
            seekBar.setMax(5);
            seekBar.setPadding((int) (8.0f * f), (int) (3.0f * f), (int) (8.0f * f), 0);
            if (Build.VERSION.SDK_INT >= 21) {
                seekBar.setSplitTrack(false);
                seekBar.setProgressTintList(ColorStateList.valueOf(-1767148));
                seekBar.setProgressBackgroundTintList(ColorStateList.valueOf(-14274231));
                seekBar.setThumbTintList(ColorStateList.valueOf(-52412));
            }
            linearLayout6.addView(seekBar, new LinearLayout.LayoutParams(-1, -2));
            linearLayout2.addView(linearLayout6, layoutParams5);
            final TextView[] textViewArr = {MainActivity.this.TxtFreeFire, MainActivity.this.TxtFFH4X, MainActivity.this.textview16, MainActivity.this.textview26, MainActivity.this.textview2, MainActivity.this.textview13, MainActivity.this.textview14, MainActivity.this.textview22, MainActivity.this.textview24, MainActivity.this.textview27, MainActivity.this.button4, MainActivity.this.textview42, MainActivity.this.textview52_diamantes, MainActivity.this.textview55};
            int i2 = sharedPreferences.getInt("text_progress", 0);
            if (i2 < 0) {
                i2 = 0;
            }
            if (i2 > 5) {
                i2 = 5;
            }
            seekBar.setProgress(i2);
            int i3 = 14 - i2;
            textView7.setText(String.valueOf(i3) + " SP");
            try {
                MainActivity.this.TxtData.setTextSize(i3 + 4);
            } catch (Exception e2) {
            }
            try {
                MainActivity.this.txtFonts.setTextSize(i3 + 2);
            } catch (Exception e3) {
            }
            for (int i4 = 0; i4 < textViewArr.length; i4++) {
                if (textViewArr[i4] != null) {
                    textViewArr[i4].setTextSize(i3);
                }
            }
            seekBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.6.1
                @Override // android.widget.SeekBar.OnSeekBarChangeListener
                public void onProgressChanged(SeekBar seekBar2, int i5, boolean z) {
                    int i6 = 14 - i5;
                    textView7.setText(String.valueOf(i6) + " SP");
                    try {
                        MainActivity.this.TxtData.setTextSize(i6 + 4);
                    } catch (Exception e4) {
                    }
                    try {
                        MainActivity.this.txtFonts.setTextSize(i6 + 2);
                    } catch (Exception e5) {
                    }
                    for (int i7 = 0; i7 < textViewArr.length; i7++) {
                        if (textViewArr[i7] != null) {
                            textViewArr[i7].setTextSize(i6);
                        }
                    }
                    sharedPreferences.edit().putInt("text_progress", i5).putInt("text_size_sp", i6).commit();
                    MainActivity.this.SP.edit().putString("sek", String.valueOf(i5)).commit();
                }

                @Override // android.widget.SeekBar.OnSeekBarChangeListener
                public void onStartTrackingTouch(SeekBar seekBar2) {
                }

                @Override // android.widget.SeekBar.OnSeekBarChangeListener
                public void onStopTrackingTouch(SeekBar seekBar2) {
                }
            });
            sharedPreferences.edit().putBoolean("visual_new", false).commit();
            try {
                MainActivity.this.fd.edit().putString("checkbox", DebugKt.DEBUG_PROPERTY_VALUE_OFF).commit();
            } catch (Exception e4) {
            }
            final int[] iArr = {sharedPreferences.getInt("statusbar_color", MainActivity.this.fd.getInt("statusbar_color", -7469296))};
            final LinearLayout linearLayout8 = new LinearLayout(MainActivity.this);
            linearLayout8.setOrientation(0);
            linearLayout8.setGravity(16);
            linearLayout8.setPadding((int) (10.0f * f), (int) (7.0f * f), (int) (9.0f * f), (int) (7.0f * f));
            linearLayout8.setClickable(true);
            LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams6.setMargins(0, (int) (7.0f * f), 0, 0);
            TextView textView8 = new TextView(MainActivity.this);
            textView8.setText("Status Bar\nCor salva no topo do app");
            textView8.setTextColor(-525825);
            textView8.setTextSize(9.0f);
            textView8.setTypeface(Typeface.DEFAULT, 1);
            linearLayout8.addView(textView8, new LinearLayout.LayoutParams(0, -2, 1.0f));
            final TextView textView9 = new TextView(MainActivity.this);
            textView9.setTextSize(8.0f);
            textView9.setTextColor(-525825);
            textView9.setGravity(17);
            textView9.setTypeface(Typeface.MONOSPACE, 1);
            textView9.setPadding((int) (6.0f * f), (int) (3.0f * f), (int) (6.0f * f), (int) (3.0f * f));
            LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(-2, -2);
            layoutParams7.setMargins(0, 0, (int) (7.0f * f), 0);
            linearLayout8.addView(textView9, layoutParams7);
            final FrameLayout frameLayout = new FrameLayout(MainActivity.this);
            frameLayout.setPadding((int) (3.0f * f), (int) (3.0f * f), (int) (3.0f * f), (int) (3.0f * f));
            final View view3 = new View(MainActivity.this);
            GradientDrawable gradientDrawable10 = new GradientDrawable();
            gradientDrawable10.setShape(1);
            gradientDrawable10.setColor(-525825);
            view3.setBackground(gradientDrawable10);
            FrameLayout.LayoutParams layoutParams8 = new FrameLayout.LayoutParams((int) (17.0f * f), (int) (17.0f * f));
            layoutParams8.gravity = 19;
            frameLayout.addView(view3, layoutParams8);
            linearLayout8.addView(frameLayout, new LinearLayout.LayoutParams((int) (42.0f * f), (int) (23.0f * f)));
            linearLayout2.addView(linearLayout8, layoutParams6);
            final LinearLayout linearLayout9 = new LinearLayout(MainActivity.this);
            linearLayout9.setOrientation(1);
            linearLayout9.setPadding((int) (10.0f * f), (int) (7.0f * f), (int) (10.0f * f), (int) (8.0f * f));
            GradientDrawable gradientDrawable11 = new GradientDrawable();
            gradientDrawable11.setColor(-16052196);
            gradientDrawable11.setCornerRadius(12.0f * f);
            gradientDrawable11.setStroke((int) f, -14274231);
            linearLayout9.setBackground(gradientDrawable11);
            LinearLayout.LayoutParams layoutParams9 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams9.setMargins(0, (int) (5.0f * f), 0, 0);
            TextView textView10 = new TextView(MainActivity.this);
            textView10.setText("COR DA STATUS BAR");
            textView10.setTextColor(-5590072);
            textView10.setTextSize(8.0f);
            textView10.setTypeface(Typeface.MONOSPACE, 1);
            linearLayout9.addView(textView10);
            LinearLayout linearLayout10 = new LinearLayout(MainActivity.this);
            linearLayout10.setOrientation(0);
            linearLayout10.setGravity(17);
            linearLayout10.setPadding(0, (int) (6.0f * f), 0, (int) (3.0f * f));
            linearLayout9.addView(linearLayout10);
            final int[] iArr2 = {-16447733, -7469296, -16754760, -16740532, -10541107, -1807616, -855049};
            final View[] viewArr = new View[iArr2.length];
            TextView textView11 = new TextView(MainActivity.this);
            textView11.setText("DIGITAR COR PERSONALIZADA");
            textView11.setTextColor(-525825);
            textView11.setTextSize(8.0f);
            textView11.setGravity(17);
            textView11.setTypeface(Typeface.MONOSPACE, 1);
            textView11.setPadding((int) (8.0f * f), (int) (6.0f * f), (int) (8.0f * f), (int) (6.0f * f));
            textView11.setClickable(true);
            GradientDrawable gradientDrawable12 = new GradientDrawable();
            gradientDrawable12.setColor(-15722714);
            gradientDrawable12.setCornerRadius(9.0f * f);
            gradientDrawable12.setStroke((int) f, -14274231);
            textView11.setBackground(gradientDrawable12);
            LinearLayout.LayoutParams layoutParams10 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams10.setMargins(0, (int) (4.0f * f), 0, 0);
            linearLayout9.addView(textView11, layoutParams10);
            linearLayout2.addView(linearLayout9, layoutParams9);
            final Runnable runnable = new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.6.2
                @Override // java.lang.Runnable
                public void run() {
                    int i5;
                    boolean z = sharedPreferences.getBoolean("statusbar_enabled", false);
                    int i6 = iArr[0];
                    GradientDrawable gradientDrawable13 = new GradientDrawable();
                    gradientDrawable13.setColor(-15788765);
                    gradientDrawable13.setCornerRadius(12.0f * f);
                    gradientDrawable13.setStroke((int) f, z ? -13548961 : -14274231);
                    linearLayout8.setBackground(gradientDrawable13);
                    GradientDrawable gradientDrawable14 = new GradientDrawable();
                    gradientDrawable14.setCornerRadius(30.0f * f);
                    gradientDrawable14.setColor(z ? i6 : -13353904);
                    gradientDrawable14.setStroke((int) f, z ? i6 : -14274231);
                    frameLayout.setBackground(gradientDrawable14);
                    view3.animate().translationX(z ? 19.0f * f : 0.0f).setDuration(150L).start();
                    textView9.setText(String.format(Locale.US, "#%06X", Integer.valueOf(16777215 & i6)));
                    GradientDrawable gradientDrawable15 = new GradientDrawable();
                    gradientDrawable15.setColor(i6);
                    gradientDrawable15.setCornerRadius(10.0f * f);
                    gradientDrawable15.setStroke((int) f, -1);
                    textView9.setBackground(gradientDrawable15);
                    textView9.setAlpha(z ? 1.0f : 0.65f);
                    int iRed = (((Color.red(i6) * 299) + (Color.green(i6) * 587)) + (Color.blue(i6) * 114)) / 1000;
                    textView9.setTextColor(iRed > 175 ? -15658735 : -1);
                    linearLayout9.setVisibility(z ? 0 : 8);
                    for (int i7 = 0; i7 < viewArr.length; i7++) {
                        if (viewArr[i7] != null) {
                            boolean z2 = iArr2[i7] == i6;
                            GradientDrawable gradientDrawable16 = new GradientDrawable();
                            gradientDrawable16.setShape(1);
                            gradientDrawable16.setColor(iArr2[i7]);
                            gradientDrawable16.setStroke((int) ((z2 ? 3 : 1) * f), z2 ? -1 : 1717134199);
                            viewArr[i7].setBackground(gradientDrawable16);
                            viewArr[i7].setScaleX(z2 ? 1.1f : 1.0f);
                            viewArr[i7].setScaleY(z2 ? 1.1f : 1.0f);
                        }
                    }
                    if (Build.VERSION.SDK_INT >= 21) {
                        MainActivity.this.getWindow().clearFlags(AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL);
                        MainActivity.this.getWindow().addFlags(Integer.MIN_VALUE);
                        Window window = MainActivity.this.getWindow();
                        if (!z) {
                            i6 = -16381677;
                        }
                        window.setStatusBarColor(i6);
                    }
                    if (Build.VERSION.SDK_INT >= 23) {
                        int systemUiVisibility = MainActivity.this.getWindow().getDecorView().getSystemUiVisibility();
                        if (z && iRed > 180) {
                            i5 = systemUiVisibility | 8192;
                        } else {
                            i5 = systemUiVisibility & (-8193);
                        }
                        MainActivity.this.getWindow().getDecorView().setSystemUiVisibility(i5);
                    }
                }
            };
            for (int i5 = 0; i5 < iArr2.length; i5++) {
                final int i6 = iArr2[i5];
                View view4 = new View(MainActivity.this);
                viewArr[i5] = view4;
                view4.setClickable(true);
                LinearLayout.LayoutParams layoutParams11 = new LinearLayout.LayoutParams((int) (20.0f * f), (int) (20.0f * f));
                layoutParams11.setMargins((int) (3.0f * f), 0, (int) (3.0f * f), 0);
                linearLayout10.addView(view4, layoutParams11);
                view4.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.6.3
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view5) {
                        iArr[0] = i6;
                        sharedPreferences.edit().putBoolean("statusbar_enabled", true).putInt("statusbar_color", i6).commit();
                        MainActivity.this.fd.edit().putString("statusbar", DebugKt.DEBUG_PROPERTY_VALUE_ON).putInt("statusbar_color", i6).commit();
                        runnable.run();
                    }
                });
            }
            linearLayout8.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.6.4
                @Override // android.view.View.OnClickListener
                public void onClick(View view5) {
                    boolean z = sharedPreferences.getBoolean("statusbar_enabled", false) ? false : true;
                    sharedPreferences.edit().putBoolean("statusbar_enabled", z).commit();
                    MainActivity.this.fd.edit().putString("statusbar", z ? DebugKt.DEBUG_PROPERTY_VALUE_ON : DebugKt.DEBUG_PROPERTY_VALUE_OFF).commit();
                    runnable.run();
                }
            });
            textView11.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.6.5
                @Override // android.view.View.OnClickListener
                public void onClick(View view5) {
                    final Dialog dialog2 = new Dialog(MainActivity.this);
                    dialog2.requestWindowFeature(1);
                    LinearLayout linearLayout11 = new LinearLayout(MainActivity.this);
                    linearLayout11.setOrientation(1);
                    linearLayout11.setPadding((int) (14.0f * f), (int) (12.0f * f), (int) (14.0f * f), (int) (12.0f * f));
                    GradientDrawable gradientDrawable13 = new GradientDrawable();
                    gradientDrawable13.setColor(-16052196);
                    gradientDrawable13.setCornerRadius(16.0f * f);
                    gradientDrawable13.setStroke((int) f, iArr[0]);
                    linearLayout11.setBackground(gradientDrawable13);
                    TextView textView12 = new TextView(MainActivity.this);
                    textView12.setText("COR PERSONALIZADA");
                    textView12.setTextColor(-525825);
                    textView12.setTextSize(11.0f);
                    textView12.setTypeface(Typeface.MONOSPACE, 1);
                    linearLayout11.addView(textView12);
                    final EditText editText = new EditText(MainActivity.this);
                    editText.setSingleLine(true);
                    editText.setText(String.format(Locale.US, "#%06X", Integer.valueOf(iArr[0] & ViewCompat.MEASURED_SIZE_MASK)));
                    editText.setSelection(editText.getText().length());
                    editText.setTextColor(-525825);
                    editText.setHintTextColor(-5590072);
                    editText.setTextSize(11.0f);
                    editText.setPadding((int) (f * 10.0f), (int) (f * 8.0f), (int) (f * 10.0f), (int) (f * 8.0f));
                    GradientDrawable gradientDrawable14 = new GradientDrawable();
                    gradientDrawable14.setColor(-15722714);
                    gradientDrawable14.setCornerRadius(f * 10.0f);
                    gradientDrawable14.setStroke((int) f, -14274231);
                    editText.setBackground(gradientDrawable14);
                    LinearLayout.LayoutParams layoutParams12 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams12.setMargins(0, (int) (9.0f * f), 0, 0);
                    linearLayout11.addView(editText, layoutParams12);
                    TextView textView13 = new TextView(MainActivity.this);
                    textView13.setText("APLICAR");
                    textView13.setTextColor(-525825);
                    textView13.setTextSize(9.0f);
                    textView13.setGravity(17);
                    textView13.setTypeface(Typeface.MONOSPACE, 1);
                    textView13.setPadding((int) (f * 10.0f), (int) (f * 8.0f), (int) (f * 10.0f), (int) (f * 8.0f));
                    textView13.setClickable(true);
                    GradientDrawable gradientDrawable15 = new GradientDrawable();
                    gradientDrawable15.setColor(-7469296);
                    gradientDrawable15.setCornerRadius(f * 10.0f);
                    textView13.setBackground(gradientDrawable15);
                    LinearLayout.LayoutParams layoutParams13 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams13.setMargins(0, (int) (f * 8.0f), 0, 0);
                    linearLayout11.addView(textView13, layoutParams13);
                    final int[] iArr3 = iArr;
                    final SharedPreferences sharedPreferences2 = sharedPreferences;
                    final Runnable runnable2 = runnable;
                    textView13.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.6.5.1
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view6) {
                            try {
                                String strReplace = editText.getText().toString().trim().replace("#", "");
                                if (strReplace.length() != 6) {
                                    throw new Exception();
                                }
                                int color = Color.parseColor("#" + strReplace);
                                iArr3[0] = color;
                                sharedPreferences2.edit().putBoolean("statusbar_enabled", true).putInt("statusbar_color", color).commit();
                                MainActivity.this.fd.edit().putString("statusbar", DebugKt.DEBUG_PROPERTY_VALUE_ON).putInt("statusbar_color", color).commit();
                                runnable2.run();
                                dialog2.dismiss();
                            } catch (Exception e5) {
                                Toast.makeText(MainActivity.this, "Use uma cor como #0057B8", 0).show();
                            }
                        }
                    });
                    dialog2.setContentView(linearLayout11);
                    dialog2.show();
                    Window window = dialog2.getWindow();
                    if (window != null) {
                        window.setBackgroundDrawable(new ColorDrawable(0));
                        window.setLayout((int) (MainActivity.this.getResources().getDisplayMetrics().widthPixels * 0.78f), -2);
                        WindowManager.LayoutParams attributes = window.getAttributes();
                        attributes.dimAmount = 0.75f;
                        window.setAttributes(attributes);
                        window.addFlags(2);
                    }
                }
            });
            runnable.run();
            TextView textView12 = new TextView(MainActivity.this);
            textView12.setText("SALVAR AJUSTES");
            textView12.setTextColor(-525825);
            textView12.setTextSize(10.0f);
            textView12.setGravity(17);
            textView12.setTypeface(Typeface.MONOSPACE, 1);
            textView12.setPadding((int) (12.0f * f), (int) (8.0f * f), (int) (12.0f * f), (int) (8.0f * f));
            textView12.setClickable(true);
            GradientDrawable gradientDrawable13 = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{-9042160, -1767148, -49072});
            gradientDrawable13.setCornerRadius(11.0f * f);
            textView12.setBackground(gradientDrawable13);
            LinearLayout.LayoutParams layoutParams12 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams12.setMargins(0, (int) (8.0f * f), 0, (int) (2.0f * f));
            linearLayout2.addView(textView12, layoutParams12);
            textView12.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.6.6
                @Override // android.view.View.OnClickListener
                public void onClick(View view5) {
                    int progress = seekBar.getProgress();
                    if (progress < 0) {
                        progress = 0;
                    }
                    int i7 = progress <= 5 ? progress : 5;
                    boolean z = sharedPreferences.getBoolean("statusbar_enabled", false);
                    boolean zCommit = sharedPreferences.edit().putInt("text_progress", i7).putInt("text_size_sp", 14 - i7).putBoolean("statusbar_enabled", z).putInt("statusbar_color", iArr[0]).commit();
                    MainActivity.this.SP.edit().putString("sek", String.valueOf(i7)).commit();
                    sharedPreferences.edit().putBoolean("visual_new", false).commit();
                    MainActivity.this.fd.edit().putString("checkbox", DebugKt.DEBUG_PROPERTY_VALUE_OFF).putString("statusbar", z ? DebugKt.DEBUG_PROPERTY_VALUE_ON : DebugKt.DEBUG_PROPERTY_VALUE_OFF).putInt("statusbar_color", iArr[0]).commit();
                    runnable.run();
                    Toast.makeText(MainActivity.this, zCommit ? "Configurações salvas" : "Falha ao salvar", 0).show();
                    if (zCommit) {
                        dialog.dismiss();
                    }
                }
            });
            textView4.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.6.7
                @Override // android.view.View.OnClickListener
                public void onClick(View view5) {
                    dialog.dismiss();
                }
            });
            dialog.setContentView(linearLayout);
            dialog.show();
            Window window = dialog.getWindow();
            if (window != null) {
                window.setBackgroundDrawable(new ColorDrawable(0));
                window.addFlags(2);
                WindowManager.LayoutParams attributes = window.getAttributes();
                attributes.dimAmount = 0.78f;
                window.setAttributes(attributes);
                DisplayMetrics displayMetrics = new DisplayMetrics();
                MainActivity.this.getWindowManager().getDefaultDisplay().getMetrics(displayMetrics);
                window.setLayout((int) Math.min(displayMetrics.widthPixels * 0.84f, 390.0f * f), -2);
                window.setGravity(17);
            }
            linearLayout.setAlpha(0.0f);
            linearLayout.setScaleX(0.96f);
            linearLayout.setScaleY(0.96f);
            linearLayout.setTranslationY(10.0f * f);
            linearLayout.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).translationY(0.0f).setDuration(190L).setInterpolator(new DecelerateInterpolator()).start();
        }
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$25, reason: invalid class name */
    class AnonymousClass25 implements View.OnClickListener {
        AnonymousClass25() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            final AlertDialog alertDialogCreate = new AlertDialog.Builder(MainActivity.this).create();
            alertDialogCreate.setView(MainActivity.this.getLayoutInflater().inflate(R.layout.h4x, (ViewGroup) null));
            alertDialogCreate.getWindow().setBackgroundDrawableResource(android.R.color.transparent);
            MainActivity.this.time = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.25.1
                @Override // java.util.TimerTask, java.lang.Runnable
                public void run() {
                    MainActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.25.1.1
                        @Override // java.lang.Runnable
                        public void run() {
                            MainActivity.this.linearapk.setVisibility(8);
                            MainActivity.this.Linear.setVisibility(0);
                            MainActivity.this._ViewFadeIn(MainActivity.this.Linear, 300.0d);
                        }
                    });
                }
            };
            MainActivity.this._timer.schedule(MainActivity.this.time, 900L);
            MainActivity.this.time = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.25.2
                @Override // java.util.TimerTask, java.lang.Runnable
                public void run() {
                    MainActivity mainActivity = MainActivity.this;
                    final AlertDialog alertDialog = alertDialogCreate;
                    mainActivity.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.25.2.1
                        @Override // java.lang.Runnable
                        public void run() {
                            alertDialog.dismiss();
                            SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Home Loaded :/");
                        }
                    });
                }
            };
            MainActivity.this._timer.schedule(MainActivity.this.time, 1800L);
            alertDialogCreate.setCancelable(false);
            alertDialogCreate.show();
        }
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$26, reason: invalid class name */
    class AnonymousClass26 implements View.OnClickListener {
        AnonymousClass26() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            int i;
            AlertDialog.Builder builder = new AlertDialog.Builder(MainActivity.this);
            View viewInflate = MainActivity.this.getLayoutInflater().inflate(R.layout.pers, (ViewGroup) null);
            builder.setView(viewInflate);
            final EditText editText = (EditText) viewInflate.findViewById(R.id.edittext1);
            Button button = (Button) viewInflate.findViewById(R.id.button1);
            TextView textView = (TextView) viewInflate.findViewById(R.id.textview1);
            TextView textView2 = (TextView) viewInflate.findViewById(R.id.textview2);
            textView.setText(((HashMap) MainActivity.this.maplist.get(0)).get("text1").toString());
            textView2.setText(((HashMap) MainActivity.this.maplist.get(0)).get("text2").toString());
            button.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.26.1
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    ClipData primaryClip = ((ClipboardManager) MainActivity.this.getSystemService("clipboard")).getPrimaryClip();
                    if (primaryClip == null) {
                        MainActivity.this.showMessage("Nenhum texto copiado!");
                    } else {
                        editText.setText(primaryClip.getItemAt(0).getText().toString());
                        MainActivity.this.showMessage("Código colado com sucesso");
                    }
                }
            });
            builder.setTitle(((HashMap) MainActivity.this.maplist.get(0)).get("titulotrial").toString());
            builder.setPositiveButton("DESBANIR AGORA", new AnonymousClass2(editText));
            builder.setCancelable(false);
            builder.setNegativeButton("COMO USAR? CLICA AQUI", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.26.3
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i2) {
                    MainActivity.this.b.setAction("android.intent.action.VIEW");
                    MainActivity.this.b.setData(Uri.parse(((HashMap) MainActivity.this.maplist.get(0)).get("linkjatotutorial").toString()));
                    MainActivity.this.startActivity(MainActivity.this.b);
                }
            });
            AlertDialog alertDialogCreate = builder.create();
            if (Build.VERSION.SDK_INT > 25) {
                i = 2038;
            } else {
                i = 2002;
            }
            alertDialogCreate.getWindow().setType(i);
            alertDialogCreate.show();
        }

        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$26$2, reason: invalid class name */
        class AnonymousClass2 implements DialogInterface.OnClickListener {
            private final /* synthetic */ EditText val$edittext1;

            AnonymousClass2(EditText editText) {
                this.val$edittext1 = editText;
            }

            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                if (!this.val$edittext1.getText().toString().equals(((HashMap) MainActivity.this.maplist.get(0)).get("codigovip").toString())) {
                    try {
                        SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), ((HashMap) MainActivity.this.maplist.get(0)).get("coderrorvip").toString());
                        MainActivity.this.hat.setAction("android.intent.action.VIEW");
                        MainActivity.this.hat.setData(Uri.parse(((HashMap) MainActivity.this.maplist.get(0)).get("linkdialogdesban").toString()));
                        MainActivity.this.startActivity(MainActivity.this.hat);
                        return;
                    } catch (Exception e) {
                        SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "inválido, clique no botão \"pegar código\"");
                        return;
                    }
                }
                try {
                    AlertDialog alertDialogCreate = new AlertDialog.Builder(MainActivity.this).create();
                    alertDialogCreate.setView(MainActivity.this.getLayoutInflater().inflate(R.layout.h4x, (ViewGroup) null));
                    alertDialogCreate.getWindow().setBackgroundDrawableResource(android.R.color.transparent);
                    MainActivity.this.time = new AnonymousClass1(alertDialogCreate);
                    MainActivity.this._timer.schedule(MainActivity.this.time, 6000L);
                    alertDialogCreate.setCancelable(false);
                    alertDialogCreate.show();
                } catch (Exception e2) {
                    SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "inválido, clique no botão \"pegar código\"");
                }
            }

            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$26$2$1, reason: invalid class name */
            class AnonymousClass1 extends TimerTask {
                private final /* synthetic */ AlertDialog val$prgs;

                AnonymousClass1(AlertDialog alertDialog) {
                    this.val$prgs = alertDialog;
                }

                @Override // java.util.TimerTask, java.lang.Runnable
                public void run() {
                    MainActivity mainActivity = MainActivity.this;
                    final AlertDialog alertDialog = this.val$prgs;
                    mainActivity.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.26.2.1.1
                        @Override // java.lang.Runnable
                        public void run() {
                            alertDialog.dismiss();
                            SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), ((HashMap) MainActivity.this.maplist.get(0)).get("termineetapa").toString());
                            MainActivity.this.pontos.setTitle(((HashMap) MainActivity.this.maplist.get(0)).get("verificationapk").toString());
                            MainActivity.this.pontos.setMessage(((HashMap) MainActivity.this.maplist.get(0)).get("errordialog").toString());
                            MainActivity.this.pontos.setPositiveButton("OK", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.26.2.1.1.1
                                @Override // android.content.DialogInterface.OnClickListener
                                public void onClick(DialogInterface dialogInterface, int i) {
                                    try {
                                        SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), ((HashMap) MainActivity.this.maplist.get(0)).get("coderrorvip").toString());
                                        MainActivity.this.hat.setAction("android.intent.action.VIEW");
                                        MainActivity.this.hat.setData(Uri.parse(((HashMap) MainActivity.this.maplist.get(0)).get("linkdialogdesban").toString()));
                                        MainActivity.this.startActivity(MainActivity.this.hat);
                                    } catch (Exception e) {
                                        SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "inválido, clique no botão \"pegar código\"");
                                    }
                                }
                            });
                            MainActivity.this.pontos.create().show();
                        }
                    });
                }
            }
        }
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$29, reason: invalid class name */
    class AnonymousClass29 implements RequestNetwork.RequestListener {
        AnonymousClass29() {
        }

        @Override // com.jatodoshackers.returnsffh4v151.RequestNetwork.RequestListener
        public void onResponse(String str, String str2, HashMap<String, Object> map) {
            MainActivity.this.maplist = (ArrayList) new Gson().fromJson(str2, new TypeToken<ArrayList<HashMap<String, Object>>>() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.29.1
            }.getType());
            if (MainActivity.this.maplist.size() == 0) {
                MainActivity.this._aProGress(false);
                return;
            }
            MainActivity.this._aProGress(false);
            try {
                if (MainActivity.this.getApplicationContext().getPackageManager().getPackageInfo(MainActivity.this.getApplicationContext().getPackageName().toString(), 0).versionName.equals(((HashMap) MainActivity.this.maplist.get(0)).get("versao").toString())) {
                    if (!MainActivity.this.latest_version.equals(((HashMap) MainActivity.this.maplist.get(0)).get("versao").toString())) {
                        MainActivity.this.freefire.setEnabled(true);
                        MainActivity.this.linearmod.setEnabled(true);
                        MainActivity.this.PmmLayout.setEnabled(true);
                        MainActivity.this.txtFonts.setText(((HashMap) MainActivity.this.maplist.get(0)).get("toast").toString());
                        MainActivity.this._Linkify(MainActivity.this.txtFonts, ((HashMap) MainActivity.this.maplist.get(0)).get("cor").toString());
                        Glide.with(MainActivity.this.getApplicationContext()).load(Uri.parse(((HashMap) MainActivity.this.maplist.get(0)).get("imgfreefire").toString())).into(MainActivity.this.ImgFreeFire);
                        Glide.with(MainActivity.this.getApplicationContext()).load(Uri.parse(((HashMap) MainActivity.this.maplist.get(0)).get("imgffh4x").toString())).into(MainActivity.this.ImgFFH4X);
                        MainActivity.this._Offline();
                        MainActivity.this.linear13.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.29.7
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view) {
                                MainActivity.this.b.setAction("android.intent.action.VIEW");
                                MainActivity.this.b.setData(Uri.parse("https://t.me/jatodoshackersgrupo"));
                                MainActivity.this.startActivity(MainActivity.this.b);
                            }
                        });
                        MainActivity.this.button4.setOnTouchListener(new View.OnTouchListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.29.8
                            @Override // android.view.View.OnTouchListener
                            public boolean onTouch(View view, MotionEvent motionEvent) {
                                MainActivity.this.textview45.setText(((HashMap) MainActivity.this.maplist.get(0)).get("codigodesban").toString());
                                MainActivity.this._VerificarReward();
                                return true;
                            }
                        });
                        return;
                    }
                    return;
                }
                MainActivity.this.freefire.setEnabled(true);
                MainActivity.this.linearmod.setEnabled(true);
                MainActivity.this.PmmLayout.setEnabled(true);
                MainActivity.this.linearPSTeam.setEnabled(true);
                MainActivity.this.linear_diamantes.setAlpha(1.0f);
                MainActivity.this.textview52_diamantes.setText(((HashMap) MainActivity.this.maplist.get(0)).get("textdiamantes").toString());
                Glide.with(MainActivity.this.getApplicationContext()).load(Uri.parse(((HashMap) MainActivity.this.maplist.get(0)).get("imgdiamantes").toString())).into(MainActivity.this.imageview18_diamantes);
                MainActivity.this.txtFonts.setText(((HashMap) MainActivity.this.maplist.get(0)).get("toast").toString());
                MainActivity.this.textview22.setText(((HashMap) MainActivity.this.maplist.get(0)).get("textjato").toString());
                MainActivity.this._Botaoliberardima();
                Glide.with(MainActivity.this.getApplicationContext()).load(Uri.parse(((HashMap) MainActivity.this.maplist.get(0)).get("imgfreefire").toString())).into(MainActivity.this.ImgFreeFire);
                Glide.with(MainActivity.this.getApplicationContext()).load(Uri.parse(((HashMap) MainActivity.this.maplist.get(0)).get("imgffh4x").toString())).into(MainActivity.this.ImgFFH4X);
                Glide.with(MainActivity.this.getApplicationContext()).load(Uri.parse(((HashMap) MainActivity.this.maplist.get(0)).get("linkmtmanagerf").toString())).into(MainActivity.this.imageview15);
                MainActivity.this.textview40.setText(((HashMap) MainActivity.this.maplist.get(0)).get("pontosvips").toString());
                MainActivity.this._atualizado();
                MainActivity.this.textview24.setText(((HashMap) MainActivity.this.maplist.get(0)).get("avisodata").toString());
                MainActivity.this.linear13.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.29.2
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        MainActivity.this.b.setAction("android.intent.action.VIEW");
                        MainActivity.this.b.setData(Uri.parse("https://t.me/jatodoshackersgrupo"));
                        MainActivity.this.startActivity(MainActivity.this.b);
                    }
                });
                MainActivity.this.button4.setText(((HashMap) MainActivity.this.maplist.get(0)).get("btnstat").toString());
                MainActivity.this.button4.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.29.3
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        MainActivity.this.textview45.setText(((HashMap) MainActivity.this.maplist.get(0)).get("codigodesban").toString());
                        MainActivity.this._VerificarReward();
                    }
                });
                if (((HashMap) MainActivity.this.maplist.get(0)).get("botaodimas").toString().equals("online")) {
                    MainActivity.this.linear20.setAlpha(1.0f);
                } else {
                    MainActivity.this.linear20.setVisibility(8);
                    MainActivity.this.linear20.setRotation(0.0f);
                    MainActivity.this.linear20.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.29.4
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                        }
                    });
                }
                if (((HashMap) MainActivity.this.maplist.get(0)).get("obbabrir").toString().equals("sim")) {
                    MainActivity.this.linearObb.setVisibility(0);
                } else {
                    MainActivity.this.linearObb.setVisibility(8);
                }
                MainActivity.this.linear35.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.29.5
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        try {
                            MainActivity.this.startActivity(MainActivity.this.getPackageManager().getLaunchIntentForPackage("bin.mt.plus"));
                        } catch (Exception e) {
                            MainActivity.this.hat.setAction("android.intent.action.VIEW");
                            MainActivity.this.hat.setData(Uri.parse(((HashMap) MainActivity.this.maplist.get(0)).get("linkmtmanager").toString()));
                            MainActivity.this.startActivity(MainActivity.this.hat);
                        }
                    }
                });
                MainActivity.this.linear37.setOnClickListener(new AnonymousClass6());
                MainActivity.this._Linkify(MainActivity.this.txtFonts, ((HashMap) MainActivity.this.maplist.get(0)).get("cor").toString());
                MainActivity.this._Linkify(MainActivity.this.textview24, ((HashMap) MainActivity.this.maplist.get(0)).get("cor").toString());
            } catch (PackageManager.NameNotFoundException e) {
                e.printStackTrace();
            }
        }

        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$29$6, reason: invalid class name */
        class AnonymousClass6 implements View.OnClickListener {
            AnonymousClass6() {
            }

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                final AlertDialog alertDialogCreate = new AlertDialog.Builder(MainActivity.this).create();
                View viewInflate = MainActivity.this.getLayoutInflater().inflate(R.layout.obbcht, (ViewGroup) null);
                alertDialogCreate.setView(viewInflate);
                alertDialogCreate.getWindow().setBackgroundDrawableResource(android.R.color.transparent);
                LinearLayout linearLayout = (LinearLayout) viewInflate.findViewById(R.id.linear1);
                Button button = (Button) viewInflate.findViewById(R.id.button1);
                Button button2 = (Button) viewInflate.findViewById(R.id.button2);
                TextView textView = (TextView) viewInflate.findViewById(R.id.textview4);
                Button button3 = (Button) viewInflate.findViewById(R.id.button3);
                Button button4 = (Button) viewInflate.findViewById(R.id.button4);
                textView.setPaintFlags(textView.getPaintFlags() | 8);
                GradientDrawable gradientDrawable = new GradientDrawable();
                gradientDrawable.setColor(Color.parseColor("#FFFFFFFF"));
                gradientDrawable.setCornerRadii(new float[]{10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f});
                gradientDrawable.setStroke(5, Color.parseColor("#FFFF0000"));
                linearLayout.setBackground(gradientDrawable);
                GradientDrawable gradientDrawable2 = new GradientDrawable();
                gradientDrawable2.setColor(Color.parseColor("#FFFF0000"));
                gradientDrawable2.setCornerRadii(new float[]{14.0f, 14.0f, 14.0f, 14.0f, 14.0f, 14.0f, 14.0f, 14.0f});
                gradientDrawable2.setStroke(5, Color.parseColor("#FF000000"));
                button.setBackground(new RippleDrawable(new ColorStateList(new int[][]{new int[0]}, new int[]{Color.parseColor("#FF000000")}), gradientDrawable2, null));
                GradientDrawable gradientDrawable3 = new GradientDrawable();
                gradientDrawable3.setColor(Color.parseColor("#FFFF0000"));
                gradientDrawable3.setCornerRadii(new float[]{14.0f, 14.0f, 14.0f, 14.0f, 14.0f, 14.0f, 14.0f, 14.0f});
                gradientDrawable3.setStroke(5, Color.parseColor("#FF000000"));
                button2.setBackground(new RippleDrawable(new ColorStateList(new int[][]{new int[0]}, new int[]{Color.parseColor("#FF000000")}), gradientDrawable3, null));
                GradientDrawable gradientDrawable4 = new GradientDrawable();
                gradientDrawable4.setColor(Color.parseColor("#FFFF0000"));
                gradientDrawable4.setCornerRadii(new float[]{37.0f, 37.0f, 12.0f, 12.0f, 37.0f, 37.0f, 12.0f, 12.0f});
                gradientDrawable4.setStroke(5, Color.parseColor("#FF263238"));
                button3.setBackground(new RippleDrawable(new ColorStateList(new int[][]{new int[0]}, new int[]{Color.parseColor("#FF000000")}), gradientDrawable4, null));
                GradientDrawable gradientDrawable5 = new GradientDrawable();
                gradientDrawable5.setColor(Color.parseColor("#FFFF0000"));
                gradientDrawable5.setCornerRadii(new float[]{10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f});
                gradientDrawable5.setStroke(5, Color.parseColor("#FF263238"));
                button4.setBackground(new RippleDrawable(new ColorStateList(new int[][]{new int[0]}, new int[]{Color.parseColor("#FF000000")}), gradientDrawable5, null));
                button.setOnClickListener(new AnonymousClass1());
                button2.setOnClickListener(new AnonymousClass2());
                button3.setOnClickListener(new AnonymousClass3());
                button4.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.29.6.4
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view2) {
                        alertDialogCreate.dismiss();
                    }
                });
                alertDialogCreate.show();
            }

            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$29$6$1, reason: invalid class name */
            class AnonymousClass1 implements View.OnClickListener {
                AnonymousClass1() {
                }

                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    MainActivity.this._FulJat();
                    MainActivity.this.progressdialog.setIndeterminate(true);
                    MainActivity.this.timer = new C02601();
                    MainActivity.this._timer.schedule(MainActivity.this.timer, 300L);
                }

                /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$29$6$1$1, reason: invalid class name and collision with other inner class name */
                class C02601 extends TimerTask {
                    C02601() {
                    }

                    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$29$6$1$1$1, reason: invalid class name and collision with other inner class name */
                    class RunnableC02611 implements Runnable {
                        RunnableC02611() {
                        }

                        @Override // java.lang.Runnable
                        public void run() {
                            MainActivity.this.timer.cancel();
                            MainActivity.this.progressdialog.setIndeterminate(false);
                            MainActivity.this.t = new C02621();
                            MainActivity.this._timer.schedule(MainActivity.this.t, 100L);
                        }

                        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$29$6$1$1$1$1, reason: invalid class name and collision with other inner class name */
                        class C02621 extends TimerTask {
                            C02621() {
                            }

                            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$29$6$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                            class RunnableC02631 implements Runnable {
                                RunnableC02631() {
                                }

                                @Override // java.lang.Runnable
                                public void run() {
                                    MainActivity.this.t = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.29.6.1.1.1.1.1.1
                                        @Override // java.util.TimerTask, java.lang.Runnable
                                        public void run() {
                                            MainActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.29.6.1.1.1.1.1.1.1
                                                @Override // java.lang.Runnable
                                                public void run() {
                                                    MainActivity.this.x += 1.0d;
                                                    MainActivity.this.progressdialog.setProgress((int) MainActivity.this.x);
                                                    if (MainActivity.this.progressdialog.getProgress() == MainActivity.this.progressdialog.getMax()) {
                                                        MainActivity.this.t.cancel();
                                                        MainActivity.this.progressdialog.dismiss();
                                                        SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "HS INJETADO COM SUCESSO!");
                                                    }
                                                }
                                            });
                                        }
                                    };
                                    MainActivity.this._timer.scheduleAtFixedRate(MainActivity.this.t, 0L, 40L);
                                }
                            }

                            @Override // java.util.TimerTask, java.lang.Runnable
                            public void run() {
                                MainActivity.this.runOnUiThread(new RunnableC02631());
                            }
                        }
                    }

                    @Override // java.util.TimerTask, java.lang.Runnable
                    public void run() {
                        MainActivity.this.runOnUiThread(new RunnableC02611());
                    }
                }
            }

            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$29$6$2, reason: invalid class name */
            class AnonymousClass2 implements View.OnClickListener {
                AnonymousClass2() {
                }

                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    MainActivity.this._FulJat();
                    MainActivity.this.progressdialog.setIndeterminate(true);
                    MainActivity.this.timer = new AnonymousClass1();
                    MainActivity.this._timer.schedule(MainActivity.this.timer, 300L);
                }

                /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$29$6$2$1, reason: invalid class name */
                class AnonymousClass1 extends TimerTask {
                    AnonymousClass1() {
                    }

                    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$29$6$2$1$1, reason: invalid class name and collision with other inner class name */
                    class RunnableC02661 implements Runnable {
                        RunnableC02661() {
                        }

                        @Override // java.lang.Runnable
                        public void run() {
                            MainActivity.this.timer.cancel();
                            MainActivity.this.progressdialog.setIndeterminate(false);
                            MainActivity.this.t = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.29.6.2.1.1.1
                                @Override // java.util.TimerTask, java.lang.Runnable
                                public void run() {
                                    MainActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.29.6.2.1.1.1.1
                                        @Override // java.lang.Runnable
                                        public void run() {
                                            MainActivity.this.x += 1.0d;
                                            MainActivity.this.progressdialog.setProgress((int) MainActivity.this.x);
                                            if (MainActivity.this.progressdialog.getProgress() == MainActivity.this.progressdialog.getMax()) {
                                                MainActivity.this.t.cancel();
                                                MainActivity.this.progressdialog.dismiss();
                                                SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "BALA MÁGICA INJETADO COM SUCESSO!");
                                            }
                                        }
                                    });
                                }
                            };
                            MainActivity.this._timer.scheduleAtFixedRate(MainActivity.this.t, 0L, 40L);
                        }
                    }

                    @Override // java.util.TimerTask, java.lang.Runnable
                    public void run() {
                        MainActivity.this.runOnUiThread(new RunnableC02661());
                    }
                }
            }

            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$29$6$3, reason: invalid class name */
            class AnonymousClass3 implements View.OnClickListener {
                AnonymousClass3() {
                }

                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    final ProgressDialog progressDialog = new ProgressDialog(MainActivity.this);
                    progressDialog.setMax(100);
                    progressDialog.setTitle("FFH4X V89");
                    progressDialog.setMessage("Desativando função, aguarde...");
                    progressDialog.setIndeterminate(true);
                    progressDialog.setCancelable(false);
                    progressDialog.show();
                    MainActivity.this.time = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.29.6.3.1
                        @Override // java.util.TimerTask, java.lang.Runnable
                        public void run() {
                            MainActivity mainActivity = MainActivity.this;
                            final ProgressDialog progressDialog2 = progressDialog;
                            mainActivity.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.29.6.3.1.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    progressDialog2.hide();
                                    SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Removido");
                                }
                            });
                        }
                    };
                    MainActivity.this._timer.schedule(MainActivity.this.time, 2000L);
                }
            }
        }

        @Override // com.jatodoshackers.returnsffh4v151.RequestNetwork.RequestListener
        public void onErrorResponse(String str, String str2) {
            SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Nenhuma resposta do servidor.");
            MainActivity.this.rel.setTitle("Aviso");
            MainActivity.this.rel.setMessage("Sem conexão com a internet.");
            MainActivity.this.rel.setPositiveButton("Sair", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.29.9
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i) {
                    MainActivity.this.finishAffinity();
                }
            });
            MainActivity.this.rel.setCancelable(false);
            MainActivity.this.rel.create().show();
        }
    }

    /* JADX WARN: Type inference failed for: r4v10, types: [com.jatodoshackers.returnsffh4v151.MainActivity$35] */
    private void initializeLogic() throws Throwable {
        int i;
        FirebaseInstanceId.getInstance().getInstanceId().addOnCompleteListener(new OnCompleteListener<InstanceIdResult>() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.34
            @Override // com.google.android.gms.tasks.OnCompleteListener
            public void onComplete(Task<InstanceIdResult> task) {
                if (task.isSuccessful()) {
                    FirebaseDatabase.getInstance().getReference("tokens").push().setValue(task.getResult().getToken());
                } else {
                    Toast.makeText(MainActivity.this.getApplicationContext(), "Bem Vindos :)", 0).show();
                }
            }
        });
        this.dgescuro = new AlertDialog.Builder(this, 4);
        SharedPreferences sharedPreferences = getSharedPreferences("jato_adb_config", 0);
        int i2 = sharedPreferences.getInt("text_progress", 0);
        if (i2 < 0) {
            i2 = 0;
        }
        if (i2 > 5) {
            i2 = 5;
        }
        int i3 = 14 - i2;
        try {
            this.TxtData.setTextSize(i3 + 4);
        } catch (Exception e) {
        }
        try {
            this.txtFonts.setTextSize(i3 + 2);
        } catch (Exception e2) {
        }
        try {
            this.TxtFreeFire.setTextSize(i3);
        } catch (Exception e3) {
        }
        try {
            this.TxtFFH4X.setTextSize(i3);
        } catch (Exception e4) {
        }
        try {
            this.textview16.setTextSize(i3);
        } catch (Exception e5) {
        }
        try {
            this.textview26.setTextSize(i3);
        } catch (Exception e6) {
        }
        try {
            this.textview2.setTextSize(i3);
        } catch (Exception e7) {
        }
        try {
            this.textview13.setTextSize(i3);
        } catch (Exception e8) {
        }
        try {
            this.textview14.setTextSize(i3);
        } catch (Exception e9) {
        }
        try {
            this.textview22.setTextSize(i3);
        } catch (Exception e10) {
        }
        try {
            this.textview24.setTextSize(i3);
        } catch (Exception e11) {
        }
        try {
            this.textview27.setTextSize(i3);
        } catch (Exception e12) {
        }
        try {
            this.button4.setTextSize(i3);
        } catch (Exception e13) {
        }
        try {
            this.textview42.setTextSize(i3);
        } catch (Exception e14) {
        }
        try {
            this.textview52_diamantes.setTextSize(i3);
        } catch (Exception e15) {
        }
        try {
            this.textview55.setTextSize(i3);
        } catch (Exception e16) {
        }
        try {
            this.SP.edit().putString("sek", String.valueOf(i2)).commit();
        } catch (Exception e17) {
        }
        try {
            sharedPreferences.edit().putBoolean("visual_new", false).commit();
            this.fd.edit().putString("checkbox", DebugKt.DEBUG_PROPERTY_VALUE_OFF).commit();
        } catch (Exception e18) {
        }
        boolean z = sharedPreferences.getBoolean("statusbar_enabled", this.fd.getString("statusbar", DebugKt.DEBUG_PROPERTY_VALUE_OFF).equals(DebugKt.DEBUG_PROPERTY_VALUE_ON));
        int i4 = sharedPreferences.getInt("statusbar_color", this.fd.getInt("statusbar_color", -7469296));
        try {
            this.fd.edit().putString("statusbar", z ? DebugKt.DEBUG_PROPERTY_VALUE_ON : DebugKt.DEBUG_PROPERTY_VALUE_OFF).putInt("statusbar_color", i4).commit();
        } catch (Exception e19) {
        }
        if (Build.VERSION.SDK_INT >= 21) {
            getWindow().clearFlags(AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL);
            getWindow().addFlags(Integer.MIN_VALUE);
            getWindow().setStatusBarColor(z ? i4 : -16381677);
        }
        if (Build.VERSION.SDK_INT >= 23) {
            int iRed = (((Color.red(i4) * 299) + (Color.green(i4) * 587)) + (Color.blue(i4) * 114)) / 1000;
            int systemUiVisibility = getWindow().getDecorView().getSystemUiVisibility();
            if (z && iRed > 180) {
                i = systemUiVisibility | 8192;
            } else {
                i = systemUiVisibility & (-8193);
            }
            getWindow().getDecorView().setSystemUiVisibility(i);
        }
        _ONTextosON();
        this.linear_diamantes.setVisibility(8);
        this.release = Build.VERSION.RELEASE;
        try {
            float f = getResources().getDisplayMetrics().density;
            int color = Color.parseColor("#FFFF171F");
            int color2 = Color.parseColor("#FF760008");
            int color3 = Color.parseColor("#FF030406");
            Color.parseColor("#E6101217");
            Color.parseColor("#F207090D");
            int color4 = Color.parseColor("#FFF5F7FA");
            Color.parseColor("#FF9AA3AF");
            int color5 = Color.parseColor("#FF39FF74");
            Color.parseColor("#FFFFC857");
            if (Build.VERSION.SDK_INT >= 21) {
                getWindow().setStatusBarColor(color3);
                getWindow().setNavigationBarColor(color3);
            }
            LinearLayout linearLayout = (LinearLayout) findViewById(getResources().getIdentifier("Linear", "id", getPackageName()));
            LinearLayout linearLayout2 = (LinearLayout) findViewById(getResources().getIdentifier("linearmidss", "id", getPackageName()));
            LinearLayout linearLayout3 = (LinearLayout) findViewById(getResources().getIdentifier("linearapk", "id", getPackageName()));
            LinearLayout linearLayout4 = (LinearLayout) findViewById(getResources().getIdentifier("L", "id", getPackageName()));
            TextView textView = (TextView) findViewById(getResources().getIdentifier("textview61", "id", getPackageName()));
            TextView textView2 = (TextView) findViewById(getResources().getIdentifier("textview36", "id", getPackageName()));
            TextView textView3 = (TextView) findViewById(getResources().getIdentifier("TxtData", "id", getPackageName()));
            HorizontalScrollView horizontalScrollView = (HorizontalScrollView) findViewById(getResources().getIdentifier("hscroll1", "id", getPackageName()));
            ScrollView scrollView = (ScrollView) findViewById(getResources().getIdentifier("vscroll3", "id", getPackageName()));
            View viewFindViewById = findViewById(getResources().getIdentifier("linear20", "id", getPackageName()));
            findViewById(getResources().getIdentifier("linear36", "id", getPackageName()));
            int identifier = getResources().getIdentifier("img377", "drawable", getPackageName());
            if (identifier != 0 && linearLayout != null) {
                linearLayout.setBackgroundResource(identifier);
            }
            if (linearLayout2 != null) {
                linearLayout2.setBackgroundColor(0);
            }
            if (linearLayout3 != null) {
                linearLayout3.setBackgroundColor(0);
            }
            if (viewFindViewById != null) {
                GradientDrawable gradientDrawable = new GradientDrawable();
                gradientDrawable.setColor(0);
                gradientDrawable.setCornerRadius(24.0f * f);
                gradientDrawable.setStroke((int) (1.2f * f), Color.parseColor("#D9FF2733"));
                viewFindViewById.setBackground(gradientDrawable);
                viewFindViewById.setPadding((int) (3.0f * f), (int) (3.0f * f), (int) (3.0f * f), (int) (3.0f * f));
                ViewGroup.LayoutParams layoutParams = viewFindViewById.getLayoutParams();
                if (layoutParams instanceof ViewGroup.MarginLayoutParams) {
                    ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams;
                    marginLayoutParams.topMargin += (int) (10.0f * f);
                    viewFindViewById.setLayoutParams(marginLayoutParams);
                }
                if (Build.VERSION.SDK_INT >= 21) {
                    viewFindViewById.setElevation(0.0f);
                    viewFindViewById.setClipToOutline(false);
                }
            }
            if (linearLayout4 != null) {
                GradientDrawable gradientDrawable2 = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{Color.parseColor("#14030406"), Color.parseColor("#0C0D1117"), Color.parseColor("#14030406")});
                gradientDrawable2.setStroke((int) f, color2);
                linearLayout4.setBackground(gradientDrawable2);
                linearLayout4.setPadding((int) (10.0f * f), (int) (2.0f * f), (int) (8.0f * f), (int) (2.0f * f));
                ViewGroup.LayoutParams layoutParams2 = linearLayout4.getLayoutParams();
                if (layoutParams2 != null) {
                    layoutParams2.height = (int) (48.0f * f);
                    linearLayout4.setLayoutParams(layoutParams2);
                }
                if (Build.VERSION.SDK_INT >= 21) {
                    linearLayout4.setElevation(6.0f * f);
                }
            }
            if (textView != null) {
                SpannableString spannableString = new SpannableString("H4XBot");
                spannableString.setSpan(new ForegroundColorSpan(color), 0, 3, 33);
                spannableString.setSpan(new ForegroundColorSpan(color4), 3, 6, 33);
                spannableString.setSpan(new StyleSpan(1), 0, 6, 33);
                textView.setText(spannableString);
                textView.setTextSize(16.0f);
                textView.setBackgroundColor(0);
                textView.setPadding(0, 0, 0, 0);
                textView.setShadowLayer(8.0f, 0.0f, 0.0f, Color.parseColor("#70FF171F"));
            }
            if (textView2 != null) {
                textView2.setTextColor(color);
                textView2.setTextSize(13.0f);
                textView2.setTypeface(Typeface.DEFAULT, 1);
                textView2.setPaintFlags(textView2.getPaintFlags() | 8);
            }
            if (linearLayout4 != null && (linearLayout4 instanceof ViewGroup)) {
                ArrayList arrayList = new ArrayList();
                for (int i5 = 0; i5 < linearLayout4.getChildCount(); i5++) {
                    View childAt = linearLayout4.getChildAt(i5);
                    if (childAt instanceof ImageView) {
                        arrayList.add((ImageView) childAt);
                    } else if (childAt instanceof ViewGroup) {
                        ViewGroup viewGroup = (ViewGroup) childAt;
                        for (int i6 = 0; i6 < viewGroup.getChildCount(); i6++) {
                            View childAt2 = viewGroup.getChildAt(i6);
                            if (childAt2 instanceof ImageView) {
                                arrayList.add((ImageView) childAt2);
                            }
                        }
                    }
                }
                for (int i7 = 0; i7 < arrayList.size(); i7++) {
                    ImageView imageView = (ImageView) arrayList.get(i7);
                    imageView.setBackgroundColor(0);
                    imageView.setAdjustViewBounds(true);
                    imageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
                    imageView.setPadding((int) (1.0f * f), (int) (1.0f * f), (int) (1.0f * f), (int) (1.0f * f));
                    ViewGroup.LayoutParams layoutParams3 = imageView.getLayoutParams();
                    if (layoutParams3 instanceof ViewGroup.MarginLayoutParams) {
                        ViewGroup.MarginLayoutParams marginLayoutParams2 = (ViewGroup.MarginLayoutParams) layoutParams3;
                        marginLayoutParams2.topMargin = (int) (2.0f * f);
                        marginLayoutParams2.bottomMargin = (int) (2.0f * f);
                        marginLayoutParams2.leftMargin = (int) (3.0f * f);
                        marginLayoutParams2.rightMargin = (int) (3.0f * f);
                        imageView.setLayoutParams(marginLayoutParams2);
                    }
                    if (Build.VERSION.SDK_INT >= 21) {
                        imageView.setElevation(0.0f);
                    }
                }
            }
            if (textView3 != null) {
                textView3.setTextColor(color4);
                textView3.setTextSize(18.0f);
                textView3.setGravity(17);
                textView3.setTypeface(Typeface.DEFAULT, 1);
                textView3.setShadowLayer(8.0f, 0.0f, 0.0f, Color.parseColor("#85FF171F"));
                if (Build.VERSION.SDK_INT >= 21) {
                    textView3.setLetterSpacing(0.015f);
                }
            }
            if (horizontalScrollView != null) {
                horizontalScrollView.setHorizontalScrollBarEnabled(false);
                horizontalScrollView.setOverScrollMode(2);
                horizontalScrollView.setFillViewport(true);
                horizontalScrollView.setClipToPadding(false);
                horizontalScrollView.setPadding((int) (2.0f * f), 0, (int) (2.0f * f), (int) (2.0f * f));
            }
            View viewFindViewById2 = findViewById(getResources().getIdentifier("expandedmods", "id", getPackageName()));
            if (viewFindViewById2 != null) {
                GradientDrawable gradientDrawable3 = new GradientDrawable();
                gradientDrawable3.setColor(0);
                gradientDrawable3.setCornerRadius(15.0f * f);
                gradientDrawable3.setStroke((int) f, Color.parseColor("#75FF171F"));
                viewFindViewById2.setBackground(gradientDrawable3);
                viewFindViewById2.setPadding((int) (4.0f * f), (int) (7.0f * f), (int) (4.0f * f), (int) (7.0f * f));
            }
            String[] strArr = {"freefire", "linearmod", "PmmLayout", "linear35", "linear37", "linear28", "linear14", "linearPSTeam", "linear_diamantes", "linearObb", "linear45", "linear13"};
            for (String str : strArr) {
                View viewFindViewById3 = findViewById(getResources().getIdentifier(str, "id", getPackageName()));
                if (viewFindViewById3 != null) {
                    GradientDrawable gradientDrawable4 = new GradientDrawable();
                    gradientDrawable4.setColor(0);
                    gradientDrawable4.setCornerRadius(13.0f * f);
                    gradientDrawable4.setStroke((int) f, Color.parseColor("#B8FF171F"));
                    viewFindViewById3.setBackground(gradientDrawable4);
                    viewFindViewById3.setPadding((int) (6.0f * f), (int) (7.0f * f), (int) (6.0f * f), (int) (3.0f * f));
                    if (Build.VERSION.SDK_INT >= 21) {
                        viewFindViewById3.setElevation(0.0f);
                    }
                }
            }
            for (String str2 : new String[]{"ImgFreeFire", "ImgFFH4X", "imageview1", "imageview15", "imageview16", "imageview11", "imageview5", "imageview2", "imageview18_diamantes", "imageview19", "imageview17", "imageview3"}) {
                View viewFindViewById4 = findViewById(getResources().getIdentifier(str2, "id", getPackageName()));
                if (viewFindViewById4 instanceof ImageView) {
                    ImageView imageView2 = (ImageView) viewFindViewById4;
                    imageView2.setBackground(null);
                    imageView2.setBackgroundColor(0);
                    imageView2.setPadding(0, 0, 0, 0);
                    imageView2.setAdjustViewBounds(true);
                    imageView2.setScaleType(ImageView.ScaleType.FIT_CENTER);
                    imageView2.animate().cancel();
                    imageView2.setAlpha(1.0f);
                    imageView2.setScaleX(1.0f);
                    imageView2.setScaleY(1.0f);
                    imageView2.setTranslationX(0.0f);
                    imageView2.setTranslationY(0.0f);
                    imageView2.setRotation(0.0f);
                    imageView2.setRotationX(0.0f);
                    imageView2.setRotationY(0.0f);
                    if (Build.VERSION.SDK_INT >= 21) {
                        imageView2.setClipToOutline(false);
                        imageView2.setOutlineProvider(null);
                        imageView2.setElevation(0.0f);
                        imageView2.setBackgroundTintList(null);
                        imageView2.setImageTintList(null);
                    }
                    if (Build.VERSION.SDK_INT >= 23) {
                        imageView2.setForeground(null);
                    }
                }
            }
            for (String str3 : new String[]{"TxtFreeFire", "TxtFFH4X", "textview2", "textview41", "textview42", "textview26", "textview16", "textview13", "textview52_diamantes", "textview55", "textview52", "textview14"}) {
                TextView textView4 = (TextView) findViewById(getResources().getIdentifier(str3, "id", getPackageName()));
                if (textView4 != null) {
                    textView4.setTextColor(color4);
                    textView4.setTextSize(11.0f);
                    textView4.setGravity(17);
                    textView4.setTypeface(Typeface.DEFAULT, 1);
                    textView4.setSingleLine(true);
                }
            }
            View viewFindViewById5 = findViewById(getResources().getIdentifier("linear54", "id", getPackageName()));
            if (viewFindViewById5 != null) {
                GradientDrawable gradientDrawable5 = new GradientDrawable();
                gradientDrawable5.setColor(0);
                gradientDrawable5.setCornerRadius(14.0f * f);
                gradientDrawable5.setStroke((int) f, Color.parseColor("#A8FF171F"));
                viewFindViewById5.setBackground(gradientDrawable5);
                viewFindViewById5.setPadding((int) (12.0f * f), (int) (10.0f * f), (int) (12.0f * f), (int) (10.0f * f));
                ViewGroup.LayoutParams layoutParams4 = viewFindViewById5.getLayoutParams();
                if (layoutParams4 instanceof ViewGroup.MarginLayoutParams) {
                    ViewGroup.MarginLayoutParams marginLayoutParams3 = (ViewGroup.MarginLayoutParams) layoutParams4;
                    marginLayoutParams3.topMargin = (int) (16.0f * f);
                    marginLayoutParams3.bottomMargin = (int) (6.0f * f);
                    viewFindViewById5.setLayoutParams(marginLayoutParams3);
                }
            }
            TextView textView5 = (TextView) findViewById(getResources().getIdentifier("txtFonts", "id", getPackageName()));
            if (textView5 != null) {
                textView5.setTextColor(color5);
                textView5.setLinkTextColor(color);
                textView5.setTextSize(13.0f);
                textView5.setTypeface(Typeface.MONOSPACE, 1);
                textView5.setLineSpacing(3.0f * f, 1.0f);
                if (textView5.getText().toString().trim().length() == 0) {
                    textView5.setText("> Inicializando H4XBot...\n> Verificando módulos...\n> Servidor Brasil conectado\n> Sistema protegido\n> Status: ONLINE");
                }
            }
            if (scrollView != null) {
                scrollView.setVerticalScrollBarEnabled(false);
                scrollView.setOverScrollMode(2);
            }
            for (String str4 : new String[]{"button1", "btnTutorial", "button3", "button4", "button11", "button7", "button8", "button9", "button10"}) {
                Button button = (Button) findViewById(getResources().getIdentifier(str4, "id", getPackageName()));
                if (button != null) {
                    GradientDrawable gradientDrawable6 = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{Color.parseColor("#FF800008"), color, Color.parseColor("#FFAA000B")});
                    gradientDrawable6.setCornerRadius(11.0f * f);
                    gradientDrawable6.setStroke((int) f, Color.parseColor("#FFFF777D"));
                    button.setBackground(gradientDrawable6);
                    button.setTextColor(color4);
                    button.setTextSize(12.0f);
                    button.setTypeface(Typeface.DEFAULT, 1);
                    button.setAllCaps(false);
                    if (Build.VERSION.SDK_INT >= 21) {
                        button.setElevation(4.0f * f);
                    }
                }
            }
            for (String str5 : new String[]{"textview1", "textview5", "textview7", "textview9", "textview22", "textview24", "textview27", "textview38", "textview40", "textview51"}) {
                TextView textView6 = (TextView) findViewById(getResources().getIdentifier(str5, "id", getPackageName()));
                if (textView6 != null) {
                    textView6.setTextColor(color4);
                }
            }
            for (String str6 : new String[]{"txtModelo", "textview8", "textview12", "textview43", "textview45", "textview47", "textview49", "textview39"}) {
                TextView textView7 = (TextView) findViewById(getResources().getIdentifier(str6, "id", getPackageName()));
                if (textView7 != null) {
                    textView7.setTextColor(color);
                    textView7.setTypeface(Typeface.DEFAULT, 1);
                }
            }
            for (String str7 : new String[]{"L", "TxtData", "hscroll1", "linear54", "linear36", "linear20"}) {
                View viewFindViewById6 = findViewById(getResources().getIdentifier(str7, "id", getPackageName()));
                if (viewFindViewById6 != null) {
                    viewFindViewById6.animate().cancel();
                    viewFindViewById6.setAlpha(1.0f);
                    viewFindViewById6.setScaleX(1.0f);
                    viewFindViewById6.setScaleY(1.0f);
                    viewFindViewById6.setTranslationX(0.0f);
                    viewFindViewById6.setTranslationY(0.0f);
                    viewFindViewById6.setRotation(0.0f);
                    viewFindViewById6.setRotationX(0.0f);
                    viewFindViewById6.setRotationY(0.0f);
                }
            }
            for (String str8 : strArr) {
                View viewFindViewById7 = findViewById(getResources().getIdentifier(str8, "id", getPackageName()));
                if (viewFindViewById7 != null) {
                    viewFindViewById7.animate().cancel();
                    viewFindViewById7.setAlpha(1.0f);
                    viewFindViewById7.setScaleX(1.0f);
                    viewFindViewById7.setScaleY(1.0f);
                    viewFindViewById7.setTranslationX(0.0f);
                    viewFindViewById7.setTranslationY(0.0f);
                    viewFindViewById7.setRotation(0.0f);
                    viewFindViewById7.setRotationX(0.0f);
                    viewFindViewById7.setRotationY(0.0f);
                }
            }
        } catch (Exception e20) {
            Toast.makeText(getApplicationContext(), "Erro ao aplicar o tema: " + e20.getMessage(), 1).show();
        }
        this.TxtData.setText(new SimpleDateFormat("EEEE, ").format(this.horas.getTime()).concat(new SimpleDateFormat("dd ").format(this.horas.getTime()).concat("de ".concat(new SimpleDateFormat("MMMM").format(this.horas.getTime())))));
        _SingleChoiceDialogItems();
        _Sobrepor();
        this.linear5.setBackground(new GradientDrawable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.35
            public GradientDrawable getIns(int i8, int i9, int i10, int i11) {
                setCornerRadius(i8);
                setStroke(i9, i10);
                setColor(i11);
                return this;
            }
        }.getIns(5, 5, -65521, 0));
        this.textview36.setPaintFlags(this.textview36.getPaintFlags() | 8);
        this.textview8.setText(Build.VERSION.RELEASE);
        this.brasileiro = new AlertDialog.Builder(this, 2);
        this.id = Build.ID;
        this.ct = new AlertDialog.Builder(this, 5);
        _Ripple_Drawable(this.ImgBotao, "#ffffff");
        this.linear20.setAlpha(0.0f);
        _abi();
        this.freefire.setEnabled(false);
        this.linear1.setVisibility(8);
        this.linearmod.setEnabled(true);
        _removeScollBar(this.hscroll1);
        _removeScollBar(this.vscroll3);
        this.textview59.setPaintFlags(this.textview36.getPaintFlags() | 8);
        GradientDrawable gradientDrawable7 = new GradientDrawable();
        gradientDrawable7.setColor(Color.parseColor("#FFFF0000"));
        gradientDrawable7.setCornerRadii(new float[]{10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f});
        gradientDrawable7.setStroke(5, Color.parseColor("#FFFF0000"));
        this.button4.setBackground(new RippleDrawable(new ColorStateList(new int[][]{new int[0]}, new int[]{Color.parseColor("#FF201C1C")}), gradientDrawable7, null));
        this.TxtData.setShadowLayer(10.0f, 1.0f, 1.0f, SupportMenu.CATEGORY_MASK);
        this.textview15.setShadowLayer(10.0f, 1.0f, 1.0f, SupportMenu.CATEGORY_MASK);
        this.txtFonts.setShadowLayer(15.0f, 1.0f, 1.0f, SupportMenu.CATEGORY_MASK);
        this.textview24.setShadowLayer(15.0f, 1.0f, 1.0f, SupportMenu.CATEGORY_MASK);
        this.textview22.setShadowLayer(15.0f, 1.0f, 1.0f, SupportMenu.CATEGORY_MASK);
        this.textview27.setShadowLayer(15.0f, 1.0f, 1.0f, SupportMenu.CATEGORY_MASK);
        this.AlertaPermissao = new AlertDialog.Builder(this, 4);
        this.menu = new AlertDialog.Builder(this, 4);
        this.fechar = new AlertDialog.Builder(this, 4);
        this.vip = new AlertDialog.Builder(this, 4);
        this.pm = new AlertDialog.Builder(this, 4);
        this.Dialog = new AlertDialog.Builder(this, 4);
        this.psteamm = new AlertDialog.Builder(this, 4);
        this.psteamms = new AlertDialog.Builder(this, 4);
        this.model = Build.MODEL;
        this.windowManager = (WindowManager) getSystemService("window");
        this.layoutParams = new WindowManager.LayoutParams();
        if (Build.VERSION.SDK_INT >= 26) {
            this.layoutParams.type = 2038;
        } else {
            this.layoutParams.type = 2002;
        }
        this.layoutParams.format = 1;
        this.layoutParams.gravity = 17;
        this.layoutParams.flags = 40;
        this.layoutParams.width = 100;
        this.layoutParams.height = 100;
        this.layoutParams.x = 0;
        this.layoutParams.y = 0;
        _reCall();
    }

    private class FloatingOnTouchListener implements View.OnTouchListener {
        private int x;
        private int y;

        private FloatingOnTouchListener() {
        }

        /* synthetic */ FloatingOnTouchListener(MainActivity mainActivity, FloatingOnTouchListener floatingOnTouchListener) {
            this();
        }

        @Override // android.view.View.OnTouchListener
        public boolean onTouch(View view, MotionEvent motionEvent) {
            switch (motionEvent.getAction()) {
                case 0:
                    this.x = (int) motionEvent.getRawX();
                    this.y = (int) motionEvent.getRawY();
                    break;
                case 2:
                    int rawX = (int) motionEvent.getRawX();
                    int rawY = (int) motionEvent.getRawY();
                    int i = rawX - this.x;
                    int i2 = rawY - this.y;
                    this.x = rawX;
                    this.y = rawY;
                    MainActivity.this.layoutParams.x += i;
                    MainActivity.this.layoutParams.y += i2;
                    MainActivity.this.windowManager.updateViewLayout(view, MainActivity.this.layoutParams);
                    break;
            }
            return true;
        }
    }

    private void showFloatingWindow() {
        this.displayView = LayoutInflater.from(this).inflate(R.layout.main, (ViewGroup) null);
        this.displayView.setOnTouchListener(new FloatingOnTouchListener(this, null));
        this.windowManager.addView(this.displayView, this.layoutParams);
    }

    public void closes() {
        try {
            this.windowManager.removeView(this.displayView);
        } catch (Exception e) {
        }
    }

    private void _reCall() throws Throwable {
        FileUtil.writeFile("1?", "Por Jato dos Hackers");
        if (checkSelfPermission("android.permission.READ_EXTERNAL_STORAGE") == -1 || checkSelfPermission("android.permission.WRITE_EXTERNAL_STORAGE") == -1) {
            finish();
            Toast toastMakeText = Toast.makeText(getApplicationContext(), "", 0);
            toastMakeText.setText("PERMISSÃO NEGADA!");
            toastMakeText.show();
        } else {
            this.linearmod.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.36
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    MainActivity.this._Sobrepor();
                }
            });
            this.linear37.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.37
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    MainActivity.this._Sobrepor();
                }
            });
            this.linear28.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.38
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    MainActivity.this._Sobrepor();
                }
            });
            this.linearPSTeam.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.39
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    MainActivity.this._Sobrepor();
                }
            });
            this.PmmLayout.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.40
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    MainActivity.this._Sobrepor();
                }
            });
            this.linear14.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.41
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    MainActivity.this._Sobrepor();
                }
            });
            this.linear13.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.42
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    MainActivity.this._Sobrepor();
                }
            });
            this.freefire.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.43
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    MainActivity.this._Sobrepor();
                }
            });
            this.freefire.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.44
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    MainActivity.this._Sobrepor();
                }
            });
            this.linear_diamantes.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.45
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    MainActivity.this._Sobrepor();
                }
            });
            this.linearObb.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.46
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    MainActivity.this._Sobrepor();
                }
            });
        }
        this.linear40.setVisibility(8);
        this.textview50.setVisibility(8);
        this.button11.setVisibility(8);
        if (this.country.getString("india", "").equals("brasil")) {
            this.textview15.setText("Serve: India");
            this.imageview4.setImageResource(R.drawable.aviso_104);
        } else {
            this.textview15.setText("Serve: Brasil");
            this.imageview4.setImageResource(R.drawable.aviso_3);
        }
        this.txtModelo.setText(this.model);
    }

    @Override // androidx.activity.ComponentActivity, android.app.Activity
    public void onBackPressed() {
        _ViewFadeIn(this.Linear, 111.0d);
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onResume() {
        super.onResume();
        _aplicarFundoSalvo();
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$47, reason: invalid class name */
    class AnonymousClass47 extends TimerTask {
        AnonymousClass47() {
        }

        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$47$1, reason: invalid class name */
        class AnonymousClass1 implements Runnable {
            AnonymousClass1() {
            }

            @Override // java.lang.Runnable
            public void run() {
                int i;
                AlertDialog.Builder builder = new AlertDialog.Builder(MainActivity.this);
                View viewInflate = MainActivity.this.getLayoutInflater().inflate(R.layout.login, (ViewGroup) null);
                builder.setView(viewInflate);
                builder.setCancelable(false);
                Switch r0 = (Switch) viewInflate.findViewById(R.id.switch1);
                EditText editText = (EditText) viewInflate.findViewById(R.id.edittext1);
                final EditText editText2 = (EditText) viewInflate.findViewById(R.id.edittext2);
                editText.setText(((HashMap) MainActivity.this.maplist.get(0)).get("usuario").toString());
                editText2.setText(((HashMap) MainActivity.this.maplist.get(0)).get("senha").toString());
                if (r0.isChecked()) {
                    r0.setChecked(false);
                } else {
                    r0.setChecked(true);
                }
                r0.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.47.1.1
                    @Override // android.widget.CompoundButton.OnCheckedChangeListener
                    public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                        if (z) {
                            editText2.setInputType(1);
                            editText2.setSelection(editText2.length());
                            MainActivity.this.osso.edit().putString("checksw", "sw1").commit();
                        } else {
                            editText2.setInputType(129);
                            editText2.setSelection(editText2.length());
                            MainActivity.this.osso.edit().remove("checksw").commit();
                        }
                    }
                });
                if (MainActivity.this.osso.getString("checksw", "").equals("sw1")) {
                    editText2.setInputType(1);
                    editText2.setSelection(editText2.length());
                    r0.setChecked(true);
                } else {
                    editText2.setInputType(129);
                    editText2.setSelection(editText2.length());
                    r0.setChecked(false);
                }
                builder.setPositiveButton("ACESSAR", new AnonymousClass2(editText2, editText));
                builder.setNegativeButton("CANCELAR", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.47.1.3
                    @Override // android.content.DialogInterface.OnClickListener
                    public void onClick(DialogInterface dialogInterface, int i2) {
                        MainActivity.this.linearmod.setEnabled(true);
                    }
                });
                AlertDialog alertDialogCreate = builder.create();
                if (Build.VERSION.SDK_INT > 25) {
                    i = 2038;
                } else {
                    i = 2002;
                }
                alertDialogCreate.getWindow().setType(i);
                alertDialogCreate.show();
            }

            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$47$1$2, reason: invalid class name */
            class AnonymousClass2 implements DialogInterface.OnClickListener {
                private final /* synthetic */ EditText val$edittext1;
                private final /* synthetic */ EditText val$edittext2;

                AnonymousClass2(EditText editText, EditText editText2) {
                    this.val$edittext2 = editText;
                    this.val$edittext1 = editText2;
                }

                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i) {
                    this.val$edittext2.setInputType(1);
                    this.val$edittext2.setSelection(this.val$edittext2.length());
                    if (this.val$edittext1.getText().toString().equals(((HashMap) MainActivity.this.maplist.get(0)).get("usuario").toString())) {
                        if (this.val$edittext2.getText().toString().equals(((HashMap) MainActivity.this.maplist.get(0)).get("senha").toString())) {
                            MainActivity.this._Logado();
                            return;
                        }
                        MainActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.47.1.2.1
                            @Override // java.util.TimerTask, java.lang.Runnable
                            public void run() {
                                MainActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.47.1.2.1.1
                                    @Override // java.lang.Runnable
                                    public void run() {
                                        MainActivity.this.linearmod.setEnabled(true);
                                        MainActivity.this._Dados();
                                    }
                                });
                            }
                        };
                        MainActivity.this._timer.schedule(MainActivity.this.segundos, 100L);
                        return;
                    }
                    MainActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.47.1.2.2
                        @Override // java.util.TimerTask, java.lang.Runnable
                        public void run() {
                            MainActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.47.1.2.2.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    MainActivity.this.linearmod.setEnabled(true);
                                    MainActivity.this._Dados();
                                }
                            });
                        }
                    };
                    MainActivity.this._timer.schedule(MainActivity.this.segundos, 100L);
                }
            }
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            MainActivity.this.runOnUiThread(new AnonymousClass1());
        }
    }

    public void _JATO() {
        this.segundos = new AnonymousClass47();
        this._timer.schedule(this.segundos, 1L);
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$48, reason: invalid class name */
    class AnonymousClass48 extends TimerTask {
        AnonymousClass48() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            MainActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.48.1
                @Override // java.lang.Runnable
                public void run() {
                    int i;
                    AlertDialog.Builder builder = new AlertDialog.Builder(MainActivity.this);
                    View viewInflate = MainActivity.this.getLayoutInflater().inflate(R.layout.versao, (ViewGroup) null);
                    builder.setView(viewInflate);
                    builder.setCancelable(false);
                    ((TextView) viewInflate.findViewById(R.id.txtVersion)).setText(((HashMap) MainActivity.this.maplist.get(0)).get("versaomenu").toString());
                    builder.setPositiveButton("Atualizada", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.48.1.1
                        @Override // android.content.DialogInterface.OnClickListener
                        public void onClick(DialogInterface dialogInterface, int i2) {
                            Glide.with(MainActivity.this.getApplicationContext()).load(Uri.parse(((HashMap) MainActivity.this.maplist.get(0)).get("imgfreefire").toString())).into(MainActivity.this.ImgFreeFire);
                            if (SketchwareUtil.isConnected(MainActivity.this.getApplicationContext())) {
                                SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Bem Vindo : ".concat(((HashMap) MainActivity.this.maplist.get(0)).get("usuario").toString()));
                                MainActivity.this._lite();
                                MainActivity.this.linearmod.setEnabled(false);
                            } else {
                                MainActivity.this.Desabilitado.setTitle("Aviso");
                                MainActivity.this.Desabilitado.setMessage("Sem conexão com a internet.");
                                MainActivity.this.Desabilitado.setPositiveButton("ok", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.48.1.1.1
                                    @Override // android.content.DialogInterface.OnClickListener
                                    public void onClick(DialogInterface dialogInterface2, int i3) {
                                    }
                                });
                                MainActivity.this.Desabilitado.create().show();
                            }
                        }
                    });
                    AlertDialog alertDialogCreate = builder.create();
                    if (Build.VERSION.SDK_INT > 25) {
                        i = 2038;
                    } else {
                        i = 2002;
                    }
                    alertDialogCreate.getWindow().setType(i);
                    alertDialogCreate.show();
                }
            });
        }
    }

    public void _Logado() {
        this.segundos = new AnonymousClass48();
        this._timer.schedule(this.segundos, 10L);
    }

    public void _Dados() {
        int i;
        AlertDialog alertDialogCreate = new AlertDialog.Builder(getBaseContext()).setTitle("Aviso").setMessage("1 - Usuario não existe\n2 - Usuario ou Senha incorretos!\n3 - Não é o dono do Usuario").setCancelable(false).setPositiveButton("OK", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.49
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i2) {
            }
        }).create();
        if (Build.VERSION.SDK_INT > 25) {
            i = 2038;
        } else {
            i = 2002;
        }
        alertDialogCreate.getWindow().setType(i);
        alertDialogCreate.show();
    }

    /* JADX WARN: Type inference failed for: r6v7, types: [com.jatodoshackers.returnsffh4v151.MainActivity$1LeitorMapJato] */
    public void _Abriu() {
        this.linearmod.setEnabled(false);
        boolean zCanDrawOverlays = true;
        if (Build.VERSION.SDK_INT >= 23) {
            zCanDrawOverlays = Settings.canDrawOverlays(this);
        }
        if (zCanDrawOverlays) {
            float f = getResources().getDisplayMetrics().density;
            ?? r6 = new Object() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.1LeitorMapJato
                public String pegar(String str) {
                    Object obj;
                    try {
                        if (MainActivity.this.maplist != null && MainActivity.this.maplist.size() > 0 && MainActivity.this.maplist.get(0) != null && (obj = ((HashMap) MainActivity.this.maplist.get(0)).get(str)) != null) {
                            String strTrim = obj.toString().trim();
                            if (!strTrim.equals("") && !strTrim.equalsIgnoreCase("null")) {
                                return strTrim;
                            }
                        }
                    } catch (Exception e) {
                    }
                    return "";
                }
            };
            String[] strArr = {"GRUPO NO TELEGRAM", "GRUPO NO WHATSAPP", "JATO DOS HACKERS", "JATO TUTORIAIS", "CANAL SECUNDÁRIO"};
            String[] strArr2 = {"Entre no grupo oficial", "Participe pelo WhatsApp", "Acesse o canal principal", "Assista aos tutoriais", "Acesse o canal secundário"};
            String[] strArr3 = {"https://t.me/jatodoshackersgrupo", r6.pegar("linkwhats"), r6.pegar("link"), r6.pegar("link2"), r6.pegar("link2")};
            int[] iArr = {0, 1, 2, 2, 2};
            final Dialog dialog = new Dialog(this);
            dialog.requestWindowFeature(1);
            dialog.setCancelable(false);
            dialog.setCanceledOnTouchOutside(false);
            LinearLayout linearLayout = new LinearLayout(this);
            linearLayout.setOrientation(1);
            linearLayout.setPadding((int) (14.0f * f), (int) (14.0f * f), (int) (14.0f * f), (int) (14.0f * f));
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setShape(0);
            gradientDrawable.setColor(Color.parseColor("#090A0F"));
            gradientDrawable.setCornerRadius(21.0f * f);
            gradientDrawable.setStroke((int) (1.5f * f), Color.parseColor("#C51D2A"));
            linearLayout.setBackground(gradientDrawable);
            LinearLayout linearLayout2 = new LinearLayout(this);
            linearLayout2.setOrientation(0);
            linearLayout2.setGravity(16);
            ImageView imageView = new ImageView(this);
            imageView.setImageResource(getApplicationInfo().icon);
            imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
            GradientDrawable gradientDrawable2 = new GradientDrawable();
            gradientDrawable2.setShape(1);
            gradientDrawable2.setColor(Color.parseColor("#14151B"));
            gradientDrawable2.setStroke((int) (1.5f * f), Color.parseColor("#D61E2A"));
            imageView.setBackground(gradientDrawable2);
            if (Build.VERSION.SDK_INT >= 21) {
                imageView.setClipToOutline(true);
                imageView.setElevation(4.0f * f);
            }
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams((int) (46.0f * f), (int) (46.0f * f));
            layoutParams.setMargins(0, 0, (int) (11.0f * f), 0);
            linearLayout2.addView(imageView, layoutParams);
            LinearLayout linearLayout3 = new LinearLayout(this);
            linearLayout3.setOrientation(1);
            TextView textView = new TextView(this);
            textView.setText("AVISO");
            textView.setTextColor(-1);
            textView.setTextSize(19.0f);
            textView.setTypeface(Typeface.DEFAULT_BOLD);
            TextView textView2 = new TextView(this);
            textView2.setText("Nossos canais e grupos oficiais");
            textView2.setTextColor(Color.parseColor("#A3A4AD"));
            textView2.setTextSize(12.0f);
            textView2.setPadding(0, (int) (2.0f * f), 0, 0);
            linearLayout3.addView(textView);
            linearLayout3.addView(textView2);
            linearLayout2.addView(linearLayout3, new LinearLayout.LayoutParams(0, -2, 1.0f));
            linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(-1, -2));
            View view = new View(this);
            GradientDrawable gradientDrawable3 = new GradientDrawable();
            gradientDrawable3.setColor(Color.parseColor("#DF202C"));
            gradientDrawable3.setCornerRadius(10.0f * f);
            view.setBackground(gradientDrawable3);
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, (int) (2.0f * f));
            layoutParams2.setMargins(0, (int) (10.0f * f), 0, (int) (9.0f * f));
            linearLayout.addView(view, layoutParams2);
            LinearLayout linearLayout4 = new LinearLayout(this);
            linearLayout4.setOrientation(1);
            for (int i = 0; i < strArr.length; i++) {
                String str = strArr[i];
                String str2 = strArr2[i];
                final String str3 = strArr3[i];
                int i2 = iArr[i];
                final LinearLayout linearLayout5 = new LinearLayout(this);
                linearLayout5.setOrientation(0);
                linearLayout5.setGravity(16);
                linearLayout5.setPadding((int) (9.0f * f), (int) (7.0f * f), (int) (9.0f * f), (int) (7.0f * f));
                linearLayout5.setClickable(true);
                linearLayout5.setFocusable(true);
                GradientDrawable gradientDrawable4 = new GradientDrawable();
                gradientDrawable4.setShape(0);
                gradientDrawable4.setColor(Color.parseColor("#14161D"));
                gradientDrawable4.setCornerRadius(14.0f * f);
                gradientDrawable4.setStroke((int) (1.0f * f), Color.parseColor("#64131B"));
                linearLayout5.setBackground(gradientDrawable4);
                if (Build.VERSION.SDK_INT >= 21) {
                    linearLayout5.setElevation(2.0f * f);
                }
                ImageView imageView2 = new ImageView(this);
                imageView2.setImageDrawable(new Drawable(i2) { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.1IconeSocialVetorial
                    private Paint tinta = new Paint(1);
                    private int tipo;

                    {
                        this.tipo = i2;
                    }

                    @Override // android.graphics.drawable.Drawable
                    public void draw(Canvas canvas) {
                        Rect bounds = getBounds();
                        float fWidth = bounds.width();
                        float fHeight = bounds.height();
                        float fMin = Math.min(fWidth, fHeight);
                        float f2 = bounds.left + (fWidth / 2.0f);
                        float f3 = bounds.top + (fHeight / 2.0f);
                        this.tinta.setStyle(Paint.Style.FILL);
                        this.tinta.setStrokeCap(Paint.Cap.ROUND);
                        this.tinta.setStrokeJoin(Paint.Join.ROUND);
                        if (this.tipo == 0) {
                            this.tinta.setColor(Color.parseColor("#229ED9"));
                            canvas.drawCircle(f2, f3, 0.48f * fMin, this.tinta);
                            this.tinta.setColor(-1);
                            Path path = new Path();
                            path.moveTo(f2 - (0.34f * fMin), f3 - (0.03f * fMin));
                            path.lineTo((0.36f * fMin) + f2, f3 - (0.29f * fMin));
                            path.lineTo((0.2f * fMin) + f2, (0.31f * fMin) + f3);
                            path.lineTo((0.01f * fMin) + f2, (fMin * 0.15f) + f3);
                            path.lineTo(f2 - (0.11f * fMin), (0.28f * fMin) + f3);
                            path.lineTo(f2 - (0.06f * fMin), (0.07f * fMin) + f3);
                            path.close();
                            canvas.drawPath(path, this.tinta);
                            this.tinta.setColor(Color.parseColor("#CAE9F7"));
                            Path path2 = new Path();
                            path2.moveTo(f2 - (0.06f * fMin), (0.07f * fMin) + f3);
                            path2.lineTo((0.23f * fMin) + f2, f3 - (fMin * 0.18f));
                            path2.lineTo((0.01f * fMin) + f2, (fMin * 0.15f) + f3);
                            path2.close();
                            canvas.drawPath(path2, this.tinta);
                            return;
                        }
                        if (this.tipo == 1) {
                            this.tinta.setStyle(Paint.Style.FILL);
                            this.tinta.setColor(Color.parseColor("#25D366"));
                            canvas.drawCircle(f2, f3, 0.48f * fMin, this.tinta);
                            this.tinta.setStyle(Paint.Style.STROKE);
                            this.tinta.setStrokeWidth(0.055f * fMin);
                            this.tinta.setColor(-1);
                            canvas.drawCircle(f2, f3 - (0.015f * fMin), fMin * 0.32f, this.tinta);
                            this.tinta.setStyle(Paint.Style.FILL);
                            Path path3 = new Path();
                            path3.moveTo(f2 - (0.23f * fMin), (0.2f * fMin) + f3);
                            path3.lineTo(f2 - (0.31f * fMin), (0.35f * fMin) + f3);
                            path3.lineTo(f2 - (0.08f * fMin), (0.27f * fMin) + f3);
                            path3.close();
                            canvas.drawPath(path3, this.tinta);
                            this.tinta.setStyle(Paint.Style.STROKE);
                            this.tinta.setStrokeWidth(0.09f * fMin);
                            this.tinta.setColor(-1);
                            Path path4 = new Path();
                            path4.moveTo(f2 - (fMin * 0.15f), f3 - (fMin * 0.17f));
                            path4.cubicTo(f2 - (0.12f * fMin), (0.02f * fMin) + f3, (0.02f * fMin) + f2, (0.16f * fMin) + f3, (fMin * 0.17f) + f2, (fMin * 0.18f) + f3);
                            canvas.drawPath(path4, this.tinta);
                            this.tinta.setStyle(Paint.Style.FILL);
                            canvas.drawCircle(f2 - (fMin * 0.15f), f3 - (fMin * 0.17f), 0.065f * fMin, this.tinta);
                            canvas.drawCircle((fMin * 0.17f) + f2, (fMin * 0.18f) + f3, 0.065f * fMin, this.tinta);
                            return;
                        }
                        this.tinta.setStyle(Paint.Style.FILL);
                        this.tinta.setColor(Color.parseColor("#FF0000"));
                        canvas.drawRoundRect(new RectF(f2 - (0.47f * fMin), f3 - (fMin * 0.32f), (0.47f * fMin) + f2, (fMin * 0.32f) + f3), 0.13f * fMin, 0.13f * fMin, this.tinta);
                        this.tinta.setColor(-1);
                        Path path5 = new Path();
                        path5.moveTo(f2 - (0.1f * fMin), f3 - (fMin * 0.18f));
                        path5.lineTo((0.22f * fMin) + f2, f3);
                        path5.lineTo(f2 - (0.1f * fMin), (fMin * 0.18f) + f3);
                        path5.close();
                        canvas.drawPath(path5, this.tinta);
                    }

                    @Override // android.graphics.drawable.Drawable
                    public void setAlpha(int i3) {
                        this.tinta.setAlpha(i3);
                        invalidateSelf();
                    }

                    @Override // android.graphics.drawable.Drawable
                    public void setColorFilter(ColorFilter colorFilter) {
                        this.tinta.setColorFilter(colorFilter);
                        invalidateSelf();
                    }

                    @Override // android.graphics.drawable.Drawable
                    public int getOpacity() {
                        return -3;
                    }
                });
                imageView2.setScaleType(ImageView.ScaleType.FIT_CENTER);
                GradientDrawable gradientDrawable5 = new GradientDrawable();
                gradientDrawable5.setShape(1);
                gradientDrawable5.setColor(Color.parseColor("#08090D"));
                gradientDrawable5.setStroke((int) (1.0f * f), Color.parseColor("#991A24"));
                imageView2.setBackground(gradientDrawable5);
                imageView2.setPadding((int) (3.0f * f), (int) (3.0f * f), (int) (3.0f * f), (int) (3.0f * f));
                if (Build.VERSION.SDK_INT >= 21) {
                    imageView2.setClipToOutline(true);
                }
                LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams((int) (42.0f * f), (int) (42.0f * f));
                layoutParams3.setMargins(0, 0, (int) (10.0f * f), 0);
                linearLayout5.addView(imageView2, layoutParams3);
                LinearLayout linearLayout6 = new LinearLayout(this);
                linearLayout6.setOrientation(1);
                TextView textView3 = new TextView(this);
                textView3.setText(str);
                textView3.setTextColor(-1);
                textView3.setTextSize(12.5f);
                textView3.setTypeface(Typeface.DEFAULT_BOLD);
                textView3.setSingleLine(true);
                textView3.setEllipsize(TextUtils.TruncateAt.END);
                TextView textView4 = new TextView(this);
                textView4.setText(str2);
                textView4.setTextColor(Color.parseColor("#A1A2AA"));
                textView4.setTextSize(10.5f);
                textView4.setSingleLine(true);
                textView4.setEllipsize(TextUtils.TruncateAt.END);
                textView4.setPadding(0, (int) (2.0f * f), 0, 0);
                linearLayout6.addView(textView3);
                linearLayout6.addView(textView4);
                linearLayout5.addView(linearLayout6, new LinearLayout.LayoutParams(0, -2, 1.0f));
                TextView textView5 = new TextView(this);
                textView5.setText("›");
                textView5.setTextColor(Color.parseColor("#EB2632"));
                textView5.setTextSize(25.0f);
                textView5.setGravity(17);
                textView5.setTypeface(Typeface.DEFAULT_BOLD);
                linearLayout5.addView(textView5, new LinearLayout.LayoutParams((int) (25.0f * f), -1));
                linearLayout5.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.50
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view2) {
                        ViewPropertyAnimator duration = linearLayout5.animate().scaleX(0.97f).scaleY(0.97f).setDuration(70L);
                        final LinearLayout linearLayout7 = linearLayout5;
                        final String str4 = str3;
                        duration.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.50.1
                            @Override // java.lang.Runnable
                            public void run() {
                                linearLayout7.animate().scaleX(1.0f).scaleY(1.0f).setDuration(90L).start();
                                if (str4 == null || str4.trim().equals("")) {
                                    SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Este link não está disponível.");
                                    return;
                                }
                                try {
                                    Intent intent = new Intent("android.intent.action.VIEW");
                                    intent.setData(Uri.parse(str4));
                                    MainActivity.this.startActivity(intent);
                                } catch (Exception e) {
                                    SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Não foi possível abrir este link.");
                                }
                            }
                        }).start();
                    }
                });
                LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams4.setMargins(0, 0, 0, (int) (6.0f * f));
                linearLayout4.addView(linearLayout5, layoutParams4);
                linearLayout5.setAlpha(0.0f);
                linearLayout5.setTranslationX(25.0f * f);
                linearLayout5.animate().alpha(1.0f).translationX(0.0f).setStartDelay((i * 45) + 90).setDuration(250L).start();
            }
            linearLayout.addView(linearLayout4, new LinearLayout.LayoutParams(-1, -2));
            TextView textView6 = new TextView(this);
            textView6.setText("Toque em uma opção para acessar o canal oficial.");
            textView6.setTextColor(Color.parseColor("#85868E"));
            textView6.setTextSize(10.5f);
            textView6.setGravity(17);
            textView6.setPadding(0, (int) (3.0f * f), 0, (int) (8.0f * f));
            linearLayout.addView(textView6, new LinearLayout.LayoutParams(-1, -2));
            final TextView textView7 = new TextView(this);
            textView7.setText("OK");
            textView7.setTextColor(-1);
            textView7.setTextSize(14.0f);
            textView7.setGravity(17);
            textView7.setTypeface(Typeface.DEFAULT_BOLD);
            textView7.setPadding((int) (12.0f * f), (int) (10.0f * f), (int) (12.0f * f), (int) (10.0f * f));
            GradientDrawable gradientDrawable6 = new GradientDrawable();
            gradientDrawable6.setShape(0);
            gradientDrawable6.setColor(Color.parseColor("#E51C28"));
            gradientDrawable6.setCornerRadius(13.0f * f);
            gradientDrawable6.setStroke((int) (1.0f * f), Color.parseColor("#FF5961"));
            textView7.setBackground(gradientDrawable6);
            if (Build.VERSION.SDK_INT >= 21) {
                textView7.setElevation(4.0f * f);
            }
            linearLayout.addView(textView7, new LinearLayout.LayoutParams(-1, -2));
            textView7.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.51
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    ViewPropertyAnimator duration = textView7.animate().scaleX(0.95f).scaleY(0.95f).setDuration(80L);
                    final Dialog dialog2 = dialog;
                    duration.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.51.1
                        @Override // java.lang.Runnable
                        public void run() {
                            dialog2.dismiss();
                            MainActivity.this._JATO();
                        }
                    }).start();
                }
            });
            dialog.setContentView(linearLayout);
            dialog.show();
            Window window = dialog.getWindow();
            if (window != null) {
                window.setBackgroundDrawable(new ColorDrawable(0));
                window.addFlags(2);
                WindowManager.LayoutParams attributes = window.getAttributes();
                attributes.dimAmount = 0.78f;
                window.setAttributes(attributes);
                window.setLayout((int) (getResources().getDisplayMetrics().widthPixels * 0.88f), -2);
                window.setGravity(17);
            }
            linearLayout.setAlpha(0.0f);
            linearLayout.setScaleX(0.93f);
            linearLayout.setScaleY(0.93f);
            linearLayout.setTranslationY(20.0f * f);
            linearLayout.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).translationY(0.0f).setDuration(340L).setInterpolator(new OvershootInterpolator(0.65f)).start();
            return;
        }
        AlertDialog.Builder builder = new AlertDialog.Builder(this);
        builder.setTitle("Permissão necessária");
        builder.setMessage("Permita a sobreposição de tela para continuar usando o aplicativo.");
        builder.setCancelable(false);
        builder.setPositiveButton("PERMITIR", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.52
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i3) {
                SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "PERMITA A SOBREPOSIÇÃO DE TELA");
                MainActivity.this.linearmod.setEnabled(true);
                try {
                    Intent intent = new Intent("android.settings.action.MANAGE_OVERLAY_PERMISSION");
                    intent.setData(Uri.parse("package:" + MainActivity.this.getPackageName()));
                    MainActivity.this.startActivity(intent);
                } catch (Exception e) {
                    MainActivity.this.startActivity(new Intent("android.settings.SETTINGS"));
                }
            }
        });
        builder.setNegativeButton("VOLTAR", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.53
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i3) {
                MainActivity.this.linearmod.setEnabled(true);
                dialogInterface.dismiss();
            }
        });
        final AlertDialog alertDialogCreate = builder.create();
        alertDialogCreate.setOnShowListener(new DialogInterface.OnShowListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.54
            @Override // android.content.DialogInterface.OnShowListener
            public void onShow(DialogInterface dialogInterface) {
                alertDialogCreate.getButton(-1).setTextColor(Color.parseColor("#D71920"));
                alertDialogCreate.getButton(-2).setTextColor(Color.parseColor("#777777"));
            }
        });
        alertDialogCreate.show();
    }

    public void _AnManu() {
    }

    /* JADX WARN: Type inference failed for: r5v16, types: [com.jatodoshackers.returnsffh4v151.MainActivity$57] */
    /* JADX WARN: Type inference failed for: r6v2, types: [com.jatodoshackers.returnsffh4v151.MainActivity$55] */
    /* JADX WARN: Type inference failed for: r6v6, types: [com.jatodoshackers.returnsffh4v151.MainActivity$58] */
    /* JADX WARN: Type inference failed for: r7v6, types: [com.jatodoshackers.returnsffh4v151.MainActivity$59] */
    /* JADX WARN: Type inference failed for: r7v8, types: [com.jatodoshackers.returnsffh4v151.MainActivity$60] */
    public void _lite() {
        int i;
        if (!Settings.canDrawOverlays(this)) {
            startActivity(new Intent("android.settings.action.MANAGE_OVERLAY_PERMISSION", Uri.parse("package:" + getPackageName())));
            return;
        }
        new Intent("android.intent.action.MAIN");
        if (Build.VERSION.SDK_INT >= 26) {
            i = 2038;
        } else {
            i = 2002;
        }
        final WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams(-2, -2, i, 40, -2);
        final WindowManager windowManager = (WindowManager) getSystemService("window");
        final View viewInflate = getLayoutInflater().inflate(R.layout.h4x_lite, (ViewGroup) null);
        LinearLayout linearLayout = (LinearLayout) viewInflate.findViewById(R.id.jato_lite);
        linearLayout.setBackground(new GradientDrawable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.55
            public GradientDrawable getIns(int i2, int i3) {
                setCornerRadius(i2);
                setColor(i3);
                return this;
            }
        }.getIns(360, 0));
        linearLayout.setOnTouchListener(new View.OnTouchListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.56
            private int x;
            private int y;

            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                switch (motionEvent.getAction()) {
                    case 0:
                        this.x = (int) motionEvent.getRawX();
                        this.y = (int) motionEvent.getRawY();
                        break;
                    case 2:
                        int rawX = (int) motionEvent.getRawX();
                        int rawY = (int) motionEvent.getRawY();
                        int i2 = rawX - this.x;
                        int i3 = rawY - this.y;
                        this.x = rawX;
                        this.y = rawY;
                        layoutParams.x += i2;
                        layoutParams.y += i3;
                        windowManager.updateViewLayout(viewInflate, layoutParams);
                        break;
                }
                return false;
            }
        });
        layoutParams.gravity = 51;
        layoutParams.x = 0;
        layoutParams.y = 100;
        final LinearLayout linearLayout2 = (LinearLayout) viewInflate.findViewById(R.id.linear3);
        linearLayout2.setBackground(new GradientDrawable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.57
            public GradientDrawable getIns(int i2, int i3) {
                setCornerRadius(i2);
                setColor(i3);
                return this;
            }
        }.getIns(0, -9868951));
        LinearLayout linearLayout3 = (LinearLayout) viewInflate.findViewById(R.id.linear8);
        linearLayout3.setBackground(new GradientDrawable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.58
            public GradientDrawable getIns(int i2, int i3) {
                setCornerRadius(i2);
                setColor(i3);
                return this;
            }
        }.getIns(0, 0));
        ((LinearLayout) viewInflate.findViewById(R.id.linear6)).setBackground(new GradientDrawable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.59
            public GradientDrawable getIns(int i2, int i3) {
                setCornerRadius(i2);
                setColor(i3);
                return this;
            }
        }.getIns(0, 0));
        final LinearLayout linearLayout4 = (LinearLayout) viewInflate.findViewById(R.id.iconelite);
        linearLayout4.setBackground(new GradientDrawable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.60
            public GradientDrawable getIns(int i2, int i3) {
                setCornerRadius(i2);
                setColor(i3);
                return this;
            }
        }.getIns(0, 0));
        TextView textView = (TextView) viewInflate.findViewById(R.id.txtCriador);
        textView.setText(this.maplist.get(0).get("criador").toString());
        textView.setTextColor(-263422);
        TextView textView2 = (TextView) viewInflate.findViewById(R.id.user);
        textView2.setText("Usuario : ".concat(this.maplist.get(0).get("usuario").toString()));
        textView2.setTextColor(-263422);
        final SeekBar seekBar = (SeekBar) viewInflate.findViewById(R.id.seekbar1);
        final SeekBar seekBar2 = (SeekBar) viewInflate.findViewById(R.id.sbCor);
        final SeekBar seekBar3 = (SeekBar) viewInflate.findViewById(R.id.seekbar2);
        final SeekBar seekBar4 = (SeekBar) viewInflate.findViewById(R.id.seekbar3);
        final SeekBar seekBar5 = (SeekBar) viewInflate.findViewById(R.id.seekbar4);
        final TextView textView3 = (TextView) viewInflate.findViewById(R.id.textview8);
        final TextView textView4 = (TextView) viewInflate.findViewById(R.id.textview23);
        final TextView textView5 = (TextView) viewInflate.findViewById(R.id.textview32);
        TextView textView6 = (TextView) viewInflate.findViewById(R.id.textview21);
        final Switch r12 = (Switch) viewInflate.findViewById(R.id.switch40);
        final TextView textView7 = (TextView) viewInflate.findViewById(R.id.txtCor);
        final Switch r7 = (Switch) viewInflate.findViewById(R.id.switch20);
        Switch r26 = (Switch) viewInflate.findViewById(R.id.switch27);
        Switch r27 = (Switch) viewInflate.findViewById(R.id.switch28);
        final Switch r11 = (Switch) viewInflate.findViewById(R.id.switch38);
        Switch r28 = (Switch) viewInflate.findViewById(R.id.switch29);
        final Switch r9 = (Switch) viewInflate.findViewById(R.id.switch32);
        final Switch r29 = (Switch) viewInflate.findViewById(R.id.switch33);
        Switch r30 = (Switch) viewInflate.findViewById(R.id.switch35);
        final Switch r10 = (Switch) viewInflate.findViewById(R.id.switch36);
        final Switch r8 = (Switch) viewInflate.findViewById(R.id.switch24);
        final Switch r31 = (Switch) viewInflate.findViewById(R.id.switch23);
        final ImageView imageView = (ImageView) viewInflate.findViewById(R.id.imageview1);
        final ImageView imageView2 = (ImageView) viewInflate.findViewById(R.id.imageview2);
        final TextView textView8 = (TextView) viewInflate.findViewById(R.id.vendas);
        final TextView textView9 = (TextView) viewInflate.findViewById(R.id.textview9);
        Button button = (Button) viewInflate.findViewById(R.id.button111);
        final Switch r36 = (Switch) viewInflate.findViewById(R.id.switch61);
        final Switch r37 = (Switch) viewInflate.findViewById(R.id.switch66);
        final Switch r38 = (Switch) viewInflate.findViewById(R.id.switch62);
        final Switch r39 = (Switch) viewInflate.findViewById(R.id.switch63);
        final Switch r40 = (Switch) viewInflate.findViewById(R.id.switch64);
        final Switch r41 = (Switch) viewInflate.findViewById(R.id.switch65);
        Switch r42 = (Switch) viewInflate.findViewById(R.id.switch30);
        Switch r43 = (Switch) viewInflate.findViewById(R.id.switch56);
        Switch r44 = (Switch) viewInflate.findViewById(R.id.switch60);
        textView6.setText(Build.CPU_ABI);
        r7.setVisibility(8);
        r29.setVisibility(8);
        r42.setVisibility(0);
        r10.setVisibility(0);
        r11.setVisibility(8);
        r12.setVisibility(8);
        r8.setVisibility(0);
        r43.setVisibility(8);
        r9.setVisibility(8);
        TextView textView10 = (TextView) viewInflate.findViewById(R.id.modeloo);
        textView10.setText(this.model);
        textView10.setTextColor(-16711936);
        TextView textView11 = (TextView) viewInflate.findViewById(R.id.vendas);
        textView11.setText("USUARIO : ".concat(this.maplist.get(0).get("usuario").toString().concat("\nVENDEDOR : ".concat("JATO"))));
        textView11.setTextColor(-14606047);
        TextView textView12 = (TextView) viewInflate.findViewById(R.id.esps);
        textView12.setText(this.maplist.get(0).get("espnomes").toString());
        textView12.setTextColor(-1);
        TextView textView13 = (TextView) viewInflate.findViewById(R.id.textview13);
        textView13.setText("com.dts.freefireth");
        textView13.setTextColor(-16711936);
        TextView textView14 = (TextView) viewInflate.findViewById(R.id.textview7);
        textView14.setText("--->".concat(this.maplist.get(0).get("usuario").toString().concat("<---")));
        textView14.setTextColor(-1440750);
        TextView textView15 = (TextView) viewInflate.findViewById(R.id.textview15);
        textView15.setText("Vendedor : ".concat("JATO"));
        textView15.setTextColor(-263422);
        linearLayout2.setVisibility(8);
        ((LinearLayout) viewInflate.findViewById(R.id.jato_lite)).setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.61
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                linearLayout2.setVisibility(0);
                linearLayout4.setVisibility(8);
            }
        });
        ((ImageView) viewInflate.findViewById(R.id.imageview3)).setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.62
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                linearLayout4.setVisibility(0);
                linearLayout2.setVisibility(8);
            }
        });
        ((ImageView) viewInflate.findViewById(R.id.imageview2)).setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.63
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                AlertDialog.Builder message = new AlertDialog.Builder(MainActivity.this).setMessage(Html.fromHtml("<font color=#FF000000><br>Deseja Fechar ?       "));
                final WindowManager windowManager2 = windowManager;
                final View view2 = viewInflate;
                AlertDialog alertDialogCreate = message.setPositiveButton("OK", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.63.1
                    @Override // android.content.DialogInterface.OnClickListener
                    public void onClick(DialogInterface dialogInterface, int i2) {
                        windowManager2.removeView(view2);
                        MainActivity.this.linearmod.setEnabled(true);
                        try {
                            InputStream inputStreamOpen = MainActivity.this.getAssets().open("SISTEMA");
                            FileOutputStream fileOutputStream = new FileOutputStream("/storage/emulated/0/Android/data/com.dts.freefireth/files/contentcache/Optional/android/optionallocres/gameassetbundles/loc_pt-br.MlLx9xz3A~2BTAA420Pux3pqOzN7g~3D");
                            byte[] bArr = new byte[1024];
                            while (true) {
                                int i3 = inputStreamOpen.read(bArr);
                                if (i3 <= 0) {
                                    break;
                                } else {
                                    fileOutputStream.write(bArr, 0, i3);
                                }
                            }
                            fileOutputStream.flush();
                            fileOutputStream.close();
                            inputStreamOpen.close();
                        } catch (Exception e) {
                        }
                        try {
                            InputStream inputStreamOpen2 = MainActivity.this.getAssets().open("SISTEMA");
                            FileOutputStream fileOutputStream2 = new FileOutputStream("/storage/emulated/0/Android/data/com.dts.freefiremax/files/contentcache/Optional/android/optionallocres/gameassetbundles/loc_pt-br.MlLx9xz3A~2BTAA420Pux3pqOzN7g~3D");
                            byte[] bArr2 = new byte[1024];
                            while (true) {
                                int i4 = inputStreamOpen2.read(bArr2);
                                if (i4 > 0) {
                                    fileOutputStream2.write(bArr2, 0, i4);
                                } else {
                                    fileOutputStream2.flush();
                                    fileOutputStream2.close();
                                    inputStreamOpen2.close();
                                    return;
                                }
                            }
                        } catch (Exception e2) {
                        }
                    }
                }).setNegativeButton("Cancelar", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.63.2
                    @Override // android.content.DialogInterface.OnClickListener
                    public void onClick(DialogInterface dialogInterface, int i2) {
                        dialogInterface.dismiss();
                    }
                }).create();
                alertDialogCreate.getWindow().setBackgroundDrawable(new ColorDrawable(Color.parseColor("#FFFFFF")));
                alertDialogCreate.getWindow().setType(Build.VERSION.SDK_INT > 25 ? 2038 : 2002);
                alertDialogCreate.show();
            }
        });
        seekBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.64
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar6, int i2, boolean z) {
                if (seekBar.getProgress() == 0) {
                    textView3.setText("AimSpot : Desativado");
                } else if (seekBar.getProgress() == 1) {
                    textView3.setText("AimSpot : Cabeça");
                } else if (seekBar.getProgress() == 2) {
                    textView3.setText("AimSpot : Quadril");
                }
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar6) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar6) {
            }
        });
        seekBar3.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.65
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar6, int i2, boolean z) {
                if (seekBar3.getProgress() == 0) {
                    textView9.setText("Aim - FOV : 0");
                } else {
                    textView9.setText("Aim - FOV : ".concat(String.valueOf(seekBar3.getProgress()).concat("x")));
                }
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar6) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar6) {
            }
        });
        seekBar4.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.66
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar6, int i2, boolean z) {
                if (seekBar4.getProgress() == 0) {
                    textView4.setText("Aim - Smooth : 0");
                } else {
                    textView4.setText("Aim - Smooth : ".concat(String.valueOf(seekBar4.getProgress()).concat("x")));
                }
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar6) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar6) {
            }
        });
        seekBar5.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.67
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar6, int i2, boolean z) {
                if (seekBar5.getProgress() == 0) {
                    textView5.setText("Sensibilidade : Normal");
                } else {
                    textView5.setText("Sensibilidade : ".concat(String.valueOf(seekBar5.getProgress()).concat("xy")));
                }
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar6) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar6) {
            }
        });
        ((Button) viewInflate.findViewById(R.id.button1)).setOnClickListener(new AnonymousClass68(linearLayout3, viewInflate));
        ((Switch) viewInflate.findViewById(R.id.switch20)).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.69
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    r7.setChecked(true);
                    r8.setChecked(false);
                    r9.setChecked(false);
                    r10.setChecked(false);
                    r11.setChecked(false);
                    r12.setChecked(false);
                }
            }
        });
        if (!this.release.equals("11") && this.release.equals("12")) {
            r31.setVisibility(0);
        } else {
            r31.setVisibility(0);
        }
        ((Switch) viewInflate.findViewById(R.id.esps)).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.70
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
            }
        });
        ((Switch) viewInflate.findViewById(R.id.switch18)).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.71
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "DESATIVADO COM SUCESSO!");
                }
            }
        });
        ((Switch) viewInflate.findViewById(R.id.switch7)).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.72
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    imageView.setAlpha(0.0f);
                    imageView2.setAlpha(0.0f);
                } else {
                    imageView.setAlpha(1.0f);
                    imageView2.setAlpha(1.0f);
                }
            }
        });
        ((Switch) viewInflate.findViewById(R.id.switch23)).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.73
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                int i2;
                if (z) {
                    AlertDialog.Builder builder = new AlertDialog.Builder(MainActivity.this);
                    View viewInflate2 = MainActivity.this.getLayoutInflater().inflate(R.layout.senha, (ViewGroup) null);
                    builder.setView(viewInflate2);
                    final EditText editText = (EditText) viewInflate2.findViewById(R.id.edittext1);
                    Button button2 = (Button) viewInflate2.findViewById(R.id.button1);
                    Button button3 = (Button) viewInflate2.findViewById(R.id.button2);
                    button2.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.73.1
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            ClipData primaryClip = ((ClipboardManager) MainActivity.this.getSystemService("clipboard")).getPrimaryClip();
                            if (primaryClip == null) {
                                MainActivity.this.showMessage("Nenhum texto copiado!");
                            } else {
                                editText.setText(primaryClip.getItemAt(0).getText().toString());
                                MainActivity.this.showMessage("Código colado com sucesso");
                            }
                        }
                    });
                    button3.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.73.2
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            MainActivity.this.newapks.setAction("android.intent.action.VIEW");
                            MainActivity.this.newapks.setData(Uri.parse(((HashMap) MainActivity.this.maplist.get(0)).get("linkmeuvideo").toString()));
                            MainActivity.this.startActivity(MainActivity.this.newapks);
                        }
                    });
                    builder.setTitle("Atenção");
                    final Switch r4 = r31;
                    builder.setPositiveButton("DESBANIR", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.73.3
                        @Override // android.content.DialogInterface.OnClickListener
                        public void onClick(DialogInterface dialogInterface, int i3) {
                            if (editText.getText().toString().equals(((HashMap) MainActivity.this.maplist.get(0)).get("codigodesban").toString())) {
                                if (!MainActivity.this.release.equals("11")) {
                                    if (!MainActivity.this.release.equals("12")) {
                                        if (!MainActivity.this.release.equals("13")) {
                                            if (MainActivity.this.release.equals("14")) {
                                                MainActivity.this.pathOut = "/storage/emulated/0/Android/data/com.dts.freefireth/files/contentcache/Optional/android/optionallocres/gameassetbundles";
                                                if (!MainActivity.this.checkPermission(MainActivity.this.pathToRealUri(MainActivity.this.pathOut))) {
                                                    MainActivity.this.askPermission(MainActivity.this.pathToUri(MainActivity.this.pathOut));
                                                    r4.setChecked(false);
                                                    MainActivity.this._SetUoVips();
                                                    return;
                                                }
                                                MainActivity.this.copyAssetFolder("REVERSO", MainActivity.this.pathOut);
                                                return;
                                            }
                                            if (SketchwareUtil.isConnected(MainActivity.this.getApplicationContext())) {
                                                new ProgDiagTask(MainActivity.this, null).execute(((HashMap) MainActivity.this.maplist.get(0)).get("linkarquivo").toString());
                                                SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), ((HashMap) MainActivity.this.maplist.get(0)).get("toastsucesso").toString());
                                                return;
                                            } else {
                                                r4.setChecked(false);
                                                SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "FALHOU !");
                                                return;
                                            }
                                        }
                                        MainActivity.this.pathOut = "/storage/emulated/0/Android/data/com.dts.freefireth/files/contentcache/Optional/android/optionallocres/gameassetbundles";
                                        if (!MainActivity.this.checkPermission(MainActivity.this.pathToRealUri(MainActivity.this.pathOut))) {
                                            MainActivity.this.askPermission(MainActivity.this.pathToUri(MainActivity.this.pathOut));
                                            r4.setChecked(false);
                                            MainActivity.this._SetUoVips();
                                            return;
                                        }
                                        MainActivity.this.copyAssetFolder("REVERSO", MainActivity.this.pathOut);
                                        return;
                                    }
                                    MainActivity.this.pathOut = "/storage/emulated/0/Android/data/com.dts.freefireth/files/contentcache/Optional/android/optionallocres/gameassetbundles";
                                    if (!MainActivity.this.checkPermission(MainActivity.this.pathToRealUri(MainActivity.this.pathOut))) {
                                        MainActivity.this.askPermission(MainActivity.this.pathToUri(MainActivity.this.pathOut));
                                        r4.setChecked(false);
                                        MainActivity.this._SetUoVips();
                                        return;
                                    }
                                    MainActivity.this.copyAssetFolder("REVERSO", MainActivity.this.pathOut);
                                    return;
                                }
                                MainActivity.this.pathOut = "/storage/emulated/0/Android/data/com.dts.freefireth/files/contentcache/Optional/android/optionallocres/gameassetbundles";
                                if (!MainActivity.this.checkPermission(MainActivity.this.pathToRealUri(MainActivity.this.pathOut))) {
                                    MainActivity.this.askPermission(MainActivity.this.pathToUri(MainActivity.this.pathOut));
                                    r4.setChecked(false);
                                    MainActivity.this._SetUoVips();
                                    return;
                                }
                                MainActivity.this.copyAssetFolder("REVERSO", MainActivity.this.pathOut);
                                return;
                            }
                            r4.setChecked(false);
                            try {
                                SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), ((HashMap) MainActivity.this.maplist.get(0)).get("toastfreeinvalid").toString());
                                MainActivity.this.links.setAction("android.intent.action.VIEW");
                                MainActivity.this.links.setData(Uri.parse(((HashMap) MainActivity.this.maplist.get(0)).get("linkmeuvideo").toString()));
                                MainActivity.this.startActivity(MainActivity.this.links);
                            } catch (Exception e) {
                                SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "SDK INDISPONÍVEL, ABRA PELO FREE FIRE!");
                            }
                        }
                    });
                    builder.setCancelable(false);
                    AlertDialog alertDialogCreate = builder.create();
                    if (Build.VERSION.SDK_INT > 25) {
                        i2 = 2038;
                    } else {
                        i2 = 2002;
                    }
                    alertDialogCreate.getWindow().setType(i2);
                    alertDialogCreate.show();
                }
            }
        });
        ((Switch) viewInflate.findViewById(R.id.switch24)).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.74
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
            }
        });
        seekBar2.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.75
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar6, int i2, boolean z) {
                if (seekBar2.getProgress() == 0) {
                    textView7.setText("Fundo : Padrão");
                    textView8.setTextColor(-14606047);
                    linearLayout2.setBackgroundColor(-9868951);
                }
                if (seekBar2.getProgress() == 1) {
                    textView7.setText("Fundo : 1");
                    textView8.setTextColor(-1440750);
                    linearLayout2.setBackgroundColor(ViewCompat.MEASURED_STATE_MASK);
                }
                if (seekBar2.getProgress() == 2) {
                    textView7.setText("Fundo : 2");
                    textView8.setTextColor(-14606047);
                    linearLayout2.setBackgroundColor(-15043607);
                }
                if (seekBar2.getProgress() == 3) {
                    textView7.setText("Fundo : 3");
                    textView8.setTextColor(-1440750);
                    linearLayout2.setBackgroundResource(R.drawable.aviso_82);
                }
                if (seekBar2.getProgress() == 4) {
                    textView7.setText("Fundo : 4");
                    textView8.setTextColor(-14606047);
                    linearLayout2.setBackgroundColor(-12627531);
                }
                if (seekBar2.getProgress() == 5) {
                    textView7.setText("Fundo : 5");
                    textView8.setTextColor(-1440750);
                    linearLayout2.setBackgroundColor(-12698050);
                }
                if (seekBar2.getProgress() == 6) {
                    textView7.setText("Fundo : 6");
                    textView8.setTextColor(-14606047);
                    linearLayout2.setBackgroundColor(-14059009);
                }
                if (seekBar2.getProgress() == 7) {
                    textView7.setText("Fundo : 7");
                    textView8.setTextColor(-14606047);
                    linearLayout2.setBackgroundColor(-8825528);
                }
                if (seekBar2.getProgress() == 8) {
                    textView7.setText("Fundo : 8");
                    textView8.setTextColor(-1);
                    linearLayout2.setBackgroundColor(-10011977);
                }
                if (seekBar2.getProgress() == 9) {
                    textView7.setText("Fundo : 9");
                    textView8.setTextColor(ViewCompat.MEASURED_STATE_MASK);
                    linearLayout2.setBackgroundColor(-11922292);
                }
                if (seekBar2.getProgress() == 10) {
                    textView7.setText("Fundo : 10");
                    textView8.setTextColor(ViewCompat.MEASURED_STATE_MASK);
                    linearLayout2.setBackgroundColor(-3862174);
                }
                if (seekBar2.getProgress() == 11) {
                    textView7.setText("Fundo : 11");
                    textView8.setTextColor(-1);
                    linearLayout2.setBackgroundColor(-15906911);
                }
                if (seekBar2.getProgress() == 12) {
                    textView7.setText("Fundo : 12");
                    textView8.setTextColor(-1);
                    linearLayout2.setBackgroundColor(-10149889);
                }
                if (seekBar2.getProgress() == 13) {
                    textView7.setText("Fundo : 13");
                    textView8.setTextColor(-16392705);
                    linearLayout2.setBackgroundColor(-14211289);
                }
                if (seekBar2.getProgress() == 14) {
                    textView7.setText("Fundo : 14");
                    textView8.setTextColor(-15138817);
                    linearLayout2.setBackgroundColor(-13486269);
                }
                if (seekBar2.getProgress() == 15) {
                    textView7.setText("Fundo : 15");
                    textView8.setTextColor(ViewCompat.MEASURED_STATE_MASK);
                    linearLayout2.setBackgroundColor(-16752540);
                }
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar6) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar6) {
            }
        });
        ((Switch) viewInflate.findViewById(R.id.switch30)).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.76
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
            }
        });
        ((Switch) viewInflate.findViewById(R.id.switch32)).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.77
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
            }
        });
        ((Switch) viewInflate.findViewById(R.id.switch33)).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.78
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                int i2;
                if (z && ((HashMap) MainActivity.this.maplist.get(0)).get("trialvip").toString().equals("trial")) {
                    r29.setChecked(false);
                    AlertDialog.Builder builder = new AlertDialog.Builder(MainActivity.this);
                    View viewInflate2 = MainActivity.this.getLayoutInflater().inflate(R.layout.site, (ViewGroup) null);
                    builder.setView(viewInflate2);
                    final EditText editText = (EditText) viewInflate2.findViewById(R.id.edittext1);
                    Button button2 = (Button) viewInflate2.findViewById(R.id.button1);
                    TextView textView16 = (TextView) viewInflate2.findViewById(R.id.textview1);
                    TextView textView17 = (TextView) viewInflate2.findViewById(R.id.textview2);
                    textView16.setText(((HashMap) MainActivity.this.maplist.get(0)).get("text1").toString());
                    textView17.setText(((HashMap) MainActivity.this.maplist.get(0)).get("text2").toString());
                    button2.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.78.1
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            ClipData primaryClip = ((ClipboardManager) MainActivity.this.getSystemService("clipboard")).getPrimaryClip();
                            if (primaryClip == null) {
                                MainActivity.this.showMessage("Nenhum texto copiado!");
                            } else {
                                editText.setText(primaryClip.getItemAt(0).getText().toString());
                                MainActivity.this.showMessage("Código colado com sucesso");
                            }
                        }
                    });
                    builder.setTitle(((HashMap) MainActivity.this.maplist.get(0)).get("titulotrial").toString());
                    final Switch r3 = r29;
                    builder.setPositiveButton("DESBANIR AGORA", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.78.2
                        @Override // android.content.DialogInterface.OnClickListener
                        public void onClick(DialogInterface dialogInterface, int i3) {
                            if (editText.getText().toString().equals(((HashMap) MainActivity.this.maplist.get(0)).get("codigovip").toString())) {
                                r3.setChecked(false);
                                try {
                                    SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), ((HashMap) MainActivity.this.maplist.get(0)).get("coderrorvip").toString());
                                    MainActivity.this.b.setAction("android.intent.action.VIEW");
                                    MainActivity.this.b.setData(Uri.parse(((HashMap) MainActivity.this.maplist.get(0)).get("linkdialogdesban").toString()));
                                    MainActivity.this.startActivity(MainActivity.this.b);
                                    return;
                                } catch (Exception e) {
                                    SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "SDK INDISPONÍVEL, ABRA PELO FREE FIRE!");
                                    return;
                                }
                            }
                            r3.setChecked(false);
                            try {
                                SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), ((HashMap) MainActivity.this.maplist.get(0)).get("coderrorvip").toString());
                                MainActivity.this.b.setAction("android.intent.action.VIEW");
                                MainActivity.this.b.setData(Uri.parse(((HashMap) MainActivity.this.maplist.get(0)).get("linkdialogdesban").toString()));
                                MainActivity.this.startActivity(MainActivity.this.b);
                            } catch (Exception e2) {
                                SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "SDK INDISPONÍVEL, ABRA PELO FREE FIRE!");
                            }
                        }
                    });
                    builder.setCancelable(false);
                    builder.setNegativeButton("TUTORIAL DE COMO USAR", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.78.3
                        @Override // android.content.DialogInterface.OnClickListener
                        public void onClick(DialogInterface dialogInterface, int i3) {
                            MainActivity.this.b.setAction("android.intent.action.VIEW");
                            MainActivity.this.b.setData(Uri.parse(((HashMap) MainActivity.this.maplist.get(0)).get("linkjatotutorial").toString()));
                            MainActivity.this.startActivity(MainActivity.this.b);
                        }
                    });
                    AlertDialog alertDialogCreate = builder.create();
                    if (Build.VERSION.SDK_INT > 25) {
                        i2 = 2038;
                    } else {
                        i2 = 2002;
                    }
                    alertDialogCreate.getWindow().setType(i2);
                    alertDialogCreate.show();
                }
            }
        });
        ((Switch) viewInflate.findViewById(R.id.switch60)).setOnCheckedChangeListener(new AnonymousClass79(r44));
        ((Switch) viewInflate.findViewById(R.id.switch36)).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.80
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
            }
        });
        ((Switch) viewInflate.findViewById(R.id.switch37)).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.81
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    imageView.setImageResource(R.drawable.alphanull);
                } else {
                    imageView.setImageResource(R.drawable.alphafull);
                }
            }
        });
        ((Switch) viewInflate.findViewById(R.id.switch38)).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.82
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    if (!MainActivity.this.release.equals("11")) {
                        if (MainActivity.this.release.equals("12")) {
                            SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "ACESSO NEGADO");
                            r11.setChecked(false);
                            return;
                        }
                        r11.setChecked(true);
                        r7.setChecked(false);
                        r9.setChecked(false);
                        r8.setChecked(false);
                        r10.setChecked(false);
                        r12.setChecked(false);
                        return;
                    }
                    SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "ACESSO NEGADO");
                    r11.setChecked(false);
                }
            }
        });
        ((Switch) viewInflate.findViewById(R.id.switch35)).setOnCheckedChangeListener(new AnonymousClass83(r30));
        ((Switch) viewInflate.findViewById(R.id.switch27)).setOnCheckedChangeListener(new AnonymousClass84(r26));
        ((Switch) viewInflate.findViewById(R.id.switch28)).setOnCheckedChangeListener(new AnonymousClass85(r27));
        ((Switch) viewInflate.findViewById(R.id.switch29)).setOnCheckedChangeListener(new AnonymousClass86(r28));
        ((Switch) viewInflate.findViewById(R.id.switch40)).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.87
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    r12.setChecked(true);
                    r7.setChecked(false);
                    r9.setChecked(false);
                    r8.setChecked(false);
                    r10.setChecked(false);
                    r11.setChecked(false);
                }
            }
        });
        ((Switch) viewInflate.findViewById(R.id.switch56)).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.88
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "I");
                }
            }
        });
        button.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.89
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (FileUtil.isExistFile("/storage/emulated/0/Android/data/com.dts.freefireth/files/reportnew.db/")) {
                    FileUtil.deleteFile("/storage/emulated/0/Android/data/com.dts.freefireth/files/reportnew.db/");
                    SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Limpo com sucesso.");
                } else {
                    SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Limpo com sucesso.");
                }
            }
        });
        ((Switch) viewInflate.findViewById(R.id.switch61)).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.90
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    r36.setChecked(false);
                    MainActivity.this._Dgdialvip();
                }
            }
        });
        ((Switch) viewInflate.findViewById(R.id.switch62)).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.91
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    r38.setChecked(false);
                    MainActivity.this._Dgdialvip();
                }
            }
        });
        ((Switch) viewInflate.findViewById(R.id.switch63)).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.92
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    r39.setChecked(false);
                    MainActivity.this._Dgdialvip();
                }
            }
        });
        ((Switch) viewInflate.findViewById(R.id.switch64)).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.93
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    r40.setChecked(false);
                    MainActivity.this._Dgdialvip();
                }
            }
        });
        ((Switch) viewInflate.findViewById(R.id.switch65)).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.94
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    r41.setChecked(false);
                    MainActivity.this._Dgdialvip();
                }
            }
        });
        ((Switch) viewInflate.findViewById(R.id.switch66)).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.95
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    r37.setChecked(false);
                    SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "AGUARDEM ESTA VERSÃO!!\n(MELHOR)");
                }
            }
        });
        windowManager.addView(viewInflate, layoutParams);
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$68, reason: invalid class name */
    class AnonymousClass68 implements View.OnClickListener {
        private final /* synthetic */ LinearLayout val$linear8;
        private final /* synthetic */ View val$myView;

        AnonymousClass68(LinearLayout linearLayout, View view) {
            this.val$linear8 = linearLayout;
            this.val$myView = view;
        }

        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$68$1, reason: invalid class name */
        class AnonymousClass1 extends TimerTask {
            private final /* synthetic */ View val$myView;

            AnonymousClass1(View view) {
                this.val$myView = view;
            }

            @Override // java.util.TimerTask, java.lang.Runnable
            public void run() {
                MainActivity mainActivity = MainActivity.this;
                final View view = this.val$myView;
                mainActivity.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.68.1.1
                    @Override // java.lang.Runnable
                    public void run() {
                        SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Iniciado com sucesso.");
                        MainActivity mainActivity2 = MainActivity.this;
                        final View view2 = view;
                        mainActivity2.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.68.1.1.1
                            @Override // java.util.TimerTask, java.lang.Runnable
                            public void run() {
                                MainActivity mainActivity3 = MainActivity.this;
                                final View view3 = view2;
                                mainActivity3.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.68.1.1.1.1
                                    @Override // java.lang.Runnable
                                    public void run() {
                                        TextView textView = (TextView) view3.findViewById(R.id.statu);
                                        textView.setText("Online");
                                        textView.setTextColor(-16711936);
                                    }
                                });
                            }
                        };
                        MainActivity.this._timer.schedule(MainActivity.this.segundos, 3000L);
                    }
                });
            }
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            this.val$linear8.setVisibility(8);
            MainActivity.this.segundos = new AnonymousClass1(this.val$myView);
            MainActivity.this._timer.schedule(MainActivity.this.segundos, 300L);
        }
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$79, reason: invalid class name */
    class AnonymousClass79 implements CompoundButton.OnCheckedChangeListener {
        private final /* synthetic */ Switch val$switch60;

        AnonymousClass79(Switch r2) {
            this.val$switch60 = r2;
        }

        @Override // android.widget.CompoundButton.OnCheckedChangeListener
        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
            int i;
            if (z) {
                MainActivity.this.fecharv.setTitle(((HashMap) MainActivity.this.maplist.get(0)).get("titlevip").toString());
                MainActivity.this.fecharv.setMessage(((HashMap) MainActivity.this.maplist.get(0)).get("messagevip").toString());
                MainActivity.this.fecharv.setPositiveButton("SIM", new AnonymousClass1(this.val$switch60));
                AlertDialog.Builder builder = MainActivity.this.fecharv;
                final Switch r3 = this.val$switch60;
                builder.setNegativeButton("NÃO", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.79.2
                    @Override // android.content.DialogInterface.OnClickListener
                    public void onClick(DialogInterface dialogInterface, int i2) {
                        r3.setChecked(false);
                    }
                });
                MainActivity.this.fecharv.setCancelable(false);
                AlertDialog alertDialogCreate = MainActivity.this.fecharv.create();
                if (Build.VERSION.SDK_INT > 25) {
                    i = 2038;
                } else {
                    i = 2002;
                }
                alertDialogCreate.getWindow().setType(i);
                alertDialogCreate.show();
            }
        }

        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$79$1, reason: invalid class name */
        class AnonymousClass1 implements DialogInterface.OnClickListener {
            private final /* synthetic */ Switch val$switch60;

            AnonymousClass1(Switch r2) {
                this.val$switch60 = r2;
            }

            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                int i2;
                this.val$switch60.setChecked(false);
                AlertDialog.Builder builder = new AlertDialog.Builder(MainActivity.this);
                View viewInflate = MainActivity.this.getLayoutInflater().inflate(R.layout.vip, (ViewGroup) null);
                builder.setView(viewInflate);
                builder.setTitle("Atenção");
                builder.setPositiveButton("DESBANIR AGORA", new DialogInterfaceOnClickListenerC02811(this.val$switch60));
                builder.setCancelable(false);
                AlertDialog alertDialogCreate = builder.create();
                if (Build.VERSION.SDK_INT > 25) {
                    i2 = 2038;
                } else {
                    i2 = 2002;
                }
                alertDialogCreate.getWindow().setType(i2);
                alertDialogCreate.show();
            }

            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$79$1$1, reason: invalid class name and collision with other inner class name */
            class DialogInterfaceOnClickListenerC02811 implements DialogInterface.OnClickListener {
                private final /* synthetic */ Switch val$switch60;

                DialogInterfaceOnClickListenerC02811(Switch r2) {
                    this.val$switch60 = r2;
                }

                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i) {
                    final ProgressDialog progressDialog = new ProgressDialog(MainActivity.this);
                    progressDialog.setMax(100);
                    progressDialog.setMessage("Ativando código ...");
                    progressDialog.setIndeterminate(true);
                    progressDialog.setCancelable(false);
                    progressDialog.show();
                    MainActivity mainActivity = MainActivity.this;
                    final Switch r3 = this.val$switch60;
                    mainActivity.timer = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.79.1.1.1
                        @Override // java.util.TimerTask, java.lang.Runnable
                        public void run() {
                            MainActivity mainActivity2 = MainActivity.this;
                            final ProgressDialog progressDialog2 = progressDialog;
                            final Switch r4 = r3;
                            mainActivity2.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.79.1.1.1.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    progressDialog2.hide();
                                    r4.setChecked(false);
                                    SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "CÓDIGO VIP INVÁLIDO!");
                                }
                            });
                        }
                    };
                    MainActivity.this._timer.schedule(MainActivity.this.timer, 700L);
                }
            }
        }
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$83, reason: invalid class name */
    class AnonymousClass83 implements CompoundButton.OnCheckedChangeListener {
        private final /* synthetic */ Switch val$switch35;

        AnonymousClass83(Switch r2) {
            this.val$switch35 = r2;
        }

        @Override // android.widget.CompoundButton.OnCheckedChangeListener
        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
            if (z) {
                this.val$switch35.setChecked(false);
                MainActivity.this.odio = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.83.1
                    @Override // java.util.TimerTask, java.lang.Runnable
                    public void run() {
                        MainActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.83.1.1
                            @Override // java.lang.Runnable
                            public void run() {
                                SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "ESTÁ FUNÇÃO IRÁ VIM QUANDO CANAL ALCANÇAR [150.000 INSCRITOS] !! COMPARTILHE O CANAL PARA CHEGAR NESSA META");
                            }
                        });
                    }
                };
                MainActivity.this._timer.schedule(MainActivity.this.odio, 100L);
            }
        }
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$84, reason: invalid class name */
    class AnonymousClass84 implements CompoundButton.OnCheckedChangeListener {
        private final /* synthetic */ Switch val$switch27;

        AnonymousClass84(Switch r2) {
            this.val$switch27 = r2;
        }

        @Override // android.widget.CompoundButton.OnCheckedChangeListener
        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
            if (z) {
                this.val$switch27.setChecked(false);
                MainActivity.this.odio = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.84.1
                    @Override // java.util.TimerTask, java.lang.Runnable
                    public void run() {
                        MainActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.84.1.1
                            @Override // java.lang.Runnable
                            public void run() {
                                SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "ESTÁ FUNÇÃO IRÁ VIM QUANDO CANAL SECUNDÁRIO ALCANÇAR [200.000 INSCRITOS] !! COMPARTILHE O CANAL PARA CHEGAR NESSA META");
                            }
                        });
                    }
                };
                MainActivity.this._timer.schedule(MainActivity.this.odio, 100L);
            }
        }
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$85, reason: invalid class name */
    class AnonymousClass85 implements CompoundButton.OnCheckedChangeListener {
        private final /* synthetic */ Switch val$switch28;

        AnonymousClass85(Switch r2) {
            this.val$switch28 = r2;
        }

        @Override // android.widget.CompoundButton.OnCheckedChangeListener
        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
            if (z) {
                this.val$switch28.setChecked(false);
                MainActivity.this.odio = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.85.1
                    @Override // java.util.TimerTask, java.lang.Runnable
                    public void run() {
                        MainActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.85.1.1
                            @Override // java.lang.Runnable
                            public void run() {
                                SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "ESTÁ FUNÇÃO IRÁ VIM QUANDO CANAL SECUNDÁRIO ALCANÇAR [200.000 INSCRITOS] !! COMPARTILHE O CANAL PARA CHEGAR NESSA META");
                            }
                        });
                    }
                };
                MainActivity.this._timer.schedule(MainActivity.this.odio, 100L);
            }
        }
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$86, reason: invalid class name */
    class AnonymousClass86 implements CompoundButton.OnCheckedChangeListener {
        private final /* synthetic */ Switch val$switch29;

        AnonymousClass86(Switch r2) {
            this.val$switch29 = r2;
        }

        @Override // android.widget.CompoundButton.OnCheckedChangeListener
        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
            if (z) {
                this.val$switch29.setChecked(false);
                MainActivity.this.odio = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.86.1
                    @Override // java.util.TimerTask, java.lang.Runnable
                    public void run() {
                        MainActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.86.1.1
                            @Override // java.lang.Runnable
                            public void run() {
                                SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "ESTÁ FUNÇÃO IRÁ VIM QUANDO CANAL SECUNDÁRIO ALCANÇAR [200.000 INSCRITOS] !! COMPARTILHE O CANAL PARA CHEGAR NESSA META");
                            }
                        });
                    }
                };
                MainActivity.this._timer.schedule(MainActivity.this.odio, 100L);
            }
        }
    }

    public void _espnomeoff() {
    }

    public void _execute_shell(String str) {
        StringBuilder sb = new StringBuilder();
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(Runtime.getRuntime().exec(str).getInputStream()));
            while (true) {
                String line = bufferedReader.readLine();
                if (line != null) {
                    sb.append(String.valueOf(line) + "\n");
                } else {
                    this.out = sb.toString();
                    return;
                }
            }
        } catch (IOException e) {
            this.out = "Error occurred";
        }
    }

    public void _abi() {
        _execute_shell("cat /proc/cpuinfo");
        this.textview12.setText(this.out);
    }

    public void _PmmOffline() {
        this.pm.setTitle("Informações");
        this.pm.setMessage("String \"status\" alterado para desativado. apk desligado permanente.");
        this.pm.setPositiveButton("ok", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.96
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                MainActivity.this.b.setAction("android.intent.action.VIEW");
                MainActivity.this.b.setData(Uri.parse(((HashMap) MainActivity.this.maplist.get(0)).get("link").toString()));
                MainActivity.this.startActivity(MainActivity.this.b);
            }
        });
        this.pm.setCancelable(false);
        this.pm.create().show();
    }

    public void _video() {
        final float f = getResources().getDisplayMetrics().density;
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(this).create();
        final float[] fArr = {0.0f};
        final Drawable drawable = new Drawable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.97
            private final Paint paint = new Paint(1);
            private final Path caminho = new Path();
            private final Path trecho = new Path();
            private final RectF rect = new RectF();

            @Override // android.graphics.drawable.Drawable
            public void draw(Canvas canvas) {
                float fWidth = getBounds().width();
                float fHeight = getBounds().height();
                float f2 = f * 2.2f;
                float f3 = 23.0f * f;
                this.rect.set(f2, f2, fWidth - f2, fHeight - f2);
                this.paint.setStyle(Paint.Style.FILL);
                this.paint.setColor(Color.parseColor("#121624"));
                canvas.drawRoundRect(this.rect, f3, f3, this.paint);
                this.paint.setStyle(Paint.Style.STROKE);
                this.paint.setStrokeWidth(1.2f * f);
                this.paint.setColor(Color.parseColor("#343B52"));
                canvas.drawRoundRect(this.rect, f3, f3, this.paint);
                this.caminho.reset();
                this.caminho.addRoundRect(this.rect, f3, f3, Path.Direction.CW);
                PathMeasure pathMeasure = new PathMeasure(this.caminho, false);
                float length = pathMeasure.getLength();
                float f4 = fArr[0] * length;
                float f5 = (0.18f * length) + f4;
                this.trecho.reset();
                if (f5 <= length) {
                    pathMeasure.getSegment(f4, f5, this.trecho, true);
                } else {
                    pathMeasure.getSegment(f4, length, this.trecho, true);
                    pathMeasure.getSegment(0.0f, f5 - length, this.trecho, true);
                }
                this.paint.setStyle(Paint.Style.STROKE);
                this.paint.setStrokeCap(Paint.Cap.ROUND);
                this.paint.setStrokeJoin(Paint.Join.ROUND);
                this.paint.setStrokeWidth(7.0f * f);
                this.paint.setColor(Color.parseColor("#25FF203A"));
                canvas.drawPath(this.trecho, this.paint);
                this.paint.setStrokeWidth(4.5f * f);
                this.paint.setColor(Color.parseColor("#60FF203A"));
                canvas.drawPath(this.trecho, this.paint);
                this.paint.setStrokeWidth(f * 2.2f);
                this.paint.setColor(Color.parseColor("#FF3048"));
                canvas.drawPath(this.trecho, this.paint);
                float[] fArr2 = new float[2];
                pathMeasure.getPosTan(f5 % length, fArr2, new float[2]);
                this.paint.setStyle(Paint.Style.FILL);
                this.paint.setColor(-1);
                canvas.drawCircle(fArr2[0], fArr2[1], f * 2.2f, this.paint);
                this.paint.setColor(Color.parseColor("#80FF3048"));
                canvas.drawCircle(fArr2[0], fArr2[1], 5.0f * f, this.paint);
            }

            @Override // android.graphics.drawable.Drawable
            public void setAlpha(int i) {
            }

            @Override // android.graphics.drawable.Drawable
            public void setColorFilter(ColorFilter colorFilter) {
            }

            @Override // android.graphics.drawable.Drawable
            public int getOpacity() {
                return -3;
            }
        };
        final ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        valueAnimatorOfFloat.setDuration(3600L);
        valueAnimatorOfFloat.setRepeatCount(-1);
        valueAnimatorOfFloat.setRepeatMode(1);
        valueAnimatorOfFloat.setInterpolator(new LinearInterpolator());
        valueAnimatorOfFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.98
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator) {
                fArr[0] = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                drawable.invalidateSelf();
            }
        });
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setPadding((int) (20.0f * f), (int) (14.0f * f), (int) (20.0f * f), (int) (20.0f * f));
        linearLayout.setBackground(drawable);
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.addView(new Space(this), new LinearLayout.LayoutParams((int) (38.0f * f), 1));
        TextView textView = new TextView(this);
        textView.setText("ESTREIA DO FFH4X");
        textView.setTextColor(-1);
        textView.setTextSize(18.0f);
        textView.setGravity(17);
        textView.setTypeface(null, 1);
        linearLayout2.addView(textView, new LinearLayout.LayoutParams(0, -2, 1.0f));
        final TextView textView2 = new TextView(this);
        textView2.setText("×");
        textView2.setTextColor(Color.parseColor("#DCE1EE"));
        textView2.setTextSize(27.0f);
        textView2.setGravity(17);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(1);
        gradientDrawable.setColor(Color.parseColor("#202638"));
        gradientDrawable.setStroke((int) (1.0f * f), Color.parseColor("#30384D"));
        textView2.setBackground(gradientDrawable);
        linearLayout2.addView(textView2, new LinearLayout.LayoutParams((int) (38.0f * f), (int) (38.0f * f)));
        linearLayout.addView(linearLayout2);
        TextView textView3 = new TextView(this);
        textView3.setText("AGUARDE O VÍDEO COMEÇAR");
        textView3.setTextColor(Color.parseColor("#9BA7C2"));
        textView3.setTextSize(11.0f);
        textView3.setGravity(17);
        textView3.setTypeface(null, 1);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = (int) (7.0f * f);
        linearLayout.addView(textView3, layoutParams);
        final TextView textView4 = new TextView(this);
        textView4.setText("12:30");
        textView4.setTextColor(Color.parseColor("#FF3048"));
        textView4.setTextSize(42.0f);
        textView4.setGravity(17);
        textView4.setTypeface(Typeface.DEFAULT_BOLD);
        textView4.setShadowLayer(14.0f, 0.0f, 0.0f, Color.parseColor("#80FF3048"));
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams2.topMargin = (int) (7.0f * f);
        linearLayout.addView(textView4, layoutParams2);
        AlphaAnimation alphaAnimation = new AlphaAnimation(0.3f, 1.0f);
        alphaAnimation.setDuration(650L);
        alphaAnimation.setRepeatCount(-1);
        alphaAnimation.setRepeatMode(2);
        textView4.startAnimation(alphaAnimation);
        TextView textView5 = new TextView(this);
        textView5.setText("HORÁRIO DA ESTREIA");
        textView5.setTextColor(Color.parseColor("#6F7993"));
        textView5.setTextSize(10.0f);
        textView5.setGravity(17);
        textView5.setTypeface(null, 1);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams3.bottomMargin = (int) (17.0f * f);
        linearLayout.addView(textView5, layoutParams3);
        LinearLayout linearLayout3 = new LinearLayout(this);
        linearLayout3.setOrientation(1);
        linearLayout3.setPadding((int) (16.0f * f), (int) (15.0f * f), (int) (16.0f * f), (int) (15.0f * f));
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setColor(Color.parseColor("#191F30"));
        gradientDrawable2.setCornerRadius(14.0f * f);
        gradientDrawable2.setStroke((int) (1.0f * f), Color.parseColor("#293147"));
        linearLayout3.setBackground(gradientDrawable2);
        TextView textView6 = new TextView(this);
        textView6.setText("Espere o vídeo da estreia começar para continuar usando o FFH4X.\n\nA estreia começa às 12:30.\n\nClique em \"Acompanhar estreia\" e ative o lembrete no vídeo para receber a notificação quando começar.");
        textView6.setTextColor(Color.parseColor("#E6EAF4"));
        textView6.setTextSize(14.0f);
        textView6.setGravity(17);
        textView6.setLineSpacing(3.0f, 1.08f);
        linearLayout3.addView(textView6);
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams4.topMargin = (int) (2.0f * f);
        layoutParams4.bottomMargin = (int) (18.0f * f);
        linearLayout.addView(linearLayout3, layoutParams4);
        TextView textView7 = new TextView(this);
        textView7.setText("▶   ACOMPANHAR ESTREIA");
        textView7.setTextColor(-1);
        textView7.setTextSize(14.0f);
        textView7.setGravity(17);
        textView7.setTypeface(null, 1);
        GradientDrawable gradientDrawable3 = new GradientDrawable();
        gradientDrawable3.setColor(Color.parseColor("#E51E35"));
        gradientDrawable3.setCornerRadius(14.0f * f);
        textView7.setBackground(gradientDrawable3);
        linearLayout.addView(textView7, new LinearLayout.LayoutParams(-1, (int) (53.0f * f)));
        TextView textView8 = new TextView(this);
        textView8.setText("Ative o lembrete da estreia para não perder 🔔");
        textView8.setTextColor(Color.parseColor("#68738C"));
        textView8.setTextSize(10.0f);
        textView8.setGravity(17);
        LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams5.topMargin = (int) (12.0f * f);
        linearLayout.addView(textView8, layoutParams5);
        textView2.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.99
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ViewPropertyAnimator duration = textView2.animate().rotation(90.0f).scaleX(0.7f).scaleY(0.7f).alpha(0.0f).setDuration(180L);
                final AlertDialog alertDialog = alertDialogCreate;
                duration.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.99.1
                    @Override // java.lang.Runnable
                    public void run() {
                        try {
                            alertDialog.dismiss();
                        } catch (Exception e) {
                        }
                    }
                }).start();
            }
        });
        textView7.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.100
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                try {
                    if (MainActivity.this.maplist != null && MainActivity.this.maplist.size() > 0 && ((HashMap) MainActivity.this.maplist.get(0)).get("linkupdate") != null) {
                        String strTrim = ((HashMap) MainActivity.this.maplist.get(0)).get("linkupdate").toString().trim();
                        if (!strTrim.equals("")) {
                            alertDialogCreate.dismiss();
                            MainActivity.this.startActivity(new Intent("android.intent.action.VIEW", Uri.parse(strTrim)));
                        } else {
                            SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Link da estreia indisponível.");
                        }
                    } else {
                        SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Link da estreia indisponível.");
                    }
                } catch (Exception e) {
                    SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Não foi possível abrir a estreia.");
                }
            }
        });
        alertDialogCreate.setView(linearLayout);
        alertDialogCreate.setCancelable(true);
        alertDialogCreate.setCanceledOnTouchOutside(true);
        alertDialogCreate.show();
        if (alertDialogCreate.getWindow() != null) {
            alertDialogCreate.getWindow().setBackgroundDrawable(new ColorDrawable(0));
            WindowManager.LayoutParams layoutParams6 = new WindowManager.LayoutParams();
            layoutParams6.copyFrom(alertDialogCreate.getWindow().getAttributes());
            layoutParams6.width = (int) (getResources().getDisplayMetrics().widthPixels * 0.91f);
            layoutParams6.height = -2;
            alertDialogCreate.getWindow().setAttributes(layoutParams6);
        }
        linearLayout.setAlpha(0.0f);
        linearLayout.setScaleX(0.86f);
        linearLayout.setScaleY(0.86f);
        linearLayout.setTranslationY(f * 35.0f);
        linearLayout.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).translationY(0.0f).setDuration(360L).setInterpolator(new DecelerateInterpolator()).start();
        valueAnimatorOfFloat.start();
        alertDialogCreate.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.101
            @Override // android.content.DialogInterface.OnDismissListener
            public void onDismiss(DialogInterface dialogInterface) {
                try {
                    valueAnimatorOfFloat.cancel();
                } catch (Exception e) {
                }
                try {
                    textView4.clearAnimation();
                } catch (Exception e2) {
                }
            }
        });
    }

    public void _host() {
        this.AlertaPermissao.setTitle("Alerta");
        this.AlertaPermissao.setMessage("Clique em Continuar para reniciar o apk :)");
        this.AlertaPermissao.setPositiveButton("CONTINUAR", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.102
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                MainActivity.this.net.startRequestNetwork("GET", "https://ronaldomods1.github.io/ffh4x-v141/", "a", MainActivity.this._net_request_listener);
            }
        });
        this.AlertaPermissao.setCancelable(false);
        this.AlertaPermissao.create().show();
    }

    public void _atualizado() {
        this.dialogupdate.setTitle(Html.fromHtml(this.maplist.get(0).get("aviso").toString()));
        this.dialogupdate.setMessage(Html.fromHtml(this.maplist.get(0).get("mensagem").toString()));
        this.dialogupdate.setPositiveButton(Html.fromHtml(this.maplist.get(0).get("ok").toString()), new AnonymousClass103());
        this.dialogupdate.setNegativeButton(Html.fromHtml(this.maplist.get(0).get("cancelar").toString()), new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.104
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                MainActivity.this.finish();
            }
        });
        this.dialogupdate.setCancelable(false);
        this.dialogupdate.create().show();
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$103, reason: invalid class name */
    class AnonymousClass103 implements DialogInterface.OnClickListener {
        AnonymousClass103() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            MainActivity.this.links.setAction("android.intent.action.VIEW");
            MainActivity.this.links.setData(Uri.parse(((HashMap) MainActivity.this.maplist.get(0)).get("link").toString()));
            MainActivity.this.startActivity(MainActivity.this.links);
            MainActivity.this.dialogupdate.setTitle(Html.fromHtml(((HashMap) MainActivity.this.maplist.get(0)).get("aviso").toString()));
            MainActivity.this.dialogupdate.setMessage(Html.fromHtml(((HashMap) MainActivity.this.maplist.get(0)).get("mensagem").toString()));
            MainActivity.this.dialogupdate.setPositiveButton(Html.fromHtml(((HashMap) MainActivity.this.maplist.get(0)).get("ok").toString()), new AnonymousClass1());
            MainActivity.this.dialogupdate.setNegativeButton(Html.fromHtml(((HashMap) MainActivity.this.maplist.get(0)).get("cancelar").toString()), new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.103.2
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface2, int i2) {
                    MainActivity.this.finish();
                }
            });
            MainActivity.this.dialogupdate.setCancelable(false);
            MainActivity.this.dialogupdate.create().show();
        }

        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$103$1, reason: invalid class name */
        class AnonymousClass1 implements DialogInterface.OnClickListener {
            AnonymousClass1() {
            }

            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                MainActivity.this.links.setAction("android.intent.action.VIEW");
                MainActivity.this.links.setData(Uri.parse(((HashMap) MainActivity.this.maplist.get(0)).get("linkronaldo").toString()));
                MainActivity.this.startActivity(MainActivity.this.links);
                if (((HashMap) MainActivity.this.maplist.get(0)).get(NotificationCompat.CATEGORY_STATUS).toString().equals("atualizado")) {
                    MainActivity.this.linearmod.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.103.1.1
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            if (SketchwareUtil.isConnected(MainActivity.this.getApplicationContext())) {
                                MainActivity.this._Abriu();
                            } else {
                                MainActivity.this._nedg();
                            }
                        }
                    });
                    MainActivity.this.linearPSTeam.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.103.1.2
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            MainActivity.this.rato.setClass(MainActivity.this.getApplicationContext(), JatoAdbActivity.class);
                            MainActivity.this.rato.putExtra("funcioneporra", "Viado gay");
                            MainActivity.this.startActivity(MainActivity.this.rato);
                        }
                    });
                    MainActivity.this.linear14.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.103.1.3
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            if (((HashMap) MainActivity.this.maplist.get(0)).get("status_dimas").toString().equals(DebugKt.DEBUG_PROPERTY_VALUE_ON)) {
                                MainActivity.this.rato.setClass(MainActivity.this.getApplicationContext(), InicioDownloadsActivity.class);
                                MainActivity.this.rato.putExtra("funcioneporra", "Viado gay");
                                MainActivity.this.startActivity(MainActivity.this.rato);
                                return;
                            }
                            SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Está desabilitado no momento, tente outra hora.");
                        }
                    });
                    MainActivity.this.imageview4.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.103.1.4
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            MainActivity.this.Dialog.setTitle("Seu País");
                            MainActivity.this._SingleChoiceDialog(MainActivity.this.Dialog, MainActivity.this.pegarapido);
                            MainActivity.this.Dialog.setPositiveButton("Selecionar", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.103.1.4.1
                                @Override // android.content.DialogInterface.OnClickListener
                                public void onClick(DialogInterface dialogInterface2, int i2) {
                                    if (MainActivity.this.SelectedPosition == 0.0d) {
                                        MainActivity.this.country.edit().putString("pais", "brasil").commit();
                                        if (MainActivity.this.country.getString("pais", "").equals("brasil")) {
                                            MainActivity.this.textview15.setText("Servidor: Brasil");
                                            MainActivity.this.imageview4.setImageResource(R.drawable.aviso_3);
                                            return;
                                        } else {
                                            SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "You have been banned");
                                            return;
                                        }
                                    }
                                    if (MainActivity.this.SelectedPosition == 1.0d) {
                                        MainActivity.this.country.edit().putString("pais", "india").commit();
                                        if (MainActivity.this.country.getString("pais", "").equals("india")) {
                                            MainActivity.this.textview15.setText("Servidor: India");
                                            MainActivity.this.imageview4.setImageResource(R.drawable.aviso_104);
                                            return;
                                        } else {
                                            SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "You have been banned");
                                            return;
                                        }
                                    }
                                    if (MainActivity.this.SelectedPosition == 2.0d) {
                                        MainActivity.this.country.edit().putString("pais", "indonesia").commit();
                                        if (MainActivity.this.country.getString("pais", "").equals("indonesia")) {
                                            MainActivity.this.imageview4.setImageResource(R.drawable.aviso_102);
                                            MainActivity.this.textview15.setText("Servidor: Indonésia");
                                            return;
                                        }
                                        return;
                                    }
                                    if (MainActivity.this.SelectedPosition == 3.0d) {
                                        MainActivity.this.country.edit().putString("pais", "mexico").commit();
                                        if (MainActivity.this.country.getString("pais", "").equals("mexico")) {
                                            MainActivity.this.imageview4.setImageResource(R.drawable.aviso_107);
                                            MainActivity.this.textview15.setText("Servidor: Mexico");
                                            return;
                                        }
                                        return;
                                    }
                                    if (MainActivity.this.SelectedPosition == 4.0d) {
                                        MainActivity.this.country.edit().putString("pais", "bangladesh").commit();
                                        if (MainActivity.this.country.getString("pais", "").equals("bangladesh")) {
                                            MainActivity.this.imageview4.setImageResource(R.drawable.aceitar_4);
                                            MainActivity.this.textview15.setText("Servidor: Bangladesh");
                                        }
                                    }
                                }
                            });
                            MainActivity.this.Dialog.setNegativeButton("Cancelar", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.103.1.4.2
                                @Override // android.content.DialogInterface.OnClickListener
                                public void onClick(DialogInterface dialogInterface2, int i2) {
                                }
                            });
                            MainActivity.this.Dialog.create().show();
                        }
                    });
                    MainActivity.this.linear28.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.103.1.5
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            MainActivity.this.menusZ.setClass(MainActivity.this.getApplicationContext(), DesbanidActivity.class);
                            MainActivity.this.startActivity(MainActivity.this.menusZ);
                        }
                    });
                    MainActivity.this.freefire.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.103.1.6
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            if (SketchwareUtil.isConnected(MainActivity.this.getApplicationContext())) {
                                MainActivity.this._Launcher();
                            } else {
                                MainActivity.this._nedg();
                            }
                        }
                    });
                    MainActivity.this.linear45.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.103.1.7
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            MainActivity.this._Tvcanal();
                        }
                    });
                    MainActivity.this.PmmLayout.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.103.1.8
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            MainActivity.this._MtDown();
                        }
                    });
                    MainActivity.this.linearObb.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.103.1.9
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            MainActivity.this.ct.setTitle(((HashMap) MainActivity.this.maplist.get(0)).get("obbtitledg").toString());
                            MainActivity.this.ct.setMessage(((HashMap) MainActivity.this.maplist.get(0)).get("obbmessagedg").toString());
                            MainActivity.this.ct.setPositiveButton(((HashMap) MainActivity.this.maplist.get(0)).get("obbokaydg").toString(), new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.103.1.9.1
                                @Override // android.content.DialogInterface.OnClickListener
                                public void onClick(DialogInterface dialogInterface2, int i2) {
                                    MainActivity.this.siturl.setAction("android.intent.action.VIEW");
                                    MainActivity.this.siturl.setData(Uri.parse(((HashMap) MainActivity.this.maplist.get(0)).get("website").toString()));
                                    MainActivity.this.startActivity(MainActivity.this.siturl);
                                }
                            });
                            MainActivity.this.ct.setNegativeButton("Cancelar", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.103.1.9.2
                                @Override // android.content.DialogInterface.OnClickListener
                                public void onClick(DialogInterface dialogInterface2, int i2) {
                                }
                            });
                            MainActivity.this.ct.setNeutralButton(((HashMap) MainActivity.this.maplist.get(0)).get("obbtutorialbtndg").toString(), new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.103.1.9.3
                                @Override // android.content.DialogInterface.OnClickListener
                                public void onClick(DialogInterface dialogInterface2, int i2) {
                                    MainActivity.this.siturl.setAction("android.intent.action.VIEW");
                                    MainActivity.this.siturl.setData(Uri.parse(((HashMap) MainActivity.this.maplist.get(0)).get("linktutorialobbdg").toString()));
                                    MainActivity.this.startActivity(MainActivity.this.siturl);
                                }
                            });
                            MainActivity.this.ct.create().show();
                        }
                    });
                    MainActivity.this.linear_diamantes.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.103.1.10
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            MainActivity.this._AbrirPxt();
                        }
                    });
                    return;
                }
                MainActivity.this.linearmod.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.103.1.11
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        MainActivity.this._PmmOffline();
                    }
                });
                MainActivity.this.PmmLayout.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.103.1.12
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        MainActivity.this._MtDown();
                    }
                });
                MainActivity.this.linear14.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.103.1.13
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        MainActivity.this._PmmOffline();
                    }
                });
                MainActivity.this.linear28.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.103.1.14
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        MainActivity.this._PmmOffline();
                    }
                });
                MainActivity.this.linear45.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.103.1.15
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        MainActivity.this._Tvcanal();
                    }
                });
            }
        }
    }

    public void _Offline() {
        this.dialogupdate.setTitle(Html.fromHtml(this.maplist.get(0).get("aviso").toString()));
        this.dialogupdate.setMessage(Html.fromHtml(this.maplist.get(0).get("mensagem").toString()));
        this.dialogupdate.setPositiveButton(Html.fromHtml(this.maplist.get(0).get("ok").toString()), new AnonymousClass105());
        this.dialogupdate.setNegativeButton(Html.fromHtml(this.maplist.get(0).get("cancelar").toString()), new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.106
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                MainActivity.this.links.setAction("android.intent.action.VIEW");
                MainActivity.this.links.setData(Uri.parse(((HashMap) MainActivity.this.maplist.get(0)).get("link").toString()));
                MainActivity.this.startActivity(MainActivity.this.links);
                SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), ((HashMap) MainActivity.this.maplist.get(0)).get("toastvideo").toString());
                MainActivity.this.finish();
            }
        });
        this.dialogupdate.setCancelable(false);
        this.dialogupdate.create().show();
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$105, reason: invalid class name */
    class AnonymousClass105 implements DialogInterface.OnClickListener {
        AnonymousClass105() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            if (((HashMap) MainActivity.this.maplist.get(0)).get(NotificationCompat.CATEGORY_STATUS).toString().equals("atualizado")) {
                MainActivity.this.linearmod.setOnTouchListener(new View.OnTouchListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.105.1
                    @Override // android.view.View.OnTouchListener
                    public boolean onTouch(View view, MotionEvent motionEvent) {
                        MainActivity.this._PmmOffline();
                        return true;
                    }
                });
                MainActivity.this.PmmLayout.setOnTouchListener(new View.OnTouchListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.105.2
                    @Override // android.view.View.OnTouchListener
                    public boolean onTouch(View view, MotionEvent motionEvent) {
                        MainActivity.this._PmmOffline();
                        return true;
                    }
                });
                MainActivity.this.linear14.setOnTouchListener(new View.OnTouchListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.105.3
                    @Override // android.view.View.OnTouchListener
                    public boolean onTouch(View view, MotionEvent motionEvent) {
                        MainActivity.this._PmmOffline();
                        return true;
                    }
                });
                MainActivity.this.linearPSTeam.setOnTouchListener(new View.OnTouchListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.105.4
                    @Override // android.view.View.OnTouchListener
                    public boolean onTouch(View view, MotionEvent motionEvent) {
                        MainActivity.this._PmmOffline();
                        return true;
                    }
                });
                MainActivity.this.linear28.setOnTouchListener(new View.OnTouchListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.105.5
                    @Override // android.view.View.OnTouchListener
                    public boolean onTouch(View view, MotionEvent motionEvent) {
                        MainActivity.this._PmmOffline();
                        return true;
                    }
                });
                MainActivity.this.linear45.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.105.6
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        MainActivity.this._Tvcanal();
                    }
                });
                MainActivity.this.linearObb.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.105.7
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        MainActivity.this._PmmOffline();
                    }
                });
                return;
            }
            MainActivity.this.linearmod.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.105.8
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    MainActivity.this._video();
                }
            });
            MainActivity.this.PmmLayout.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.105.9
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    MainActivity.this._video();
                }
            });
            MainActivity.this.linear14.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.105.10
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    if (((HashMap) MainActivity.this.maplist.get(0)).get("status_dimas").toString().equals(DebugKt.DEBUG_PROPERTY_VALUE_ON)) {
                        MainActivity.this.testes.setClass(MainActivity.this.getApplicationContext(), InicioDownloadsActivity.class);
                        MainActivity.this.startActivity(MainActivity.this.testes);
                    } else {
                        SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Está desabilitado no momento, tente outra hora.");
                    }
                }
            });
            MainActivity.this.linear28.setOnClickListener(new AnonymousClass11());
            MainActivity.this.freefire.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.105.12
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    MainActivity.this._video();
                }
            });
            MainActivity.this.linear35.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.105.13
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    MainActivity.this._video();
                }
            });
            MainActivity.this.linear37.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.105.14
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    MainActivity.this._video();
                }
            });
            MainActivity.this.linear45.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.105.15
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    MainActivity.this._Tvcanal();
                }
            });
            MainActivity.this.linearObb.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.105.16
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    MainActivity.this._video();
                }
            });
            MainActivity.this.linearPSTeam.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.105.17
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    MainActivity.this._video();
                }
            });
        }

        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$105$11, reason: invalid class name */
        class AnonymousClass11 implements View.OnClickListener {
            AnonymousClass11() {
            }

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (((HashMap) MainActivity.this.maplist.get(0)).get("status_desban").toString().equals(DebugKt.DEBUG_PROPERTY_VALUE_ON)) {
                    float f = MainActivity.this.getResources().getDisplayMetrics().density;
                    final AlertDialog alertDialogCreate = new AlertDialog.Builder(MainActivity.this).create();
                    LinearLayout linearLayout = new LinearLayout(MainActivity.this);
                    linearLayout.setOrientation(1);
                    linearLayout.setGravity(1);
                    linearLayout.setPadding((int) (22.0f * f), (int) (24.0f * f), (int) (22.0f * f), (int) (22.0f * f));
                    GradientDrawable gradientDrawable = new GradientDrawable();
                    gradientDrawable.setColor(Color.parseColor("#121624"));
                    gradientDrawable.setCornerRadius(24.0f * f);
                    gradientDrawable.setStroke((int) (1.3f * f), Color.parseColor("#343B52"));
                    linearLayout.setBackground(gradientDrawable);
                    ImageView imageView = new ImageView(MainActivity.this);
                    LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams((int) (72.0f * f), (int) (72.0f * f));
                    layoutParams.gravity = 1;
                    layoutParams.bottomMargin = (int) (14.0f * f);
                    imageView.setLayoutParams(layoutParams);
                    imageView.setImageDrawable(new Drawable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.105.11.1
                        private final Paint p = new Paint(1);

                        @Override // android.graphics.drawable.Drawable
                        public void draw(Canvas canvas) {
                            float fWidth = getBounds().width();
                            float fHeight = getBounds().height();
                            float f2 = fWidth / 2.0f;
                            float f3 = fHeight / 2.0f;
                            this.p.setStyle(Paint.Style.FILL);
                            this.p.setColor(Color.parseColor("#20E51E35"));
                            canvas.drawCircle(f2, f3, 0.48f * fWidth, this.p);
                            this.p.setStyle(Paint.Style.STROKE);
                            this.p.setStrokeWidth(0.035f * fWidth);
                            this.p.setColor(Color.parseColor("#E51E35"));
                            canvas.drawCircle(f2, f3, 0.43f * fWidth, this.p);
                            this.p.setStyle(Paint.Style.FILL);
                            this.p.setColor(-1);
                            canvas.drawCircle(f2, f3 - (0.12f * fHeight), 0.105f * fWidth, this.p);
                            canvas.drawRoundRect(new RectF(f2 - (fWidth * 0.18f), (0.02f * fHeight) + f3, f2 + (fWidth * 0.18f), f3 + (0.24f * fHeight)), fWidth * 0.1f, fWidth * 0.1f, this.p);
                            this.p.setStyle(Paint.Style.STROKE);
                            this.p.setStrokeWidth(0.055f * fWidth);
                            this.p.setStrokeCap(Paint.Cap.ROUND);
                            this.p.setColor(Color.parseColor("#E51E35"));
                            canvas.drawArc(new RectF(fWidth * 0.18f, 0.14f * fHeight, 0.82f * fWidth, 0.78f * fHeight), 200.0f, 210.0f, false, this.p);
                            Path path = new Path();
                            path.moveTo(fWidth * 0.18f, 0.38f * fHeight);
                            path.lineTo(0.16f * fWidth, 0.2f * fHeight);
                            path.lineTo(0.32f * fWidth, 0.26f * fHeight);
                            this.p.setStyle(Paint.Style.FILL);
                            canvas.drawPath(path, this.p);
                        }

                        @Override // android.graphics.drawable.Drawable
                        public void setAlpha(int i) {
                        }

                        @Override // android.graphics.drawable.Drawable
                        public void setColorFilter(ColorFilter colorFilter) {
                        }

                        @Override // android.graphics.drawable.Drawable
                        public int getOpacity() {
                            return -3;
                        }
                    });
                    linearLayout.addView(imageView);
                    TextView textView = new TextView(MainActivity.this);
                    textView.setText("RECUPERE SUA CONTA");
                    textView.setTextColor(-1);
                    textView.setTextSize(19.0f);
                    textView.setGravity(17);
                    textView.setTypeface(Typeface.DEFAULT_BOLD);
                    linearLayout.addView(textView);
                    TextView textView2 = new TextView(MainActivity.this);
                    textView2.setText("APK TEMPORARIAMENTE OFF");
                    textView2.setTextColor(Color.parseColor("#FF3048"));
                    textView2.setTextSize(11.0f);
                    textView2.setGravity(17);
                    textView2.setTypeface(Typeface.DEFAULT_BOLD);
                    LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams2.topMargin = (int) (6.0f * f);
                    textView2.setLayoutParams(layoutParams2);
                    linearLayout.addView(textView2);
                    LinearLayout linearLayout2 = new LinearLayout(MainActivity.this);
                    linearLayout2.setOrientation(1);
                    linearLayout2.setPadding((int) (16.0f * f), (int) (16.0f * f), (int) (16.0f * f), (int) (16.0f * f));
                    GradientDrawable gradientDrawable2 = new GradientDrawable();
                    gradientDrawable2.setColor(Color.parseColor("#191F30"));
                    gradientDrawable2.setCornerRadius(15.0f * f);
                    gradientDrawable2.setStroke((int) (1.0f * f), Color.parseColor("#293147"));
                    linearLayout2.setBackground(gradientDrawable2);
                    TextView textView3 = new TextView(MainActivity.this);
                    textView3.setText("Recupere sua conta enquanto o APK está off.\n\nO APK abrirá novamente apenas às 12:30.\n\nPara recuperar sua conta agora, acesse a página de recuperação abaixo.");
                    textView3.setTextColor(Color.parseColor("#E6EAF4"));
                    textView3.setTextSize(14.0f);
                    textView3.setGravity(17);
                    textView3.setLineSpacing(3.0f, 1.08f);
                    linearLayout2.addView(textView3);
                    LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams3.topMargin = (int) (18.0f * f);
                    layoutParams3.bottomMargin = (int) (17.0f * f);
                    linearLayout.addView(linearLayout2, layoutParams3);
                    final TextView textView4 = new TextView(MainActivity.this);
                    textView4.setText("ACESSAR RECUPERAÇÃO");
                    textView4.setTextColor(-1);
                    textView4.setTextSize(14.0f);
                    textView4.setGravity(17);
                    textView4.setTypeface(Typeface.DEFAULT_BOLD);
                    GradientDrawable gradientDrawable3 = new GradientDrawable();
                    gradientDrawable3.setColor(Color.parseColor("#E51E35"));
                    gradientDrawable3.setCornerRadius(14.0f * f);
                    textView4.setBackground(gradientDrawable3);
                    linearLayout.addView(textView4, new LinearLayout.LayoutParams(-1, (int) (52.0f * f)));
                    TextView textView5 = new TextView(MainActivity.this);
                    textView5.setText("AGORA NÃO");
                    textView5.setTextColor(Color.parseColor("#9BA7C2"));
                    textView5.setTextSize(12.0f);
                    textView5.setGravity(17);
                    textView5.setTypeface(Typeface.DEFAULT_BOLD);
                    LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, (int) (43.0f * f));
                    layoutParams4.topMargin = (int) (7.0f * f);
                    linearLayout.addView(textView5, layoutParams4);
                    textView4.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.105.11.2
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view2) {
                            ViewPropertyAnimator duration = textView4.animate().scaleX(0.96f).scaleY(0.96f).setDuration(100L);
                            final TextView textView6 = textView4;
                            final AlertDialog alertDialog = alertDialogCreate;
                            duration.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.105.11.2.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    textView6.animate().scaleX(1.0f).scaleY(1.0f).setDuration(100L).start();
                                    try {
                                        alertDialog.dismiss();
                                        Intent intent = new Intent();
                                        intent.setClass(MainActivity.this.getApplicationContext(), DesbanidActivity.class);
                                        MainActivity.this.startActivity(intent);
                                    } catch (Exception e) {
                                        SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Não foi possível abrir a página de recuperação.");
                                    }
                                }
                            }).start();
                        }
                    });
                    textView5.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.105.11.3
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view2) {
                            alertDialogCreate.dismiss();
                        }
                    });
                    alertDialogCreate.setView(linearLayout);
                    alertDialogCreate.setCancelable(true);
                    alertDialogCreate.setCanceledOnTouchOutside(true);
                    alertDialogCreate.show();
                    if (alertDialogCreate.getWindow() != null) {
                        alertDialogCreate.getWindow().setBackgroundDrawable(new ColorDrawable(0));
                        WindowManager.LayoutParams layoutParams5 = new WindowManager.LayoutParams();
                        layoutParams5.copyFrom(alertDialogCreate.getWindow().getAttributes());
                        layoutParams5.width = (int) (MainActivity.this.getResources().getDisplayMetrics().widthPixels * 0.9f);
                        layoutParams5.height = -2;
                        alertDialogCreate.getWindow().setAttributes(layoutParams5);
                    }
                    linearLayout.setAlpha(0.0f);
                    linearLayout.setScaleX(0.88f);
                    linearLayout.setScaleY(0.88f);
                    linearLayout.setTranslationY(f * 30.0f);
                    linearLayout.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).translationY(0.0f).setDuration(350L).setInterpolator(new DecelerateInterpolator()).start();
                    return;
                }
                SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Está desabilitado no momento, tente outra hora.");
            }
        }
    }

    /* JADX WARN: Type inference failed for: r6v3, types: [com.jatodoshackers.returnsffh4v151.MainActivity$107] */
    /* JADX WARN: Type inference failed for: r6v6, types: [com.jatodoshackers.returnsffh4v151.MainActivity$109] */
    /* JADX WARN: Type inference failed for: r7v4, types: [com.jatodoshackers.returnsffh4v151.MainActivity$110] */
    /* JADX WARN: Type inference failed for: r8v4, types: [com.jatodoshackers.returnsffh4v151.MainActivity$111] */
    public void _PSteam() {
        int i;
        _PsOff();
        if (!Settings.canDrawOverlays(this)) {
            startActivity(new Intent("android.settings.action.MANAGE_OVERLAY_PERMISSION", Uri.parse("package:" + getPackageName())));
            return;
        }
        new Intent("android.intent.action.MAIN");
        if (Build.VERSION.SDK_INT >= 26) {
            i = 2038;
        } else {
            i = 2002;
        }
        final WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams(-2, -2, i, 40, -2);
        final WindowManager windowManager = (WindowManager) getSystemService("window");
        final View viewInflate = getLayoutInflater().inflate(R.layout.psteam, (ViewGroup) null);
        LinearLayout linearLayout = (LinearLayout) viewInflate.findViewById(R.id.ps_icon);
        linearLayout.setBackground(new GradientDrawable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.107
            public GradientDrawable getIns(int i2, int i3) {
                setCornerRadius(i2);
                setColor(i3);
                return this;
            }
        }.getIns(360, 0));
        linearLayout.setOnTouchListener(new View.OnTouchListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.108
            private int x;
            private int y;

            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                switch (motionEvent.getAction()) {
                    case 0:
                        this.x = (int) motionEvent.getRawX();
                        this.y = (int) motionEvent.getRawY();
                        break;
                    case 2:
                        int rawX = (int) motionEvent.getRawX();
                        int rawY = (int) motionEvent.getRawY();
                        int i2 = rawX - this.x;
                        int i3 = rawY - this.y;
                        this.x = rawX;
                        this.y = rawY;
                        layoutParams.x += i2;
                        layoutParams.y += i3;
                        windowManager.updateViewLayout(viewInflate, layoutParams);
                        break;
                }
                return false;
            }
        });
        layoutParams.gravity = 51;
        layoutParams.x = 0;
        layoutParams.y = 100;
        final LinearLayout linearLayout2 = (LinearLayout) viewInflate.findViewById(R.id.linear3);
        linearLayout2.setBackground(new GradientDrawable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.109
            public GradientDrawable getIns(int i2, int i3) {
                setCornerRadius(i2);
                setColor(i3);
                return this;
            }
        }.getIns(0, -14672868));
        final LinearLayout linearLayout3 = (LinearLayout) viewInflate.findViewById(R.id.linear9);
        linearLayout3.setBackground(new GradientDrawable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.110
            public GradientDrawable getIns(int i2, int i3) {
                setCornerRadius(i2);
                setColor(i3);
                return this;
            }
        }.getIns(0, -14672868));
        final LinearLayout linearLayout4 = (LinearLayout) viewInflate.findViewById(R.id.psicone);
        linearLayout4.setBackground(new GradientDrawable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.111
            public GradientDrawable getIns(int i2, int i3) {
                setCornerRadius(i2);
                setColor(i3);
                return this;
            }
        }.getIns(0, 0));
        final Button button = (Button) viewInflate.findViewById(R.id.buttonjogo);
        Button button2 = (Button) viewInflate.findViewById(R.id.button222);
        final Button button3 = (Button) viewInflate.findViewById(R.id.button14);
        Button button4 = (Button) viewInflate.findViewById(R.id.button17);
        final Button button5 = (Button) viewInflate.findViewById(R.id.button18);
        Button button6 = (Button) viewInflate.findViewById(R.id.button333);
        final Button button7 = (Button) viewInflate.findViewById(R.id.button11);
        final Button button8 = (Button) viewInflate.findViewById(R.id.buttonesp);
        final Button button9 = (Button) viewInflate.findViewById(R.id.button444);
        Button button10 = (Button) viewInflate.findViewById(R.id.button555);
        final Button button11 = (Button) viewInflate.findViewById(R.id.button666);
        final Button button12 = (Button) viewInflate.findViewById(R.id.button777);
        final Button button13 = (Button) viewInflate.findViewById(R.id.button888);
        final Button button14 = (Button) viewInflate.findViewById(R.id.button999);
        final TextView textView = (TextView) viewInflate.findViewById(R.id.TxtAimSpot1);
        TextView textView2 = (TextView) viewInflate.findViewById(R.id.textview4);
        final SeekBar seekBar = (SeekBar) viewInflate.findViewById(R.id.sbAimSpot1);
        final EditText editText = (EditText) viewInflate.findViewById(R.id.LogsM);
        final TextView textView3 = (TextView) viewInflate.findViewById(R.id.TxtAimFov1);
        final SeekBar seekBar2 = (SeekBar) viewInflate.findViewById(R.id.sbAimFov1);
        final ImageView imageView = (ImageView) viewInflate.findViewById(R.id.imageview1);
        final ImageView imageView2 = (ImageView) viewInflate.findViewById(R.id.imageview2);
        seekBar2.getProgressDrawable().setColorFilter(Color.parseColor("#FF00D1FF"), PorterDuff.Mode.SRC_IN);
        seekBar2.getThumb().setColorFilter(Color.parseColor("#FF00D1FF"), PorterDuff.Mode.SRC_IN);
        seekBar.getProgressDrawable().setColorFilter(Color.parseColor("#FF00D1FF"), PorterDuff.Mode.SRC_IN);
        seekBar.getThumb().setColorFilter(Color.parseColor("#FF00D1FF"), PorterDuff.Mode.SRC_IN);
        TextView textView4 = (TextView) viewInflate.findViewById(R.id.textview2);
        textView4.setText("JATO DOS HACKERS".concat("\nusuário: ".concat(this.maplist.get(0).get("usuario").toString())));
        textView4.setTextColor(-1);
        linearLayout3.setVisibility(8);
        linearLayout2.setVisibility(8);
        ((LinearLayout) viewInflate.findViewById(R.id.ps_icon)).setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.112
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                linearLayout3.setVisibility(8);
                linearLayout2.setVisibility(0);
                linearLayout4.setVisibility(8);
            }
        });
        ((Button) viewInflate.findViewById(R.id.closeee)).setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.113
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                linearLayout2.setVisibility(8);
                linearLayout4.setVisibility(0);
                linearLayout3.setVisibility(8);
            }
        });
        textView2.setVisibility(8);
        button10.setVisibility(8);
        seekBar2.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.114
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar3, int i2, boolean z) {
                if (seekBar2.getProgress() == 0) {
                    textView3.setText("Aim Fov : Desativado");
                } else {
                    textView3.setText("Aim Fov : ".concat(String.valueOf(seekBar2.getProgress()).concat("x")));
                }
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar3) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar3) {
            }
        });
        seekBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.115
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar3, int i2, boolean z) {
                if (seekBar.getProgress() == 0) {
                    textView.setText("Aim: Cabeça");
                }
                if (seekBar.getProgress() == 1) {
                    textView.setText("Aim: Quadril");
                }
                if (seekBar.getProgress() == 2) {
                    textView.setText("Aim: Pé");
                }
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar3) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar3) {
            }
        });
        button.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.116
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                try {
                    MainActivity.this.startActivity(MainActivity.this.getPackageManager().getLaunchIntentForPackage("com.dts.freefireth"));
                    button.setVisibility(8);
                } catch (Exception e) {
                    SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "JOGO NÃO ENCONTRADO!!!");
                }
            }
        });
        ((ImageView) viewInflate.findViewById(R.id.imageview2)).setOnClickListener(new AnonymousClass117(windowManager, viewInflate));
        button2.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.118
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                linearLayout2.setVisibility(8);
                linearLayout3.setVisibility(0);
            }
        });
        button6.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.119
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                linearLayout3.setVisibility(8);
                linearLayout2.setVisibility(0);
            }
        });
        button7.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.120
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                button7.setVisibility(8);
                editText.setText("P1 ativado!\n".concat(new SimpleDateFormat("dd-MM-yyyy").format(MainActivity.this.horas.getTime()).concat(" ".concat(new SimpleDateFormat("HH:mm:ss").format(MainActivity.this.horas.getTime()).concat("\nverificando host...\nverificando host...OK!\nautenticando usuario...\nObtendo resposta...\nUsuario autenticado!\nTS1 iniciado!\ncarregando funções!\nPronto para uso!")))));
            }
        });
        button8.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.121
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (MainActivity.this.psEsp == 0.0d) {
                    button8.setBackgroundDrawable(MainActivity.this.getResources().getDrawable(R.drawable.botoes_ativados));
                    button8.setText("ESP ANTENA ON");
                    MainActivity.this.psEsp += 1.0d;
                    return;
                }
                button8.setBackgroundDrawable(MainActivity.this.getResources().getDrawable(R.drawable.botoes));
                button8.setText("ESP ANTENA OFF");
                MainActivity.this.psEsp += 1.0d;
            }
        });
        button9.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.122
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (MainActivity.this.psAimbot == 0.0d) {
                    button9.setBackgroundDrawable(MainActivity.this.getResources().getDrawable(R.drawable.botoes_ativados));
                    button9.setText("AIMBOT ON");
                    MainActivity.this.psAimbot -= 1.0d;
                    return;
                }
                button9.setBackgroundDrawable(MainActivity.this.getResources().getDrawable(R.drawable.botoes));
                button9.setText("AIMBOT OFF");
                MainActivity.this.psAimbot += 1.0d;
            }
        });
        button14.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.123
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (MainActivity.this.psWalll == 0.0d) {
                    button14.setBackgroundDrawable(MainActivity.this.getResources().getDrawable(R.drawable.botoes_ativados));
                    button14.setText("WALL HACK GELO ON");
                    MainActivity.this.psWalll -= 1.0d;
                    return;
                }
                button14.setBackgroundDrawable(MainActivity.this.getResources().getDrawable(R.drawable.botoes));
                button14.setText("WALL HACK GELO OFF");
                MainActivity.this.psWalll += 1.0d;
            }
        });
        button10.setOnClickListener(new AnonymousClass124(button10));
        button12.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.125
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (MainActivity.this.Atirar == 0.0d) {
                    button12.setBackgroundDrawable(MainActivity.this.getResources().getDrawable(R.drawable.botoes_ativados));
                    button12.setText("ATIRAR DENTRO ON");
                    MainActivity.this.Atirar -= 1.0d;
                    return;
                }
                button12.setBackgroundDrawable(MainActivity.this.getResources().getDrawable(R.drawable.botoes));
                button12.setText("ATIRAR DENTRO OFF");
                MainActivity.this.Atirar += 1.0d;
            }
        });
        button11.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.126
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (MainActivity.this.Bolha == 0.0d) {
                    button11.setBackgroundDrawable(MainActivity.this.getResources().getDrawable(R.drawable.botoes_ativados));
                    button11.setText("BOLHA CR7 INVISÍVEL ON");
                    MainActivity.this.Bolha -= 1.0d;
                    return;
                }
                button11.setBackgroundDrawable(MainActivity.this.getResources().getDrawable(R.drawable.botoes));
                button11.setText("BOLHA CR7 INVISÍVEL OFF");
                MainActivity.this.Bolha += 1.0d;
            }
        });
        button3.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.127
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (MainActivity.this.lcMoedas == 0.0d) {
                    button3.setBackgroundDrawable(MainActivity.this.getResources().getDrawable(R.drawable.botoes_ativados));
                    button3.setText("LOCALIZAR MOEDAS ON");
                    MainActivity.this.lcMoedas -= 1.0d;
                    return;
                }
                button3.setBackgroundDrawable(MainActivity.this.getResources().getDrawable(R.drawable.botoes));
                button3.setText("LOCALIZAR MOEDAS OFF");
                MainActivity.this.lcMoedas += 1.0d;
            }
        });
        button5.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.128
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (MainActivity.this.icVisivel == 0.0d) {
                    button5.setBackgroundDrawable(MainActivity.this.getResources().getDrawable(R.drawable.botoes_ativados));
                    button5.setText("ÍCONE INVISÍVEL ON");
                    imageView.setAlpha(0.0f);
                    imageView2.setAlpha(0.0f);
                    MainActivity.this.icVisivel -= 1.0d;
                    return;
                }
                button5.setBackgroundDrawable(MainActivity.this.getResources().getDrawable(R.drawable.botoes));
                button5.setText("ÍCONE INVISÍVEL OFF");
                imageView.setAlpha(1.0f);
                imageView2.setAlpha(1.0f);
                MainActivity.this.icVisivel += 1.0d;
            }
        });
        button13.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.129
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (MainActivity.this.psWukong == 0.0d) {
                    button13.setBackgroundDrawable(MainActivity.this.getResources().getDrawable(R.drawable.botoes_ativados));
                    button13.setText("WUKONG INVISÍVEL ON");
                    MainActivity.this.psWukong -= 1.0d;
                    return;
                }
                button13.setBackgroundDrawable(MainActivity.this.getResources().getDrawable(R.drawable.botoes));
                button13.setText("WUKONG INVISÍVEL OFF");
                MainActivity.this.psWukong += 1.0d;
            }
        });
        button4.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.130
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (FileUtil.isExistFile("/storage/emulated/0/Android/data/com.dts.freefireth/files/reportnew.db/")) {
                    FileUtil.deleteFile("/storage/emulated/0/Android/data/com.dts.freefireth/files/reportnew.db/");
                    SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Denúncias removidas =)");
                } else {
                    SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Você não possui nenhuma denúncia :)");
                }
                MainActivity.this.Andar -= 1.0d;
            }
        });
        windowManager.addView(viewInflate, layoutParams);
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$117, reason: invalid class name */
    class AnonymousClass117 implements View.OnClickListener {
        private final /* synthetic */ View val$myView;
        private final /* synthetic */ WindowManager val$wm;

        AnonymousClass117(WindowManager windowManager, View view) {
            this.val$wm = windowManager;
            this.val$myView = view;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            int i;
            MainActivity.this.psteamm.setMessage("\nDeseja Fechar ?");
            AlertDialog.Builder builder = MainActivity.this.psteamm;
            final WindowManager windowManager = this.val$wm;
            final View view2 = this.val$myView;
            builder.setPositiveButton("Ok", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.117.1
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i2) {
                    windowManager.removeView(view2);
                    MainActivity.this.linearPSTeam.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.117.1.1
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view3) {
                            MainActivity.this._PSonLi();
                        }
                    });
                }
            });
            MainActivity.this.psteamm.setNegativeButton("Cancelar", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.117.2
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i2) {
                }
            });
            AlertDialog alertDialogCreate = MainActivity.this.psteamm.create();
            if (Build.VERSION.SDK_INT > 25) {
                i = 2038;
            } else {
                i = 2002;
            }
            alertDialogCreate.getWindow().setType(i);
            alertDialogCreate.show();
        }
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$124, reason: invalid class name */
    class AnonymousClass124 implements View.OnClickListener {
        private final /* synthetic */ Button val$button555;

        AnonymousClass124(Button button) {
            this.val$button555 = button;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            int i;
            this.val$button555.setBackgroundDrawable(MainActivity.this.getResources().getDrawable(R.drawable.botoes_ativados));
            this.val$button555.setText("DESBANIR CONTAS ON");
            MainActivity mainActivity = MainActivity.this;
            final Button button = this.val$button555;
            mainActivity.timer = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.124.1
                @Override // java.util.TimerTask, java.lang.Runnable
                public void run() {
                    MainActivity mainActivity2 = MainActivity.this;
                    final Button button2 = button;
                    mainActivity2.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.124.1.1
                        @Override // java.lang.Runnable
                        public void run() {
                            button2.setBackgroundDrawable(MainActivity.this.getResources().getDrawable(R.drawable.botoes));
                            button2.setText("DESBANIR CONTAS OFF");
                        }
                    });
                }
            };
            MainActivity.this._timer.schedule(MainActivity.this.timer, 600L);
            SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "FUNÇÃO DESABILITADA");
            MainActivity.this.psteamms.setTitle("Desabilitado");
            MainActivity.this.psteamms.setMessage("Está função desbane na hora e só funcionará quando o canal JATO DOS HACKERS bater a meta de 500k de inscritos no canal, se você quer usar essa opção compartilhe o canal nos grupos para alcançar os 500k rapidamente :)");
            MainActivity.this.psteamms.setPositiveButton("Ok", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.124.2
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i2) {
                }
            });
            MainActivity.this.psteamms.setCancelable(false);
            AlertDialog alertDialogCreate = MainActivity.this.psteamms.create();
            if (Build.VERSION.SDK_INT > 25) {
                i = 2038;
            } else {
                i = 2002;
            }
            alertDialogCreate.getWindow().setType(i);
            alertDialogCreate.show();
        }
    }

    public void _Abrir() {
        this.linearPSTeam.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.131
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this._PSteam();
            }
        });
    }

    public void _PSonLi() {
        if (Settings.canDrawOverlays(this)) {
            SketchwareUtil.showMessage(getApplicationContext(), "Bem Vindo: ".concat(this.maplist.get(0).get("usuario").toString()));
            _PSteam();
            _PsOff();
        } else {
            this.menu.setTitle("Ops!");
            this.menu.setMessage("Algo saiu mal, que tal tentar novamente?");
            this.menu.setPositiveButton("ok", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.132
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i) {
                    SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "PERMITA A SOBREPOSIÇÃO DE TELA");
                    MainActivity.this.startActivity(new Intent("android.settings.action.MANAGE_OVERLAY_PERMISSION", Uri.parse("package:" + MainActivity.this.getPackageName())));
                }
            });
            this.menu.create().show();
        }
    }

    /* JADX WARN: Type inference failed for: r8v3, types: [com.jatodoshackers.returnsffh4v151.MainActivity$133] */
    /* JADX WARN: Type inference failed for: r8v6, types: [com.jatodoshackers.returnsffh4v151.MainActivity$135] */
    /* JADX WARN: Type inference failed for: r9v4, types: [com.jatodoshackers.returnsffh4v151.MainActivity$136] */
    public void _PxtTeam() {
        int i;
        if (!Settings.canDrawOverlays(this)) {
            startActivity(new Intent("android.settings.action.MANAGE_OVERLAY_PERMISSION", Uri.parse("package:" + getPackageName())));
            return;
        }
        new Intent("android.intent.action.MAIN");
        if (Build.VERSION.SDK_INT >= 26) {
            i = 2038;
        } else {
            i = 2002;
        }
        final WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams(-2, -2, i, 40, -2);
        final WindowManager windowManager = (WindowManager) getSystemService("window");
        final View viewInflate = getLayoutInflater().inflate(R.layout.projectxteam, (ViewGroup) null);
        LinearLayout linearLayout = (LinearLayout) viewInflate.findViewById(R.id.px_icon);
        linearLayout.setBackground(new GradientDrawable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.133
            public GradientDrawable getIns(int i2, int i3) {
                setCornerRadius(i2);
                setColor(i3);
                return this;
            }
        }.getIns(360, 0));
        linearLayout.setOnTouchListener(new View.OnTouchListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.134
            private int x;
            private int y;

            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                switch (motionEvent.getAction()) {
                    case 0:
                        this.x = (int) motionEvent.getRawX();
                        this.y = (int) motionEvent.getRawY();
                        break;
                    case 2:
                        int rawX = (int) motionEvent.getRawX();
                        int rawY = (int) motionEvent.getRawY();
                        int i2 = rawX - this.x;
                        int i3 = rawY - this.y;
                        this.x = rawX;
                        this.y = rawY;
                        layoutParams.x += i2;
                        layoutParams.y += i3;
                        windowManager.updateViewLayout(viewInflate, layoutParams);
                        break;
                }
                return false;
            }
        });
        layoutParams.gravity = 51;
        layoutParams.x = 0;
        layoutParams.y = 100;
        final LinearLayout linearLayout2 = (LinearLayout) viewInflate.findViewById(R.id.linear4);
        linearLayout2.setBackground(new GradientDrawable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.135
            public GradientDrawable getIns(int i2, int i3) {
                setCornerRadius(i2);
                setColor(i3);
                return this;
            }
        }.getIns(0, ViewCompat.MEASURED_STATE_MASK));
        final LinearLayout linearLayout3 = (LinearLayout) viewInflate.findViewById(R.id.icone_px);
        linearLayout3.setBackground(new GradientDrawable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.136
            public GradientDrawable getIns(int i2, int i3) {
                setCornerRadius(i2);
                setColor(i3);
                return this;
            }
        }.getIns(0, 0));
        linearLayout2.setVisibility(8);
        final Switch r9 = (Switch) viewInflate.findViewById(R.id.switch3);
        final Switch r10 = (Switch) viewInflate.findViewById(R.id.switch4);
        final Switch r11 = (Switch) viewInflate.findViewById(R.id.switch5);
        final Switch r12 = (Switch) viewInflate.findViewById(R.id.switch6);
        final Switch r13 = (Switch) viewInflate.findViewById(R.id.switch7);
        final Switch r14 = (Switch) viewInflate.findViewById(R.id.switch9);
        Switch r15 = (Switch) viewInflate.findViewById(R.id.switch10);
        final Switch r16 = (Switch) viewInflate.findViewById(R.id.switch12);
        final Switch r17 = (Switch) viewInflate.findViewById(R.id.switch13);
        final Switch r18 = (Switch) viewInflate.findViewById(R.id.switch14);
        final Switch r19 = (Switch) viewInflate.findViewById(R.id.switch15);
        final Switch r20 = (Switch) viewInflate.findViewById(R.id.switch16);
        final Switch r21 = (Switch) viewInflate.findViewById(R.id.switch17);
        final Switch r22 = (Switch) viewInflate.findViewById(R.id.switch18);
        final Switch r23 = (Switch) viewInflate.findViewById(R.id.switch19);
        TextView textView = (TextView) viewInflate.findViewById(R.id.textview2);
        TextView textView2 = (TextView) viewInflate.findViewById(R.id.textview4);
        final TextView textView3 = (TextView) viewInflate.findViewById(R.id.textview5);
        final TextView textView4 = (TextView) viewInflate.findViewById(R.id.textview6);
        TextView textView5 = (TextView) viewInflate.findViewById(R.id.textview7);
        TextView textView6 = (TextView) viewInflate.findViewById(R.id.textview8);
        TextView textView7 = (TextView) viewInflate.findViewById(R.id.textview9);
        TextView textView8 = (TextView) viewInflate.findViewById(R.id.textview10);
        r9.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
        r10.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
        r11.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
        r12.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
        r13.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
        r14.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
        r15.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
        r16.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
        textView8.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
        r17.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
        r18.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
        r19.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
        r20.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
        r21.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
        r22.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
        r23.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
        textView.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
        textView2.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
        textView3.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
        textView4.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
        textView5.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
        textView6.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
        textView7.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
        final SeekBar seekBar = (SeekBar) viewInflate.findViewById(R.id.seekbar1);
        final SeekBar seekBar2 = (SeekBar) viewInflate.findViewById(R.id.seekbar2);
        final ImageView imageView = (ImageView) viewInflate.findViewById(R.id.imageview1);
        final ImageView imageView2 = (ImageView) viewInflate.findViewById(R.id.imageview2);
        final Button button = (Button) viewInflate.findViewById(R.id.button4);
        ((LinearLayout) viewInflate.findViewById(R.id.px_icon)).setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.137
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                linearLayout3.setVisibility(8);
                linearLayout2.setVisibility(0);
            }
        });
        ((Button) viewInflate.findViewById(R.id.btnClosed)).setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.138
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                linearLayout2.setVisibility(8);
                linearLayout3.setVisibility(0);
            }
        });
        seekBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.139
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar3, int i2, boolean z) {
                if (seekBar.getProgress() == 0) {
                    textView3.setText("Aim: Desativado");
                    textView3.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
                } else if (seekBar.getProgress() == 1) {
                    textView3.setText("Aim: Cabeça");
                    textView3.setShadowLayer(8.0f, 2.0f, 2.0f, -16711936);
                } else if (seekBar.getProgress() == 2) {
                    textView3.setText("Aim: Quadril");
                    textView3.setShadowLayer(8.0f, 2.0f, 2.0f, -16711936);
                }
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar3) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar3) {
            }
        });
        seekBar2.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.140
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar3, int i2, boolean z) {
                if (seekBar2.getProgress() == 0) {
                    textView4.setText("Aim FOV: 0");
                    textView4.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
                } else {
                    textView4.setShadowLayer(8.0f, 2.0f, 2.0f, -16711936);
                    textView4.setText("Aim FOV: ".concat(String.valueOf(seekBar2.getProgress()).concat("x")));
                }
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar3) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar3) {
            }
        });
        ((Switch) viewInflate.findViewById(R.id.switch3)).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.141
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    r9.setShadowLayer(8.0f, 2.0f, 2.0f, -16711936);
                } else {
                    r9.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
                }
            }
        });
        ((Switch) viewInflate.findViewById(R.id.switch4)).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.142
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    r10.setShadowLayer(8.0f, 2.0f, 2.0f, -16711936);
                } else {
                    r10.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
                }
            }
        });
        ((Switch) viewInflate.findViewById(R.id.switch5)).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.143
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    r11.setShadowLayer(8.0f, 2.0f, 2.0f, -16711936);
                } else {
                    r11.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
                }
            }
        });
        ((Switch) viewInflate.findViewById(R.id.switch6)).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.144
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    r12.setShadowLayer(8.0f, 2.0f, 2.0f, -16711936);
                } else {
                    r12.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
                }
            }
        });
        ((Switch) viewInflate.findViewById(R.id.switch7)).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.145
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    r13.setShadowLayer(8.0f, 2.0f, 2.0f, -16711936);
                } else {
                    r13.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
                }
            }
        });
        ((Switch) viewInflate.findViewById(R.id.switch9)).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.146
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    r14.setShadowLayer(8.0f, 2.0f, 2.0f, -16711936);
                } else {
                    r14.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
                }
            }
        });
        ((Switch) viewInflate.findViewById(R.id.switch10)).setOnCheckedChangeListener(new AnonymousClass147(r15));
        ((Switch) viewInflate.findViewById(R.id.switch12)).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.148
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    r16.setShadowLayer(8.0f, 2.0f, 2.0f, -16711936);
                } else {
                    r16.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
                }
            }
        });
        ((Switch) viewInflate.findViewById(R.id.switch13)).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.149
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    r17.setShadowLayer(8.0f, 2.0f, 2.0f, -16711936);
                } else {
                    r17.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
                }
            }
        });
        ((Switch) viewInflate.findViewById(R.id.switch14)).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.150
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    r18.setShadowLayer(8.0f, 2.0f, 2.0f, -16711936);
                } else {
                    r18.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
                }
            }
        });
        ((Switch) viewInflate.findViewById(R.id.switch15)).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.151
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    r19.setShadowLayer(8.0f, 2.0f, 2.0f, -16711936);
                } else {
                    r19.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
                }
            }
        });
        ((Switch) viewInflate.findViewById(R.id.switch16)).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.152
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    r20.setShadowLayer(8.0f, 2.0f, 2.0f, -16711936);
                    imageView.setAlpha(0.0f);
                    imageView2.setAlpha(0.0f);
                } else {
                    r20.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
                    imageView.setAlpha(1.0f);
                    imageView2.setAlpha(1.0f);
                }
            }
        });
        ((Switch) viewInflate.findViewById(R.id.switch17)).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.153
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    r21.setShadowLayer(8.0f, 2.0f, 2.0f, -16711936);
                } else {
                    r21.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
                }
            }
        });
        ((Switch) viewInflate.findViewById(R.id.switch18)).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.154
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    r22.setShadowLayer(8.0f, 2.0f, 2.0f, -16711936);
                } else {
                    r22.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
                }
            }
        });
        ((Switch) viewInflate.findViewById(R.id.switch19)).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.155
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    r23.setShadowLayer(8.0f, 2.0f, 2.0f, -16711936);
                } else {
                    r23.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
                }
            }
        });
        imageView2.setOnClickListener(new AnonymousClass156(windowManager, viewInflate));
        button.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.157
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                int i2;
                try {
                    MainActivity.this.b = MainActivity.this.getPackageManager().getLaunchIntentForPackage("com.dts.freefireth");
                    MainActivity.this.startActivity(MainActivity.this.b);
                    button.setVisibility(8);
                } catch (Exception e) {
                    SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "FREE FIRE NÃO INSTALADO.");
                    AlertDialog alertDialogCreate = new AlertDialog.Builder(MainActivity.this.getBaseContext()).setTitle("Detalhes").setCancelable(false).setMessage("Instale o Free fire antes de continuar!").setPositiveButton("OK", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.157.1
                        @Override // android.content.DialogInterface.OnClickListener
                        public void onClick(DialogInterface dialogInterface, int i3) {
                            MainActivity.this.yt.setAction("android.intent.action.VIEW");
                            MainActivity.this.yt.setData(Uri.parse("https://play.google.com/store/apps/details?id=".concat("com.dts.freefireth")));
                            MainActivity.this.startActivity(MainActivity.this.yt);
                        }
                    }).setNegativeButton("", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.157.2
                        @Override // android.content.DialogInterface.OnClickListener
                        public void onClick(DialogInterface dialogInterface, int i3) {
                            dialogInterface.dismiss();
                        }
                    }).create();
                    if (Build.VERSION.SDK_INT > 25) {
                        i2 = 2038;
                    } else {
                        i2 = 2002;
                    }
                    alertDialogCreate.getWindow().setType(i2);
                    alertDialogCreate.show();
                }
            }
        });
        windowManager.addView(viewInflate, layoutParams);
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$147, reason: invalid class name */
    class AnonymousClass147 implements CompoundButton.OnCheckedChangeListener {
        private final /* synthetic */ Switch val$switch10;

        AnonymousClass147(Switch r2) {
            this.val$switch10 = r2;
        }

        @Override // android.widget.CompoundButton.OnCheckedChangeListener
        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
            if (z) {
                this.val$switch10.setShadowLayer(8.0f, 2.0f, 2.0f, -16711936);
                MainActivity.this.odio = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.147.1
                    @Override // java.util.TimerTask, java.lang.Runnable
                    public void run() {
                        MainActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.147.1.1
                            @Override // java.lang.Runnable
                            public void run() {
                                SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Desativado com sucesso. renicie o jogo!");
                            }
                        });
                    }
                };
                MainActivity.this._timer.schedule(MainActivity.this.odio, 200L);
                return;
            }
            this.val$switch10.setShadowLayer(8.0f, 2.0f, 2.0f, SupportMenu.CATEGORY_MASK);
        }
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$156, reason: invalid class name */
    class AnonymousClass156 implements View.OnClickListener {
        private final /* synthetic */ View val$myView;
        private final /* synthetic */ WindowManager val$wm;

        AnonymousClass156(WindowManager windowManager, View view) {
            this.val$wm = windowManager;
            this.val$myView = view;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            int i;
            MainActivity.this.pxt.setMessage("\nDeseja Fechar o PXT ?");
            AlertDialog.Builder builder = MainActivity.this.pxt;
            Spanned spannedFromHtml = Html.fromHtml("<font color=\"#000000\">OK</font>");
            final WindowManager windowManager = this.val$wm;
            final View view2 = this.val$myView;
            builder.setPositiveButton(spannedFromHtml, new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.156.1
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i2) {
                    windowManager.removeView(view2);
                    MainActivity.this.linear_diamantes.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.156.1.1
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view3) {
                            MainActivity.this._AbrirPxt();
                        }
                    });
                }
            });
            MainActivity.this.pxt.setNegativeButton(Html.fromHtml("<font color=\"#000000\">CANCELAR</font>"), new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.156.2
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i2) {
                }
            });
            AlertDialog alertDialogCreate = MainActivity.this.pxt.create();
            if (Build.VERSION.SDK_INT > 25) {
                i = 2038;
            } else {
                i = 2002;
            }
            alertDialogCreate.getWindow().setType(i);
            alertDialogCreate.show();
        }
    }

    public void _AbrirPxt() {
        if (Settings.canDrawOverlays(this)) {
            final AlertDialog alertDialogCreate = new AlertDialog.Builder(this).create();
            alertDialogCreate.setView(getLayoutInflater().inflate(R.layout.prog, (ViewGroup) null));
            alertDialogCreate.getWindow().setBackgroundDrawableResource(android.R.color.transparent);
            this.odio = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.158
                @Override // java.util.TimerTask, java.lang.Runnable
                public void run() {
                    MainActivity mainActivity = MainActivity.this;
                    final AlertDialog alertDialog = alertDialogCreate;
                    mainActivity.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.158.1
                        @Override // java.lang.Runnable
                        public void run() {
                            SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Bem Vindo : ".concat(((HashMap) MainActivity.this.maplist.get(0)).get("usuario").toString()));
                            MainActivity.this._PxtTeam();
                            MainActivity.this._PxtAberto();
                            alertDialog.dismiss();
                        }
                    });
                }
            };
            this._timer.schedule(this.odio, 2000L);
            alertDialogCreate.setCancelable(false);
            alertDialogCreate.show();
            return;
        }
        this.menu.setTitle("Ops!");
        this.menu.setMessage("Algo saiu mal, que tal tentar novamente?");
        this.menu.setPositiveButton("ok", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.159
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "PERMITA A SOBREPOSIÇÃO DE TELA");
                MainActivity.this.startActivity(new Intent("android.settings.action.MANAGE_OVERLAY_PERMISSION", Uri.parse("package:" + MainActivity.this.getPackageName())));
            }
        });
        this.menu.create().show();
    }

    public void _PxtAberto() {
        this.linear_diamantes.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.160
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "UM MENU JA ESTA ABERTO!");
            }
        });
    }

    public void _PsOff() {
        this.linearPSTeam.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.161
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.menu.setTitle("Aviso");
                MainActivity.this.menu.setMessage("Um flutuante já está em execução, feche e tente novamente.");
                MainActivity.this.menu.setPositiveButton("ok", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.161.1
                    @Override // android.content.DialogInterface.OnClickListener
                    public void onClick(DialogInterface dialogInterface, int i) {
                    }
                });
                MainActivity.this.menu.create().show();
            }
        });
    }

    public void _DesbanirS() {
        try {
            InputStream inputStreamOpen = getAssets().open("DESBAN");
            FileOutputStream fileOutputStream = new FileOutputStream("/storage/emulated/0/Android/data/com.dts.freefireth/files/contentcache/Optional/android/optionallocres/gameassetbundles/loc_pt-br.MlLx9xz3A~2BTAA420Pux3pqOzN7g~3D");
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

    public void _Linkify(TextView textView, String str) {
        textView.setClickable(true);
        Linkify.addLinks(textView, 1);
        textView.setLinkTextColor(Color.parseColor("#" + str.replace("#", "")));
        textView.setLinksClickable(true);
    }

    public void _SingleChoiceDialog(AlertDialog.Builder builder, ArrayList<String> arrayList) {
        builder.setSingleChoiceItems((CharSequence[]) arrayList.toArray(new String[arrayList.size()]), (int) this.SelectedPosition, new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.162
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                MainActivity.this.SelectedPosition = i;
            }
        });
    }

    public void _SingleChoiceDialogItems() {
        this.pegarapido.add("Brasil");
        this.pegarapido.add("India");
        this.pegarapido.add("Indonésia");
        this.pegarapido.add("México");
        this.pegarapido.add("Bangladesh");
    }

    public void _ApkAntEdit() {
        this.pm.setTitle("Informações");
        this.pm.setMessage("String \"status\" alterado para desativado. apk fechará permanente.\n\nFUCK YOU DOGS");
        this.pm.setPositiveButton("ok", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.163
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                MainActivity.this.b.setAction("android.intent.action.VIEW");
                MainActivity.this.b.setData(Uri.parse(((HashMap) MainActivity.this.maplist.get(0)).get("link").toString()));
                MainActivity.this.startActivity(MainActivity.this.b);
            }
        });
        this.pm.setCancelable(false);
        this.pm.create().show();
    }

    /* JADX WARN: Type inference failed for: r1v0, types: [com.jatodoshackers.returnsffh4v151.MainActivity$164] */
    public void _Vermelho() {
        this.button4.setBackground(new GradientDrawable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.164
            public GradientDrawable getIns(int i, int i2, int i3, int i4) {
                setCornerRadius(i);
                setStroke(i2, i3);
                setColor(i4);
                return this;
            }
        }.getIns(7, 5, -65521, 0));
    }

    public void _nedg() {
        this.bs.setTitle("Aviso");
        this.bs.setMessage("Sem conexão com a internet, por favor conecte em uma rede para continuar usando.");
        this.bs.setPositiveButton("OK", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.165
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
            }
        });
        this.bs.setCancelable(false);
        this.bs.create().show();
    }

    public void _HS5() {
        try {
            InputStream inputStreamOpen = getAssets().open("HS_V5");
            FileOutputStream fileOutputStream = new FileOutputStream("/storage/emulated/0/Android/data/com.dts.freefireth/files/contentcache/Compulsory/android/gameassetbundles/avatar/assetindexer.PSrlap~2BbZcfMCxyw~2Bt7dClukzYs~3D");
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

    public void _Launcher() {
        final String strTrim;
        String strTrim2;
        String strTrim3;
        String strTrim4;
        String strTrim5;
        String strTrim6;
        String strTrim7;
        Bitmap bitmapDecodeFile;
        if (this.maplist == null || this.maplist.size() == 0) {
            showMessage("Os dados do servidor ainda não foram carregados.");
            return;
        }
        float f = getResources().getDisplayMetrics().density;
        if (this.maplist.get(0).get("imgfreefire") == null) {
            strTrim = "";
        } else {
            strTrim = this.maplist.get(0).get("imgfreefire").toString().trim();
        }
        if (this.maplist.get(0).get("versionff") == null) {
            strTrim2 = "Não informada";
        } else {
            strTrim2 = this.maplist.get(0).get("versionff").toString().trim();
        }
        if (this.maplist.get(0).get("codigodesban") == null) {
            strTrim3 = "";
        } else {
            strTrim3 = this.maplist.get(0).get("codigodesban").toString().trim();
        }
        if (this.maplist.get(0).get("linkdownloader799") == null) {
            strTrim4 = "";
        } else {
            strTrim4 = this.maplist.get(0).get("linkdownloader799").toString().trim();
        }
        if (this.maplist.get(0).get("diretoriopath") == null) {
            strTrim5 = "";
        } else {
            strTrim5 = this.maplist.get(0).get("diretoriopath").toString().trim();
        }
        if (this.maplist.get(0).get("pacoteplusapp") == null) {
            strTrim6 = "";
        } else {
            strTrim6 = this.maplist.get(0).get("pacoteplusapp").toString().trim();
        }
        if (this.maplist.get(0).get("linkmeuvideo") == null) {
            strTrim7 = "";
        } else {
            strTrim7 = this.maplist.get(0).get("linkmeuvideo").toString().trim();
        }
        final int color = Color.parseColor("#07080C");
        int color2 = Color.parseColor("#0D1018");
        final int color3 = Color.parseColor("#111521");
        final int color4 = Color.parseColor("#E50914");
        final int color5 = Color.parseColor("#FF3344");
        int color6 = Color.parseColor("#5C1017");
        int color7 = Color.parseColor("#65131C");
        final int color8 = Color.parseColor("#F4F6FF");
        int color9 = Color.parseColor("#A6AEC2");
        int color10 = Color.parseColor("#697087");
        final int color11 = Color.parseColor("#35D07F");
        final C1Visual c1Visual = new C1Visual(f, this);
        final LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(c1Visual.dp(18.0f), c1Visual.dp(16.0f), c1Visual.dp(18.0f), c1Visual.dp(18.0f));
        linearLayout.setBackground(c1Visual.fundo(color, 22.0f, 1, color6));
        final FrameLayout frameLayout = new FrameLayout(this);
        frameLayout.setLayoutParams(new LinearLayout.LayoutParams(-1, c1Visual.dp(3.0f)));
        final View view = new View(this);
        view.setBackground(c1Visual.fundo(color5, 2.0f, 0, 0));
        view.setLayoutParams(new FrameLayout.LayoutParams(c1Visual.dp(88.0f), c1Visual.dp(3.0f)));
        frameLayout.addView(view);
        linearLayout.addView(frameLayout);
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = c1Visual.dp(14.0f);
        linearLayout2.setLayoutParams(layoutParams);
        FrameLayout frameLayout2 = new FrameLayout(this);
        frameLayout2.setLayoutParams(new LinearLayout.LayoutParams(c1Visual.dp(46.0f), c1Visual.dp(46.0f)));
        frameLayout2.setPadding(c1Visual.dp(4.0f), c1Visual.dp(4.0f), c1Visual.dp(4.0f), c1Visual.dp(4.0f));
        frameLayout2.setBackground(c1Visual.fundo(color3, 23.0f, 1, color4));
        ImageView imageView = new ImageView(this);
        imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
        int identifier = getResources().getIdentifier("planeta", "drawable", getPackageName());
        if (identifier != 0) {
            imageView.setImageResource(identifier);
        }
        imageView.setLayoutParams(new FrameLayout.LayoutParams(-1, -1));
        frameLayout2.addView(imageView);
        linearLayout2.addView(frameLayout2);
        LinearLayout linearLayout3 = new LinearLayout(this);
        linearLayout3.setOrientation(1);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams2.leftMargin = c1Visual.dp(13.0f);
        linearLayout3.setLayoutParams(layoutParams2);
        linearLayout3.addView(c1Visual.texto("SERVIDOR • ONLINE", 17.0f, color8, true));
        TextView textViewTexto = c1Visual.texto("PAINEL DE CONEXÃO SEGURA", 10.0f, color5, true);
        textViewTexto.setTypeface(Typeface.MONOSPACE);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams3.topMargin = c1Visual.dp(3.0f);
        textViewTexto.setLayoutParams(layoutParams3);
        linearLayout3.addView(textViewTexto);
        linearLayout2.addView(linearLayout3);
        View view2 = new View(this);
        view2.setBackground(c1Visual.fundo(color11, 9.0f, 0, 0));
        view2.setLayoutParams(new LinearLayout.LayoutParams(c1Visual.dp(12.0f), c1Visual.dp(12.0f)));
        linearLayout2.addView(view2);
        linearLayout.addView(linearLayout2);
        LinearLayout linearLayout4 = new LinearLayout(this);
        linearLayout4.setOrientation(0);
        linearLayout4.setGravity(16);
        linearLayout4.setPadding(c1Visual.dp(12.0f), c1Visual.dp(12.0f), c1Visual.dp(12.0f), c1Visual.dp(12.0f));
        linearLayout4.setBackground(c1Visual.fundo(color2, 16.0f, 1, color7));
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams4.topMargin = c1Visual.dp(18.0f);
        linearLayout4.setLayoutParams(layoutParams4);
        final ImageView imageView2 = new ImageView(this);
        imageView2.setScaleType(ImageView.ScaleType.CENTER_CROP);
        imageView2.setBackground(c1Visual.fundo(color3, 13.0f, 1, color4));
        imageView2.setPadding(c1Visual.dp(2.0f), c1Visual.dp(2.0f), c1Visual.dp(2.0f), c1Visual.dp(2.0f));
        if (Build.VERSION.SDK_INT >= 21) {
            imageView2.setClipToOutline(true);
        }
        imageView2.setLayoutParams(new LinearLayout.LayoutParams(c1Visual.dp(54.0f), c1Visual.dp(54.0f)));
        linearLayout4.addView(imageView2);
        LinearLayout linearLayout5 = new LinearLayout(this);
        linearLayout5.setOrientation(1);
        LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams5.leftMargin = c1Visual.dp(12.0f);
        linearLayout5.setLayoutParams(layoutParams5);
        linearLayout5.addView(c1Visual.texto("GARENA FREE FIRE", 14.0f, color8, true));
        TextView textViewTexto2 = c1Visual.texto(strTrim2, 12.0f, color5, false);
        LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams6.topMargin = c1Visual.dp(4.0f);
        textViewTexto2.setLayoutParams(layoutParams6);
        linearLayout5.addView(textViewTexto2);
        linearLayout4.addView(linearLayout5);
        final TextView textViewTexto3 = c1Visual.texto("INICIAR\nJOGO", 11.0f, color8, true);
        textViewTexto3.setGravity(17);
        textViewTexto3.setPadding(c1Visual.dp(13.0f), c1Visual.dp(10.0f), c1Visual.dp(13.0f), c1Visual.dp(10.0f));
        textViewTexto3.setAlpha(0.48f);
        textViewTexto3.setBackground(c1Visual.fundo(color6, 13.0f, 1, color7));
        textViewTexto3.setLayoutParams(new LinearLayout.LayoutParams(c1Visual.dp(96.0f), c1Visual.dp(52.0f)));
        linearLayout4.addView(textViewTexto3);
        linearLayout.addView(linearLayout4);
        TextView textViewTexto4 = c1Visual.texto("Ative a conexão, valide o código e aguarde o carregamento antes de iniciar o jogo.", 12.0f, color9, false);
        textViewTexto4.setLineSpacing(c1Visual.dp(3.0f), 1.0f);
        LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams7.topMargin = c1Visual.dp(16.0f);
        textViewTexto4.setLayoutParams(layoutParams7);
        linearLayout.addView(textViewTexto4);
        LinearLayout linearLayout6 = new LinearLayout(this);
        linearLayout6.setOrientation(1);
        linearLayout6.setPadding(c1Visual.dp(13.0f), c1Visual.dp(12.0f), c1Visual.dp(13.0f), c1Visual.dp(12.0f));
        linearLayout6.setBackground(c1Visual.fundo(color2, 15.0f, 1, color7));
        LinearLayout.LayoutParams layoutParams8 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams8.topMargin = c1Visual.dp(15.0f);
        linearLayout6.setLayoutParams(layoutParams8);
        LinearLayout linearLayout7 = new LinearLayout(this);
        linearLayout7.setOrientation(0);
        linearLayout7.setGravity(16);
        LinearLayout linearLayout8 = new LinearLayout(this);
        linearLayout8.setOrientation(1);
        linearLayout8.setLayoutParams(new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout8.addView(c1Visual.texto("CONECTAR (SEGURANÇA)", 13.0f, color8, true));
        TextView textViewTexto5 = c1Visual.texto("STATUS: DESCONECTADO", 10.0f, color10, true);
        textViewTexto5.setTypeface(Typeface.MONOSPACE);
        LinearLayout.LayoutParams layoutParams9 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams9.topMargin = c1Visual.dp(3.0f);
        textViewTexto5.setLayoutParams(layoutParams9);
        linearLayout8.addView(textViewTexto5);
        linearLayout7.addView(linearLayout8);
        final Switch r34 = new Switch(this);
        r34.setChecked(false);
        r34.setShowText(false);
        if (Build.VERSION.SDK_INT >= 21) {
            int[][] iArr = {new int[]{android.R.attr.state_checked}, new int[]{-16842912}};
            int[] iArr2 = {color5, Color.parseColor("#7A7F8E")};
            int[] iArr3 = {Color.parseColor("#7C1821"), Color.parseColor("#303442")};
            r34.setThumbTintList(new ColorStateList(iArr, iArr2));
            r34.setTrackTintList(new ColorStateList(iArr, iArr3));
        }
        linearLayout7.addView(r34);
        linearLayout6.addView(linearLayout7);
        linearLayout.addView(linearLayout6);
        LinearLayout linearLayout9 = new LinearLayout(this);
        linearLayout9.setOrientation(1);
        linearLayout9.setPadding(c1Visual.dp(13.0f), c1Visual.dp(12.0f), c1Visual.dp(13.0f), c1Visual.dp(12.0f));
        linearLayout9.setBackground(c1Visual.fundo(color2, 15.0f, 1, color7));
        LinearLayout.LayoutParams layoutParams10 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams10.topMargin = c1Visual.dp(12.0f);
        linearLayout9.setLayoutParams(layoutParams10);
        linearLayout9.addView(c1Visual.texto("CONFIGURAÇÕES", 13.0f, color8, true));
        final TextView textViewTexto6 = c1Visual.texto("Sensi = 0", 12.0f, color9, false);
        LinearLayout.LayoutParams layoutParams11 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams11.topMargin = c1Visual.dp(10.0f);
        textViewTexto6.setLayoutParams(layoutParams11);
        linearLayout9.addView(textViewTexto6);
        SeekBar seekBar = new SeekBar(this);
        seekBar.setMax(100);
        seekBar.setProgress(0);
        seekBar.setPadding(c1Visual.dp(13.0f), c1Visual.dp(7.0f), c1Visual.dp(13.0f), c1Visual.dp(7.0f));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(Color.parseColor("#292D39"));
        gradientDrawable.setCornerRadius(c1Visual.dp(6.0f));
        GradientDrawable gradientDrawable2 = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{color6, color4, color5});
        gradientDrawable2.setCornerRadius(c1Visual.dp(6.0f));
        LayerDrawable layerDrawable = new LayerDrawable(new Drawable[]{gradientDrawable, new ClipDrawable(gradientDrawable2, 3, 1)});
        layerDrawable.setId(0, android.R.id.background);
        layerDrawable.setId(1, android.R.id.progress);
        seekBar.setProgressDrawable(layerDrawable);
        GradientDrawable gradientDrawableFundo = c1Visual.fundo(color5, 12.0f, 2, color8);
        gradientDrawableFundo.setSize(c1Visual.dp(22.0f), c1Visual.dp(22.0f));
        seekBar.setThumb(gradientDrawableFundo);
        if (Build.VERSION.SDK_INT >= 21) {
            seekBar.setSplitTrack(false);
        }
        linearLayout9.addView(seekBar);
        RadioGroup radioGroup = new RadioGroup(this);
        radioGroup.setOrientation(0);
        radioGroup.setGravity(16);
        RadioButton radioButton = new RadioButton(this);
        radioButton.setText("DPI");
        radioButton.setTextSize(12.0f);
        radioButton.setGravity(16);
        radioButton.setPadding(c1Visual.dp(8.0f), c1Visual.dp(6.0f), c1Visual.dp(10.0f), c1Visual.dp(6.0f));
        radioButton.setBackground(c1Visual.fundo(color3, 11.0f, 1, color7));
        radioButton.setLayoutParams(new RadioGroup.LayoutParams(0, -2, 1.0f));
        radioGroup.addView(radioButton);
        RadioButton radioButton2 = new RadioButton(this);
        radioButton2.setText("AntBan (Novo)");
        radioButton2.setTextSize(12.0f);
        radioButton2.setChecked(true);
        radioButton2.setGravity(16);
        radioButton2.setPadding(c1Visual.dp(8.0f), c1Visual.dp(6.0f), c1Visual.dp(10.0f), c1Visual.dp(6.0f));
        radioButton2.setBackground(c1Visual.fundo(color3, 11.0f, 1, color7));
        RadioGroup.LayoutParams layoutParams12 = new RadioGroup.LayoutParams(0, -2, 1.0f);
        layoutParams12.leftMargin = c1Visual.dp(8.0f);
        radioButton2.setLayoutParams(layoutParams12);
        radioGroup.addView(radioButton2);
        if (Build.VERSION.SDK_INT >= 21) {
            ColorStateList colorStateList = new ColorStateList(new int[][]{new int[]{android.R.attr.state_checked}, new int[]{-16842912}}, new int[]{color5, color10});
            radioButton.setButtonTintList(colorStateList);
            radioButton2.setButtonTintList(colorStateList);
        }
        ColorStateList colorStateList2 = new ColorStateList(new int[][]{new int[]{android.R.attr.state_checked}, new int[]{-16842912}}, new int[]{color8, color9});
        radioButton.setTextColor(colorStateList2);
        radioButton2.setTextColor(colorStateList2);
        LinearLayout.LayoutParams layoutParams13 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams13.topMargin = c1Visual.dp(7.0f);
        radioGroup.setLayoutParams(layoutParams13);
        linearLayout9.addView(radioGroup);
        linearLayout.addView(linearLayout9);
        TextView textViewTexto7 = c1Visual.texto("FECHAR", 13.0f, color8, true);
        textViewTexto7.setGravity(17);
        textViewTexto7.setPadding(c1Visual.dp(18.0f), c1Visual.dp(13.0f), c1Visual.dp(18.0f), c1Visual.dp(13.0f));
        textViewTexto7.setBackground(c1Visual.fundo(color4, 13.0f, 0, 0));
        LinearLayout.LayoutParams layoutParams14 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams14.topMargin = c1Visual.dp(15.0f);
        textViewTexto7.setLayoutParams(layoutParams14);
        linearLayout.addView(textViewTexto7);
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(this).setView(linearLayout).setCancelable(true).create();
        alertDialogCreate.show();
        alertDialogCreate.setCanceledOnTouchOutside(true);
        if (alertDialogCreate.getWindow() != null) {
            alertDialogCreate.getWindow().setBackgroundDrawable(new ColorDrawable(0));
            alertDialogCreate.getWindow().addFlags(2);
            WindowManager.LayoutParams layoutParams15 = new WindowManager.LayoutParams();
            layoutParams15.copyFrom(alertDialogCreate.getWindow().getAttributes());
            layoutParams15.width = (int) (getResources().getDisplayMetrics().widthPixels * 0.92f);
            layoutParams15.dimAmount = 0.82f;
            alertDialogCreate.getWindow().setAttributes(layoutParams15);
            alertDialogCreate.getWindow().setSoftInputMode(16);
        }
        linearLayout.setAlpha(0.0f);
        linearLayout.setScaleX(0.92f);
        linearLayout.setScaleY(0.92f);
        linearLayout.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).setDuration(280L).setInterpolator(new DecelerateInterpolator()).start();
        final ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(view2, "alpha", 0.25f, 1.0f);
        objectAnimatorOfFloat.setDuration(650L);
        objectAnimatorOfFloat.setRepeatMode(2);
        objectAnimatorOfFloat.setRepeatCount(-1);
        objectAnimatorOfFloat.start();
        final ObjectAnimator[] objectAnimatorArr = new ObjectAnimator[1];
        frameLayout.post(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.166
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
        imageView2.setColorFilter(color5);
        imageView2.setAlpha(0.48f);
        final File file = new File(getCacheDir(), "freefire_" + Integer.toHexString(strTrim.hashCode()) + ".png");
        boolean z = false;
        try {
            if (file.exists() && file.length() > 0 && (bitmapDecodeFile = BitmapFactory.decodeFile(file.getAbsolutePath())) != null) {
                imageView2.clearColorFilter();
                imageView2.setImageBitmap(bitmapDecodeFile);
                imageView2.setAlpha(1.0f);
                z = true;
            }
        } catch (Exception e) {
        }
        boolean z2 = (z && file.exists() && System.currentTimeMillis() - file.lastModified() <= 86400000) ? false : true;
        if (!strTrim.equals("") && z2) {
            new Thread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.167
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
                                            } catch (Exception e2) {
                                                fileOutputStream4 = fileOutputStream3;
                                            } catch (Throwable th2) {
                                                th = th2;
                                                fileOutputStream = fileOutputStream3;
                                                httpURLConnection = httpURLConnection2;
                                                if (fileOutputStream != null) {
                                                    try {
                                                        fileOutputStream.close();
                                                    } catch (Exception e3) {
                                                    }
                                                }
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
                                        } catch (Exception e5) {
                                            fileOutputStream3 = null;
                                        }
                                        try {
                                            Activity activity = this;
                                            final AlertDialog alertDialog = alertDialogCreate;
                                            final ImageView imageView3 = imageView2;
                                            activity.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.167.1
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
                                        } catch (Exception e6) {
                                            fileOutputStream2 = fileOutputStream4;
                                            if (fileOutputStream2 != null) {
                                                try {
                                                    fileOutputStream2.close();
                                                } catch (Exception e7) {
                                                }
                                            }
                                            if (inputStream != null) {
                                                try {
                                                    inputStream.close();
                                                } catch (Exception e8) {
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
                                        } catch (Exception e9) {
                                        }
                                    }
                                    if (inputStream != null) {
                                        try {
                                            inputStream.close();
                                        } catch (Exception e10) {
                                        }
                                    }
                                    if (httpURLConnection2 != null) {
                                        httpURLConnection2.disconnect();
                                    }
                                } catch (Exception e11) {
                                    fileOutputStream2 = null;
                                }
                            } catch (Throwable th4) {
                                th = th4;
                                fileOutputStream = null;
                                httpURLConnection = httpURLConnection2;
                            }
                        } catch (Exception e12) {
                            fileOutputStream2 = null;
                            inputStream = null;
                        } catch (Throwable th5) {
                            th = th5;
                            fileOutputStream = null;
                            inputStream = null;
                            httpURLConnection = httpURLConnection2;
                        }
                    } catch (Exception e13) {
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
        final C1Mensagem c1Mensagem = new C1Mensagem(this, c1Visual, color, color4, color5, color9, color8);
        seekBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.168
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar2, int i, boolean z3) {
                textViewTexto6.setText("Sensi = " + i);
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar2) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar2) {
            }
        });
        r34.setOnCheckedChangeListener(new AnonymousClass169(zArr2, zArr, textViewTexto5, color10, textViewTexto3, c1Visual, color6, color7, r34, this, color, color4, color5, color8, color3, color9, color2, c1Mensagem, strTrim3, color11, strTrim4, strTrim5, strTrim6, strTrim7));
        linearLayout6.setClickable(true);
        linearLayout6.setFocusable(true);
        linearLayout6.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.170
            @Override // android.view.View.OnClickListener
            public void onClick(View view3) {
                if (!zArr2[0]) {
                    r34.performClick();
                }
            }
        });
        textViewTexto3.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.171
            @Override // android.view.View.OnClickListener
            public void onClick(View view3) {
                if (!zArr3[0]) {
                    ViewPropertyAnimator duration = view3.animate().scaleX(0.96f).scaleY(0.96f).setDuration(80L);
                    final TextView textView = textViewTexto3;
                    duration.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.171.1
                        @Override // java.lang.Runnable
                        public void run() {
                            textView.animate().scaleX(1.0f).scaleY(1.0f).setDuration(90L).start();
                        }
                    }).start();
                    if (!zArr[0] || !r34.isChecked()) {
                        c1Mensagem.mostrar("CONEXÃO NECESSÁRIA", "Ative o SWITCH Conectar e valide o código antes de iniciar o jogo.");
                        return;
                    }
                    zArr3[0] = true;
                    textViewTexto3.setEnabled(false);
                    textViewTexto3.setAlpha(0.72f);
                    LinearLayout linearLayout10 = new LinearLayout(this);
                    linearLayout10.setOrientation(1);
                    linearLayout10.setGravity(1);
                    linearLayout10.setPadding(c1Visual.dp(22.0f), c1Visual.dp(20.0f), c1Visual.dp(22.0f), c1Visual.dp(20.0f));
                    linearLayout10.setBackground(c1Visual.fundo(color, 20.0f, 1, color4));
                    FrameLayout frameLayout3 = new FrameLayout(this);
                    frameLayout3.setLayoutParams(new LinearLayout.LayoutParams(c1Visual.dp(62.0f), c1Visual.dp(62.0f)));
                    frameLayout3.setBackground(c1Visual.fundo(color3, 31.0f, 1, color5));
                    ProgressBar progressBar = new ProgressBar(this, null, android.R.attr.progressBarStyleLarge);
                    progressBar.setLayoutParams(new FrameLayout.LayoutParams(c1Visual.dp(42.0f), c1Visual.dp(42.0f), 17));
                    if (Build.VERSION.SDK_INT >= 21) {
                        progressBar.setIndeterminateTintList(ColorStateList.valueOf(color5));
                    }
                    frameLayout3.addView(progressBar);
                    linearLayout10.addView(frameLayout3);
                    TextView textViewTexto8 = c1Visual.texto("INICIANDO JOGO", 16.0f, color8, true);
                    textViewTexto8.setGravity(17);
                    LinearLayout.LayoutParams layoutParams16 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams16.topMargin = c1Visual.dp(13.0f);
                    textViewTexto8.setLayoutParams(layoutParams16);
                    linearLayout10.addView(textViewTexto8);
                    final TextView textViewTexto9 = c1Visual.texto("VALIDANDO CONEXÃO SEGURA...", 10.0f, color5, true);
                    textViewTexto9.setTypeface(Typeface.MONOSPACE, 1);
                    textViewTexto9.setGravity(17);
                    LinearLayout.LayoutParams layoutParams17 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams17.topMargin = c1Visual.dp(7.0f);
                    textViewTexto9.setLayoutParams(layoutParams17);
                    linearLayout10.addView(textViewTexto9);
                    View view4 = new View(this);
                    view4.setBackground(c1Visual.fundo(color5, 2.0f, 0, 0));
                    LinearLayout.LayoutParams layoutParams18 = new LinearLayout.LayoutParams(c1Visual.dp(82.0f), c1Visual.dp(3.0f));
                    layoutParams18.topMargin = c1Visual.dp(14.0f);
                    view4.setLayoutParams(layoutParams18);
                    linearLayout10.addView(view4);
                    final AlertDialog alertDialogCreate2 = new AlertDialog.Builder(this).setView(linearLayout10).setCancelable(false).create();
                    alertDialogCreate2.show();
                    alertDialogCreate2.setCanceledOnTouchOutside(false);
                    if (alertDialogCreate2.getWindow() != null) {
                        alertDialogCreate2.getWindow().setBackgroundDrawable(new ColorDrawable(0));
                        WindowManager.LayoutParams layoutParams19 = new WindowManager.LayoutParams();
                        layoutParams19.copyFrom(alertDialogCreate2.getWindow().getAttributes());
                        layoutParams19.width = (int) (MainActivity.this.getResources().getDisplayMetrics().widthPixels * 0.76f);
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
                    handler.postDelayed(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.171.2
                        @Override // java.lang.Runnable
                        public void run() {
                            if (alertDialogCreate2.isShowing()) {
                                textViewTexto9.setText("CARREGANDO RECURSOS...");
                            }
                        }
                    }, 520L);
                    final int i = color11;
                    handler.postDelayed(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.171.3
                        @Override // java.lang.Runnable
                        public void run() {
                            if (alertDialogCreate2.isShowing()) {
                                textViewTexto9.setText("ABRINDO FREE FIRE...");
                                textViewTexto9.setTextColor(i);
                            }
                        }
                    }, 980L);
                    final Activity activity = this;
                    final boolean[] zArr4 = zArr3;
                    final TextView textView2 = textViewTexto3;
                    final C1Mensagem c1Mensagem2 = c1Mensagem;
                    handler.postDelayed(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.171.4
                        @Override // java.lang.Runnable
                        public void run() {
                            try {
                                objectAnimatorOfFloat2.cancel();
                                objectAnimatorOfFloat3.cancel();
                            } catch (Exception e2) {
                            }
                            if (alertDialogCreate2.isShowing()) {
                                alertDialogCreate2.dismiss();
                            }
                            try {
                                Intent launchIntentForPackage = activity.getPackageManager().getLaunchIntentForPackage("com.dts.freefireth");
                                if (launchIntentForPackage != null) {
                                    zArr4[0] = false;
                                    textView2.setEnabled(true);
                                    textView2.setAlpha(1.0f);
                                    activity.startActivity(launchIntentForPackage);
                                    return;
                                }
                                zArr4[0] = false;
                                textView2.setEnabled(true);
                                textView2.setAlpha(1.0f);
                                c1Mensagem2.mostrar("JOGO NÃO ENCONTRADO", "O Garena Free Fire não está instalado neste aparelho.");
                            } catch (Exception e3) {
                                zArr4[0] = false;
                                textView2.setEnabled(true);
                                textView2.setAlpha(1.0f);
                                c1Mensagem2.mostrar("ERRO AO ABRIR", "Não foi possível abrir o jogo: " + e3.getMessage());
                            }
                        }
                    }, 1450L);
                }
            }
        });
        textViewTexto7.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.172
            @Override // android.view.View.OnClickListener
            public void onClick(View view3) {
                ViewPropertyAnimator duration = linearLayout.animate().alpha(0.0f).scaleX(0.94f).scaleY(0.94f).setDuration(180L);
                final AlertDialog alertDialog = alertDialogCreate;
                duration.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.172.1
                    @Override // java.lang.Runnable
                    public void run() {
                        alertDialog.dismiss();
                    }
                }).start();
            }
        });
        alertDialogCreate.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.173
            @Override // android.content.DialogInterface.OnDismissListener
            public void onDismiss(DialogInterface dialogInterface) {
                try {
                    objectAnimatorOfFloat.cancel();
                } catch (Exception e2) {
                }
                try {
                    if (objectAnimatorArr[0] != null) {
                        objectAnimatorArr[0].cancel();
                    }
                } catch (Exception e3) {
                }
            }
        });
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$1Visual, reason: invalid class name */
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

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$1Mensagem, reason: invalid class name */
    final class C1Mensagem {
        private final /* synthetic */ int val$COR_BRANCO;
        private final /* synthetic */ int val$COR_CINZA;
        private final /* synthetic */ int val$COR_FUNDO;
        private final /* synthetic */ int val$COR_VERMELHO;
        private final /* synthetic */ int val$COR_VERMELHO_CLARO;
        private final /* synthetic */ Activity val$activity;
        private final /* synthetic */ C1Visual val$visual;

        C1Mensagem(Activity activity, C1Visual c1Visual, int i, int i2, int i3, int i4, int i5) {
            this.val$activity = activity;
            this.val$visual = c1Visual;
            this.val$COR_FUNDO = i;
            this.val$COR_VERMELHO = i2;
            this.val$COR_VERMELHO_CLARO = i3;
            this.val$COR_CINZA = i4;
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
            TextView textViewTexto2 = this.val$visual.texto("ENTENDI", 13.0f, this.val$COR_BRANCO, true);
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
                layoutParams3.width = (int) (MainActivity.this.getResources().getDisplayMetrics().widthPixels * 0.84f);
                alertDialogCreate.getWindow().setAttributes(layoutParams3);
            }
            textViewTexto2.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.1Mensagem.1
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    alertDialogCreate.dismiss();
                }
            });
        }
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$169, reason: invalid class name */
    class AnonymousClass169 implements CompoundButton.OnCheckedChangeListener {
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
        private final /* synthetic */ Activity val$activity;
        private final /* synthetic */ boolean[] val$alterandoSwitch;
        private final /* synthetic */ TextView val$botaoIniciar;
        private final /* synthetic */ String val$codigoVipCorreto;
        private final /* synthetic */ boolean[] val$conectado;
        private final /* synthetic */ String val$diretorioDownload;
        private final /* synthetic */ String val$linkDownload;
        private final /* synthetic */ String val$linkPegarCodigo;
        private final /* synthetic */ C1Mensagem val$mensagem;
        private final /* synthetic */ String val$nomePacoteDownload;
        private final /* synthetic */ TextView val$statusConexao;
        private final /* synthetic */ Switch val$switchConectar;
        private final /* synthetic */ C1Visual val$visual;

        AnonymousClass169(boolean[] zArr, boolean[] zArr2, TextView textView, int i, TextView textView2, C1Visual c1Visual, int i2, int i3, Switch r11, Activity activity, int i4, int i5, int i6, int i7, int i8, int i9, int i10, C1Mensagem c1Mensagem, String str, int i11, String str2, String str3, String str4, String str5) {
            this.val$alterandoSwitch = zArr;
            this.val$conectado = zArr2;
            this.val$statusConexao = textView;
            this.val$COR_CINZA_ESCURO = i;
            this.val$botaoIniciar = textView2;
            this.val$visual = c1Visual;
            this.val$COR_VERMELHO_ESCURO = i2;
            this.val$COR_BORDA = i3;
            this.val$switchConectar = r11;
            this.val$activity = activity;
            this.val$COR_FUNDO = i4;
            this.val$COR_VERMELHO = i5;
            this.val$COR_VERMELHO_CLARO = i6;
            this.val$COR_BRANCO = i7;
            this.val$COR_CARTAO_2 = i8;
            this.val$COR_CINZA = i9;
            this.val$COR_CARTAO = i10;
            this.val$mensagem = c1Mensagem;
            this.val$codigoVipCorreto = str;
            this.val$COR_VERDE = i11;
            this.val$linkDownload = str2;
            this.val$diretorioDownload = str3;
            this.val$nomePacoteDownload = str4;
            this.val$linkPegarCodigo = str5;
        }

        @Override // android.widget.CompoundButton.OnCheckedChangeListener
        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
            if (!this.val$alterandoSwitch[0]) {
                if (!z) {
                    this.val$conectado[0] = false;
                    this.val$statusConexao.setText("STATUS: DESCONECTADO");
                    this.val$statusConexao.setTextColor(this.val$COR_CINZA_ESCURO);
                    this.val$botaoIniciar.setAlpha(0.48f);
                    this.val$botaoIniciar.setBackground(this.val$visual.fundo(this.val$COR_VERMELHO_ESCURO, 13.0f, 1, this.val$COR_BORDA));
                    return;
                }
                this.val$alterandoSwitch[0] = true;
                this.val$switchConectar.setChecked(false);
                this.val$alterandoSwitch[0] = false;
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
                TextView textViewTexto = this.val$visual.texto("Digite o código", 16.0f, this.val$COR_BRANCO, true);
                textViewTexto.setLayoutParams(new LinearLayout.LayoutParams(0, -2, 1.0f));
                linearLayout2.addView(textViewTexto);
                TextView textViewTexto2 = this.val$visual.texto("×", 22.0f, this.val$COR_BRANCO, true);
                textViewTexto2.setGravity(17);
                textViewTexto2.setPadding(this.val$visual.dp(10.0f), this.val$visual.dp(4.0f), this.val$visual.dp(10.0f), this.val$visual.dp(4.0f));
                textViewTexto2.setBackground(this.val$visual.fundo(this.val$COR_CARTAO_2, 18.0f, 1, this.val$COR_BORDA));
                textViewTexto2.setLayoutParams(new LinearLayout.LayoutParams(this.val$visual.dp(40.0f), this.val$visual.dp(40.0f)));
                linearLayout2.addView(textViewTexto2);
                linearLayout.addView(linearLayout2);
                TextView textViewTexto3 = this.val$visual.texto("É necessário se conectar ao servidor para desbanir sua conta.\nuse o mesmo código do desbanir contas, o mesmo que está no site.\nLogo após usar cliquem em \"Iniciar Jogo\" que sua conta voltará logo logo! :)\nVersão: V147", 12.0f, this.val$COR_CINZA, false);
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
                editText.setHint("Digite o código");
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
                TextView textViewTexto5 = this.val$visual.texto("VERIFICANDO CÓDIGO NO SERVIDOR...", 10.0f, this.val$COR_VERMELHO_CLARO, true);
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
                TextView textViewTexto6 = this.val$visual.texto("PEGAR CÓDIGO", 11.0f, this.val$COR_CINZA, true);
                textViewTexto6.setGravity(17);
                textViewTexto6.setPadding(this.val$visual.dp(10.0f), this.val$visual.dp(11.0f), this.val$visual.dp(10.0f), this.val$visual.dp(11.0f));
                textViewTexto6.setBackground(this.val$visual.fundo(this.val$COR_CARTAO_2, 12.0f, 1, this.val$COR_BORDA));
                textViewTexto6.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
                linearLayout4.addView(textViewTexto6);
                linearLayout.addView(linearLayout4);
                TextView textViewTexto7 = this.val$visual.texto("CONECTAR", 11.0f, this.val$COR_BRANCO, true);
                textViewTexto7.setGravity(17);
                textViewTexto7.setPadding(this.val$visual.dp(10.0f), this.val$visual.dp(11.0f), this.val$visual.dp(10.0f), this.val$visual.dp(11.0f));
                textViewTexto7.setBackground(this.val$visual.fundo(this.val$COR_VERMELHO, 12.0f, 0, 0));
                LinearLayout.LayoutParams layoutParams8 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams8.topMargin = this.val$visual.dp(9.0f);
                textViewTexto7.setLayoutParams(layoutParams8);
                linearLayout.addView(textViewTexto7);
                final AlertDialog alertDialogCreate = new AlertDialog.Builder(this.val$activity).setView(linearLayout).setCancelable(false).create();
                alertDialogCreate.show();
                alertDialogCreate.setCanceledOnTouchOutside(false);
                if (alertDialogCreate.getWindow() != null) {
                    alertDialogCreate.getWindow().setBackgroundDrawable(new ColorDrawable(0));
                    WindowManager.LayoutParams layoutParams9 = new WindowManager.LayoutParams();
                    layoutParams9.copyFrom(alertDialogCreate.getWindow().getAttributes());
                    layoutParams9.width = (int) (MainActivity.this.getResources().getDisplayMetrics().widthPixels * 0.88f);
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
                final boolean[] zArr = new boolean[1];
                final boolean[] zArr2 = this.val$conectado;
                final boolean[] zArr3 = this.val$alterandoSwitch;
                final Switch r7 = this.val$switchConectar;
                final Activity activity = this.val$activity;
                textViewTexto2.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.169.1
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view2) {
                        if (!zArr[0]) {
                            zArr2[0] = false;
                            zArr3[0] = true;
                            r7.setChecked(false);
                            zArr3[0] = false;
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
                textViewTexto4.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.169.2
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view2) {
                        if (!zArr[0]) {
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
                                final TextView textView = textViewTexto4;
                                duration.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.169.2.1
                                    @Override // java.lang.Runnable
                                    public void run() {
                                        textView.animate().scaleX(1.0f).scaleY(1.0f).setDuration(90L).start();
                                    }
                                }).start();
                            } catch (Exception e) {
                                c1Mensagem.mostrar("ERRO AO COLAR", "Não foi possível ler o conteúdo copiado.");
                            }
                        }
                    }
                });
                final boolean[] zArr4 = this.val$conectado;
                final boolean[] zArr5 = this.val$alterandoSwitch;
                final Switch r0 = this.val$switchConectar;
                final String str = this.val$linkPegarCodigo;
                final C1Mensagem c1Mensagem2 = this.val$mensagem;
                final Activity activity3 = this.val$activity;
                textViewTexto6.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.169.3
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view2) {
                        if (!zArr[0]) {
                            zArr4[0] = false;
                            zArr5[0] = true;
                            r0.setChecked(false);
                            zArr5[0] = false;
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
                textViewTexto7.setOnClickListener(new AnonymousClass4(zArr, editText, this.val$mensagem, textViewTexto4, textViewTexto6, textViewTexto2, textViewTexto7, linearLayout3, this.val$visual, this.val$activity, alertDialogCreate, this.val$codigoVipCorreto, textViewTexto5, this.val$COR_VERDE, this.val$conectado, this.val$alterandoSwitch, this.val$switchConectar, this.val$statusConexao, this.val$COR_VERMELHO_CLARO, this.val$botaoIniciar, this.val$COR_VERMELHO, this.val$linkDownload, this.val$diretorioDownload, this.val$nomePacoteDownload));
            }
        }

        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$169$4, reason: invalid class name */
        class AnonymousClass4 implements View.OnClickListener {
            private final /* synthetic */ int val$COR_VERDE;
            private final /* synthetic */ int val$COR_VERMELHO;
            private final /* synthetic */ int val$COR_VERMELHO_CLARO;
            private final /* synthetic */ Activity val$activity;
            private final /* synthetic */ boolean[] val$alterandoSwitch;
            private final /* synthetic */ LinearLayout val$areaValidando;
            private final /* synthetic */ TextView val$botaoIniciar;
            private final /* synthetic */ EditText val$campoSenha;
            private final /* synthetic */ String val$codigoVipCorreto;
            private final /* synthetic */ TextView val$colarCodigo;
            private final /* synthetic */ boolean[] val$conectado;
            private final /* synthetic */ AlertDialog val$dialogoSenha;
            private final /* synthetic */ String val$diretorioDownload;
            private final /* synthetic */ TextView val$fecharCodigo;
            private final /* synthetic */ String val$linkDownload;
            private final /* synthetic */ C1Mensagem val$mensagem;
            private final /* synthetic */ String val$nomePacoteDownload;
            private final /* synthetic */ TextView val$pegarCodigo;
            private final /* synthetic */ TextView val$statusConexao;
            private final /* synthetic */ Switch val$switchConectar;
            private final /* synthetic */ TextView val$textoValidando;
            private final /* synthetic */ TextView val$validarSenha;
            private final /* synthetic */ boolean[] val$verificandoCodigo;
            private final /* synthetic */ C1Visual val$visual;

            AnonymousClass4(boolean[] zArr, EditText editText, C1Mensagem c1Mensagem, TextView textView, TextView textView2, TextView textView3, TextView textView4, LinearLayout linearLayout, C1Visual c1Visual, Activity activity, AlertDialog alertDialog, String str, TextView textView5, int i, boolean[] zArr2, boolean[] zArr3, Switch r19, TextView textView6, int i2, TextView textView7, int i3, String str2, String str3, String str4) {
                this.val$verificandoCodigo = zArr;
                this.val$campoSenha = editText;
                this.val$mensagem = c1Mensagem;
                this.val$colarCodigo = textView;
                this.val$pegarCodigo = textView2;
                this.val$fecharCodigo = textView3;
                this.val$validarSenha = textView4;
                this.val$areaValidando = linearLayout;
                this.val$visual = c1Visual;
                this.val$activity = activity;
                this.val$dialogoSenha = alertDialog;
                this.val$codigoVipCorreto = str;
                this.val$textoValidando = textView5;
                this.val$COR_VERDE = i;
                this.val$conectado = zArr2;
                this.val$alterandoSwitch = zArr3;
                this.val$switchConectar = r19;
                this.val$statusConexao = textView6;
                this.val$COR_VERMELHO_CLARO = i2;
                this.val$botaoIniciar = textView7;
                this.val$COR_VERMELHO = i3;
                this.val$linkDownload = str2;
                this.val$diretorioDownload = str3;
                this.val$nomePacoteDownload = str4;
            }

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (!this.val$verificandoCodigo[0]) {
                    final String strTrim = this.val$campoSenha.getText().toString().trim();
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
                    this.val$validarSenha.setText("VERIFICANDO...");
                    this.val$areaValidando.setVisibility(0);
                    this.val$areaValidando.setAlpha(0.0f);
                    this.val$areaValidando.setTranslationY(-this.val$visual.dp(4.0f));
                    this.val$areaValidando.animate().alpha(1.0f).translationY(0.0f).setDuration(180L).start();
                    InputMethodManager inputMethodManager = (InputMethodManager) this.val$activity.getSystemService("input_method");
                    if (inputMethodManager != null) {
                        inputMethodManager.hideSoftInputFromWindow(this.val$campoSenha.getWindowToken(), 0);
                    }
                    Handler handler = new Handler(Looper.getMainLooper());
                    final AlertDialog alertDialog = this.val$dialogoSenha;
                    final String str = this.val$codigoVipCorreto;
                    final TextView textView = this.val$textoValidando;
                    final int i = this.val$COR_VERDE;
                    final boolean[] zArr = this.val$conectado;
                    final boolean[] zArr2 = this.val$alterandoSwitch;
                    final Switch r11 = this.val$switchConectar;
                    final TextView textView2 = this.val$statusConexao;
                    final int i2 = this.val$COR_VERMELHO_CLARO;
                    final TextView textView3 = this.val$botaoIniciar;
                    final C1Visual c1Visual = this.val$visual;
                    final int i3 = this.val$COR_VERMELHO;
                    final String str2 = this.val$linkDownload;
                    final String str3 = this.val$diretorioDownload;
                    final String str4 = this.val$nomePacoteDownload;
                    final C1Mensagem c1Mensagem = this.val$mensagem;
                    handler.postDelayed(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.169.4.1
                        @Override // java.lang.Runnable
                        public void run() {
                            if (alertDialog.isShowing()) {
                                if (!str.equals("") && strTrim.equals(str)) {
                                    textView.setText("CÓDIGO VÁLIDO • CONECTANDO...");
                                    textView.setTextColor(i);
                                    Handler handler2 = new Handler(Looper.getMainLooper());
                                    final AlertDialog alertDialog2 = alertDialog;
                                    final boolean[] zArr3 = zArr;
                                    final boolean[] zArr4 = zArr2;
                                    final Switch r7 = r11;
                                    final TextView textView4 = textView2;
                                    final int i4 = i;
                                    final TextView textView5 = textView3;
                                    final C1Visual c1Visual2 = c1Visual;
                                    final int i5 = i3;
                                    final int i6 = i2;
                                    final String str5 = str2;
                                    final String str6 = str3;
                                    final String str7 = str4;
                                    final C1Mensagem c1Mensagem2 = c1Mensagem;
                                    handler2.postDelayed(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.169.4.1.1
                                        @Override // java.lang.Runnable
                                        public void run() {
                                            if (alertDialog2.isShowing()) {
                                                zArr3[0] = true;
                                                zArr4[0] = true;
                                                r7.setChecked(true);
                                                zArr4[0] = false;
                                                textView4.setText("STATUS: CONECTADO • CARREGANDO");
                                                textView4.setTextColor(i4);
                                                textView5.setAlpha(1.0f);
                                                textView5.setBackground(c1Visual2.fundo(i5, 13.0f, 1, i6));
                                                alertDialog2.dismiss();
                                                try {
                                                    MainActivity.this._download_notificationi(str5, str6, str7);
                                                } catch (Exception e) {
                                                    zArr3[0] = false;
                                                    zArr4[0] = true;
                                                    r7.setChecked(false);
                                                    zArr4[0] = false;
                                                    textView4.setText("STATUS: ERRO NO CARREGAMENTO");
                                                    textView4.setTextColor(i6);
                                                    textView5.setAlpha(0.48f);
                                                    c1Mensagem2.mostrar("ERRO AO CARREGAR", "Não foi possível iniciar o download: " + e.getMessage());
                                                }
                                            }
                                        }
                                    }, 550L);
                                    return;
                                }
                                zArr[0] = false;
                                zArr2[0] = true;
                                r11.setChecked(false);
                                zArr2[0] = false;
                                textView2.setText("STATUS: CÓDIGO INVÁLIDO");
                                textView2.setTextColor(i2);
                                textView3.setAlpha(0.48f);
                                textView.setText("CÓDIGO INVÁLIDO");
                                textView.setTextColor(i2);
                                Handler handler3 = new Handler(Looper.getMainLooper());
                                final AlertDialog alertDialog3 = alertDialog;
                                final C1Mensagem c1Mensagem3 = c1Mensagem;
                                handler3.postDelayed(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.169.4.1.2
                                    @Override // java.lang.Runnable
                                    public void run() {
                                        if (alertDialog3.isShowing()) {
                                            alertDialog3.dismiss();
                                        }
                                        c1Mensagem3.mostrar("CÓDIGO INVÁLIDO", "O código está inválido. Entre no site para copiar o código e colar aqui.");
                                    }
                                }, 420L);
                            }
                        }
                    }, 1150L);
                }
            }
        }
    }

    public void _ImageB() {
        AlertDialog.Builder builder = new AlertDialog.Builder(this);
        View viewInflate = getLayoutInflater().inflate(R.layout.settings, (ViewGroup) null);
        builder.setView(viewInflate);
        final Switch r4 = (Switch) viewInflate.findViewById(R.id.switch59);
        final Switch r5 = (Switch) viewInflate.findViewById(R.id.switch61);
        final Switch r6 = (Switch) viewInflate.findViewById(R.id.switch62);
        final Switch r7 = (Switch) viewInflate.findViewById(R.id.switch63);
        final Switch r8 = (Switch) viewInflate.findViewById(R.id.switch64);
        final Switch r9 = (Switch) viewInflate.findViewById(R.id.switch65);
        final Switch r10 = (Switch) viewInflate.findViewById(R.id.switch66);
        LinearLayout linearLayout = (LinearLayout) viewInflate.findViewById(R.id.linear12);
        LinearLayout linearLayout2 = (LinearLayout) viewInflate.findViewById(R.id.linear23);
        LinearLayout linearLayout3 = (LinearLayout) viewInflate.findViewById(R.id.linear15);
        LinearLayout linearLayout4 = (LinearLayout) viewInflate.findViewById(R.id.linear18);
        LinearLayout linearLayout5 = (LinearLayout) viewInflate.findViewById(R.id.linear19);
        LinearLayout linearLayout6 = (LinearLayout) viewInflate.findViewById(R.id.linear25);
        LinearLayout linearLayout7 = (LinearLayout) viewInflate.findViewById(R.id.linear27);
        final Button button = (Button) viewInflate.findViewById(R.id.button2);
        Button button2 = (Button) viewInflate.findViewById(R.id.button3);
        button2.setVisibility(8);
        builder.setTitle("Fundos");
        _ripple_on_linear(linearLayout, "#EEEEEE", "#FFFFFF");
        _ripple_on_linear(linearLayout3, "#EEEEEE", "#FFFFFF");
        _ripple_on_linear(linearLayout4, "#EEEEEE", "#FFFFFF");
        _ripple_on_linear(linearLayout5, "#EEEEEE", "#FFFFFF");
        _ripple_on_linear(linearLayout6, "#EEEEEE", "#FFFFFF");
        _ripple_on_linear(linearLayout7, "#EEEEEE", "#FFFFFF");
        button.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.174
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Nenhum Switch selecionado!");
            }
        });
        button2.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.175
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this._Feed();
            }
        });
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.176
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (r4.isChecked()) {
                    r4.setChecked(false);
                } else {
                    r4.setChecked(true);
                }
            }
        });
        r4.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.177
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (!z) {
                    MainActivity.this.SP.edit().remove("umfundo").commit();
                    return;
                }
                r4.setChecked(true);
                r5.setChecked(false);
                r6.setChecked(false);
                r7.setChecked(false);
                r8.setChecked(false);
                r9.setChecked(false);
                r10.setChecked(false);
                MainActivity.this.SP.edit().putString("umfundo", DebugKt.DEBUG_PROPERTY_VALUE_ON).commit();
                MainActivity.this.SP.edit().remove("tresfundo").commit();
                MainActivity.this.SP.edit().remove("doisfundo").commit();
                MainActivity.this.SP.edit().remove("quatrofundo").commit();
                MainActivity.this.SP.edit().remove("umfundo5").commit();
                MainActivity.this.SP.edit().remove("umfundo6").commit();
                MainActivity.this.SP.edit().remove("umfundo7").commit();
                MainActivity.this.Linear.setBackgroundResource(R.drawable.novo);
                button.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.177.1
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        try {
                            try {
                                WallpaperManager.getInstance(MainActivity.this.getApplicationContext()).setResource(R.drawable.novo);
                            } catch (Exception e) {
                                e.printStackTrace();
                            }
                            SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Salvo ✅");
                        } catch (Exception e2) {
                            SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Incompatível");
                        }
                    }
                });
            }
        });
        if (this.SP.getString("umfundo", "").equals(DebugKt.DEBUG_PROPERTY_VALUE_ON)) {
            r4.setChecked(true);
            this.Linear.setBackgroundResource(R.drawable.novo);
        } else {
            r4.setChecked(false);
        }
        linearLayout2.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.178
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (r8.isChecked()) {
                    r8.setChecked(false);
                } else {
                    r8.setChecked(true);
                }
            }
        });
        r8.setOnCheckedChangeListener(new AnonymousClass179(r8, r5, r6, r7, r4, r9, r10, button));
        if (this.SP.getString("umfundo5", "").equals(DebugKt.DEBUG_PROPERTY_VALUE_ON)) {
            r8.setChecked(true);
            this.Linear.setBackgroundResource(R.drawable.adap);
            this.TxtFreeFire.setShadowLayer(10.0f, 1.0f, 1.0f, ViewCompat.MEASURED_STATE_MASK);
            this.TxtFFH4X.setShadowLayer(10.0f, 1.0f, 1.0f, ViewCompat.MEASURED_STATE_MASK);
            this.textview42.setShadowLayer(10.0f, 1.0f, 1.0f, ViewCompat.MEASURED_STATE_MASK);
            this.textview26.setShadowLayer(10.0f, 1.0f, 1.0f, ViewCompat.MEASURED_STATE_MASK);
            this.textview13.setShadowLayer(10.0f, 1.0f, 1.0f, ViewCompat.MEASURED_STATE_MASK);
            this.textview14.setShadowLayer(10.0f, 1.0f, 1.0f, ViewCompat.MEASURED_STATE_MASK);
            this.textview16.setShadowLayer(10.0f, 1.0f, 1.0f, ViewCompat.MEASURED_STATE_MASK);
        } else {
            r8.setChecked(false);
        }
        linearLayout3.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.180
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (r5.isChecked()) {
                    r5.setChecked(false);
                } else {
                    r5.setChecked(true);
                }
            }
        });
        r5.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.181
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (!z) {
                    MainActivity.this.SP.edit().remove("doisfundo").commit();
                    return;
                }
                r5.setChecked(true);
                r4.setChecked(false);
                r6.setChecked(false);
                r7.setChecked(false);
                r8.setChecked(false);
                r9.setChecked(false);
                r10.setChecked(false);
                MainActivity.this.SP.edit().putString("doisfundo", DebugKt.DEBUG_PROPERTY_VALUE_ON).commit();
                MainActivity.this.SP.edit().remove("umfundo").commit();
                MainActivity.this.SP.edit().remove("tresfundo").commit();
                MainActivity.this.SP.edit().remove("quatrofundo").commit();
                MainActivity.this.SP.edit().remove("umfundo5").commit();
                MainActivity.this.SP.edit().remove("umfundo6").commit();
                MainActivity.this.SP.edit().remove("umfundo7").commit();
                MainActivity.this.Linear.setBackgroundResource(R.drawable.fundo23);
                button.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.181.1
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        try {
                            try {
                                WallpaperManager.getInstance(MainActivity.this.getApplicationContext()).setResource(R.drawable.fundo23);
                            } catch (Exception e) {
                                e.printStackTrace();
                            }
                            SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Salvo ✅");
                        } catch (Exception e2) {
                            SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Incompatível");
                        }
                    }
                });
            }
        });
        if (this.SP.getString("doisfundo", "").equals(DebugKt.DEBUG_PROPERTY_VALUE_ON)) {
            r5.setChecked(true);
            this.Linear.setBackgroundResource(R.drawable.fundo23);
        } else {
            r5.setChecked(false);
        }
        linearLayout4.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.182
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (r6.isChecked()) {
                    r6.setChecked(false);
                } else {
                    r6.setChecked(true);
                }
            }
        });
        r6.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.183
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (!z) {
                    MainActivity.this.SP.edit().remove("tresfundo").commit();
                    return;
                }
                r6.setChecked(true);
                r5.setChecked(false);
                r4.setChecked(false);
                r7.setChecked(false);
                r8.setChecked(false);
                r9.setChecked(false);
                r10.setChecked(false);
                MainActivity.this.SP.edit().putString("tresfundo", DebugKt.DEBUG_PROPERTY_VALUE_ON).commit();
                MainActivity.this.SP.edit().remove("umfundo").commit();
                MainActivity.this.SP.edit().remove("doisfundo").commit();
                MainActivity.this.SP.edit().remove("quatrofundo").commit();
                MainActivity.this.SP.edit().remove("umfundo5").commit();
                MainActivity.this.SP.edit().remove("umfundo6").commit();
                MainActivity.this.SP.edit().remove("umfundo7").commit();
                MainActivity.this.Linear.setBackgroundResource(R.drawable.skull);
                button.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.183.1
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        try {
                            try {
                                WallpaperManager.getInstance(MainActivity.this.getApplicationContext()).setResource(R.drawable.skull);
                            } catch (Exception e) {
                                e.printStackTrace();
                            }
                            SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Salvo ✅");
                        } catch (Exception e2) {
                            SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Incompatível");
                        }
                    }
                });
            }
        });
        if (this.SP.getString("tresfundo", "").equals(DebugKt.DEBUG_PROPERTY_VALUE_ON)) {
            r6.setChecked(true);
            this.Linear.setBackgroundResource(R.drawable.skull);
        } else {
            r6.setChecked(false);
        }
        linearLayout5.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.184
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (r7.isChecked()) {
                    r7.setChecked(false);
                } else {
                    r7.setChecked(true);
                }
            }
        });
        r7.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.185
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (!z) {
                    MainActivity.this.SP.edit().remove("quatrofundo").commit();
                    return;
                }
                r7.setChecked(true);
                r5.setChecked(false);
                r4.setChecked(false);
                r6.setChecked(false);
                r8.setChecked(false);
                r9.setChecked(false);
                r10.setChecked(false);
                MainActivity.this.SP.edit().putString("quatrofundo", DebugKt.DEBUG_PROPERTY_VALUE_ON).commit();
                MainActivity.this.SP.edit().remove("umfundo").commit();
                MainActivity.this.SP.edit().remove("doisfundo").commit();
                MainActivity.this.SP.edit().remove("tresfundo").commit();
                MainActivity.this.SP.edit().remove("umfundo5").commit();
                MainActivity.this.SP.edit().remove("umfundo6").commit();
                MainActivity.this.SP.edit().remove("umfundo7").commit();
                MainActivity.this.Linear.setBackgroundResource(R.drawable.aceitar_113);
                button.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.185.1
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        try {
                            try {
                                WallpaperManager.getInstance(MainActivity.this.getApplicationContext()).setResource(R.drawable.aceitar_113);
                            } catch (Exception e) {
                                e.printStackTrace();
                            }
                            SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Salvo ✅");
                        } catch (Exception e2) {
                            SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Incompatível");
                        }
                    }
                });
            }
        });
        if (this.SP.getString("quatrofundo", "").equals(DebugKt.DEBUG_PROPERTY_VALUE_ON)) {
            r7.setChecked(true);
            this.Linear.setBackgroundResource(R.drawable.aceitar_113);
        } else {
            r7.setChecked(false);
        }
        linearLayout6.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.186
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (r9.isChecked()) {
                    r9.setChecked(false);
                } else {
                    r9.setChecked(true);
                }
            }
        });
        r9.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.187
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (!z) {
                    MainActivity.this.SP.edit().remove("umfundo6").commit();
                    return;
                }
                r9.setChecked(true);
                r5.setChecked(false);
                r4.setChecked(false);
                r6.setChecked(false);
                r7.setChecked(false);
                r8.setChecked(false);
                r10.setChecked(false);
                MainActivity.this.SP.edit().putString("umfundo6", DebugKt.DEBUG_PROPERTY_VALUE_ON).commit();
                MainActivity.this.SP.edit().remove("umfundo").commit();
                MainActivity.this.SP.edit().remove("doisfundo").commit();
                MainActivity.this.SP.edit().remove("tresfundo").commit();
                MainActivity.this.SP.edit().remove("umfundo5").commit();
                MainActivity.this.SP.edit().remove("quatrofundo").commit();
                MainActivity.this.SP.edit().remove("umfundo7").commit();
                MainActivity.this.Linear.setBackgroundResource(R.drawable.image6);
                button.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.187.1
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        try {
                            try {
                                WallpaperManager.getInstance(MainActivity.this.getApplicationContext()).setResource(R.drawable.image6);
                            } catch (Exception e) {
                                e.printStackTrace();
                            }
                            SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Salvo ✅");
                        } catch (Exception e2) {
                            SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Incompatível");
                        }
                    }
                });
            }
        });
        if (this.SP.getString("umfundo6", "").equals(DebugKt.DEBUG_PROPERTY_VALUE_ON)) {
            r9.setChecked(true);
            this.Linear.setBackgroundResource(R.drawable.image6);
        } else {
            r9.setChecked(false);
        }
        linearLayout7.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.188
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (r10.isChecked()) {
                    r10.setChecked(false);
                } else {
                    r10.setChecked(true);
                }
            }
        });
        r10.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.189
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (!z) {
                    MainActivity.this.SP.edit().remove("umfundo7").commit();
                    return;
                }
                r10.setChecked(true);
                r5.setChecked(false);
                r4.setChecked(false);
                r6.setChecked(false);
                r7.setChecked(false);
                r8.setChecked(false);
                r9.setChecked(false);
                MainActivity.this.SP.edit().putString("umfundo7", DebugKt.DEBUG_PROPERTY_VALUE_ON).commit();
                MainActivity.this.SP.edit().remove("umfundo").commit();
                MainActivity.this.SP.edit().remove("doisfundo").commit();
                MainActivity.this.SP.edit().remove("tresfundo").commit();
                MainActivity.this.SP.edit().remove("umfundo5").commit();
                MainActivity.this.SP.edit().remove("quatrofundo").commit();
                MainActivity.this.SP.edit().remove("umfundo6").commit();
                MainActivity.this.Linear.setBackgroundResource(R.drawable.image7);
                button.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.189.1
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        try {
                            try {
                                WallpaperManager.getInstance(MainActivity.this.getApplicationContext()).setResource(R.drawable.image7);
                            } catch (Exception e) {
                                e.printStackTrace();
                            }
                            SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Salvo ✅");
                        } catch (Exception e2) {
                            SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Incompatível");
                        }
                    }
                });
            }
        });
        if (this.SP.getString("umfundo7", "").equals(DebugKt.DEBUG_PROPERTY_VALUE_ON)) {
            r10.setChecked(true);
            this.Linear.setBackgroundResource(R.drawable.image7);
        } else {
            r10.setChecked(false);
        }
        builder.setPositiveButton("Salvar", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.190
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
            }
        });
        builder.setNegativeButton("Cancelar", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.191
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
            }
        });
        builder.setCancelable(true);
        builder.create().show();
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$179, reason: invalid class name */
    class AnonymousClass179 implements CompoundButton.OnCheckedChangeListener {
        private final /* synthetic */ Button val$button2;
        private final /* synthetic */ Switch val$switch59;
        private final /* synthetic */ Switch val$switch61;
        private final /* synthetic */ Switch val$switch62;
        private final /* synthetic */ Switch val$switch63;
        private final /* synthetic */ Switch val$switch64;
        private final /* synthetic */ Switch val$switch65;
        private final /* synthetic */ Switch val$switch66;

        AnonymousClass179(Switch r2, Switch r3, Switch r4, Switch r5, Switch r6, Switch r7, Switch r8, Button button) {
            this.val$switch64 = r2;
            this.val$switch61 = r3;
            this.val$switch62 = r4;
            this.val$switch63 = r5;
            this.val$switch59 = r6;
            this.val$switch65 = r7;
            this.val$switch66 = r8;
            this.val$button2 = button;
        }

        @Override // android.widget.CompoundButton.OnCheckedChangeListener
        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
            if (!z) {
                MainActivity.this.SP.edit().remove("umfundo5").commit();
                return;
            }
            this.val$switch64.setChecked(true);
            this.val$switch61.setChecked(false);
            this.val$switch62.setChecked(false);
            this.val$switch63.setChecked(false);
            this.val$switch59.setChecked(false);
            this.val$switch65.setChecked(false);
            this.val$switch66.setChecked(false);
            MainActivity.this.SP.edit().putString("umfundo5", DebugKt.DEBUG_PROPERTY_VALUE_ON).commit();
            MainActivity.this.SP.edit().remove("tresfundo").commit();
            MainActivity.this.SP.edit().remove("doisfundo").commit();
            MainActivity.this.SP.edit().remove("quatrofundo").commit();
            MainActivity.this.SP.edit().remove("umfundo6").commit();
            MainActivity.this.SP.edit().remove("umfundo7").commit();
            MainActivity.this.Linear.setBackgroundResource(R.drawable.adap);
            MainActivity.this.timer = new AnonymousClass1();
            MainActivity.this._timer.schedule(MainActivity.this.timer, 400L);
            this.val$button2.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.179.2
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    try {
                        try {
                            WallpaperManager.getInstance(MainActivity.this.getApplicationContext()).setResource(R.drawable.adap);
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                        SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Salvo ✅");
                    } catch (Exception e2) {
                        SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Incompatível");
                    }
                }
            });
        }

        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$179$1, reason: invalid class name */
        class AnonymousClass1 extends TimerTask {
            AnonymousClass1() {
            }

            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$179$1$1, reason: invalid class name and collision with other inner class name */
            class RunnableC02151 implements Runnable {
                RunnableC02151() {
                }

                @Override // java.lang.Runnable
                public void run() {
                    MainActivity.this.TxtFreeFire.setShadowLayer(10.0f, 1.0f, 1.0f, SupportMenu.CATEGORY_MASK);
                    MainActivity.this.TxtFFH4X.setShadowLayer(10.0f, 1.0f, 1.0f, SupportMenu.CATEGORY_MASK);
                    MainActivity.this.textview42.setShadowLayer(10.0f, 1.0f, 1.0f, SupportMenu.CATEGORY_MASK);
                    MainActivity.this.textview26.setShadowLayer(10.0f, 1.0f, 1.0f, SupportMenu.CATEGORY_MASK);
                    MainActivity.this.textview13.setShadowLayer(10.0f, 1.0f, 1.0f, SupportMenu.CATEGORY_MASK);
                    MainActivity.this.textview14.setShadowLayer(10.0f, 1.0f, 1.0f, SupportMenu.CATEGORY_MASK);
                    MainActivity.this.textview16.setShadowLayer(10.0f, 1.0f, 1.0f, SupportMenu.CATEGORY_MASK);
                    MainActivity.this.timer = new C02161();
                    MainActivity.this._timer.schedule(MainActivity.this.timer, 400L);
                }

                /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$179$1$1$1, reason: invalid class name and collision with other inner class name */
                class C02161 extends TimerTask {
                    C02161() {
                    }

                    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$179$1$1$1$1, reason: invalid class name and collision with other inner class name */
                    class RunnableC02171 implements Runnable {
                        RunnableC02171() {
                        }

                        @Override // java.lang.Runnable
                        public void run() {
                            MainActivity.this.TxtFreeFire.setShadowLayer(10.0f, 1.0f, 1.0f, ViewCompat.MEASURED_STATE_MASK);
                            MainActivity.this.TxtFFH4X.setShadowLayer(10.0f, 1.0f, 1.0f, ViewCompat.MEASURED_STATE_MASK);
                            MainActivity.this.textview42.setShadowLayer(10.0f, 1.0f, 1.0f, ViewCompat.MEASURED_STATE_MASK);
                            MainActivity.this.textview26.setShadowLayer(10.0f, 1.0f, 1.0f, ViewCompat.MEASURED_STATE_MASK);
                            MainActivity.this.textview13.setShadowLayer(10.0f, 1.0f, 1.0f, ViewCompat.MEASURED_STATE_MASK);
                            MainActivity.this.textview14.setShadowLayer(10.0f, 1.0f, 1.0f, ViewCompat.MEASURED_STATE_MASK);
                            MainActivity.this.textview16.setShadowLayer(10.0f, 1.0f, 1.0f, ViewCompat.MEASURED_STATE_MASK);
                            MainActivity.this.timer = new C02181();
                            MainActivity.this._timer.schedule(MainActivity.this.timer, 400L);
                        }

                        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$179$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                        class C02181 extends TimerTask {
                            C02181() {
                            }

                            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$179$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                            class RunnableC02191 implements Runnable {
                                RunnableC02191() {
                                }

                                @Override // java.lang.Runnable
                                public void run() {
                                    MainActivity.this.TxtFreeFire.setShadowLayer(10.0f, 1.0f, 1.0f, SupportMenu.CATEGORY_MASK);
                                    MainActivity.this.TxtFFH4X.setShadowLayer(10.0f, 1.0f, 1.0f, SupportMenu.CATEGORY_MASK);
                                    MainActivity.this.textview42.setShadowLayer(10.0f, 1.0f, 1.0f, SupportMenu.CATEGORY_MASK);
                                    MainActivity.this.textview26.setShadowLayer(10.0f, 1.0f, 1.0f, SupportMenu.CATEGORY_MASK);
                                    MainActivity.this.textview13.setShadowLayer(10.0f, 1.0f, 1.0f, SupportMenu.CATEGORY_MASK);
                                    MainActivity.this.textview14.setShadowLayer(10.0f, 1.0f, 1.0f, SupportMenu.CATEGORY_MASK);
                                    MainActivity.this.textview16.setShadowLayer(10.0f, 1.0f, 1.0f, SupportMenu.CATEGORY_MASK);
                                    MainActivity.this.timer = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.179.1.1.1.1.1.1.1
                                        @Override // java.util.TimerTask, java.lang.Runnable
                                        public void run() {
                                            MainActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.179.1.1.1.1.1.1.1.1
                                                @Override // java.lang.Runnable
                                                public void run() {
                                                    MainActivity.this.TxtFreeFire.setShadowLayer(10.0f, 1.0f, 1.0f, ViewCompat.MEASURED_STATE_MASK);
                                                    MainActivity.this.TxtFFH4X.setShadowLayer(10.0f, 1.0f, 1.0f, ViewCompat.MEASURED_STATE_MASK);
                                                    MainActivity.this.textview42.setShadowLayer(10.0f, 1.0f, 1.0f, ViewCompat.MEASURED_STATE_MASK);
                                                    MainActivity.this.textview26.setShadowLayer(10.0f, 1.0f, 1.0f, ViewCompat.MEASURED_STATE_MASK);
                                                    MainActivity.this.textview13.setShadowLayer(10.0f, 1.0f, 1.0f, ViewCompat.MEASURED_STATE_MASK);
                                                    MainActivity.this.textview14.setShadowLayer(10.0f, 1.0f, 1.0f, ViewCompat.MEASURED_STATE_MASK);
                                                    MainActivity.this.textview16.setShadowLayer(10.0f, 1.0f, 1.0f, ViewCompat.MEASURED_STATE_MASK);
                                                }
                                            });
                                        }
                                    };
                                    MainActivity.this._timer.schedule(MainActivity.this.timer, 400L);
                                }
                            }

                            @Override // java.util.TimerTask, java.lang.Runnable
                            public void run() {
                                MainActivity.this.runOnUiThread(new RunnableC02191());
                            }
                        }
                    }

                    @Override // java.util.TimerTask, java.lang.Runnable
                    public void run() {
                        MainActivity.this.runOnUiThread(new RunnableC02171());
                    }
                }
            }

            @Override // java.util.TimerTask, java.lang.Runnable
            public void run() {
                MainActivity.this.runOnUiThread(new RunnableC02151());
            }
        }
    }

    public void _ViewFadeIn(View view, double d) {
        AlphaAnimation alphaAnimation = new AlphaAnimation(0.0f, 1.0f);
        alphaAnimation.setDuration((long) d);
        AnimationSet animationSet = new AnimationSet(true);
        animationSet.addAnimation(alphaAnimation);
        view.startAnimation(animationSet);
    }

    private class ProgDiagTask extends AsyncTask<String, Integer, String> {
        String filename;
        ProgressDialog prog;
        String result;
        double size;
        double sumCount;

        private ProgDiagTask() {
            this.filename = "";
            this.result = "";
            this.size = 0.0d;
            this.sumCount = 0.0d;
        }

        /* synthetic */ ProgDiagTask(MainActivity mainActivity, ProgDiagTask progDiagTask) {
            this();
        }

        @Override // android.os.AsyncTask
        protected void onPreExecute() {
            super.onPreExecute();
            this.prog = new ProgressDialog(MainActivity.this);
            this.prog.setProgressStyle(1);
            this.prog.setMax(100);
            this.prog.setIndeterminate(false);
            this.prog.setCancelable(false);
            this.prog.setCanceledOnTouchOutside(false);
            this.prog.setTitle(((HashMap) MainActivity.this.maplist.get(0)).get("titulobb").toString());
            this.prog.setMessage("Conectando no servidor".concat(((HashMap) MainActivity.this.maplist.get(0)).get("obb64bit").toString()));
            this.prog.show();
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        public String doInBackground(String... strArr) {
            InputStream inputStream = null;
            try {
                this.filename = URLUtil.guessFileName(strArr[0], null, null);
                this.prog.setMessage("\n".concat(((HashMap) MainActivity.this.maplist.get(0)).get("obb64bit").toString()));
                URLConnection uRLConnectionOpenConnection = new URL(strArr[0]).openConnection();
                if (!(uRLConnectionOpenConnection instanceof HttpURLConnection)) {
                    throw new IOException("URL is not an Http URL");
                }
                HttpURLConnection httpURLConnection = (HttpURLConnection) uRLConnectionOpenConnection;
                httpURLConnection.setAllowUserInteraction(false);
                httpURLConnection.setInstanceFollowRedirects(true);
                httpURLConnection.setRequestMethod("GET");
                httpURLConnection.connect();
                if (httpURLConnection.getResponseCode() == 200) {
                    inputStream = httpURLConnection.getInputStream();
                    this.size = httpURLConnection.getContentLength();
                } else {
                    this.result = "Ocorreu um erro no servidor";
                }
                FileOutputStream fileOutputStream = new FileOutputStream(new File(FileUtil.getExternalStorageDir().concat(((HashMap) MainActivity.this.maplist.get(0)).get("storage").toString().concat(((HashMap) MainActivity.this.maplist.get(0)).get("info2").toString()))));
                try {
                    this.sumCount = 0.0d;
                    byte[] bArr = new byte[1024];
                    while (true) {
                        int i = inputStream.read(bArr);
                        if (i == -1) {
                            break;
                        }
                        fileOutputStream.write(bArr, 0, i);
                        this.sumCount += (double) i;
                        if (this.size > 0.0d) {
                            publishProgress(Integer.valueOf((int) Math.round((this.sumCount * 100.0d) / this.size)));
                        }
                    }
                    fileOutputStream.close();
                    inputStream.close();
                    return this.result;
                } catch (Throwable th) {
                    fileOutputStream.close();
                    throw th;
                }
            } catch (MalformedURLException e) {
                this.result = e.getMessage();
            } catch (IOException e2) {
                this.result = e2.getMessage();
            } catch (Exception e3) {
                this.result = e3.toString();
            }
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        public void onProgressUpdate(Integer... numArr) {
            super.onProgressUpdate((Object[]) numArr);
            this.prog.setProgress(numArr[numArr.length - 1].intValue());
            this.prog.getProgress();
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        public void onPostExecute(String str) {
            TastyToast.makeText(MainActivity.this.getApplicationContext(), "CONECTADO COM SUCESSO!", 1, 1);
            this.prog.dismiss();
        }
    }

    public void _InfoDownload() {
    }

    private class ProgDiagTaskEsp extends AsyncTask<String, Integer, String> {
        ProgressDialog prog;
        String filename = "";
        String result = "";
        double size = 0.0d;
        double sumCount = 0.0d;

        private ProgDiagTaskEsp() {
        }

        @Override // android.os.AsyncTask
        protected void onPreExecute() {
            super.onPreExecute();
            this.prog = new ProgressDialog(MainActivity.this);
            this.prog.setProgressStyle(1);
            this.prog.setMax(100);
            this.prog.setIndeterminate(false);
            this.prog.setCancelable(false);
            this.prog.setCanceledOnTouchOutside(false);
            this.prog.setTitle(((HashMap) MainActivity.this.maplist.get(0)).get("esptitulo").toString());
            this.prog.setMessage("Injetando".concat(((HashMap) MainActivity.this.maplist.get(0)).get("espmensagem").toString()));
            this.prog.show();
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        public String doInBackground(String... strArr) {
            InputStream inputStream = null;
            try {
                this.filename = URLUtil.guessFileName(strArr[0], null, null);
                this.prog.setMessage("\n".concat(((HashMap) MainActivity.this.maplist.get(0)).get("titleesp").toString()));
                URLConnection uRLConnectionOpenConnection = new URL(strArr[0]).openConnection();
                if (!(uRLConnectionOpenConnection instanceof HttpURLConnection)) {
                    throw new IOException("URL is not an Http URL");
                }
                HttpURLConnection httpURLConnection = (HttpURLConnection) uRLConnectionOpenConnection;
                httpURLConnection.setAllowUserInteraction(false);
                httpURLConnection.setInstanceFollowRedirects(true);
                httpURLConnection.setRequestMethod("GET");
                httpURLConnection.connect();
                if (httpURLConnection.getResponseCode() == 200) {
                    inputStream = httpURLConnection.getInputStream();
                    this.size = httpURLConnection.getContentLength();
                } else {
                    this.result = "Ocorreu um erro no servidor";
                }
                FileOutputStream fileOutputStream = new FileOutputStream(new File(FileUtil.getExternalStorageDir().concat(((HashMap) MainActivity.this.maplist.get(0)).get("storagesp").toString().concat(((HashMap) MainActivity.this.maplist.get(0)).get("namearquivo").toString()))));
                try {
                    this.sumCount = 0.0d;
                    byte[] bArr = new byte[1024];
                    while (true) {
                        int i = inputStream.read(bArr);
                        if (i == -1) {
                            break;
                        }
                        fileOutputStream.write(bArr, 0, i);
                        this.sumCount += (double) i;
                        if (this.size > 0.0d) {
                            publishProgress(Integer.valueOf((int) Math.round((this.sumCount * 100.0d) / this.size)));
                        }
                    }
                    fileOutputStream.close();
                    inputStream.close();
                    return this.result;
                } catch (Throwable th) {
                    fileOutputStream.close();
                    throw th;
                }
            } catch (MalformedURLException e) {
                this.result = e.getMessage();
            } catch (IOException e2) {
                this.result = e2.getMessage();
            } catch (Exception e3) {
                this.result = e3.toString();
            }
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        public void onProgressUpdate(Integer... numArr) {
            super.onProgressUpdate((Object[]) numArr);
            this.prog.setProgress(numArr[numArr.length - 1].intValue());
            this.prog.getProgress();
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        public void onPostExecute(String str) {
            SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "ESP ATIVADO COM SUCESSO :)");
            this.prog.dismiss();
        }
    }

    public void _EspOnlineFuls() {
    }

    private class ProgDiagTaskGel extends AsyncTask<String, Integer, String> {
        ProgressDialog prog;
        String filename = "";
        String result = "";
        double size = 0.0d;
        double sumCount = 0.0d;

        private ProgDiagTaskGel() {
        }

        @Override // android.os.AsyncTask
        protected void onPreExecute() {
            super.onPreExecute();
            this.prog = new ProgressDialog(MainActivity.this);
            this.prog.setProgressStyle(1);
            this.prog.setMax(100);
            this.prog.setIndeterminate(false);
            this.prog.setCancelable(false);
            this.prog.setCanceledOnTouchOutside(false);
            this.prog.setTitle(((HashMap) MainActivity.this.maplist.get(0)).get("esptitulo").toString());
            this.prog.setMessage("Injetando".concat(((HashMap) MainActivity.this.maplist.get(0)).get("espmensagem").toString()));
            this.prog.show();
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        public String doInBackground(String... strArr) {
            InputStream inputStream = null;
            try {
                this.filename = URLUtil.guessFileName(strArr[0], null, null);
                this.prog.setMessage("\n".concat(((HashMap) MainActivity.this.maplist.get(0)).get("titleesp").toString()));
                URLConnection uRLConnectionOpenConnection = new URL(strArr[0]).openConnection();
                if (!(uRLConnectionOpenConnection instanceof HttpURLConnection)) {
                    throw new IOException("URL is not an Http URL");
                }
                HttpURLConnection httpURLConnection = (HttpURLConnection) uRLConnectionOpenConnection;
                httpURLConnection.setAllowUserInteraction(false);
                httpURLConnection.setInstanceFollowRedirects(true);
                httpURLConnection.setRequestMethod("GET");
                httpURLConnection.connect();
                if (httpURLConnection.getResponseCode() == 200) {
                    inputStream = httpURLConnection.getInputStream();
                    this.size = httpURLConnection.getContentLength();
                } else {
                    this.result = "Ocorreu um erro no servidor";
                }
                FileOutputStream fileOutputStream = new FileOutputStream(new File(FileUtil.getExternalStorageDir().concat(((HashMap) MainActivity.this.maplist.get(0)).get("storagesp").toString().concat(((HashMap) MainActivity.this.maplist.get(0)).get("namearquivo").toString()))));
                try {
                    this.sumCount = 0.0d;
                    byte[] bArr = new byte[1024];
                    while (true) {
                        int i = inputStream.read(bArr);
                        if (i == -1) {
                            break;
                        }
                        fileOutputStream.write(bArr, 0, i);
                        this.sumCount += (double) i;
                        if (this.size > 0.0d) {
                            publishProgress(Integer.valueOf((int) Math.round((this.sumCount * 100.0d) / this.size)));
                        }
                    }
                    fileOutputStream.close();
                    inputStream.close();
                    return this.result;
                } catch (Throwable th) {
                    fileOutputStream.close();
                    throw th;
                }
            } catch (MalformedURLException e) {
                this.result = e.getMessage();
            } catch (IOException e2) {
                this.result = e2.getMessage();
            } catch (Exception e3) {
                this.result = e3.toString();
            }
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        public void onProgressUpdate(Integer... numArr) {
            super.onProgressUpdate((Object[]) numArr);
            this.prog.setProgress(numArr[numArr.length - 1].intValue());
            this.prog.getProgress();
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        public void onPostExecute(String str) {
            SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "WALLHACK GELO ATIVADO COM SUCESSO :)");
            this.prog.dismiss();
        }
    }

    public void _WallOnline() {
    }

    public void _Ripple_Drawable(View view, String str) {
        view.setBackground(new RippleDrawable(new ColorStateList(new int[][]{new int[0]}, new int[]{Color.parseColor(str)}), null, null));
    }

    public void _Sobrepor() {
        if (Settings.canDrawOverlays(this)) {
            this.net.startRequestNetwork("GET", "https://ronaldomods1.github.io/ffh4x-v151/", "a", this._net_request_listener);
            _aProGress(true);
            return;
        }
        this.dgescuro.setTitle("Aviso");
        this.dgescuro.setMessage("Sejam bem vindos ao aplicativo, para continuar usando você precisa permitir a sobreposição de tela para funcionar corretamente.");
        this.dgescuro.setPositiveButton("OK", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.192
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                MainActivity.this.startActivity(new Intent("android.settings.action.MANAGE_OVERLAY_PERMISSION", Uri.parse("package:" + MainActivity.this.getPackageName())));
            }
        });
        this.dgescuro.setCancelable(false);
        this.dgescuro.create().show();
    }

    public void _ripple_on_linear(View view, String str, String str2) {
        view.setBackground(new RippleDrawable(new ColorStateList(new int[][]{new int[0]}, new int[]{Color.parseColor(str)}), new ColorDrawable(Color.parseColor(str2)), null));
    }

    public void _extra() {
    }

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, android.app.Activity
    protected void onActivityResult(int i, int i2, Intent intent) {
        int i3;
        super.onActivityResult(i, i2, intent);
        if (i == 43 && i2 == -1 && intent != null) {
            Uri data = intent.getData();
            if (Uri.decode(data.toString()).endsWith(":")) {
                this.vc.setTitle("⚠️ Atenção ");
                this.vc.setMessage("\n⚙️PERMISSÃO NEGADA\n\nPARA CORRIGIR ESTE ERRO VOCÊ DEVE ABRIR O FREE FIRE, QUANDO CHEGA NA TELA DE CARREGAMENTO DA PARTIDA VOCÊ VOLTA PARA O FFH4X E ATIVA NOVAMENTE.\n\nPRESTA ATENÇÃO PÓS ESTOU ENSINANDO DIREITINHO ↖️♥️");
                this.vc.setPositiveButton("ENTENDI", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.193
                    @Override // android.content.DialogInterface.OnClickListener
                    public void onClick(DialogInterface dialogInterface, int i4) {
                        int i5;
                        MainActivity.this.vc.setTitle("⚠️⚠️ Atenção !!!!");
                        MainActivity.this.vc.setMessage("\n⚙️PERMISSÃO NEGADA\n\nPARA CORRIGIR ESTE ERRO VOCÊ DEVE ABRIR O FREE FIRE, QUANDO CHEGA NA TELA DE CARREGAMENTO DA PARTIDA VOCÊ VOLTA PARA O FFH4X E ATIVA NOVAMENTE.\n\nPRESTA ATENÇÃO PÓS ESTOU ENSINANDO DIREITINHO ↖️♥️");
                        MainActivity.this.vc.setPositiveButton("ENTENDI", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.193.1
                            @Override // android.content.DialogInterface.OnClickListener
                            public void onClick(DialogInterface dialogInterface2, int i6) {
                            }
                        });
                        MainActivity.this.vc.setCancelable(false);
                        AlertDialog alertDialogCreate = MainActivity.this.vc.create();
                        if (Build.VERSION.SDK_INT > 25) {
                            i5 = 2038;
                        } else {
                            i5 = 2002;
                        }
                        alertDialogCreate.getWindow().setType(i5);
                        alertDialogCreate.show();
                    }
                });
                this.vc.setCancelable(false);
                AlertDialog alertDialogCreate = this.vc.create();
                if (Build.VERSION.SDK_INT > 25) {
                    i3 = 2038;
                } else {
                    i3 = 2002;
                }
                alertDialogCreate.getWindow().setType(i3);
                alertDialogCreate.show();
                askPermission(data.toString());
            } else {
                getContentResolver().takePersistableUriPermission(data, this.i.getFlags() & 3);
            }
        }
        if (i == OLD_REQUEST && Build.VERSION.SDK_INT >= 30) {
            Environment.isExternalStorageManager();
        }
    }

    public void RequestPermission_Dialog() {
        if (Build.VERSION.SDK_INT >= 30) {
            try {
                Intent intent = new Intent("android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION");
                intent.addCategory("android.intent.category.DEFAULT");
                intent.setData(Uri.parse(String.format("package: ", getApplicationContext().getPackageName())));
                startActivityForResult(intent, OLD_REQUEST);
                return;
            } catch (Exception e) {
                Intent intent2 = new Intent();
                intent2.setAction("android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION");
                startActivityForResult(intent2, OLD_REQUEST);
                return;
            }
        }
        ActivityCompat.requestPermissions(this, new String[]{"android.permission.WRITE_EXTERNAL_STORAGE", "android.permission.READ_EXTERNAL_STORAGE"}, REQUEST_CODE);
    }

    public boolean permission() {
        if (Build.VERSION.SDK_INT >= 30) {
            return Environment.isExternalStorageManager();
        }
        return ContextCompat.checkSelfPermission(getApplicationContext(), "android.permission.WRITE_EXTERNAL_STORAGE") == 0 && ContextCompat.checkSelfPermission(getApplicationContext(), "android.permission.READ_EXTERNAL_STORAGE") == 0;
    }

    public void askPermission(String str) {
        this.i.addFlags(67);
        this.i.setAction("android.intent.action.OPEN_DOCUMENT_TREE");
        this.i.putExtra("android.provider.extra.INITIAL_URI", Uri.parse(str));
        startActivityForResult(this.i, 43);
    }

    public boolean checkPermission(String str) {
        this.dFile = DocumentFile.fromTreeUri(getApplicationContext(), Uri.parse(str));
        return this.dFile.canRead() && this.dFile.canWrite();
    }

    public String pathToRealUri(String str) {
        this.uriFor1 = "content://com.android.externalstorage.documents/tree/primary%3A";
        if (str.endsWith("/")) {
            str = str.substring(0, str.length() - 1);
        }
        if (str.contains("/sdcard/")) {
            this.uriFor2 = str.replace("/sdcard/", "").replace("/", "%2F");
            if (this.uriFor2.substring(this.uriFor2.length() - 1, this.uriFor2.length()).equals("/")) {
                this.uriFor2 = this.uriFor1.substring(0, this.uriFor1.length() - 1);
            }
        } else if (str.contains("/storage/") && str.contains("/emulated/")) {
            this.uriFor2 = str.replace("/storage/emulated/0/", "").replace("/", "%2F");
            if (this.uriFor2.substring(this.uriFor2.length() - 1, this.uriFor2.length()).equals("/")) {
                this.uriFor2 = this.uriFor1.substring(0, this.uriFor1.length() - 1);
            }
        }
        String str2 = String.valueOf(this.uriFor1) + this.uriFor2;
        this.uriFor1 = str2;
        return str2;
    }

    public String pathToUri(String str) {
        this.uriFor1 = "content://com.android.externalstorage.documents/tree/primary%3AAndroid/document/primary%3A";
        if (str.endsWith("/")) {
            str = str.substring(0, str.length() - 1);
        }
        if (str.contains("/sdcard/")) {
            this.uriFor2 = str.replace("/sdcard/", "").replace("/", "%2F");
            if (this.uriFor2.substring(this.uriFor2.length() - 1, this.uriFor2.length()).equals("/")) {
                this.uriFor2 = this.uriFor1.substring(0, this.uriFor1.length() - 1);
            }
        } else if (str.contains("/storage/") && str.contains("/emulated/")) {
            this.uriFor2 = str.replace("/storage/emulated/0/", "").replace("/", "%2F");
            if (this.uriFor2.substring(this.uriFor2.length() - 1, this.uriFor2.length()).equals("/")) {
                this.uriFor2 = this.uriFor1.substring(0, this.uriFor1.length() - 1);
            }
        }
        String str2 = String.valueOf(this.uriFor1) + this.uriFor2;
        this.uriFor1 = str2;
        return str2;
    }

    private boolean copyAsset(String str, Uri uri) throws Throwable {
        boolean z = false;
        try {
            ContentResolver contentResolver = getApplicationContext().getContentResolver();
            InputStream inputStreamOpen = getApplicationContext().getAssets().open(str);
            OutputStream outputStreamOpenOutputStream = contentResolver.openOutputStream(uri);
            byte[] bArr = new byte[1024];
            while (true) {
                int i = inputStreamOpen.read(bArr);
                if (i > 0) {
                    outputStreamOpenOutputStream.write(bArr, 0, i);
                } else {
                    outputStreamOpenOutputStream.flush();
                    outputStreamOpenOutputStream.close();
                    inputStreamOpen.close();
                    z = true;
                    return true;
                }
            }
        } catch (Exception e) {
            FileUtil.writeFile("/sdcard/log.txt", "\n3   " + e.toString());
            SketchwareUtil.showMessage(getApplicationContext(), e.toString());
            return z;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void copyAssetFolder(String str, String str2) {
        String[] list = null;
        try {
            list = getAssets().list(str);
        } catch (IOException e) {
        }
        ArrayList arrayList = new ArrayList(Arrays.asList(list));
        int i = 0;
        int i2 = 0;
        while (i < arrayList.size()) {
            try {
                Uri uri = Uri.parse(pathToRealUri(str2));
                String str3 = (String) arrayList.get(i2);
                int size = arrayList.size() - 1;
                DocumentFile documentFileFromTreeUri = DocumentFile.fromTreeUri(getApplicationContext(), uri);
                Uri uri2 = Uri.parse(String.valueOf(uri.toString()) + "%2" + str3);
                DocumentFile.fromTreeUri(getApplicationContext(), uri2);
                try {
                    DocumentsContract.deleteDocument(getApplicationContext().getContentResolver(), documentFileFromTreeUri.findFile(str3).getUri());
                    DocumentsContract.deleteDocument(getApplicationContext().getContentResolver(), uri2);
                } catch (FileNotFoundException e2) {
                } catch (Exception e3) {
                }
                if (!copyAsset(String.valueOf(str) + "/" + str3, documentFileFromTreeUri.createFile("*/*", str3).getUri())) {
                    SketchwareUtil.showMessage(getApplicationContext(), "ERROR 404");
                    return;
                }
                continue;
            } catch (Exception e4) {
            }
            i++;
            i2++;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r3v2, types: [androidx.documentfile.provider.DocumentFile] */
    /* JADX WARN: Type inference failed for: r3v3 */
    /* JADX WARN: Type inference failed for: r3v6, types: [java.io.OutputStream] */
    /* JADX WARN: Type inference failed for: r3v9 */
    /* JADX WARN: Type inference failed for: r5v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r5v1 */
    /* JADX WARN: Type inference failed for: r5v2 */
    /* JADX WARN: Type inference failed for: r5v3 */
    /* JADX WARN: Type inference failed for: r5v4, types: [java.io.FileInputStream] */
    /* JADX WARN: Type inference failed for: r5v5, types: [java.io.FileInputStream] */
    /* JADX WARN: Type inference failed for: r5v6, types: [java.io.FileInputStream] */
    /* JADX WARN: Type inference failed for: r5v7, types: [java.io.FileInputStream] */
    public boolean copy(File file, String str, Context context) throws Throwable {
        OutputStream outputStreamOpenOutputStream;
        ?? FromTreeUri = DocumentFile.fromTreeUri(getApplicationContext(), Uri.parse(pathToRealUri(str)));
        try {
            DocumentsContract.deleteDocument(getApplicationContext().getContentResolver(), FromTreeUri.findFile(Uri.parse(file.getPath()).getLastPathSegment()).getUri());
        } catch (Exception e) {
            e.printStackTrace();
        }
        String strMime = mime(file.toURI().toString());
        ?? name = file.getName();
        DocumentFile documentFileCreateFile = FromTreeUri.createFile(strMime, name);
        try {
            try {
                name = new FileInputStream(file);
                try {
                    outputStreamOpenOutputStream = context.getContentResolver().openOutputStream(documentFileCreateFile.getUri());
                    try {
                        byte[] bArr = new byte[16384];
                        while (true) {
                            int i = name.read(bArr);
                            if (i == -1) {
                                try {
                                    name.close();
                                    outputStreamOpenOutputStream.close();
                                    return true;
                                } catch (IOException e2) {
                                    e2.printStackTrace();
                                }
                            } else {
                                outputStreamOpenOutputStream.write(bArr, 0, i);
                            }
                            return false;
                        }
                    } catch (FileNotFoundException e3) {
                        e = e3;
                        e.printStackTrace();
                        try {
                            name.close();
                            outputStreamOpenOutputStream.close();
                            return true;
                        } catch (IOException e4) {
                            e4.printStackTrace();
                        }
                    } catch (IOException e5) {
                        e = e5;
                        e.printStackTrace();
                        try {
                            name.close();
                            outputStreamOpenOutputStream.close();
                            return true;
                        } catch (IOException e6) {
                            e6.printStackTrace();
                        }
                    }
                } catch (FileNotFoundException e7) {
                    e = e7;
                    outputStreamOpenOutputStream = null;
                } catch (IOException e8) {
                    e = e8;
                    outputStreamOpenOutputStream = null;
                } catch (Throwable th) {
                    th = th;
                    FromTreeUri = 0;
                    try {
                        name.close();
                        FromTreeUri.close();
                        return true;
                    } catch (IOException e9) {
                        e9.printStackTrace();
                        throw th;
                    }
                }
            } catch (Throwable th2) {
                th = th2;
            }
        } catch (FileNotFoundException e10) {
            e = e10;
            outputStreamOpenOutputStream = null;
            name = 0;
        } catch (IOException e11) {
            e = e11;
            outputStreamOpenOutputStream = null;
            name = 0;
        } catch (Throwable th3) {
            th = th3;
            FromTreeUri = 0;
            name = 0;
        }
    }

    public String mime(String str) {
        String fileExtensionFromUrl = MimeTypeMap.getFileExtensionFromUrl(str);
        if (fileExtensionFromUrl == null) {
            return "";
        }
        return MimeTypeMap.getSingleton().getMimeTypeFromExtension(fileExtensionFromUrl);
    }

    public void _ProgDownload() {
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(this).create();
        View viewInflate = getLayoutInflater().inflate(R.layout.noew, (ViewGroup) null);
        alertDialogCreate.setView(viewInflate);
        alertDialogCreate.getWindow().setBackgroundDrawableResource(android.R.color.transparent);
        final TextView textView = (TextView) viewInflate.findViewById(R.id.textview2);
        final TextView textView2 = (TextView) viewInflate.findViewById(R.id.textview3);
        final Switch r0 = (Switch) viewInflate.findViewById(R.id.switch1);
        final TextView textView3 = (TextView) viewInflate.findViewById(R.id.textview5);
        final ProgressBar progressBar = (ProgressBar) viewInflate.findViewById(R.id.progressbar1);
        r0.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.194
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    r0.setChecked(false);
                }
            }
        });
        this.time = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.195
            @Override // java.util.TimerTask, java.lang.Runnable
            public void run() {
                MainActivity mainActivity = MainActivity.this;
                final ProgressBar progressBar2 = progressBar;
                final TextView textView4 = textView;
                final TextView textView5 = textView2;
                final TextView textView6 = textView3;
                final AlertDialog alertDialog = alertDialogCreate;
                mainActivity.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.195.1
                    @Override // java.lang.Runnable
                    public void run() {
                        MainActivity.this.n += 1.0d;
                        progressBar2.setProgress((int) MainActivity.this.n);
                        textView4.setText(String.valueOf((long) MainActivity.this.n).concat("%"));
                        textView5.setText(String.valueOf((long) MainActivity.this.n).concat("/"));
                        textView6.setText(((HashMap) MainActivity.this.maplist.get(0)).get("obb64bit").toString());
                        if (MainActivity.this.n == 100.0d) {
                            TastyToast.makeText(MainActivity.this.getApplicationContext(), ((HashMap) MainActivity.this.maplist.get(0)).get("toastdias").toString(), 1, 1);
                            MainActivity.this.n = 0.0d;
                            MainActivity.this.time.cancel();
                            alertDialog.dismiss();
                        }
                    }
                });
            }
        };
        this._timer.scheduleAtFixedRate(this.time, 9L, 100L);
        alertDialogCreate.setCancelable(false);
        alertDialogCreate.show();
    }

    public void _Feed() {
        this.eii.setTitle("Aviso");
        this.eii.setMessage("Enquanto o aplicativo está fechado e volta somente as 12:30, você deseja baixar outros aplicativos na aba mods?");
        this.eii.setPositiveButton("Sim", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.196
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                if (((HashMap) MainActivity.this.maplist.get(0)).get("status_dimas").toString().equals(DebugKt.DEBUG_PROPERTY_VALUE_ON)) {
                    MainActivity.this.men.setClass(MainActivity.this.getApplicationContext(), InicioDownloadsActivity.class);
                    MainActivity.this.startActivity(MainActivity.this.men);
                } else {
                    SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Está desabilitado no momento, tente outra hora.");
                }
            }
        });
        this.eii.setNegativeButton("Agora Não", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.197
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
            }
        });
        this.eii.setCancelable(false);
        this.eii.create().show();
    }

    public void _SetUoVips() {
        int i;
        AlertDialog.Builder builder = new AlertDialog.Builder(this);
        builder.setView(getLayoutInflater().inflate(R.layout.etapa, (ViewGroup) null));
        builder.setTitle("Permissões necessárias");
        builder.setPositiveButton("Entendi", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.198
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i2) {
            }
        });
        builder.setCancelable(false);
        AlertDialog alertDialogCreate = builder.create();
        if (Build.VERSION.SDK_INT > 25) {
            i = 2038;
        } else {
            i = 2002;
        }
        alertDialogCreate.getWindow().setType(i);
        alertDialogCreate.show();
    }

    public void _FulJat() {
        this.progressdialog = new ProgressDialog(this);
        this.progressdialog.setTitle("FFH4X V101");
        this.progressdialog.setMessage("Injetando patcher, aguarde...");
        this.progressdialog.setMax(100);
        this.progressdialog.setProgress(0);
        this.progressdialog.setIndeterminate(false);
        this.progressdialog.setCancelable(false);
        this.progressdialog.setCanceledOnTouchOutside(false);
        this.progressdialog.setProgressStyle(1);
        this.progressdialog.show();
    }

    public void _Tvcanal() {
    }

    public void _TelaCheia() {
    }

    public class CustomWebClient extends WebChromeClient {
        protected FrameLayout frame;
        private View mCustomView;
        private WebChromeClient.CustomViewCallback mCustomViewCallback;
        private int mOriginalOrientation = 0;
        private int mOriginalSystemUiVisibility;

        public CustomWebClient() {
        }

        @Override // android.webkit.WebChromeClient
        public Bitmap getDefaultVideoPoster() {
            if (MainActivity.this == null) {
                return null;
            }
            return BitmapFactory.decodeResource(MainActivity.this.getApplicationContext().getResources(), 2130837573);
        }

        @Override // android.webkit.WebChromeClient
        public void onShowCustomView(View view, WebChromeClient.CustomViewCallback customViewCallback) {
            if (this.mCustomView != null) {
                onHideCustomView();
                return;
            }
            this.mCustomView = view;
            this.mOriginalSystemUiVisibility = MainActivity.this.getWindow().getDecorView().getSystemUiVisibility();
            MainActivity.this.setRequestedOrientation(this.mOriginalOrientation);
            this.mOriginalOrientation = 1;
            this.mCustomViewCallback = customViewCallback;
            ((FrameLayout) MainActivity.this.getWindow().getDecorView()).addView(this.mCustomView, new FrameLayout.LayoutParams(-1, -1));
            MainActivity.this.getWindow().getDecorView().setSystemUiVisibility(3846);
        }

        @Override // android.webkit.WebChromeClient
        public void onHideCustomView() {
            ((FrameLayout) MainActivity.this.getWindow().getDecorView()).removeView(this.mCustomView);
            this.mCustomView = null;
            MainActivity.this.getWindow().getDecorView().setSystemUiVisibility(this.mOriginalSystemUiVisibility);
            MainActivity.this.setRequestedOrientation(this.mOriginalOrientation);
            this.mOriginalOrientation = 0;
            this.mCustomViewCallback.onCustomViewHidden();
            this.mCustomViewCallback = null;
        }
    }

    public void _Dgdialvip() {
        int i;
        this.vipjato.setTitle(this.maplist.get(0).get("dgvipjato").toString());
        this.vipjato.setMessage(this.maplist.get(0).get("mgvipjato").toString());
        this.vipjato.setPositiveButton(this.maplist.get(0).get("okvipjato").toString(), new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.199
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i2) {
                MainActivity.this.language = Locale.getDefault().getDisplayLanguage();
                if (!MainActivity.this.language.equals("português")) {
                    if (!MainActivity.this.language.equals("English")) {
                        if (MainActivity.this.language.equals("Hindi")) {
                            SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "WE DON'T SELL IN YOUR COUNTRY YET! 🙁\n🇧🇷🇧🇷🇧🇷🇧🇷🇧🇷🇧🇷🇧🇷🇧🇷🇧🇷🇧🇷🇧🇷🇧🇷🇧🇷🇧🇷🇧🇷🇧🇷");
                            return;
                        } else {
                            SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "WE DON'T SELL IN YOUR COUNTRY YET! 🙁\n🇧🇷🇧🇷🇧🇷🇧🇷🇧🇷🇧🇷🇧🇷🇧🇷🇧🇷🇧🇷🇧🇷🇧🇷🇧🇷🇧🇷🇧🇷🇧🇷");
                            return;
                        }
                    }
                    SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "WE DON'T SELL IN YOUR COUNTRY YET! 🙁");
                    return;
                }
                try {
                    MainActivity.this.hat.setAction("android.intent.action.VIEW");
                    MainActivity.this.hat.setData(Uri.parse(((HashMap) MainActivity.this.maplist.get(0)).get("linkwhats").toString()));
                    MainActivity.this.startActivity(MainActivity.this.hat);
                } catch (Exception e) {
                    SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "SKD NÃO SUPORTÁVEL\nCOMPRE NO DIÁLOGO DO FFH4X!");
                }
            }
        });
        this.vipjato.setNegativeButton("Não", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.200
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i2) {
            }
        });
        this.vipjato.setCancelable(false);
        AlertDialog alertDialogCreate = this.vipjato.create();
        if (Build.VERSION.SDK_INT > 25) {
            i = 2038;
        } else {
            i = 2002;
        }
        alertDialogCreate.getWindow().setType(i);
        alertDialogCreate.show();
    }

    public void _ConcluaEtapas() {
        this.button4.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.201
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), ((HashMap) MainActivity.this.maplist.get(0)).get("ToastSite").toString());
                MainActivity.this.sed.setAction("android.intent.action.VIEW");
                MainActivity.this.sed.setData(Uri.parse(((HashMap) MainActivity.this.maplist.get(0)).get("LinkCodAcesso").toString()));
                MainActivity.this.startActivity(MainActivity.this.sed);
            }
        });
    }

    public void _UrlSite() {
        this.sed.setAction("android.intent.action.VIEW");
        this.sed.setData(Uri.parse(this.maplist.get(0).get("LinkCodAcesso").toString()));
        startActivity(this.sed);
    }

    public void _VerificarReward() {
        this.button4.setText("Verificando...");
        this.sed.setAction("android.intent.action.VIEW");
        this.sed.setData(Uri.parse(this.maplist.get(0).get("LinkCodAcesso").toString()));
        startActivity(this.sed);
        _ConcluaEtapas();
        this.segundos = new AnonymousClass202();
        this._timer.schedule(this.segundos, 10000L);
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$202, reason: invalid class name */
    class AnonymousClass202 extends TimerTask {
        AnonymousClass202() {
        }

        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$202$1, reason: invalid class name */
        class AnonymousClass1 implements Runnable {
            AnonymousClass1() {
            }

            @Override // java.lang.Runnable
            public void run() {
                MainActivity.this.progressbar3.setProgress(1);
                MainActivity.this.textview43.setText("Progresso: 1/10");
                MainActivity.this.button4.setText("COMPARTILHAR 1/10");
                MainActivity.this.button4.setOnClickListener(new ViewOnClickListenerC02221());
            }

            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$202$1$1, reason: invalid class name and collision with other inner class name */
            class ViewOnClickListenerC02221 implements View.OnClickListener {
                ViewOnClickListenerC02221() {
                }

                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    MainActivity.this.button4.setText("Verificando...");
                    MainActivity.this._UrlSite();
                    MainActivity.this._ConcluaEtapas();
                    MainActivity.this.segundos = new C02231();
                    MainActivity.this._timer.schedule(MainActivity.this.segundos, 10000L);
                }

                /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$202$1$1$1, reason: invalid class name and collision with other inner class name */
                class C02231 extends TimerTask {
                    C02231() {
                    }

                    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$202$1$1$1$1, reason: invalid class name and collision with other inner class name */
                    class RunnableC02241 implements Runnable {
                        RunnableC02241() {
                        }

                        @Override // java.lang.Runnable
                        public void run() {
                            MainActivity.this.progressbar3.setProgress(2);
                            MainActivity.this.textview43.setText("Progresso: 2/10");
                            MainActivity.this.button4.setText("COMPARTILHAR 2/10");
                            MainActivity.this.button4.setOnClickListener(new ViewOnClickListenerC02251());
                        }

                        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$202$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                        class ViewOnClickListenerC02251 implements View.OnClickListener {
                            ViewOnClickListenerC02251() {
                            }

                            @Override // android.view.View.OnClickListener
                            public void onClick(View view) {
                                MainActivity.this.button4.setText("Verificando...");
                                MainActivity.this._UrlSite();
                                MainActivity.this._ConcluaEtapas();
                                MainActivity.this.segundos = new C02261();
                                MainActivity.this._timer.schedule(MainActivity.this.segundos, 10000L);
                            }

                            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$202$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                            class C02261 extends TimerTask {
                                C02261() {
                                }

                                /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$202$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                class RunnableC02271 implements Runnable {
                                    RunnableC02271() {
                                    }

                                    @Override // java.lang.Runnable
                                    public void run() {
                                        MainActivity.this.progressbar3.setProgress(3);
                                        MainActivity.this.textview43.setText("Progresso: 3/10");
                                        MainActivity.this.button4.setText("COMPARTILHAR 3/10");
                                        MainActivity.this.button4.setOnClickListener(new ViewOnClickListenerC02281());
                                    }

                                    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$202$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                    class ViewOnClickListenerC02281 implements View.OnClickListener {
                                        ViewOnClickListenerC02281() {
                                        }

                                        @Override // android.view.View.OnClickListener
                                        public void onClick(View view) {
                                            MainActivity.this.button4.setText("Verificando...");
                                            MainActivity.this._UrlSite();
                                            MainActivity.this._ConcluaEtapas();
                                            MainActivity.this.segundos = new C02291();
                                            MainActivity.this._timer.schedule(MainActivity.this.segundos, 10000L);
                                        }

                                        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$202$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                        class C02291 extends TimerTask {
                                            C02291() {
                                            }

                                            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$202$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                            class RunnableC02301 implements Runnable {
                                                RunnableC02301() {
                                                }

                                                @Override // java.lang.Runnable
                                                public void run() {
                                                    MainActivity.this.progressbar3.setProgress(4);
                                                    MainActivity.this.textview43.setText("Progresso: 4/10");
                                                    MainActivity.this.button4.setText("COMPARTILHAR 4/10");
                                                    MainActivity.this.button4.setOnClickListener(new ViewOnClickListenerC02311());
                                                }

                                                /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$202$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                class ViewOnClickListenerC02311 implements View.OnClickListener {
                                                    ViewOnClickListenerC02311() {
                                                    }

                                                    @Override // android.view.View.OnClickListener
                                                    public void onClick(View view) {
                                                        MainActivity.this.button4.setText("Verificando...");
                                                        MainActivity.this._UrlSite();
                                                        MainActivity.this._ConcluaEtapas();
                                                        MainActivity.this.segundos = new C02321();
                                                        MainActivity.this._timer.schedule(MainActivity.this.segundos, 10000L);
                                                    }

                                                    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$202$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                    class C02321 extends TimerTask {
                                                        C02321() {
                                                        }

                                                        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$202$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                        class RunnableC02331 implements Runnable {
                                                            RunnableC02331() {
                                                            }

                                                            @Override // java.lang.Runnable
                                                            public void run() {
                                                                MainActivity.this.progressbar3.setProgress(5);
                                                                MainActivity.this.textview43.setText("Progresso: 5/10");
                                                                MainActivity.this.button4.setText("COMPARTILHAR 5/10");
                                                                MainActivity.this.button4.setOnClickListener(new ViewOnClickListenerC02341());
                                                            }

                                                            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$202$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                            class ViewOnClickListenerC02341 implements View.OnClickListener {
                                                                ViewOnClickListenerC02341() {
                                                                }

                                                                @Override // android.view.View.OnClickListener
                                                                public void onClick(View view) {
                                                                    MainActivity.this.button4.setText("Verificando...");
                                                                    MainActivity.this._UrlSite();
                                                                    MainActivity.this._ConcluaEtapas();
                                                                    MainActivity.this.segundos = new C02351();
                                                                    MainActivity.this._timer.schedule(MainActivity.this.segundos, 10000L);
                                                                }

                                                                /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$202$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                class C02351 extends TimerTask {
                                                                    C02351() {
                                                                    }

                                                                    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$202$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                    class RunnableC02361 implements Runnable {
                                                                        RunnableC02361() {
                                                                        }

                                                                        @Override // java.lang.Runnable
                                                                        public void run() {
                                                                            MainActivity.this.progressbar3.setProgress(6);
                                                                            MainActivity.this.textview43.setText("Progresso: 6/10");
                                                                            MainActivity.this.button4.setText("Completar 6/10");
                                                                            MainActivity.this.button4.setOnClickListener(new ViewOnClickListenerC02371());
                                                                        }

                                                                        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$202$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                        class ViewOnClickListenerC02371 implements View.OnClickListener {
                                                                            ViewOnClickListenerC02371() {
                                                                            }

                                                                            @Override // android.view.View.OnClickListener
                                                                            public void onClick(View view) {
                                                                                MainActivity.this.button4.setText("Verificando...");
                                                                                MainActivity.this._UrlSite();
                                                                                MainActivity.this._ConcluaEtapas();
                                                                                MainActivity.this.segundos = new C02381();
                                                                                MainActivity.this._timer.schedule(MainActivity.this.segundos, 10000L);
                                                                            }

                                                                            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$202$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                            class C02381 extends TimerTask {
                                                                                C02381() {
                                                                                }

                                                                                /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$202$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                                class RunnableC02391 implements Runnable {
                                                                                    RunnableC02391() {
                                                                                    }

                                                                                    @Override // java.lang.Runnable
                                                                                    public void run() {
                                                                                        MainActivity.this.progressbar3.setProgress(7);
                                                                                        MainActivity.this.textview43.setText("Progresso: 7/10");
                                                                                        MainActivity.this.button4.setText("COMPARTILHAR 7/10");
                                                                                        MainActivity.this.button4.setOnClickListener(new ViewOnClickListenerC02401());
                                                                                    }

                                                                                    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$202$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                                    class ViewOnClickListenerC02401 implements View.OnClickListener {
                                                                                        ViewOnClickListenerC02401() {
                                                                                        }

                                                                                        @Override // android.view.View.OnClickListener
                                                                                        public void onClick(View view) {
                                                                                            MainActivity.this.button4.setText("Verificando...");
                                                                                            MainActivity.this._UrlSite();
                                                                                            MainActivity.this._ConcluaEtapas();
                                                                                            MainActivity.this.segundos = new C02411();
                                                                                            MainActivity.this._timer.schedule(MainActivity.this.segundos, 10000L);
                                                                                        }

                                                                                        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$202$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                                        class C02411 extends TimerTask {
                                                                                            C02411() {
                                                                                            }

                                                                                            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$202$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                                            class RunnableC02421 implements Runnable {
                                                                                                RunnableC02421() {
                                                                                                }

                                                                                                @Override // java.lang.Runnable
                                                                                                public void run() {
                                                                                                    MainActivity.this.progressbar3.setProgress(8);
                                                                                                    MainActivity.this.textview43.setText("Progresso: 8/10");
                                                                                                    MainActivity.this.button4.setText("COMPARTILHAR 8/10");
                                                                                                    MainActivity.this.button4.setOnClickListener(new ViewOnClickListenerC02431());
                                                                                                }

                                                                                                /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$202$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                                                class ViewOnClickListenerC02431 implements View.OnClickListener {
                                                                                                    ViewOnClickListenerC02431() {
                                                                                                    }

                                                                                                    @Override // android.view.View.OnClickListener
                                                                                                    public void onClick(View view) {
                                                                                                        MainActivity.this.button4.setText("Verificando...");
                                                                                                        MainActivity.this._UrlSite();
                                                                                                        MainActivity.this._ConcluaEtapas();
                                                                                                        MainActivity.this.segundos = new C02441();
                                                                                                        MainActivity.this._timer.schedule(MainActivity.this.segundos, 10000L);
                                                                                                    }

                                                                                                    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$202$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                                                    class C02441 extends TimerTask {
                                                                                                        C02441() {
                                                                                                        }

                                                                                                        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$202$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                                                        class RunnableC02451 implements Runnable {
                                                                                                            RunnableC02451() {
                                                                                                            }

                                                                                                            @Override // java.lang.Runnable
                                                                                                            public void run() {
                                                                                                                MainActivity.this.progressbar3.setProgress(9);
                                                                                                                MainActivity.this.textview43.setText("Progresso: 9/10");
                                                                                                                MainActivity.this.button4.setText("COMPARTILHAR 9/10");
                                                                                                                MainActivity.this.button4.setOnClickListener(new ViewOnClickListenerC02461());
                                                                                                            }

                                                                                                            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$202$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                                                            class ViewOnClickListenerC02461 implements View.OnClickListener {
                                                                                                                ViewOnClickListenerC02461() {
                                                                                                                }

                                                                                                                @Override // android.view.View.OnClickListener
                                                                                                                public void onClick(View view) {
                                                                                                                    MainActivity.this.button4.setText("Verificando...");
                                                                                                                    MainActivity.this._UrlSite();
                                                                                                                    MainActivity.this._ConcluaEtapas();
                                                                                                                    MainActivity.this.segundos = new C02471();
                                                                                                                    MainActivity.this._timer.schedule(MainActivity.this.segundos, 10000L);
                                                                                                                }

                                                                                                                /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$202$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                                                                class C02471 extends TimerTask {
                                                                                                                    C02471() {
                                                                                                                    }

                                                                                                                    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$202$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                                                                    class RunnableC02481 implements Runnable {
                                                                                                                        RunnableC02481() {
                                                                                                                        }

                                                                                                                        @Override // java.lang.Runnable
                                                                                                                        public void run() {
                                                                                                                            MainActivity.this.progressbar3.setProgress(10);
                                                                                                                            MainActivity.this.textview43.setText("Progresso: completo, clique para ver.");
                                                                                                                            MainActivity.this.button4.setText("VER CÓDIGO VIP");
                                                                                                                            MainActivity.this.button4.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.202.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1
                                                                                                                                @Override // android.view.View.OnClickListener
                                                                                                                                public void onClick(View view) {
                                                                                                                                    MainActivity.this.button4.setText("CÓDIGO VIP ABERTO");
                                                                                                                                    SketchwareUtil.showMessage(MainActivity.this.getApplicationContext(), "Obrigado Por compartilhar!");
                                                                                                                                    MainActivity.this.linear26.setVisibility(8);
                                                                                                                                    MainActivity.this.textview24.setVisibility(8);
                                                                                                                                    MainActivity.this.textview43.setVisibility(8);
                                                                                                                                    MainActivity.this.progressbar3.setVisibility(8);
                                                                                                                                    MainActivity.this.button4.setVisibility(8);
                                                                                                                                    MainActivity.this.linear40.setVisibility(0);
                                                                                                                                    MainActivity.this.textview50.setVisibility(0);
                                                                                                                                    MainActivity.this.button11.setVisibility(0);
                                                                                                                                    MainActivity.this._ViewFadeIn(MainActivity.this.linear40, 500.0d);
                                                                                                                                    MainActivity.this._ViewFadeIn(MainActivity.this.textview50, 700.0d);
                                                                                                                                    MainActivity.this._ViewFadeIn(MainActivity.this.button11, 900.0d);
                                                                                                                                    MainActivity.this.button11.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.202.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1
                                                                                                                                        @Override // android.view.View.OnClickListener
                                                                                                                                        public void onClick(View view2) {
                                                                                                                                            MainActivity.this.vip.setTitle("Informações");
                                                                                                                                            MainActivity.this.vip.setMessage(((HashMap) MainActivity.this.maplist.get(0)).get("jatovipmod").toString());
                                                                                                                                            MainActivity.this.vip.setPositiveButton("OK", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.202.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1
                                                                                                                                                @Override // android.content.DialogInterface.OnClickListener
                                                                                                                                                public void onClick(DialogInterface dialogInterface, int i) {
                                                                                                                                                }
                                                                                                                                            });
                                                                                                                                            MainActivity.this.vip.create().show();
                                                                                                                                        }
                                                                                                                                    });
                                                                                                                                }
                                                                                                                            });
                                                                                                                        }
                                                                                                                    }

                                                                                                                    @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                    public void run() {
                                                                                                                        MainActivity.this.runOnUiThread(new RunnableC02481());
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }

                                                                                                        @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                        public void run() {
                                                                                                            MainActivity.this.runOnUiThread(new RunnableC02451());
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }

                                                                                            @Override // java.util.TimerTask, java.lang.Runnable
                                                                                            public void run() {
                                                                                                MainActivity.this.runOnUiThread(new RunnableC02421());
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }

                                                                                @Override // java.util.TimerTask, java.lang.Runnable
                                                                                public void run() {
                                                                                    MainActivity.this.runOnUiThread(new RunnableC02391());
                                                                                }
                                                                            }
                                                                        }
                                                                    }

                                                                    @Override // java.util.TimerTask, java.lang.Runnable
                                                                    public void run() {
                                                                        MainActivity.this.runOnUiThread(new RunnableC02361());
                                                                    }
                                                                }
                                                            }
                                                        }

                                                        @Override // java.util.TimerTask, java.lang.Runnable
                                                        public void run() {
                                                            MainActivity.this.runOnUiThread(new RunnableC02331());
                                                        }
                                                    }
                                                }
                                            }

                                            @Override // java.util.TimerTask, java.lang.Runnable
                                            public void run() {
                                                MainActivity.this.runOnUiThread(new RunnableC02301());
                                            }
                                        }
                                    }
                                }

                                @Override // java.util.TimerTask, java.lang.Runnable
                                public void run() {
                                    MainActivity.this.runOnUiThread(new RunnableC02271());
                                }
                            }
                        }
                    }

                    @Override // java.util.TimerTask, java.lang.Runnable
                    public void run() {
                        MainActivity.this.runOnUiThread(new RunnableC02241());
                    }
                }
            }
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            MainActivity.this.runOnUiThread(new AnonymousClass1());
        }
    }

    public void _BotaoDimaon() {
        this.linear_diamantes.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.203
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.sed.setAction("android.intent.action.VIEW");
                MainActivity.this.sed.setData(Uri.parse(((HashMap) MainActivity.this.maplist.get(0)).get("LinkDownloadDiamantes").toString()));
                MainActivity.this.startActivity(MainActivity.this.sed);
            }
        });
    }

    public void _Botaodimasoff() {
        this.linear_diamantes.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.204
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.dgescuro.setTitle(((HashMap) MainActivity.this.maplist.get(0)).get("dgtextdimas").toString());
                MainActivity.this.dgescuro.setMessage(((HashMap) MainActivity.this.maplist.get(0)).get("msgdimastext").toString());
                MainActivity.this.dgescuro.setPositiveButton("OK", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.204.1
                    @Override // android.content.DialogInterface.OnClickListener
                    public void onClick(DialogInterface dialogInterface, int i) {
                    }
                });
                MainActivity.this.dgescuro.create().show();
            }
        });
    }

    public void _Botaoliberardima() {
        if (this.maplist.get(0).get("LiberarAppDeDimas").toString().equals("sim")) {
            this.linear_diamantes.setVisibility(0);
            _BotaoDimaon();
        } else {
            this.linear_diamantes.setVisibility(0);
            _Botaodimasoff();
        }
    }

    /* JADX WARN: Type inference failed for: r0v0, types: [com.jatodoshackers.returnsffh4v151.MainActivity$205] */
    public void _Image(final String str, final View view) {
        new AsyncTask<Void, Void, Bitmap>() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.205
            /* JADX INFO: Access modifiers changed from: protected */
            @Override // android.os.AsyncTask
            public Bitmap doInBackground(Void... voidArr) {
                try {
                    HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(str).openConnection();
                    httpURLConnection.setDoInput(true);
                    httpURLConnection.connect();
                    return BitmapFactory.decodeStream(httpURLConnection.getInputStream());
                } catch (IOException e) {
                    e.printStackTrace();
                    return null;
                }
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // android.os.AsyncTask
            public void onPostExecute(Bitmap bitmap) {
                if (bitmap != null) {
                    view.setBackground(new BitmapDrawable(MainActivity.this.getResources(), bitmap));
                }
            }
        }.execute(new Void[0]);
    }

    public void _MtDown() {
    }

    public void _Install(String str) {
    }

    public void _Obbzip() {
    }

    public void _removeScollBar(View view) {
        view.setVerticalScrollBarEnabled(false);
        view.setHorizontalScrollBarEnabled(false);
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

    public void _TemaAtivo() {
    }

    public void _ONTextosON() {
        final TextView textView = (TextView) findViewById(R.id.textview61);
        textView.setTextColor(-1);
        textView.setTypeface(null, 1);
        final TextPaint paint = textView.getPaint();
        final float[] fArr = {0.0f};
        textView.post(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.206
            @Override // java.lang.Runnable
            public void run() {
                float[] fArr2 = fArr;
                fArr2[0] = fArr2[0] + 4.0f;
                if (fArr[0] > 300.0f) {
                    float[] fArr3 = fArr;
                    fArr3[0] = fArr3[0] - 300.0f;
                }
                Bitmap bitmapCreateBitmap = Bitmap.createBitmap(300, 80, Bitmap.Config.ARGB_8888);
                Canvas canvas = new Canvas(bitmapCreateBitmap);
                Paint paint2 = new Paint(1);
                paint2.setColor(SupportMenu.CATEGORY_MASK);
                Path path = new Path();
                path.moveTo(0.0f, 40.0f);
                for (int i = 0; i <= 300; i++) {
                    path.lineTo(i, (float) (40.0d + (40.0d * Math.sin((6.283185307179586d * ((double) (i + fArr[0]))) / 300.0d))));
                }
                path.lineTo(300.0f, 80.0f);
                path.lineTo(0.0f, 80.0f);
                path.close();
                canvas.drawPath(path, paint2);
                paint.setShader(new ComposeShader(new LinearGradient(0.0f, 0.0f, 0.0f, textView.getTextSize(), -1, -1, Shader.TileMode.CLAMP), new BitmapShader(bitmapCreateBitmap, Shader.TileMode.REPEAT, Shader.TileMode.CLAMP), PorterDuff.Mode.SRC_ATOP));
                textView.invalidate();
                textView.postDelayed(this, 30L);
            }
        });
    }

    public void _aplicarFundoSalvo() {
        int i = 0;
        int i2 = -1;
        try {
            i2 = this.fd.getInt("fundo_selecionado", -1);
        } catch (Exception e) {
        }
        if (i2 < 0 || i2 > 6) {
            if (!this.fd.getString("fundo1", "").equals("1")) {
                if (this.fd.getString("fundo2", "").equals(ExifInterface.GPS_MEASUREMENT_2D)) {
                    i = 1;
                } else if (this.fd.getString("fundo3", "").equals(ExifInterface.GPS_MEASUREMENT_3D)) {
                    i = 2;
                } else if (this.fd.getString("fundo4", "").equals("4")) {
                    i = 3;
                } else if (this.fd.getString("fundo5", "").equals("5")) {
                    i = 4;
                } else if (this.fd.getString("fundo6", "").equals("6")) {
                    i = 5;
                } else if (this.fd.getString("fundo7", "").equals("7")) {
                    i = 6;
                }
            }
            this.fd.edit().putInt("fundo_selecionado", i).remove("fundo1").remove("fundo2").remove("fundo3").remove("fundo4").remove("fundo5").remove("fundo6").remove("fundo7").apply();
        } else {
            i = i2;
        }
        int[] iArr = {R.drawable.novo, R.drawable.aviso_57, R.drawable.aviso_28, R.drawable.aviso_47, R.drawable.nnn, R.drawable.ttt, R.drawable.bgg};
        if (i >= 0 && i < iArr.length) {
            this.Linear.setBackgroundResource(iArr[i]);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void _abrirDialogoFundos() {
        int i;
        final float f = getResources().getDisplayMetrics().density;
        int color = Color.parseColor("#0E1220");
        final int color2 = Color.parseColor("#15192B");
        final int color3 = Color.parseColor("#21151D");
        final int color4 = Color.parseColor("#ED3D0A");
        final int color5 = Color.parseColor("#FF5A36");
        int color6 = Color.parseColor("#F5F7FF");
        final int color7 = Color.parseColor("#AAB2C8");
        final int color8 = Color.parseColor("#2A3047");
        int color9 = Color.parseColor("#5A6175");
        final int[] iArr = {R.drawable.novo, R.drawable.aviso_57, R.drawable.aviso_28, R.drawable.aviso_47, R.drawable.nnn, R.drawable.ttt, R.drawable.bgg};
        String[] strArr = {"Plano de fundo 1", "Plano de fundo 2", "Plano de fundo 3", "Plano de fundo 4", "Plano de fundo 5", "Plano de fundo 6", "Plano de fundo 7"};
        try {
            i = this.fd.getInt("fundo_selecionado", -1);
        } catch (Exception e) {
            i = -1;
        }
        if (i < 0 || i > 6) {
            if (this.fd.getString("fundo1", "").equals("1")) {
                i = 0;
            } else if (this.fd.getString("fundo2", "").equals(ExifInterface.GPS_MEASUREMENT_2D)) {
                i = 1;
            } else if (this.fd.getString("fundo3", "").equals(ExifInterface.GPS_MEASUREMENT_3D)) {
                i = 2;
            } else if (this.fd.getString("fundo4", "").equals("4")) {
                i = 3;
            } else if (this.fd.getString("fundo5", "").equals("5")) {
                i = 4;
            } else if (this.fd.getString("fundo6", "").equals("6")) {
                i = 5;
            } else if (this.fd.getString("fundo7", "").equals("7")) {
                i = 6;
            } else {
                i = 0;
            }
            this.fd.edit().putInt("fundo_selecionado", i).remove("fundo1").remove("fundo2").remove("fundo3").remove("fundo4").remove("fundo5").remove("fundo6").remove("fundo7").apply();
        }
        final int[] iArr2 = {i};
        final boolean[] zArr = new boolean[1];
        final boolean[] zArr2 = new boolean[1];
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(this).create();
        FrameLayout frameLayout = new FrameLayout(this);
        frameLayout.setPadding((int) (7.0f * f), (int) (7.0f * f), (int) (7.0f * f), (int) (7.0f * f));
        final LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setPadding((int) (14.0f * f), (int) (14.0f * f), (int) (14.0f * f), (int) (12.0f * f));
        linearLayout.setElevation(20.0f * f);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(color);
        gradientDrawable.setCornerRadius(22.0f * f);
        gradientDrawable.setStroke((int) (1.0f * f), color8);
        linearLayout.setBackground(gradientDrawable);
        frameLayout.addView(linearLayout, new FrameLayout.LayoutParams(-1, -1));
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        LinearLayout linearLayout3 = new LinearLayout(this);
        linearLayout3.setOrientation(1);
        ViewGroup.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
        TextView textView = new TextView(this);
        textView.setText("Planos de fundo");
        textView.setTextColor(color6);
        textView.setTextSize(19.0f);
        textView.setTypeface(Typeface.DEFAULT, 1);
        TextView textView2 = new TextView(this);
        textView2.setText("Escolha apenas um. Sua seleção ficará salva.");
        textView2.setTextColor(color7);
        textView2.setTextSize(12.0f);
        textView2.setPadding(0, (int) (4.0f * f), 0, 0);
        linearLayout3.addView(textView);
        linearLayout3.addView(textView2);
        linearLayout2.addView(linearLayout3, layoutParams);
        final TextView textView3 = new TextView(this);
        textView3.setText("×");
        textView3.setTextColor(color6);
        textView3.setTextSize(27.0f);
        textView3.setGravity(17);
        textView3.setClickable(true);
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setColor(Color.parseColor("#1C2133"));
        gradientDrawable2.setShape(1);
        textView3.setBackground(gradientDrawable2);
        linearLayout2.addView(textView3, new LinearLayout.LayoutParams((int) (38.0f * f), (int) (38.0f * f)));
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(-1, -2));
        View view = new View(this);
        GradientDrawable gradientDrawable3 = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{color4, color5});
        gradientDrawable3.setCornerRadius(10.0f * f);
        view.setBackground(gradientDrawable3);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams((int) (74.0f * f), (int) (4.0f * f));
        layoutParams2.topMargin = (int) (10.0f * f);
        layoutParams2.bottomMargin = (int) (10.0f * f);
        linearLayout.addView(view, layoutParams2);
        ScrollView scrollView = new ScrollView(this);
        scrollView.setFillViewport(false);
        scrollView.setVerticalScrollBarEnabled(true);
        scrollView.setScrollbarFadingEnabled(false);
        scrollView.setScrollBarStyle(0);
        scrollView.setOverScrollMode(1);
        scrollView.setFadingEdgeLength((int) (18.0f * f));
        scrollView.setVerticalFadingEdgeEnabled(true);
        LinearLayout linearLayout4 = new LinearLayout(this);
        linearLayout4.setOrientation(1);
        linearLayout4.setPadding(0, 0, 0, (int) (8.0f * f));
        scrollView.addView(linearLayout4, new FrameLayout.LayoutParams(-1, -2));
        linearLayout.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        final Switch[] switchArr = new Switch[iArr.length];
        final LinearLayout[] linearLayoutArr = new LinearLayout[iArr.length];
        final TextView[] textViewArr = new TextView[iArr.length];
        ColorStateList colorStateList = new ColorStateList(new int[][]{new int[]{android.R.attr.state_checked}, new int[0]}, new int[]{color4, color9});
        ColorStateList colorStateList2 = new ColorStateList(new int[][]{new int[]{android.R.attr.state_checked}, new int[0]}, new int[]{Color.parseColor("#80ED3D0A"), Color.parseColor("#454B60")});
        final int i2 = 0;
        while (i2 < iArr.length) {
            final LinearLayout linearLayout5 = new LinearLayout(this);
            linearLayout5.setOrientation(0);
            linearLayout5.setGravity(16);
            linearLayout5.setPadding((int) (8.0f * f), (int) (8.0f * f), (int) (8.0f * f), (int) (8.0f * f));
            linearLayout5.setClickable(true);
            linearLayout5.setFocusable(true);
            linearLayout5.setElevation(4.0f * f);
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams3.bottomMargin = (int) (7.0f * f);
            GradientDrawable gradientDrawable4 = new GradientDrawable();
            gradientDrawable4.setCornerRadius(16.0f * f);
            if (i2 == iArr2[0]) {
                gradientDrawable4.setColor(color3);
                gradientDrawable4.setStroke((int) (2.0f * f), color4);
            } else {
                gradientDrawable4.setColor(color2);
                gradientDrawable4.setStroke((int) (1.0f * f), color8);
            }
            linearLayout5.setBackground(gradientDrawable4);
            ImageView imageView = new ImageView(this);
            imageView.setImageResource(iArr[i2]);
            imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
            imageView.setClipToOutline(true);
            imageView.setOutlineProvider(ViewOutlineProvider.BACKGROUND);
            GradientDrawable gradientDrawable5 = new GradientDrawable();
            gradientDrawable5.setColor(Color.parseColor("#22283B"));
            gradientDrawable5.setCornerRadius(12.0f * f);
            gradientDrawable5.setStroke((int) (1.0f * f), color8);
            imageView.setBackground(gradientDrawable5);
            LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams((int) (56.0f * f), (int) (56.0f * f));
            layoutParams4.rightMargin = (int) (10.0f * f);
            linearLayout5.addView(imageView, layoutParams4);
            LinearLayout linearLayout6 = new LinearLayout(this);
            linearLayout6.setOrientation(1);
            linearLayout6.setGravity(16);
            ViewGroup.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(0, -2, 1.0f);
            TextView textView4 = new TextView(this);
            textView4.setText(strArr[i2]);
            textView4.setTextColor(color6);
            textView4.setTextSize(14.0f);
            textView4.setTypeface(Typeface.DEFAULT, 1);
            TextView textView5 = new TextView(this);
            textView5.setText(i2 == iArr2[0] ? "Selecionado" : "Toque para selecionar");
            textView5.setTextColor(i2 == iArr2[0] ? color5 : color7);
            textView5.setTextSize(11.0f);
            textView5.setPadding(0, (int) (5.0f * f), 0, 0);
            linearLayout6.addView(textView4);
            linearLayout6.addView(textView5);
            linearLayout5.addView(linearLayout6, layoutParams5);
            Switch r29 = new Switch(this);
            r29.setShowText(false);
            r29.setThumbTintList(colorStateList);
            r29.setTrackTintList(colorStateList2);
            r29.setChecked(i2 == iArr2[0]);
            LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(-2, -2);
            layoutParams6.leftMargin = (int) (5.0f * f);
            r29.setScaleX(0.88f);
            r29.setScaleY(0.88f);
            linearLayout5.addView(r29, layoutParams6);
            switchArr[i2] = r29;
            linearLayoutArr[i2] = linearLayout5;
            textViewArr[i2] = textView5;
            linearLayout4.addView(linearLayout5, layoutParams3);
            linearLayout5.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.207
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    ViewPropertyAnimator duration = linearLayout5.animate().scaleX(0.98f).scaleY(0.98f).setDuration(70L);
                    final LinearLayout linearLayout7 = linearLayout5;
                    duration.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.207.1
                        @Override // java.lang.Runnable
                        public void run() {
                            linearLayout7.animate().scaleX(1.0f).scaleY(1.0f).setDuration(90L).start();
                        }
                    }).start();
                    if (!switchArr[i2].isChecked()) {
                        switchArr[i2].setChecked(true);
                    }
                }
            });
            r29.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.208
                @Override // android.widget.CompoundButton.OnCheckedChangeListener
                public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                    if (!zArr[0]) {
                        if (z) {
                            zArr[0] = true;
                            iArr2[0] = i2;
                            int i3 = 0;
                            while (i3 < switchArr.length) {
                                switchArr[i3].setChecked(i3 == i2);
                                GradientDrawable gradientDrawable6 = new GradientDrawable();
                                gradientDrawable6.setCornerRadius(16.0f * f);
                                if (i3 == i2) {
                                    gradientDrawable6.setColor(color3);
                                    gradientDrawable6.setStroke((int) (2.0f * f), color4);
                                    textViewArr[i3].setText("Selecionado");
                                    textViewArr[i3].setTextColor(color5);
                                } else {
                                    gradientDrawable6.setColor(color2);
                                    gradientDrawable6.setStroke((int) (1.0f * f), color8);
                                    textViewArr[i3].setText("Toque para selecionar");
                                    textViewArr[i3].setTextColor(color7);
                                }
                                linearLayoutArr[i3].setBackground(gradientDrawable6);
                                i3++;
                            }
                            zArr[0] = false;
                            MainActivity.this.Linear.setBackgroundResource(iArr[i2]);
                            MainActivity.this.fd.edit().putInt("fundo_selecionado", i2).remove("fundo1").remove("fundo2").remove("fundo3").remove("fundo4").remove("fundo5").remove("fundo6").remove("fundo7").apply();
                            return;
                        }
                        if (iArr2[0] == i2) {
                            zArr[0] = true;
                            switchArr[i2].setChecked(true);
                            zArr[0] = false;
                        }
                    }
                }
            });
            i2++;
        }
        LinearLayout linearLayout7 = new LinearLayout(this);
        linearLayout7.setOrientation(0);
        linearLayout7.setGravity(16);
        linearLayout7.setPadding(0, (int) (8.0f * f), 0, 0);
        TextView textView6 = new TextView(this);
        textView6.setText("FECHAR");
        textView6.setTextColor(color7);
        textView6.setTextSize(13.0f);
        textView6.setGravity(17);
        textView6.setTypeface(Typeface.DEFAULT, 1);
        textView6.setClickable(true);
        GradientDrawable gradientDrawable6 = new GradientDrawable();
        gradientDrawable6.setColor(Color.parseColor("#191E30"));
        gradientDrawable6.setCornerRadius(14.0f * f);
        gradientDrawable6.setStroke((int) (1.0f * f), color8);
        textView6.setBackground(gradientDrawable6);
        LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(0, (int) (46.0f * f), 0.36f);
        layoutParams7.rightMargin = (int) (10.0f * f);
        linearLayout7.addView(textView6, layoutParams7);
        TextView textView7 = new TextView(this);
        textView7.setText("APLICAR NO CELULAR");
        textView7.setTextColor(-1);
        textView7.setTextSize(12.0f);
        textView7.setGravity(17);
        textView7.setTypeface(Typeface.DEFAULT, 1);
        textView7.setClickable(true);
        textView7.setElevation(5.0f * f);
        GradientDrawable gradientDrawable7 = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{color4, color5});
        gradientDrawable7.setCornerRadius(14.0f * f);
        textView7.setBackground(gradientDrawable7);
        linearLayout7.addView(textView7, new LinearLayout.LayoutParams(0, (int) (46.0f * f), 0.64f));
        linearLayout.addView(linearLayout7, new LinearLayout.LayoutParams(-1, -2));
        FrameLayout frameLayout2 = new FrameLayout(this);
        frameLayout2.setVisibility(8);
        frameLayout2.setClickable(true);
        frameLayout2.setFocusable(true);
        frameLayout2.setBackgroundColor(Color.parseColor("#C7000000"));
        LinearLayout linearLayout8 = new LinearLayout(this);
        linearLayout8.setOrientation(1);
        linearLayout8.setGravity(17);
        linearLayout8.setPadding((int) (22.0f * f), (int) (22.0f * f), (int) (22.0f * f), (int) (20.0f * f));
        linearLayout8.setElevation(28.0f * f);
        GradientDrawable gradientDrawable8 = new GradientDrawable();
        gradientDrawable8.setColor(Color.parseColor("#161B2C"));
        gradientDrawable8.setCornerRadius(24.0f * f);
        gradientDrawable8.setStroke((int) (1.0f * f), color4);
        linearLayout8.setBackground(gradientDrawable8);
        ProgressBar progressBar = new ProgressBar(this);
        try {
            progressBar.getIndeterminateDrawable().setColorFilter(color4, PorterDuff.Mode.SRC_IN);
        } catch (Exception e2) {
        }
        linearLayout8.addView(progressBar, new LinearLayout.LayoutParams((int) (54.0f * f), (int) (54.0f * f)));
        TextView textView8 = new TextView(this);
        textView8.setVisibility(8);
        textView8.setText("✓");
        textView8.setTextColor(color5);
        textView8.setTextSize(44.0f);
        textView8.setGravity(17);
        textView8.setTypeface(Typeface.DEFAULT, 1);
        linearLayout8.addView(textView8, new LinearLayout.LayoutParams((int) (58.0f * f), (int) (58.0f * f)));
        TextView textView9 = new TextView(this);
        textView9.setText("Aplicando plano de fundo...");
        textView9.setTextColor(color6);
        textView9.setTextSize(16.0f);
        textView9.setGravity(17);
        textView9.setTypeface(Typeface.DEFAULT, 1);
        textView9.setPadding(0, (int) (12.0f * f), 0, 0);
        linearLayout8.addView(textView9, new LinearLayout.LayoutParams(-1, -2));
        TextView textView10 = new TextView(this);
        textView10.setText("Não feche esta tela. Isso pode levar alguns segundos.");
        textView10.setTextColor(color7);
        textView10.setTextSize(11.0f);
        textView10.setGravity(17);
        textView10.setPadding(0, (int) (7.0f * f), 0, 0);
        linearLayout8.addView(textView10, new LinearLayout.LayoutParams(-1, -2));
        FrameLayout.LayoutParams layoutParams8 = new FrameLayout.LayoutParams(-1, -2);
        layoutParams8.gravity = 17;
        layoutParams8.leftMargin = (int) (20.0f * f);
        layoutParams8.rightMargin = (int) (20.0f * f);
        frameLayout2.addView(linearLayout8, layoutParams8);
        frameLayout.addView(frameLayout2, new FrameLayout.LayoutParams(-1, -1));
        ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(linearLayout8, "scaleX", 1.0f, 1.025f, 1.0f);
        objectAnimatorOfFloat.setDuration(900L);
        objectAnimatorOfFloat.setRepeatCount(-1);
        objectAnimatorOfFloat.setInterpolator(new AccelerateDecelerateInterpolator());
        ObjectAnimator objectAnimatorOfFloat2 = ObjectAnimator.ofFloat(linearLayout8, "scaleY", 1.0f, 1.025f, 1.0f);
        objectAnimatorOfFloat2.setDuration(900L);
        objectAnimatorOfFloat2.setRepeatCount(-1);
        objectAnimatorOfFloat2.setInterpolator(new AccelerateDecelerateInterpolator());
        textView3.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.209
            @Override // android.view.View.OnClickListener
            public void onClick(View view2) {
                if (!zArr2[0]) {
                    ViewPropertyAnimator duration = linearLayout.animate().alpha(0.0f).scaleX(0.94f).scaleY(0.94f).translationY(18.0f * f).setDuration(180L);
                    final AlertDialog alertDialog = alertDialogCreate;
                    duration.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.209.1
                        @Override // java.lang.Runnable
                        public void run() {
                            alertDialog.dismiss();
                        }
                    }).start();
                }
            }
        });
        textView6.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.210
            @Override // android.view.View.OnClickListener
            public void onClick(View view2) {
                textView3.performClick();
            }
        });
        textView7.setOnClickListener(new AnonymousClass211(zArr2, iArr, iArr2, strArr, textView7, textView6, textView3, alertDialogCreate, progressBar, textView8, textView9, color6, textView10, frameLayout2, linearLayout8, f, objectAnimatorOfFloat, objectAnimatorOfFloat2, color5));
        alertDialogCreate.setView(frameLayout);
        alertDialogCreate.setCancelable(true);
        alertDialogCreate.setCanceledOnTouchOutside(true);
        alertDialogCreate.show();
        if (alertDialogCreate.getWindow() != null) {
            Window window = alertDialogCreate.getWindow();
            window.setBackgroundDrawable(new ColorDrawable(0));
            window.addFlags(2);
            WindowManager.LayoutParams attributes = window.getAttributes();
            attributes.dimAmount = 0.78f;
            window.setAttributes(attributes);
            int i3 = getResources().getDisplayMetrics().widthPixels;
            int i4 = getResources().getDisplayMetrics().heightPixels;
            int iMin = Math.min((int) (i3 * 0.92f), (int) (560.0f * f));
            int iMin2 = Math.min((int) (i4 * 0.68f), (int) (540.0f * f));
            window.setGravity(17);
            window.setLayout(iMin, iMin2);
        }
        frameLayout.setAlpha(0.0f);
        linearLayout.setAlpha(0.0f);
        linearLayout.setScaleX(0.84f);
        linearLayout.setScaleY(0.84f);
        linearLayout.setTranslationY(46.0f * f);
        view.setScaleX(0.0f);
        view.setPivotX(0.0f);
        frameLayout.animate().alpha(1.0f).setDuration(180L).start();
        linearLayout.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).translationY(0.0f).setDuration(430L).setInterpolator(new OvershootInterpolator(0.72f)).start();
        view.animate().scaleX(1.0f).setStartDelay(210L).setDuration(430L).setInterpolator(new DecelerateInterpolator()).start();
        for (int i5 = 0; i5 < linearLayoutArr.length; i5++) {
            LinearLayout linearLayout9 = linearLayoutArr[i5];
            linearLayout9.setAlpha(0.0f);
            linearLayout9.setTranslationX(24.0f * f);
            linearLayout9.setScaleX(0.97f);
            linearLayout9.setScaleY(0.97f);
            linearLayout9.animate().alpha(1.0f).translationX(0.0f).scaleX(1.0f).scaleY(1.0f).setStartDelay((i5 * 48) + 130).setDuration(310L).setInterpolator(new DecelerateInterpolator()).start();
        }
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$211, reason: invalid class name */
    class AnonymousClass211 implements View.OnClickListener {
        private final /* synthetic */ boolean[] val$aplicandoPapelParede;
        private final /* synthetic */ FrameLayout val$areaCarregamento;
        private final /* synthetic */ TextView val$botaoAplicar;
        private final /* synthetic */ TextView val$botaoFechar;
        private final /* synthetic */ TextView val$botaoFecharTopo;
        private final /* synthetic */ LinearLayout val$cardCarregamento;
        private final /* synthetic */ int val$corTexto;
        private final /* synthetic */ int val$corVermelhaClara;
        private final /* synthetic */ float val$densidade;
        private final /* synthetic */ TextView val$detalheCarregamento;
        private final /* synthetic */ AlertDialog val$dialogoFundos;
        private final /* synthetic */ TextView val$iconeResultado;
        private final /* synthetic */ int[] val$imagensFundos;
        private final /* synthetic */ String[] val$nomesFundos;
        private final /* synthetic */ ProgressBar val$progressoAplicacao;
        private final /* synthetic */ ObjectAnimator val$pulsoCarregamentoX;
        private final /* synthetic */ ObjectAnimator val$pulsoCarregamentoY;
        private final /* synthetic */ int[] val$selecionado;
        private final /* synthetic */ TextView val$textoCarregamento;

        AnonymousClass211(boolean[] zArr, int[] iArr, int[] iArr2, String[] strArr, TextView textView, TextView textView2, TextView textView3, AlertDialog alertDialog, ProgressBar progressBar, TextView textView4, TextView textView5, int i, TextView textView6, FrameLayout frameLayout, LinearLayout linearLayout, float f, ObjectAnimator objectAnimator, ObjectAnimator objectAnimator2, int i2) {
            this.val$aplicandoPapelParede = zArr;
            this.val$imagensFundos = iArr;
            this.val$selecionado = iArr2;
            this.val$nomesFundos = strArr;
            this.val$botaoAplicar = textView;
            this.val$botaoFechar = textView2;
            this.val$botaoFecharTopo = textView3;
            this.val$dialogoFundos = alertDialog;
            this.val$progressoAplicacao = progressBar;
            this.val$iconeResultado = textView4;
            this.val$textoCarregamento = textView5;
            this.val$corTexto = i;
            this.val$detalheCarregamento = textView6;
            this.val$areaCarregamento = frameLayout;
            this.val$cardCarregamento = linearLayout;
            this.val$densidade = f;
            this.val$pulsoCarregamentoX = objectAnimator;
            this.val$pulsoCarregamentoY = objectAnimator2;
            this.val$corVermelhaClara = i2;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            String[] strArr;
            int[] iArr;
            if (!this.val$aplicandoPapelParede[0]) {
                int i = this.val$imagensFundos[this.val$selecionado[0]];
                String str = this.val$nomesFundos[this.val$selecionado[0]];
                if (Build.VERSION.SDK_INT >= 24) {
                    strArr = new String[]{"Tela inicial", "Tela de bloqueio", "Tela inicial e bloqueio"};
                    iArr = new int[]{1, 2, 3};
                } else {
                    strArr = new String[]{"Tela inicial"};
                    iArr = new int[]{1};
                }
                final int[] iArr2 = new int[1];
                AlertDialog alertDialogCreate = new AlertDialog.Builder(MainActivity.this).setTitle("Onde deseja adicionar?").setSingleChoiceItems(strArr, 0, new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.211.1
                    @Override // android.content.DialogInterface.OnClickListener
                    public void onClick(DialogInterface dialogInterface, int i2) {
                        iArr2[0] = i2;
                    }
                }).setNegativeButton("CANCELAR", (DialogInterface.OnClickListener) null).setPositiveButton("CONTINUAR", new AnonymousClass2(iArr, iArr2, strArr, str, this.val$aplicandoPapelParede, this.val$botaoAplicar, this.val$botaoFechar, this.val$botaoFecharTopo, this.val$dialogoFundos, this.val$progressoAplicacao, this.val$iconeResultado, this.val$textoCarregamento, this.val$corTexto, this.val$detalheCarregamento, this.val$areaCarregamento, this.val$cardCarregamento, this.val$densidade, this.val$pulsoCarregamentoX, this.val$pulsoCarregamentoY, i, this.val$corVermelhaClara)).create();
                alertDialogCreate.setCanceledOnTouchOutside(true);
                alertDialogCreate.show();
            }
        }

        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$211$2, reason: invalid class name */
        class AnonymousClass2 implements DialogInterface.OnClickListener {
            private final /* synthetic */ boolean[] val$aplicandoPapelParede;
            private final /* synthetic */ FrameLayout val$areaCarregamento;
            private final /* synthetic */ TextView val$botaoAplicar;
            private final /* synthetic */ TextView val$botaoFechar;
            private final /* synthetic */ TextView val$botaoFecharTopo;
            private final /* synthetic */ LinearLayout val$cardCarregamento;
            private final /* synthetic */ int val$corTexto;
            private final /* synthetic */ int val$corVermelhaClara;
            private final /* synthetic */ float val$densidade;
            private final /* synthetic */ TextView val$detalheCarregamento;
            private final /* synthetic */ AlertDialog val$dialogoFundos;
            private final /* synthetic */ TextView val$iconeResultado;
            private final /* synthetic */ int val$imagemParaAplicar;
            private final /* synthetic */ String val$nomeImagemParaAplicar;
            private final /* synthetic */ int[] val$opcaoMarcada;
            private final /* synthetic */ String[] val$opcoesDestino;
            private final /* synthetic */ ProgressBar val$progressoAplicacao;
            private final /* synthetic */ ObjectAnimator val$pulsoCarregamentoX;
            private final /* synthetic */ ObjectAnimator val$pulsoCarregamentoY;
            private final /* synthetic */ TextView val$textoCarregamento;
            private final /* synthetic */ int[] val$valoresDestino;

            AnonymousClass2(int[] iArr, int[] iArr2, String[] strArr, String str, boolean[] zArr, TextView textView, TextView textView2, TextView textView3, AlertDialog alertDialog, ProgressBar progressBar, TextView textView4, TextView textView5, int i, TextView textView6, FrameLayout frameLayout, LinearLayout linearLayout, float f, ObjectAnimator objectAnimator, ObjectAnimator objectAnimator2, int i2, int i3) {
                this.val$valoresDestino = iArr;
                this.val$opcaoMarcada = iArr2;
                this.val$opcoesDestino = strArr;
                this.val$nomeImagemParaAplicar = str;
                this.val$aplicandoPapelParede = zArr;
                this.val$botaoAplicar = textView;
                this.val$botaoFechar = textView2;
                this.val$botaoFecharTopo = textView3;
                this.val$dialogoFundos = alertDialog;
                this.val$progressoAplicacao = progressBar;
                this.val$iconeResultado = textView4;
                this.val$textoCarregamento = textView5;
                this.val$corTexto = i;
                this.val$detalheCarregamento = textView6;
                this.val$areaCarregamento = frameLayout;
                this.val$cardCarregamento = linearLayout;
                this.val$densidade = f;
                this.val$pulsoCarregamentoX = objectAnimator;
                this.val$pulsoCarregamentoY = objectAnimator2;
                this.val$imagemParaAplicar = i2;
                this.val$corVermelhaClara = i3;
            }

            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                int i2 = this.val$valoresDestino[this.val$opcaoMarcada[0]];
                String str = this.val$opcoesDestino[this.val$opcaoMarcada[0]];
                new AlertDialog.Builder(MainActivity.this).setTitle("Confirmar alteração").setMessage("Plano selecionado: " + this.val$nomeImagemParaAplicar + "\n\nDestino: " + str + "\n\nAo tocar em CONFIRMAR, o plano de fundo será aplicado sem fechar ou reiniciar o aplicativo.").setNegativeButton("VOLTAR", (DialogInterface.OnClickListener) null).setPositiveButton("CONFIRMAR", new AnonymousClass1(this.val$aplicandoPapelParede, this.val$botaoAplicar, this.val$botaoFechar, this.val$botaoFecharTopo, this.val$dialogoFundos, this.val$progressoAplicacao, this.val$iconeResultado, this.val$textoCarregamento, this.val$corTexto, this.val$detalheCarregamento, str, this.val$areaCarregamento, this.val$cardCarregamento, this.val$densidade, this.val$pulsoCarregamentoX, this.val$pulsoCarregamentoY, this.val$imagemParaAplicar, i2, this.val$corVermelhaClara)).show();
            }

            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$211$2$1, reason: invalid class name */
            class AnonymousClass1 implements DialogInterface.OnClickListener {
                private final /* synthetic */ boolean[] val$aplicandoPapelParede;
                private final /* synthetic */ FrameLayout val$areaCarregamento;
                private final /* synthetic */ TextView val$botaoAplicar;
                private final /* synthetic */ TextView val$botaoFechar;
                private final /* synthetic */ TextView val$botaoFecharTopo;
                private final /* synthetic */ LinearLayout val$cardCarregamento;
                private final /* synthetic */ int val$corTexto;
                private final /* synthetic */ int val$corVermelhaClara;
                private final /* synthetic */ float val$densidade;
                private final /* synthetic */ int val$destinoAplicacao;
                private final /* synthetic */ TextView val$detalheCarregamento;
                private final /* synthetic */ AlertDialog val$dialogoFundos;
                private final /* synthetic */ TextView val$iconeResultado;
                private final /* synthetic */ int val$imagemParaAplicar;
                private final /* synthetic */ ProgressBar val$progressoAplicacao;
                private final /* synthetic */ ObjectAnimator val$pulsoCarregamentoX;
                private final /* synthetic */ ObjectAnimator val$pulsoCarregamentoY;
                private final /* synthetic */ TextView val$textoCarregamento;
                private final /* synthetic */ String val$textoDestino;

                AnonymousClass1(boolean[] zArr, TextView textView, TextView textView2, TextView textView3, AlertDialog alertDialog, ProgressBar progressBar, TextView textView4, TextView textView5, int i, TextView textView6, String str, FrameLayout frameLayout, LinearLayout linearLayout, float f, ObjectAnimator objectAnimator, ObjectAnimator objectAnimator2, int i2, int i3, int i4) {
                    this.val$aplicandoPapelParede = zArr;
                    this.val$botaoAplicar = textView;
                    this.val$botaoFechar = textView2;
                    this.val$botaoFecharTopo = textView3;
                    this.val$dialogoFundos = alertDialog;
                    this.val$progressoAplicacao = progressBar;
                    this.val$iconeResultado = textView4;
                    this.val$textoCarregamento = textView5;
                    this.val$corTexto = i;
                    this.val$detalheCarregamento = textView6;
                    this.val$textoDestino = str;
                    this.val$areaCarregamento = frameLayout;
                    this.val$cardCarregamento = linearLayout;
                    this.val$densidade = f;
                    this.val$pulsoCarregamentoX = objectAnimator;
                    this.val$pulsoCarregamentoY = objectAnimator2;
                    this.val$imagemParaAplicar = i2;
                    this.val$destinoAplicacao = i3;
                    this.val$corVermelhaClara = i4;
                }

                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i) {
                    if (!this.val$aplicandoPapelParede[0]) {
                        try {
                            WallpaperManager wallpaperManager = WallpaperManager.getInstance(MainActivity.this.getApplicationContext());
                            if (Build.VERSION.SDK_INT >= 23 && !wallpaperManager.isWallpaperSupported()) {
                                new AlertDialog.Builder(MainActivity.this).setTitle("Não disponível").setMessage("Este aparelho não permite que aplicativos alterem o plano de fundo.").setPositiveButton("OK", (DialogInterface.OnClickListener) null).show();
                            } else {
                                if (Build.VERSION.SDK_INT >= 24 && !wallpaperManager.isSetWallpaperAllowed()) {
                                    new AlertDialog.Builder(MainActivity.this).setTitle("Não permitido").setMessage("O sistema ou o administrador deste aparelho bloqueou a alteração do plano de fundo.").setPositiveButton("OK", (DialogInterface.OnClickListener) null).show();
                                }
                                this.val$aplicandoPapelParede[0] = true;
                                this.val$botaoAplicar.setEnabled(false);
                                this.val$botaoAplicar.setAlpha(0.72f);
                                this.val$botaoAplicar.setText("APLICANDO...");
                                this.val$botaoFechar.setEnabled(false);
                                this.val$botaoFecharTopo.setEnabled(false);
                                this.val$dialogoFundos.setCancelable(false);
                                try {
                                    MainActivity.this.getWindow().addFlags(128);
                                } catch (Exception e) {
                                }
                                this.val$progressoAplicacao.setVisibility(0);
                                this.val$iconeResultado.setVisibility(8);
                                this.val$textoCarregamento.setText("Aplicando plano de fundo...");
                                this.val$textoCarregamento.setTextColor(this.val$corTexto);
                                this.val$detalheCarregamento.setText("Aplicando em: " + this.val$textoDestino);
                                this.val$areaCarregamento.clearAnimation();
                                this.val$areaCarregamento.setAlpha(0.0f);
                                this.val$areaCarregamento.setVisibility(0);
                                this.val$cardCarregamento.setAlpha(0.0f);
                                this.val$cardCarregamento.setScaleX(0.84f);
                                this.val$cardCarregamento.setScaleY(0.84f);
                                this.val$cardCarregamento.setTranslationY(22.0f * this.val$densidade);
                                this.val$areaCarregamento.animate().alpha(1.0f).setDuration(180L).start();
                                this.val$cardCarregamento.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).translationY(0.0f).setDuration(320L).setInterpolator(new OvershootInterpolator(0.85f)).start();
                                this.val$pulsoCarregamentoX.start();
                                this.val$pulsoCarregamentoY.start();
                                new Thread(new RunnableC02521(this.val$imagemParaAplicar, this.val$destinoAplicacao, this.val$pulsoCarregamentoX, this.val$pulsoCarregamentoY, this.val$cardCarregamento, this.val$dialogoFundos, this.val$progressoAplicacao, this.val$iconeResultado, this.val$corVermelhaClara, this.val$textoCarregamento, this.val$corTexto, this.val$detalheCarregamento, this.val$aplicandoPapelParede, this.val$areaCarregamento, this.val$botaoAplicar, this.val$botaoFechar, this.val$botaoFecharTopo)).start();
                            }
                        } catch (Exception e2) {
                        }
                    }
                }

                /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$211$2$1$1, reason: invalid class name and collision with other inner class name */
                class RunnableC02521 implements Runnable {
                    private final /* synthetic */ boolean[] val$aplicandoPapelParede;
                    private final /* synthetic */ FrameLayout val$areaCarregamento;
                    private final /* synthetic */ TextView val$botaoAplicar;
                    private final /* synthetic */ TextView val$botaoFechar;
                    private final /* synthetic */ TextView val$botaoFecharTopo;
                    private final /* synthetic */ LinearLayout val$cardCarregamento;
                    private final /* synthetic */ int val$corTexto;
                    private final /* synthetic */ int val$corVermelhaClara;
                    private final /* synthetic */ int val$destinoAplicacao;
                    private final /* synthetic */ TextView val$detalheCarregamento;
                    private final /* synthetic */ AlertDialog val$dialogoFundos;
                    private final /* synthetic */ TextView val$iconeResultado;
                    private final /* synthetic */ int val$imagemParaAplicar;
                    private final /* synthetic */ ProgressBar val$progressoAplicacao;
                    private final /* synthetic */ ObjectAnimator val$pulsoCarregamentoX;
                    private final /* synthetic */ ObjectAnimator val$pulsoCarregamentoY;
                    private final /* synthetic */ TextView val$textoCarregamento;

                    RunnableC02521(int i, int i2, ObjectAnimator objectAnimator, ObjectAnimator objectAnimator2, LinearLayout linearLayout, AlertDialog alertDialog, ProgressBar progressBar, TextView textView, int i3, TextView textView2, int i4, TextView textView3, boolean[] zArr, FrameLayout frameLayout, TextView textView4, TextView textView5, TextView textView6) {
                        this.val$imagemParaAplicar = i;
                        this.val$destinoAplicacao = i2;
                        this.val$pulsoCarregamentoX = objectAnimator;
                        this.val$pulsoCarregamentoY = objectAnimator2;
                        this.val$cardCarregamento = linearLayout;
                        this.val$dialogoFundos = alertDialog;
                        this.val$progressoAplicacao = progressBar;
                        this.val$iconeResultado = textView;
                        this.val$corVermelhaClara = i3;
                        this.val$textoCarregamento = textView2;
                        this.val$corTexto = i4;
                        this.val$detalheCarregamento = textView3;
                        this.val$aplicandoPapelParede = zArr;
                        this.val$areaCarregamento = frameLayout;
                        this.val$botaoAplicar = textView4;
                        this.val$botaoFechar = textView5;
                        this.val$botaoFecharTopo = textView6;
                    }

                    @Override // java.lang.Runnable
                    public void run() {
                        final boolean z = false;
                        final String str = "Não foi possível aplicar neste aparelho.";
                        try {
                            WallpaperManager wallpaperManager = WallpaperManager.getInstance(MainActivity.this.getApplicationContext());
                            if (Build.VERSION.SDK_INT >= 24) {
                                wallpaperManager.setResource(this.val$imagemParaAplicar, this.val$destinoAplicacao);
                            } else {
                                wallpaperManager.setResource(this.val$imagemParaAplicar);
                            }
                            z = true;
                        } catch (SecurityException e) {
                            str = "O sistema não permitiu alterar o plano de fundo.";
                        } catch (Exception e2) {
                            str = "Não foi possível aplicar neste aparelho.";
                        } catch (OutOfMemoryError e3) {
                            str = "A imagem é pesada demais para este aparelho.";
                        }
                        MainActivity mainActivity = MainActivity.this;
                        final ObjectAnimator objectAnimator = this.val$pulsoCarregamentoX;
                        final ObjectAnimator objectAnimator2 = this.val$pulsoCarregamentoY;
                        final LinearLayout linearLayout = this.val$cardCarregamento;
                        final AlertDialog alertDialog = this.val$dialogoFundos;
                        final ProgressBar progressBar = this.val$progressoAplicacao;
                        final TextView textView = this.val$iconeResultado;
                        final int i = this.val$corVermelhaClara;
                        final TextView textView2 = this.val$textoCarregamento;
                        final int i2 = this.val$corTexto;
                        final TextView textView3 = this.val$detalheCarregamento;
                        final boolean[] zArr = this.val$aplicandoPapelParede;
                        final FrameLayout frameLayout = this.val$areaCarregamento;
                        final TextView textView4 = this.val$botaoAplicar;
                        final TextView textView5 = this.val$botaoFechar;
                        final TextView textView6 = this.val$botaoFecharTopo;
                        mainActivity.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.211.2.1.1.1
                            @Override // java.lang.Runnable
                            public void run() {
                                try {
                                    MainActivity.this.getWindow().clearFlags(128);
                                } catch (Exception e4) {
                                }
                                objectAnimator.cancel();
                                objectAnimator2.cancel();
                                linearLayout.setScaleX(1.0f);
                                linearLayout.setScaleY(1.0f);
                                if (!MainActivity.this.isFinishing() && alertDialog.isShowing()) {
                                    progressBar.setVisibility(8);
                                    textView.setVisibility(0);
                                    if (z) {
                                        textView.setText("✓");
                                        textView.setTextColor(i);
                                        textView2.setText("Aplicado com sucesso!");
                                        textView2.setTextColor(i2);
                                        textView3.setText("Plano de fundo atualizado sem reiniciar o app.");
                                    } else {
                                        textView.setText("×");
                                        textView.setTextColor(Color.parseColor("#FF6B6B"));
                                        textView2.setText("Não foi possível aplicar");
                                        textView2.setTextColor(Color.parseColor("#FF8A8A"));
                                        textView3.setText(str);
                                    }
                                    textView.setAlpha(0.0f);
                                    textView.setScaleX(0.45f);
                                    textView.setScaleY(0.45f);
                                    textView.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).setDuration(300L).setInterpolator(new OvershootInterpolator()).start();
                                    Handler handler = new Handler(Looper.getMainLooper());
                                    final AlertDialog alertDialog2 = alertDialog;
                                    final FrameLayout frameLayout2 = frameLayout;
                                    final TextView textView7 = textView4;
                                    final TextView textView8 = textView5;
                                    final TextView textView9 = textView6;
                                    final boolean[] zArr2 = zArr;
                                    handler.postDelayed(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.211.2.1.1.1.1
                                        @Override // java.lang.Runnable
                                        public void run() {
                                            if (!MainActivity.this.isFinishing() && alertDialog2.isShowing()) {
                                                ViewPropertyAnimator duration = frameLayout2.animate().alpha(0.0f).setDuration(220L);
                                                final FrameLayout frameLayout3 = frameLayout2;
                                                duration.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.211.2.1.1.1.1.1
                                                    @Override // java.lang.Runnable
                                                    public void run() {
                                                        frameLayout3.setVisibility(8);
                                                    }
                                                }).start();
                                                textView7.setEnabled(true);
                                                textView7.setAlpha(1.0f);
                                                textView7.setText("APLICAR NO CELULAR");
                                                textView8.setEnabled(true);
                                                textView9.setEnabled(true);
                                                alertDialog2.setCancelable(true);
                                                alertDialog2.setCanceledOnTouchOutside(true);
                                                zArr2[0] = false;
                                                return;
                                            }
                                            zArr2[0] = false;
                                        }
                                    }, z ? 1000 : 1400);
                                    return;
                                }
                                zArr[0] = false;
                            }
                        });
                    }
                }
            }
        }
    }

    public void _download_notificationi(String str, String str2, String str3) {
        NetworkInfo activeNetworkInfo;
        String strTrim;
        boolean zDelete;
        int color = Color.parseColor("#E50914");
        final int color2 = Color.parseColor("#FF3344");
        int color3 = Color.parseColor("#080A12");
        int color4 = Color.parseColor("#0E1220");
        int color5 = Color.parseColor("#65121C");
        int color6 = Color.parseColor("#AAB2C8");
        final AtomicBoolean atomicBoolean = new AtomicBoolean(false);
        Runnable runnable = new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.212
            @Override // java.lang.Runnable
            public void run() {
                if (atomicBoolean.compareAndSet(false, true)) {
                    MainActivity mainActivity = MainActivity.this;
                    final AtomicBoolean atomicBoolean2 = atomicBoolean;
                    mainActivity.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.212.1
                        @Override // java.lang.Runnable
                        public void run() {
                            try {
                                MainActivity.this.startActivity(new Intent(MainActivity.this, (Class<?>) TutorialActivity.class));
                            } catch (Exception e) {
                                atomicBoolean2.set(false);
                                Toast.makeText(MainActivity.this, "Não foi possível abrir o tutorial.", 1).show();
                            }
                        }
                    });
                }
            }
        };
        ConnectivityManager connectivityManager = (ConnectivityManager) getSystemService("connectivity");
        if (connectivityManager == null) {
            activeNetworkInfo = null;
        } else {
            try {
                activeNetworkInfo = connectivityManager.getActiveNetworkInfo();
            } catch (Exception e) {
                activeNetworkInfo = null;
            }
        }
        if (activeNetworkInfo == null || !activeNetworkInfo.isConnected()) {
            Toast.makeText(this, "Sem conexão com a internet.", 1).show();
            return;
        }
        if (str == null) {
            strTrim = "";
        } else {
            try {
                try {
                    strTrim = str.trim();
                } catch (Exception e2) {
                    Toast.makeText(this, "Não foi possível iniciar o download.", 1).show();
                    runnable.run();
                    return;
                }
            } catch (SecurityException e3) {
                Toast.makeText(this, "Falha de permissão para iniciar o download.", 1).show();
                runnable.run();
                return;
            }
        }
        if (strTrim.equals("")) {
            Toast.makeText(this, "Link de download vazio.", 1).show();
            runnable.run();
            return;
        }
        String scheme = Uri.parse(strTrim).getScheme();
        if (scheme == null || (!scheme.equalsIgnoreCase(HttpHost.DEFAULT_SCHEME_NAME) && !scheme.equalsIgnoreCase("https"))) {
            Toast.makeText(this, "Link de download inválido.", 1).show();
            runnable.run();
            return;
        }
        String strTrim2 = str3 == null ? "" : str3.trim();
        if (strTrim2.equals("")) {
            strTrim2 = URLUtil.guessFileName(strTrim, null, null);
        }
        if (strTrim2 == null || strTrim2.trim().equals("")) {
            strTrim2 = "arquivo_" + System.currentTimeMillis();
        }
        String strReplace = strTrim2.replace("/", "_").replace("\\", "_").replace(":", "_").replace("*", "_").replace("?", "_").replace("\"", "_").replace("<", "_").replace(">", "_").replace("|", "_");
        String strTrim3 = str2 == null ? "" : str2.trim();
        if (strTrim3.equals("")) {
            strTrim3 = Environment.DIRECTORY_DOWNLOADS;
        }
        String strReplace2 = strTrim3.replace("\\", "/");
        while (strReplace2.startsWith("/")) {
            strReplace2 = strReplace2.substring(1);
        }
        while (strReplace2.endsWith("/") && strReplace2.length() > 1) {
            strReplace2 = strReplace2.substring(0, strReplace2.length() - 1);
        }
        if (strReplace2.trim().equals("")) {
            strReplace2 = Environment.DIRECTORY_DOWNLOADS;
        }
        DownloadManager.Request request = new DownloadManager.Request(Uri.parse(strTrim));
        request.setTitle(strReplace);
        request.setDescription("Baixando arquivo...");
        String cookie = CookieManager.getInstance().getCookie(strTrim);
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
        DownloadManager downloadManager = (DownloadManager) getSystemService("download");
        if (downloadManager == null) {
            Toast.makeText(this, "Gerenciador de downloads indisponível.", 1).show();
            runnable.run();
            return;
        }
        File file = new File(new File(Environment.getExternalStorageDirectory(), strReplace2), strReplace);
        Cursor cursorQuery = null;
        try {
            try {
                cursorQuery = downloadManager.query(new DownloadManager.Query());
                if (cursorQuery != null) {
                    int columnIndex = cursorQuery.getColumnIndex("_id");
                    int columnIndex2 = cursorQuery.getColumnIndex("local_uri");
                    if (columnIndex >= 0 && columnIndex2 >= 0) {
                        while (cursorQuery.moveToNext()) {
                            String string = cursorQuery.getString(columnIndex2);
                            if (string != null && !string.trim().equals("")) {
                                try {
                                    String path = Uri.parse(string).getPath();
                                    if (path != null && !path.trim().equals("") && new File(path).getAbsolutePath().equals(file.getAbsolutePath())) {
                                        try {
                                            downloadManager.remove(cursorQuery.getLong(columnIndex));
                                        } catch (Exception e4) {
                                        }
                                    }
                                } catch (Exception e5) {
                                }
                            }
                        }
                    }
                }
                if (cursorQuery != null) {
                    try {
                        cursorQuery.close();
                    } catch (Exception e6) {
                    }
                }
            } catch (Exception e7) {
                if (cursorQuery != null) {
                    try {
                        cursorQuery.close();
                    } catch (Exception e8) {
                    }
                }
            }
            if (file.exists()) {
                try {
                    zDelete = file.delete();
                } catch (Exception e9) {
                    zDelete = false;
                }
                if (!zDelete && file.exists() && Build.VERSION.SDK_INT >= 29) {
                    String strSubstring = strReplace2;
                    while (strSubstring.startsWith("/")) {
                        try {
                            strSubstring = strSubstring.substring(1);
                        } catch (Exception e10) {
                            zDelete = !file.exists();
                        }
                    }
                    if (!strSubstring.endsWith("/")) {
                        strSubstring = String.valueOf(strSubstring) + "/";
                    }
                    zDelete = getContentResolver().delete(MediaStore.Downloads.EXTERNAL_CONTENT_URI, "_display_name=? AND relative_path=?", new String[]{strReplace, strSubstring}) > 0 || !file.exists();
                }
                if (!zDelete && file.exists()) {
                    Toast.makeText(this, "Android/SDK não compatível, siga o tutorial.", 1).show();
                    runnable.run();
                    return;
                }
            }
            long jEnqueue = downloadManager.enqueue(request);
            AtomicBoolean atomicBoolean2 = new AtomicBoolean(false);
            final AtomicBoolean atomicBoolean3 = new AtomicBoolean(true);
            float f = getResources().getDisplayMetrics().density;
            LinearLayout linearLayout = new LinearLayout(this);
            linearLayout.setOrientation(1);
            linearLayout.setPadding((int) (22.0f * f), (int) (20.0f * f), (int) (22.0f * f), (int) (22.0f * f));
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setColor(color3);
            gradientDrawable.setCornerRadius(24.0f * f);
            gradientDrawable.setStroke(1, color);
            linearLayout.setBackground(gradientDrawable);
            LinearLayout linearLayout2 = new LinearLayout(this);
            linearLayout2.setOrientation(0);
            linearLayout2.setGravity(16);
            TextView textView = new TextView(this);
            textView.setText("●");
            textView.setTextSize(17.0f);
            textView.setTextColor(color2);
            linearLayout2.addView(textView);
            TextView textView2 = new TextView(this);
            textView2.setText("  DOWNLOAD");
            textView2.setTextColor(-1);
            textView2.setTextSize(19.0f);
            textView2.setTypeface(Typeface.MONOSPACE, 1);
            linearLayout2.addView(textView2);
            linearLayout.addView(linearLayout2);
            TextView textView3 = new TextView(this);
            textView3.setText("CONEXÃO SEGURA • SERVIDOR PROTEGIDO");
            textView3.setTextColor(color2);
            textView3.setTextSize(10.0f);
            textView3.setTypeface(Typeface.MONOSPACE, 0);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.topMargin = (int) (4.0f * f);
            textView3.setLayoutParams(layoutParams);
            linearLayout.addView(textView3);
            View view = new View(this);
            GradientDrawable gradientDrawable2 = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{0, color, color2, color, 0});
            gradientDrawable2.setCornerRadius(4.0f * f);
            view.setBackground(gradientDrawable2);
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, (int) (3.0f * f));
            layoutParams2.topMargin = (int) (13.0f * f);
            layoutParams2.bottomMargin = (int) (14.0f * f);
            view.setLayoutParams(layoutParams2);
            linearLayout.addView(view);
            TextView textView4 = new TextView(this);
            textView4.setText("PACOTE SELECIONADO");
            textView4.setTextColor(Color.parseColor("#737D98"));
            textView4.setTextSize(9.0f);
            textView4.setTypeface(Typeface.MONOSPACE, 1);
            linearLayout.addView(textView4);
            TextView textView5 = new TextView(this);
            textView5.setText("PACOTE SEGURO PRONTO PARA CARREGAR");
            textView5.setTextColor(Color.parseColor("#F4F6FF"));
            textView5.setTextSize(13.0f);
            textView5.setTypeface(Typeface.MONOSPACE, 1);
            textView5.setSingleLine(false);
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams3.topMargin = (int) (3.0f * f);
            textView5.setLayoutParams(layoutParams3);
            linearLayout.addView(textView5);
            final TextView textView6 = new TextView(this);
            textView6.setText("> AUTENTICANDO CONEXÃO...\n> PREPARANDO DOWNLOAD_");
            textView6.setTextColor(color2);
            textView6.setTextSize(11.0f);
            textView6.setTypeface(Typeface.MONOSPACE, 0);
            textView6.setLineSpacing(0.0f, 1.15f);
            textView6.setPadding((int) (13.0f * f), (int) (11.0f * f), (int) (13.0f * f), (int) (11.0f * f));
            GradientDrawable gradientDrawable3 = new GradientDrawable();
            gradientDrawable3.setColor(color4);
            gradientDrawable3.setCornerRadius(13.0f * f);
            gradientDrawable3.setStroke(1, color5);
            textView6.setBackground(gradientDrawable3);
            LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams4.topMargin = (int) (14.0f * f);
            textView6.setLayoutParams(layoutParams4);
            linearLayout.addView(textView6);
            LinearLayout linearLayout3 = new LinearLayout(this);
            linearLayout3.setOrientation(0);
            linearLayout3.setGravity(16);
            LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams5.topMargin = (int) (18.0f * f);
            linearLayout3.setLayoutParams(layoutParams5);
            TextView textView7 = new TextView(this);
            textView7.setText("PREPARANDO...");
            textView7.setTextColor(-1);
            textView7.setTextSize(13.0f);
            textView7.setTypeface(Typeface.MONOSPACE, 1);
            textView7.setLayoutParams(new LinearLayout.LayoutParams(0, -2, 1.0f));
            TextView textView8 = new TextView(this);
            textView8.setText("0%");
            textView8.setTextColor(color2);
            textView8.setTextSize(17.0f);
            textView8.setTypeface(Typeface.MONOSPACE, 1);
            linearLayout3.addView(textView7);
            linearLayout3.addView(textView8);
            linearLayout.addView(linearLayout3);
            ProgressBar progressBar = new ProgressBar(this, null, android.R.attr.progressBarStyleHorizontal);
            progressBar.setMax(100);
            progressBar.setProgress(0);
            if (Build.VERSION.SDK_INT >= 21) {
                progressBar.setProgressTintList(ColorStateList.valueOf(color));
                progressBar.setProgressBackgroundTintList(ColorStateList.valueOf(Color.parseColor("#251018")));
            }
            LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(-1, (int) (9.0f * f));
            layoutParams6.topMargin = (int) (11.0f * f);
            progressBar.setLayoutParams(layoutParams6);
            linearLayout.addView(progressBar);
            TextView textView9 = new TextView(this);
            textView9.setText("0,0 MB de -- MB");
            textView9.setTextColor(color6);
            textView9.setTextSize(12.0f);
            textView9.setGravity(17);
            textView9.setTypeface(Typeface.MONOSPACE, 1);
            LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams7.topMargin = (int) (8.0f * f);
            textView9.setLayoutParams(layoutParams7);
            linearLayout.addView(textView9);
            TextView textView10 = new TextView(this);
            textView10.setText("Injetando, aguarde o arquivo carregar");
            textView10.setTextColor(Color.parseColor("#777F96"));
            textView10.setTextSize(11.0f);
            textView10.setGravity(17);
            textView10.setTypeface(Typeface.MONOSPACE, 0);
            LinearLayout.LayoutParams layoutParams8 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams8.topMargin = (int) (f * 7.0f);
            textView10.setLayoutParams(layoutParams8);
            linearLayout.addView(textView10);
            AlertDialog alertDialogCreate = new AlertDialog.Builder(this).setView(linearLayout).setCancelable(false).create();
            alertDialogCreate.show();
            if (alertDialogCreate.getWindow() != null) {
                alertDialogCreate.getWindow().setBackgroundDrawable(new ColorDrawable(0));
                WindowManager.LayoutParams layoutParams9 = new WindowManager.LayoutParams();
                layoutParams9.copyFrom(alertDialogCreate.getWindow().getAttributes());
                layoutParams9.width = (int) (((double) getResources().getDisplayMetrics().widthPixels) * 0.92d);
                alertDialogCreate.getWindow().setAttributes(layoutParams9);
            }
            linearLayout.setAlpha(0.0f);
            linearLayout.setScaleX(0.94f);
            linearLayout.setScaleY(0.94f);
            linearLayout.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).setDuration(260L).start();
            final ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(textView, "alpha", 1.0f, 0.25f, 1.0f);
            objectAnimatorOfFloat.setDuration(900L);
            objectAnimatorOfFloat.setRepeatCount(-1);
            objectAnimatorOfFloat.start();
            final ObjectAnimator objectAnimatorOfFloat2 = ObjectAnimator.ofFloat(view, "alpha", 0.45f, 1.0f, 0.45f);
            objectAnimatorOfFloat2.setDuration(1300L);
            objectAnimatorOfFloat2.setRepeatCount(-1);
            objectAnimatorOfFloat2.start();
            final Handler handler = new Handler(Looper.getMainLooper());
            final Runnable[] runnableArr = new Runnable[1];
            runnableArr[0] = new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.213
                private int quadro = 0;

                @Override // java.lang.Runnable
                public void run() {
                    String str4;
                    String str5;
                    if (atomicBoolean3.get()) {
                        if (this.quadro % 3 == 0) {
                            str4 = "_";
                        } else if (this.quadro % 3 == 1) {
                            str4 = "▌";
                        } else {
                            str4 = "■";
                        }
                        String upperCase = Long.toHexString(System.currentTimeMillis()).toUpperCase(Locale.US);
                        if (upperCase.length() > 8) {
                            upperCase = upperCase.substring(upperCase.length() - 8);
                        }
                        if (this.quadro % 4 == 0) {
                            str5 = "[■□□□]";
                        } else if (this.quadro % 4 == 1) {
                            str5 = "[■■□□]";
                        } else if (this.quadro % 4 == 2) {
                            str5 = "[■■■□]";
                        } else {
                            str5 = "[■■■■]";
                        }
                        textView6.setTextColor(color2);
                        textView6.setText("> CANAL SEGURO ESTABELECIDO\n> BLOCO #" + upperCase + " VALIDADO\n> CARREGANDO " + str5 + " " + str4);
                        this.quadro++;
                        handler.postDelayed(runnableArr[0], 420L);
                    }
                }
            };
            handler.post(runnableArr[0]);
            alertDialogCreate.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.214
                @Override // android.content.DialogInterface.OnDismissListener
                public void onDismiss(DialogInterface dialogInterface) {
                    atomicBoolean3.set(false);
                    handler.removeCallbacks(runnableArr[0]);
                    try {
                        objectAnimatorOfFloat.cancel();
                        objectAnimatorOfFloat2.cancel();
                    } catch (Exception e11) {
                    }
                }
            });
            new Thread(new AnonymousClass215(atomicBoolean2, jEnqueue, downloadManager, atomicBoolean3, progressBar, textView8, textView7, textView9, handler, runnableArr, objectAnimatorOfFloat, objectAnimatorOfFloat2, textView10, textView6, textView, view, color2, alertDialogCreate, runnable)).start();
        } catch (Throwable th) {
            if (cursorQuery != null) {
                try {
                    cursorQuery.close();
                } catch (Exception e11) {
                }
            }
            throw th;
        }
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.MainActivity$215, reason: invalid class name */
    class AnonymousClass215 implements Runnable {
        private final /* synthetic */ Runnable val$abrirTutorialAoFalhar;
        private final /* synthetic */ AtomicBoolean val$animacaoAtiva;
        private final /* synthetic */ Runnable[] val$animacaoTerminal;
        private final /* synthetic */ ObjectAnimator val$animadorIndicador;
        private final /* synthetic */ ObjectAnimator val$animadorLinha;
        private final /* synthetic */ ProgressBar val$barraProgresso;
        private final /* synthetic */ int val$corVermelhaClara;
        private final /* synthetic */ AlertDialog val$downloadDialog;
        private final /* synthetic */ long val$downloadId;
        private final /* synthetic */ AtomicBoolean val$finalizado;
        private final /* synthetic */ Handler val$handlerAnimacao;
        private final /* synthetic */ TextView val$indicador;
        private final /* synthetic */ View val$linhaNeon;
        private final /* synthetic */ DownloadManager val$manager;
        private final /* synthetic */ TextView val$textoInjecao;
        private final /* synthetic */ TextView val$textoPorcentagem;
        private final /* synthetic */ TextView val$textoStatus;
        private final /* synthetic */ TextView val$textoTamanho;
        private final /* synthetic */ TextView val$textoTerminal;

        AnonymousClass215(AtomicBoolean atomicBoolean, long j, DownloadManager downloadManager, AtomicBoolean atomicBoolean2, ProgressBar progressBar, TextView textView, TextView textView2, TextView textView3, Handler handler, Runnable[] runnableArr, ObjectAnimator objectAnimator, ObjectAnimator objectAnimator2, TextView textView4, TextView textView5, TextView textView6, View view, int i, AlertDialog alertDialog, Runnable runnable) {
            this.val$finalizado = atomicBoolean;
            this.val$downloadId = j;
            this.val$manager = downloadManager;
            this.val$animacaoAtiva = atomicBoolean2;
            this.val$barraProgresso = progressBar;
            this.val$textoPorcentagem = textView;
            this.val$textoStatus = textView2;
            this.val$textoTamanho = textView3;
            this.val$handlerAnimacao = handler;
            this.val$animacaoTerminal = runnableArr;
            this.val$animadorIndicador = objectAnimator;
            this.val$animadorLinha = objectAnimator2;
            this.val$textoInjecao = textView4;
            this.val$textoTerminal = textView5;
            this.val$indicador = textView6;
            this.val$linhaNeon = view;
            this.val$corVermelhaClara = i;
            this.val$downloadDialog = alertDialog;
            this.val$abrirTutorialAoFalhar = runnable;
        }

        /* JADX WARN: Code duplicated, block: B:108:0x0247 A[EXC_TOP_SPLITTER, SYNTHETIC] */
        @Override // java.lang.Runnable
        public void run() throws Throwable {
            Cursor cursorQuery;
            Cursor cursor;
            boolean z;
            final int i;
            boolean z2 = true;
            while (z2 && !this.val$finalizado.get()) {
                try {
                    DownloadManager.Query query = new DownloadManager.Query();
                    query.setFilterById(this.val$downloadId);
                    cursorQuery = this.val$manager.query(query);
                    try {
                        if (cursorQuery != null) {
                            try {
                                if (cursorQuery.moveToFirst()) {
                                    long j = cursorQuery.getLong(cursorQuery.getColumnIndexOrThrow("bytes_so_far"));
                                    long j2 = cursorQuery.getLong(cursorQuery.getColumnIndexOrThrow("total_size"));
                                    int i2 = cursorQuery.getInt(cursorQuery.getColumnIndexOrThrow(NotificationCompat.CATEGORY_STATUS));
                                    int columnIndex = cursorQuery.getColumnIndex("reason");
                                    final int i3 = columnIndex >= 0 ? cursorQuery.getInt(columnIndex) : 0;
                                    if (j2 > 0) {
                                        long j3 = (100 * j) / j2;
                                        if (j3 < 0) {
                                            j3 = 0;
                                        }
                                        if (j3 > 100) {
                                            j3 = 100;
                                        }
                                        i = (int) j3;
                                    } else {
                                        i = 0;
                                    }
                                    double d = (j / 1024.0d) / 1024.0d;
                                    final String str = j2 > 0 ? String.format(Locale.getDefault(), "%.1f MB de %.1f MB", Double.valueOf(d), Double.valueOf((j2 / 1024.0d) / 1024.0d)) : String.format(Locale.getDefault(), "%.1f MB baixados", Double.valueOf(d));
                                    final String str2 = "PROCESSANDO...";
                                    if (i2 == 2) {
                                        str2 = "INJETANDO ARQUIVO...";
                                    } else if (i2 == 1) {
                                        str2 = "PREPARANDO PACOTE...";
                                    } else if (i2 == 4) {
                                        if (i3 == 2) {
                                            str2 = "AGUARDANDO INTERNET...";
                                        } else {
                                            str2 = i3 == 3 ? "AGUARDANDO WI-FI..." : "DOWNLOAD PAUSADO...";
                                        }
                                    }
                                    if (i2 == 8) {
                                        this.val$finalizado.set(true);
                                        this.val$animacaoAtiva.set(false);
                                        MainActivity mainActivity = MainActivity.this;
                                        final Handler handler = this.val$handlerAnimacao;
                                        final Runnable[] runnableArr = this.val$animacaoTerminal;
                                        final ObjectAnimator objectAnimator = this.val$animadorIndicador;
                                        final ObjectAnimator objectAnimator2 = this.val$animadorLinha;
                                        final TextView textView = this.val$indicador;
                                        final View view = this.val$linhaNeon;
                                        final ProgressBar progressBar = this.val$barraProgresso;
                                        final TextView textView2 = this.val$textoPorcentagem;
                                        final int i4 = this.val$corVermelhaClara;
                                        final TextView textView3 = this.val$textoStatus;
                                        final TextView textView4 = this.val$textoTamanho;
                                        final TextView textView5 = this.val$textoInjecao;
                                        final TextView textView6 = this.val$textoTerminal;
                                        final AlertDialog alertDialog = this.val$downloadDialog;
                                        mainActivity.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.215.1
                                            @Override // java.lang.Runnable
                                            public void run() {
                                                handler.removeCallbacks(runnableArr[0]);
                                                try {
                                                    objectAnimator.cancel();
                                                    objectAnimator2.cancel();
                                                } catch (Exception e) {
                                                }
                                                textView.setAlpha(1.0f);
                                                view.setAlpha(1.0f);
                                                progressBar.setIndeterminate(false);
                                                progressBar.setProgress(100);
                                                textView2.setText("100%");
                                                textView2.setTextColor(i4);
                                                textView3.setText("DOWNLOAD CONCLUÍDO");
                                                textView3.setTextColor(i4);
                                                textView4.setText(str);
                                                textView5.setText("Arquivo carregado com sucesso");
                                                textView5.setTextColor(i4);
                                                textView6.setAlpha(1.0f);
                                                textView6.setTextColor(i4);
                                                textView6.setText("> PACOTE VALIDADO\n> TRANSFERÊNCIA FINALIZADA\n> STATUS: CONCLUÍDO");
                                                Handler handler2 = new Handler(Looper.getMainLooper());
                                                final AlertDialog alertDialog2 = alertDialog;
                                                handler2.postDelayed(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.215.1.1
                                                    @Override // java.lang.Runnable
                                                    public void run() {
                                                        if (alertDialog2.isShowing()) {
                                                            alertDialog2.dismiss();
                                                        }
                                                        Toast.makeText(MainActivity.this, "Arquivo baixado com sucesso.", 1).show();
                                                    }
                                                }, 1200L);
                                            }
                                        });
                                        z = false;
                                    } else if (i2 == 16) {
                                        this.val$finalizado.set(true);
                                        this.val$animacaoAtiva.set(false);
                                        MainActivity mainActivity2 = MainActivity.this;
                                        final Handler handler2 = this.val$handlerAnimacao;
                                        final Runnable[] runnableArr2 = this.val$animacaoTerminal;
                                        final ObjectAnimator objectAnimator3 = this.val$animadorIndicador;
                                        final ObjectAnimator objectAnimator4 = this.val$animadorLinha;
                                        final TextView textView7 = this.val$textoStatus;
                                        final TextView textView8 = this.val$textoInjecao;
                                        final TextView textView9 = this.val$textoTerminal;
                                        final AlertDialog alertDialog2 = this.val$downloadDialog;
                                        final Runnable runnable = this.val$abrirTutorialAoFalhar;
                                        mainActivity2.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.215.2
                                            @Override // java.lang.Runnable
                                            public void run() {
                                                handler2.removeCallbacks(runnableArr2[0]);
                                                try {
                                                    objectAnimator3.cancel();
                                                    objectAnimator4.cancel();
                                                } catch (Exception e) {
                                                }
                                                textView7.setText("FALHA NO DOWNLOAD");
                                                textView7.setTextColor(Color.parseColor("#FF4455"));
                                                textView8.setText("Não foi possível concluir neste aparelho");
                                                textView8.setTextColor(Color.parseColor("#FF6B78"));
                                                textView9.setAlpha(1.0f);
                                                textView9.setTextColor(Color.parseColor("#FF4455"));
                                                textView9.setText("> DOWNLOADMANAGER RETORNOU FALHA\n> CÓDIGO: " + i3 + "\n> ABRINDO MÉTODO ALTERNATIVO");
                                                Handler handler3 = new Handler(Looper.getMainLooper());
                                                final AlertDialog alertDialog3 = alertDialog2;
                                                final Runnable runnable2 = runnable;
                                                handler3.postDelayed(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.215.2.1
                                                    @Override // java.lang.Runnable
                                                    public void run() {
                                                        if (alertDialog3.isShowing()) {
                                                            alertDialog3.dismiss();
                                                        }
                                                        runnable2.run();
                                                    }
                                                }, 700L);
                                            }
                                        });
                                        z = false;
                                    } else {
                                        MainActivity mainActivity3 = MainActivity.this;
                                        final AtomicBoolean atomicBoolean = this.val$finalizado;
                                        final ProgressBar progressBar2 = this.val$barraProgresso;
                                        final TextView textView10 = this.val$textoPorcentagem;
                                        final TextView textView11 = this.val$textoStatus;
                                        final TextView textView12 = this.val$textoTamanho;
                                        mainActivity3.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.215.3
                                            @Override // java.lang.Runnable
                                            public void run() {
                                                if (!atomicBoolean.get()) {
                                                    if (i > 0) {
                                                        progressBar2.setIndeterminate(false);
                                                        progressBar2.setProgress(i);
                                                    } else {
                                                        progressBar2.setIndeterminate(true);
                                                    }
                                                    textView10.setText(String.valueOf(i) + "%");
                                                    textView11.setText(str2);
                                                    textView11.setTextColor(-1);
                                                    textView12.setText(str);
                                                }
                                            }
                                        });
                                        z = z2;
                                    }
                                    if (cursorQuery != null) {
                                        try {
                                            cursorQuery.close();
                                        } catch (Exception e) {
                                        }
                                    }
                                    if (z || this.val$finalizado.get()) {
                                        z2 = z;
                                    } else {
                                        try {
                                            Thread.sleep(500L);
                                            z2 = z;
                                        } catch (InterruptedException e2) {
                                            Thread.currentThread().interrupt();
                                            z2 = false;
                                        }
                                    }
                                }
                            } catch (Exception e3) {
                                cursor = cursorQuery;
                                try {
                                    if (this.val$finalizado.compareAndSet(false, true)) {
                                        this.val$animacaoAtiva.set(false);
                                        MainActivity mainActivity4 = MainActivity.this;
                                        final Handler handler3 = this.val$handlerAnimacao;
                                        final Runnable[] runnableArr3 = this.val$animacaoTerminal;
                                        final ObjectAnimator objectAnimator5 = this.val$animadorIndicador;
                                        final ObjectAnimator objectAnimator6 = this.val$animadorLinha;
                                        final AlertDialog alertDialog3 = this.val$downloadDialog;
                                        final Runnable runnable2 = this.val$abrirTutorialAoFalhar;
                                        mainActivity4.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.MainActivity.215.4
                                            @Override // java.lang.Runnable
                                            public void run() {
                                                handler3.removeCallbacks(runnableArr3[0]);
                                                try {
                                                    objectAnimator5.cancel();
                                                    objectAnimator6.cancel();
                                                } catch (Exception e4) {
                                                }
                                                if (alertDialog3.isShowing()) {
                                                    alertDialog3.dismiss();
                                                }
                                                runnable2.run();
                                            }
                                        });
                                    }
                                    if (cursor != null) {
                                        try {
                                            cursor.close();
                                            z = false;
                                        } catch (Exception e4) {
                                            z = false;
                                        }
                                    } else {
                                        z = false;
                                    }
                                    if (z) {
                                    }
                                    z2 = z;
                                } catch (Throwable th) {
                                    th = th;
                                    cursorQuery = cursor;
                                    if (cursorQuery != null) {
                                        try {
                                            cursorQuery.close();
                                        } catch (Exception e5) {
                                        }
                                    }
                                    throw th;
                                }
                            } catch (Throwable th2) {
                                th = th2;
                                if (cursorQuery != null) {
                                    cursorQuery.close();
                                }
                                throw th;
                            }
                        }
                        Thread.sleep(500L);
                    } catch (InterruptedException e6) {
                        Thread.currentThread().interrupt();
                        z2 = false;
                    }
                    if (cursorQuery != null) {
                        try {
                            cursorQuery.close();
                        } catch (Exception e7) {
                        }
                    }
                } catch (Exception e8) {
                    cursor = null;
                } catch (Throwable th3) {
                    th = th3;
                    cursorQuery = null;
                }
            }
        }
    }

    public void _download(String str, String str2) {
        FileUtil.makeDir(FileUtil.getPackageDataDir(getApplicationContext()));
        String strGuessFileName = URLUtil.guessFileName(str, null, null);
        String strTrim = str2 == null ? "" : str2.trim();
        if (strTrim.equals("")) {
            strTrim = Environment.DIRECTORY_DOWNLOADS;
        }
        _download_notificationi(str, strTrim, strGuessFileName);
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
