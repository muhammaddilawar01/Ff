package com.jatodoshackers.returnsffh4v151;

import android.app.AlertDialog;
import android.app.ProgressDialog;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.ContentResolver;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.res.ColorStateList;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.graphics.PorterDuff;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.net.Uri;
import android.os.AsyncTask;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.provider.DocumentsContract;
import android.text.Html;
import android.text.TextUtils;
import android.text.util.Linkify;
import android.util.SparseBooleanArray;
import android.util.TypedValue;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.animation.AlphaAnimation;
import android.view.animation.AnimationSet;
import android.webkit.MimeTypeMap;
import android.webkit.URLUtil;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.ProgressBar;
import android.widget.RadioButton;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.Switch;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.app.ActionBarDrawerToggle;
import androidx.appcompat.app.AppCompatActivity;
import androidx.appcompat.widget.Toolbar;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.core.app.ActivityCompat;
import androidx.core.app.NotificationCompat;
import androidx.core.content.ContextCompat;
import androidx.core.internal.view.SupportMenu;
import androidx.core.view.ViewCompat;
import androidx.documentfile.provider.DocumentFile;
import androidx.drawerlayout.widget.DrawerLayout;
import androidx.exifinterface.media.ExifInterface;
import com.bumptech.glide.Glide;
import com.google.android.gms.tasks.OnCompleteListener;
import com.google.android.gms.tasks.Task;
import com.google.android.material.appbar.AppBarLayout;
import com.google.firebase.FirebaseApp;
import com.google.firebase.database.ChildEventListener;
import com.google.firebase.database.DataSnapshot;
import com.google.firebase.database.DatabaseError;
import com.google.firebase.database.DatabaseReference;
import com.google.firebase.database.FirebaseDatabase;
import com.google.firebase.database.GenericTypeIndicator;
import com.google.firebase.iid.InstanceIdResult;
import com.google.gson.Gson;
import com.google.gson.reflect.TypeToken;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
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
import kotlinx.coroutines.DebugKt;

/* JADX INFO: loaded from: classes88.dex */
public class AreavipActivity extends AppCompatActivity {
    static final int OLD_REQUEST = 2000;
    static final int REQUEST_CODE = 333;
    private static final int new_folder = 43;
    private AlertDialog.Builder DialogChange;
    private RequestNetwork Garena;
    private double PermissionNumber;
    private RequestNetwork.RequestListener _Garena_request_listener;
    private RequestNetwork.RequestListener _api_request_listener;
    private AppBarLayout _app_bar;
    private CoordinatorLayout _coordinator;
    private DrawerLayout _drawer;
    private ImageView _drawer_imageview2;
    private ImageView _drawer_imageview3;
    private ImageView _drawer_imageview4;
    private ImageView _drawer_imageview5;
    private ImageView _drawer_imageview6;
    private ImageView _drawer_imageview7;
    private ImageView _drawer_imageview8;
    private LinearLayout _drawer_linear1;
    private LinearLayout _drawer_linear10;
    private LinearLayout _drawer_linear20;
    private LinearLayout _drawer_linear22;
    private LinearLayout _drawer_linear24;
    private LinearLayout _drawer_linear26;
    private LinearLayout _drawer_linear27;
    private LinearLayout _drawer_linear28;
    private LinearLayout _drawer_linear29;
    private LinearLayout _drawer_linear3;
    private LinearLayout _drawer_linear30;
    private LinearLayout _drawer_linear31;
    private LinearLayout _drawer_linear32;
    private LinearLayout _drawer_linear33;
    private LinearLayout _drawer_linear34;
    private LinearLayout _drawer_linear35;
    private LinearLayout _drawer_linear36;
    private LinearLayout _drawer_linear8;
    private TextView _drawer_textview1;
    private TextView _drawer_textview10;
    private TextView _drawer_textview11;
    private TextView _drawer_textview12;
    private TextView _drawer_textview2;
    private TextView _drawer_textview3;
    private TextView _drawer_textview6;
    private TextView _drawer_textview7;
    private TextView _drawer_textview8;
    private TextView _drawer_textview9;
    private ScrollView _drawer_vscroll1;
    private ChildEventListener _fbdb_child_listener;
    private RequestNetwork.RequestListener _netcod_request_listener;
    private Toolbar _toolbar;
    private RequestNetwork api;
    private AlertDialog.Builder aviso;
    private Button button2;
    private Button button3;
    private Button button4;
    private TimerTask ccd;
    private SharedPreferences cor;
    private AlertDialog.Builder d;
    private AlertDialog.Builder d9;
    private DocumentFile dFile;
    private TextView datess;
    private AlertDialog.Builder dgalertas;
    private AlertDialog.Builder dgid;
    private AlertDialog.Builder dgjato;
    private AlertDialog.Builder dgvanavn;
    private AlertDialog.Builder dgvolt;
    private AlertDialog.Builder et;
    private AlertDialog.Builder ffdata;
    private TimerTask icx;
    private ImageView imageview1;
    private ImageView imageview2;
    private ImageView imageview6;
    private ImageView imageview7;
    private SharedPreferences jad;
    private AlertDialog.Builder jatoid;
    private LinearLayout linear10;
    private LinearLayout linear11;
    private LinearLayout linear14;
    private LinearLayout linear15;
    private LinearLayout linear16;
    private LinearLayout linear17;
    private LinearLayout linear18;
    private LinearLayout linear19;
    private LinearLayout linear2;
    private LinearLayout linear21;
    private LinearLayout linear23_fuc;
    private LinearLayout linear24;
    private LinearLayout linear26_fic;
    private LinearLayout linear27;
    private LinearLayout linear28;
    private LinearLayout linear34;
    private LinearLayout linear35;
    private LinearLayout linear36;
    private LinearLayout linear39;
    private LinearLayout linear40;
    private LinearLayout linear41;
    private LinearLayout linear42;
    private LinearLayout linear43;
    private LinearLayout linear44;
    private LinearLayout linear45;
    private LinearLayout linear46;
    private LinearLayout linear48;
    private LinearLayout linear50;
    private LinearLayout linear7;
    private LinearLayout linear9;
    private LinearLayout linear_nm;
    private LinearLayout linear_patchers;
    private Uri muri;
    private RequestNetwork netcod;
    private ProgressDialog prog;
    private ProgressBar progressbar2;
    private ProgressBar progressbar3;
    private ProgressDialog progs;
    private AlertDialog.Builder pts;
    private SharedPreferences rd;
    private SharedPreferences seek;
    private TimerTask segundos;
    private SharedPreferences sha;
    private AlertDialog.Builder sim;
    private Switch switch1;
    private Switch switch2;
    private TimerTask t;
    private TimerTask tempo;
    private TextView textDatas;
    private TextView textviehoras;
    private TextView textview10;
    private TextView textview11;
    private TextView textview12;
    private TextView textview13;
    private TextView textview14;
    private TextView textview16;
    private TextView textview17;
    private TextView textview18;
    private TextView textview19_fic;
    private TextView textview20;
    private TextView textview21;
    private TextView textview22;
    private TextView textview23;
    private TextView textview25;
    private TextView textview26;
    private TextView textview29;
    private TextView textview30;
    private TextView textview31;
    private TextView textview32;
    private TextView textview33;
    private TextView textview34;
    private TextView textview35;
    private TextView textview36;
    private TextView textview6;
    private TextView textview7;
    private LinearLayout tool;
    private LinearLayout tools;
    private AlertDialog.Builder top;
    private SharedPreferences tt;
    private TextView username;
    private AlertDialog.Builder vc;
    private AlertDialog.Builder vip;
    private ScrollView vscroll1;
    private ScrollView vscroll2;
    private OnCompleteListener whenAppISClosed_onCompleteListener;
    private Timer _timer = new Timer();
    private FirebaseDatabase _firebase = FirebaseDatabase.getInstance();
    private String language = "";
    private String release = "";
    private String pathOut = "";
    private String anthacj = "";
    private HashMap<String, Object> map = new HashMap<>();
    private HashMap<String, Object> garena = new HashMap<>();
    private String check_error = "";
    private String check_ban = "";
    private ArrayList<HashMap<String, Object>> maplist = new ArrayList<>();
    private Intent ava = new Intent();
    private Intent sed = new Intent();
    private Calendar hors = Calendar.getInstance();
    private Intent men = new Intent();
    private DatabaseReference fbdb = this._firebase.getReference("notifications");
    private Intent testes = new Intent();
    private Intent az = new Intent();
    private Calendar cl = Calendar.getInstance();
    private Intent rll = new Intent();
    private Intent aaaad = new Intent();
    private boolean fromStorage = false;
    private Intent i = new Intent();
    private String uriFor1 = "";
    private String uriFor2 = "";

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.areavip);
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
        this._toolbar.setNavigationOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                AreavipActivity.this.onBackPressed();
            }
        });
        this._drawer = (DrawerLayout) findViewById(R.id._drawer);
        ActionBarDrawerToggle actionBarDrawerToggle = new ActionBarDrawerToggle(this, this._drawer, this._toolbar, R.string.app_name, R.string.app_name);
        this._drawer.addDrawerListener(actionBarDrawerToggle);
        actionBarDrawerToggle.syncState();
        LinearLayout linearLayout = (LinearLayout) findViewById(R.id._nav_view);
        this.linear2 = (LinearLayout) findViewById(R.id.linear2);
        this.vscroll1 = (ScrollView) findViewById(R.id.vscroll1);
        this.linear_patchers = (LinearLayout) findViewById(R.id.linear_patchers);
        this.vscroll2 = (ScrollView) findViewById(R.id.vscroll2);
        this.linear7 = (LinearLayout) findViewById(R.id.linear7);
        this.linear11 = (LinearLayout) findViewById(R.id.linear11);
        this.linear18 = (LinearLayout) findViewById(R.id.linear18);
        this.linear19 = (LinearLayout) findViewById(R.id.linear19);
        this.linear21 = (LinearLayout) findViewById(R.id.linear21);
        this.linear40 = (LinearLayout) findViewById(R.id.linear40);
        this.linear24 = (LinearLayout) findViewById(R.id.linear24);
        this.linear23_fuc = (LinearLayout) findViewById(R.id.linear23_fuc);
        this.textview30 = (TextView) findViewById(R.id.textview30);
        this.linear35 = (LinearLayout) findViewById(R.id.linear35);
        this.textview32 = (TextView) findViewById(R.id.textview32);
        this.imageview6 = (ImageView) findViewById(R.id.imageview6);
        this.textview19_fic = (TextView) findViewById(R.id.textview19_fic);
        this.linear26_fic = (LinearLayout) findViewById(R.id.linear26_fic);
        this.linear43 = (LinearLayout) findViewById(R.id.linear43);
        this.linear28 = (LinearLayout) findViewById(R.id.linear28);
        this.linear46 = (LinearLayout) findViewById(R.id.linear46);
        this.linear48 = (LinearLayout) findViewById(R.id.linear48);
        this.linear50 = (LinearLayout) findViewById(R.id.linear50);
        this.imageview7 = (ImageView) findViewById(R.id.imageview7);
        this.textDatas = (TextView) findViewById(R.id.textDatas);
        this.textviehoras = (TextView) findViewById(R.id.textviehoras);
        this.textview36 = (TextView) findViewById(R.id.textview36);
        this.textview12 = (TextView) findViewById(R.id.textview12);
        this.linear34 = (LinearLayout) findViewById(R.id.linear34);
        this.textview13 = (TextView) findViewById(R.id.textview13);
        this.textview14 = (TextView) findViewById(R.id.textview14);
        this.textview16 = (TextView) findViewById(R.id.textview16);
        this.textview17 = (TextView) findViewById(R.id.textview17);
        this.linear41 = (LinearLayout) findViewById(R.id.linear41);
        this.textview33 = (TextView) findViewById(R.id.textview33);
        this.linear42 = (LinearLayout) findViewById(R.id.linear42);
        this.switch1 = (Switch) findViewById(R.id.switch1);
        this.textview18 = (TextView) findViewById(R.id.textview18);
        this.linear36 = (LinearLayout) findViewById(R.id.linear36);
        this.textview31 = (TextView) findViewById(R.id.textview31);
        this.linear39 = (LinearLayout) findViewById(R.id.linear39);
        this.linear27 = (LinearLayout) findViewById(R.id.linear27);
        this.textview20 = (TextView) findViewById(R.id.textview20);
        this.progressbar3 = (ProgressBar) findViewById(R.id.progressbar3);
        this.textview29 = (TextView) findViewById(R.id.textview29);
        this.textview22 = (TextView) findViewById(R.id.textview22);
        this.progressbar2 = (ProgressBar) findViewById(R.id.progressbar2);
        this.button4 = (Button) findViewById(R.id.button4);
        this.textview23 = (TextView) findViewById(R.id.textview23);
        this.textview26 = (TextView) findViewById(R.id.textview26);
        this.textview25 = (TextView) findViewById(R.id.textview25);
        this.switch2 = (Switch) findViewById(R.id.switch2);
        this.linear44 = (LinearLayout) findViewById(R.id.linear44);
        this.textview34 = (TextView) findViewById(R.id.textview34);
        this.linear45 = (LinearLayout) findViewById(R.id.linear45);
        this.linear9 = (LinearLayout) findViewById(R.id.linear9);
        this.linear10 = (LinearLayout) findViewById(R.id.linear10);
        this.textview21 = (TextView) findViewById(R.id.textview21);
        this.imageview1 = (ImageView) findViewById(R.id.imageview1);
        this.linear16 = (LinearLayout) findViewById(R.id.linear16);
        this.linear17 = (LinearLayout) findViewById(R.id.linear17);
        this.textview6 = (TextView) findViewById(R.id.textview6);
        this.textview11 = (TextView) findViewById(R.id.textview11);
        this.button2 = (Button) findViewById(R.id.button2);
        this.imageview2 = (ImageView) findViewById(R.id.imageview2);
        this.linear14 = (LinearLayout) findViewById(R.id.linear14);
        this.linear15 = (LinearLayout) findViewById(R.id.linear15);
        this.textview7 = (TextView) findViewById(R.id.textview7);
        this.textview10 = (TextView) findViewById(R.id.textview10);
        this.button3 = (Button) findViewById(R.id.button3);
        this.textview35 = (TextView) findViewById(R.id.textview35);
        this.tools = (LinearLayout) findViewById(R.id.tools);
        this.tool = (LinearLayout) findViewById(R.id.tool);
        this.linear_nm = (LinearLayout) findViewById(R.id.linear_nm);
        this.username = (TextView) findViewById(R.id.username);
        this.datess = (TextView) findViewById(R.id.datess);
        this._drawer_linear1 = (LinearLayout) linearLayout.findViewById(R.id.linear1);
        this._drawer_linear3 = (LinearLayout) linearLayout.findViewById(R.id.linear3);
        this._drawer_vscroll1 = (ScrollView) linearLayout.findViewById(R.id.vscroll1);
        this._drawer_linear27 = (LinearLayout) linearLayout.findViewById(R.id.linear27);
        this._drawer_imageview6 = (ImageView) linearLayout.findViewById(R.id.imageview6);
        this._drawer_textview1 = (TextView) linearLayout.findViewById(R.id.textview1);
        this._drawer_textview9 = (TextView) linearLayout.findViewById(R.id.textview9);
        this._drawer_textview10 = (TextView) linearLayout.findViewById(R.id.textview10);
        this._drawer_linear8 = (LinearLayout) linearLayout.findViewById(R.id.linear8);
        this._drawer_linear26 = (LinearLayout) linearLayout.findViewById(R.id.linear26);
        this._drawer_linear28 = (LinearLayout) linearLayout.findViewById(R.id.linear28);
        this._drawer_textview3 = (TextView) linearLayout.findViewById(R.id.textview3);
        this._drawer_linear33 = (LinearLayout) linearLayout.findViewById(R.id.linear33);
        this._drawer_textview11 = (TextView) linearLayout.findViewById(R.id.textview11);
        this._drawer_linear29 = (LinearLayout) linearLayout.findViewById(R.id.linear29);
        this._drawer_linear10 = (LinearLayout) linearLayout.findViewById(R.id.linear10);
        this._drawer_linear30 = (LinearLayout) linearLayout.findViewById(R.id.linear30);
        this._drawer_linear20 = (LinearLayout) linearLayout.findViewById(R.id.linear20);
        this._drawer_linear31 = (LinearLayout) linearLayout.findViewById(R.id.linear31);
        this._drawer_linear22 = (LinearLayout) linearLayout.findViewById(R.id.linear22);
        this._drawer_linear32 = (LinearLayout) linearLayout.findViewById(R.id.linear32);
        this._drawer_linear24 = (LinearLayout) linearLayout.findViewById(R.id.linear24);
        this._drawer_linear34 = (LinearLayout) linearLayout.findViewById(R.id.linear34);
        this._drawer_linear35 = (LinearLayout) linearLayout.findViewById(R.id.linear35);
        this._drawer_linear36 = (LinearLayout) linearLayout.findViewById(R.id.linear36);
        this._drawer_imageview8 = (ImageView) linearLayout.findViewById(R.id.imageview8);
        this._drawer_imageview2 = (ImageView) linearLayout.findViewById(R.id.imageview2);
        this._drawer_textview2 = (TextView) linearLayout.findViewById(R.id.textview2);
        this._drawer_imageview3 = (ImageView) linearLayout.findViewById(R.id.imageview3);
        this._drawer_textview6 = (TextView) linearLayout.findViewById(R.id.textview6);
        this._drawer_imageview4 = (ImageView) linearLayout.findViewById(R.id.imageview4);
        this._drawer_textview7 = (TextView) linearLayout.findViewById(R.id.textview7);
        this._drawer_imageview5 = (ImageView) linearLayout.findViewById(R.id.imageview5);
        this._drawer_textview8 = (TextView) linearLayout.findViewById(R.id.textview8);
        this._drawer_imageview7 = (ImageView) linearLayout.findViewById(R.id.imageview7);
        this._drawer_textview12 = (TextView) linearLayout.findViewById(R.id.textview12);
        this.netcod = new RequestNetwork(this);
        this.dgvolt = new AlertDialog.Builder(this);
        this.dgjato = new AlertDialog.Builder(this);
        this.ffdata = new AlertDialog.Builder(this);
        this.vc = new AlertDialog.Builder(this);
        this.d9 = new AlertDialog.Builder(this);
        this.jatoid = new AlertDialog.Builder(this);
        this.Garena = new RequestNetwork(this);
        this.rd = getSharedPreferences("rd", 0);
        this.dgid = new AlertDialog.Builder(this);
        this.dgvanavn = new AlertDialog.Builder(this);
        this.d = new AlertDialog.Builder(this);
        this.top = new AlertDialog.Builder(this);
        this.dgalertas = new AlertDialog.Builder(this);
        this.api = new RequestNetwork(this);
        this.et = new AlertDialog.Builder(this);
        this.aviso = new AlertDialog.Builder(this);
        this.vip = new AlertDialog.Builder(this);
        this.DialogChange = new AlertDialog.Builder(this);
        this.jad = getSharedPreferences("jad", 0);
        this.cor = getSharedPreferences("cor", 0);
        this.sim = new AlertDialog.Builder(this);
        this.seek = getSharedPreferences("seek", 0);
        this.tt = getSharedPreferences("tt", 0);
        this.pts = new AlertDialog.Builder(this);
        this.switch1.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.2
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
            }
        });
        this.button2.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                try {
                    AreavipActivity.this.startActivity(AreavipActivity.this.getPackageManager().getLaunchIntentForPackage("com.dts.freefireth"));
                    Toast.makeText(AreavipActivity.this, Html.fromHtml("<font color='#08FF4A'><font face='bold'><b>Conectado</c></b></font>"), 0).show();
                } catch (Exception e) {
                    Toast.makeText(AreavipActivity.this, Html.fromHtml("<font color='#FF0F00'><font face='bold'><b>Jogo não encontrado</c></b></font>"), 0).show();
                }
            }
        });
        this._netcod_request_listener = new AnonymousClass4();
        this._Garena_request_listener = new RequestNetwork.RequestListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.5
            @Override // com.jatodoshackers.returnsffh4v151.RequestNetwork.RequestListener
            public void onResponse(String str, String str2, HashMap<String, Object> map) {
            }

            @Override // com.jatodoshackers.returnsffh4v151.RequestNetwork.RequestListener
            public void onErrorResponse(String str, String str2) {
            }
        };
        this.whenAppISClosed_onCompleteListener = new OnCompleteListener<InstanceIdResult>() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.6
            @Override // com.google.android.gms.tasks.OnCompleteListener
            public void onComplete(Task<InstanceIdResult> task) {
                task.isSuccessful();
                task.getResult().getToken();
                if (task.getException() != null) {
                    task.getException().getMessage();
                }
            }
        };
        this._fbdb_child_listener = new ChildEventListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.7
            @Override // com.google.firebase.database.ChildEventListener
            public void onChildAdded(DataSnapshot dataSnapshot, String str) {
                GenericTypeIndicator<HashMap<String, Object>> genericTypeIndicator = new GenericTypeIndicator<HashMap<String, Object>>() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.7.1
                };
                dataSnapshot.getKey();
            }

            @Override // com.google.firebase.database.ChildEventListener
            public void onChildChanged(DataSnapshot dataSnapshot, String str) {
                GenericTypeIndicator<HashMap<String, Object>> genericTypeIndicator = new GenericTypeIndicator<HashMap<String, Object>>() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.7.2
                };
                dataSnapshot.getKey();
            }

            @Override // com.google.firebase.database.ChildEventListener
            public void onChildMoved(DataSnapshot dataSnapshot, String str) {
            }

            @Override // com.google.firebase.database.ChildEventListener
            public void onChildRemoved(DataSnapshot dataSnapshot) {
                GenericTypeIndicator<HashMap<String, Object>> genericTypeIndicator = new GenericTypeIndicator<HashMap<String, Object>>() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.7.3
                };
                dataSnapshot.getKey();
            }

            @Override // com.google.firebase.database.ChildEventListener
            public void onCancelled(DatabaseError databaseError) {
                databaseError.getCode();
                databaseError.getMessage();
            }
        };
        this.fbdb.addChildEventListener(this._fbdb_child_listener);
        this._api_request_listener = new RequestNetwork.RequestListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.8
            @Override // com.jatodoshackers.returnsffh4v151.RequestNetwork.RequestListener
            public void onResponse(String str, String str2, HashMap<String, Object> map) {
                AreavipActivity.this.garena = (HashMap) new Gson().fromJson(str2, new TypeToken<HashMap<String, Object>>() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.8.1
                }.getType());
                try {
                    AreavipActivity.this.check_error = AreavipActivity.this.garena.get(NotificationCompat.CATEGORY_STATUS).toString();
                } catch (Exception e) {
                    AreavipActivity.this.check_ban = AreavipActivity.this.garena.get("data").toString();
                }
                try {
                    AreavipActivity.this.check_ban = AreavipActivity.this.garena.get("data").toString();
                } catch (Exception e2) {
                    AreavipActivity.this.check_error = AreavipActivity.this.garena.get(NotificationCompat.CATEGORY_STATUS).toString();
                }
            }

            @Override // com.jatodoshackers.returnsffh4v151.RequestNetwork.RequestListener
            public void onErrorResponse(String str, String str2) {
                SketchwareUtil.showMessage(AreavipActivity.this.getApplicationContext(), "Sem conexão a internet.");
            }
        };
        this._drawer_linear10.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.9
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                AreavipActivity.this.sed.setAction("android.intent.action.VIEW");
                AreavipActivity.this.sed.setData(Uri.parse(((HashMap) AreavipActivity.this.maplist.get(0)).get("linkjatotutorial").toString()));
                AreavipActivity.this.startActivity(AreavipActivity.this.sed);
            }
        });
        this._drawer_linear20.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.10
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (!((HashMap) AreavipActivity.this.maplist.get(0)).get("keytutorial").toString().equals("sim")) {
                    SketchwareUtil.showMessage(AreavipActivity.this.getApplicationContext(), ((HashMap) AreavipActivity.this.maplist.get(0)).get("toastkey").toString());
                    return;
                }
                AreavipActivity.this.sed.setAction("android.intent.action.VIEW");
                AreavipActivity.this.sed.setData(Uri.parse(((HashMap) AreavipActivity.this.maplist.get(0)).get("linktutorial1").toString()));
                AreavipActivity.this.startActivity(AreavipActivity.this.sed);
            }
        });
        this._drawer_linear22.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.11
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                AreavipActivity.this.sed.setAction("android.intent.action.VIEW");
                AreavipActivity.this.sed.setData(Uri.parse(((HashMap) AreavipActivity.this.maplist.get(0)).get("linkwebsite").toString()));
                AreavipActivity.this.startActivity(AreavipActivity.this.sed);
            }
        });
        this._drawer_linear24.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.12
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                AreavipActivity.this.testes.setClass(AreavipActivity.this.getApplicationContext(), InicioDownloadsActivity.class);
                AreavipActivity.this.testes.putExtra("zap", ((HashMap) AreavipActivity.this.maplist.get(0)).get("grupozap").toString());
                AreavipActivity.this.startActivity(AreavipActivity.this.testes);
            }
        });
        this._drawer_linear35.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.13
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (AreavipActivity.this.language.equals("português")) {
                    try {
                        AreavipActivity.this.vip.setTitle("FFH4X VIP");
                        AreavipActivity.this.vip.setMessage(((HashMap) AreavipActivity.this.maplist.get(0)).get("textvipdialogo1").toString());
                        AreavipActivity.this.vip.setPositiveButton("COMPRAR", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.13.1
                            @Override // android.content.DialogInterface.OnClickListener
                            public void onClick(DialogInterface dialogInterface, int i) {
                                AreavipActivity.this.rll.setAction("android.intent.action.VIEW");
                                AreavipActivity.this.rll.setData(Uri.parse(((HashMap) AreavipActivity.this.maplist.get(0)).get("jatourlvenda").toString()));
                                AreavipActivity.this.startActivity(AreavipActivity.this.rll);
                            }
                        });
                        AreavipActivity.this.vip.setNegativeButton("CANCELAR", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.13.2
                            @Override // android.content.DialogInterface.OnClickListener
                            public void onClick(DialogInterface dialogInterface, int i) {
                            }
                        });
                        AreavipActivity.this.vip.create().show();
                        return;
                    } catch (Exception e) {
                        SketchwareUtil.showMessage(AreavipActivity.this.getApplicationContext(), "OCORREU UM ERRO");
                        return;
                    }
                }
                SketchwareUtil.showMessage(AreavipActivity.this.getApplicationContext(), "ONLY FOR BRAZIL ");
            }
        });
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$4, reason: invalid class name */
    class AnonymousClass4 implements RequestNetwork.RequestListener {
        AnonymousClass4() {
        }

        @Override // com.jatodoshackers.returnsffh4v151.RequestNetwork.RequestListener
        public void onResponse(String str, String str2, HashMap<String, Object> map) {
            AreavipActivity.this.maplist = (ArrayList) new Gson().fromJson(str2, new TypeToken<ArrayList<HashMap<String, Object>>>() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.4.1
            }.getType());
            if (AreavipActivity.this.maplist.size() == 0) {
                AreavipActivity.this._aProGress(false);
                return;
            }
            AreavipActivity.this._aProGress(false);
            if (!((HashMap) AreavipActivity.this.maplist.get(0)).get("AbrirDesban").toString().equals("sim")) {
                SketchwareUtil.showMessage(AreavipActivity.this.getApplicationContext(), ((HashMap) AreavipActivity.this.maplist.get(0)).get("ToastError").toString());
                AreavipActivity.this.finish();
                return;
            }
            Glide.with(AreavipActivity.this.getApplicationContext()).load(Uri.parse(((HashMap) AreavipActivity.this.maplist.get(0)).get("imgfreefire").toString())).into(AreavipActivity.this.imageview1);
            Glide.with(AreavipActivity.this.getApplicationContext()).load(Uri.parse(((HashMap) AreavipActivity.this.maplist.get(0)).get("imgfreefiremax").toString())).into(AreavipActivity.this.imageview2);
            AreavipActivity.this.textview11.setText(((HashMap) AreavipActivity.this.maplist.get(0)).get("versionff").toString());
            AreavipActivity.this.textview10.setText(((HashMap) AreavipActivity.this.maplist.get(0)).get("versionffmax").toString());
            AreavipActivity.this.switch1.setEnabled(true);
            AreavipActivity.this.language = Locale.getDefault().getDisplayLanguage();
            AreavipActivity.this.switch1.setOnCheckedChangeListener(new AnonymousClass2());
            AreavipActivity.this.language = Locale.getDefault().getDisplayLanguage();
            if (AreavipActivity.this.language.equals("português")) {
                AreavipActivity.this._brasil();
                AreavipActivity.this.button4.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.4.3
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        AreavipActivity.this._VerificarReward();
                    }
                });
                AreavipActivity.this.switch2.setOnCheckedChangeListener(new C01434());
            } else {
                AreavipActivity.this._gringos();
                AreavipActivity.this.button4.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.4.5
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        AreavipActivity.this._CheckInd();
                    }
                });
                AreavipActivity.this.switch2.setOnCheckedChangeListener(new AnonymousClass6());
            }
            if (((HashMap) AreavipActivity.this.maplist.get(0)).get("statubar").toString().equals("novo")) {
                AreavipActivity.this.getSupportActionBar().setTitle((CharSequence) null);
                AreavipActivity.this.getSupportActionBar().setDisplayShowTitleEnabled(false);
                AreavipActivity.this._toolbar.setContentInsetStartWithNavigation(0);
                AreavipActivity.this._toolbar.setContentInsetsAbsolute(0, 0);
                AreavipActivity.this.tools.removeView(AreavipActivity.this.tool);
                AreavipActivity.this._toolbar.addView(AreavipActivity.this.tool);
                AreavipActivity.this.datess.setText(((HashMap) AreavipActivity.this.maplist.get(0)).get("textodatas").toString());
            } else {
                AreavipActivity.this.setTitle("FFH4X PRO");
            }
            AreavipActivity.this.dgalertas.setTitle(((HashMap) AreavipActivity.this.maplist.get(0)).get("dgtitlepro").toString());
            AreavipActivity.this.dgalertas.setMessage(((HashMap) AreavipActivity.this.maplist.get(0)).get("dgmessagepro").toString());
            AreavipActivity.this.dgalertas.setPositiveButton("OK", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.4.7
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i) {
                    AreavipActivity.this._Linkify(AreavipActivity.this.textview23, ((HashMap) AreavipActivity.this.maplist.get(0)).get("cor").toString());
                    AreavipActivity.this._Linkify(AreavipActivity.this.textview18, ((HashMap) AreavipActivity.this.maplist.get(0)).get("cor").toString());
                    AreavipActivity.this._Linkify(AreavipActivity.this.textview20, ((HashMap) AreavipActivity.this.maplist.get(0)).get("cor").toString());
                }
            });
            AreavipActivity.this.dgalertas.setCancelable(false);
            AreavipActivity.this.dgalertas.create().show();
        }

        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$4$2, reason: invalid class name */
        class AnonymousClass2 implements CompoundButton.OnCheckedChangeListener {
            AnonymousClass2() {
            }

            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    if (AreavipActivity.this.language.equals("português")) {
                        AlertDialog.Builder builder = new AlertDialog.Builder(AreavipActivity.this);
                        View viewInflate = AreavipActivity.this.getLayoutInflater().inflate(R.layout.key, (ViewGroup) null);
                        builder.setView(viewInflate);
                        final EditText editText = (EditText) viewInflate.findViewById(R.id.edittext1);
                        Button button = (Button) viewInflate.findViewById(R.id.button111111111111111);
                        button.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.4.2.1
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view) {
                                ClipData primaryClip = ((ClipboardManager) AreavipActivity.this.getSystemService("clipboard")).getPrimaryClip();
                                if (primaryClip == null) {
                                    AreavipActivity.this.showMessage("Nenhum texto copiado!");
                                } else {
                                    editText.setText(primaryClip.getItemAt(0).getText().toString());
                                    AreavipActivity.this.showMessage("Código colado com sucesso");
                                }
                            }
                        });
                        builder.setTitle("Atenção");
                        builder.setPositiveButton("Confirmar", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.4.2.2
                            @Override // android.content.DialogInterface.OnClickListener
                            public void onClick(DialogInterface dialogInterface, int i) {
                                if (editText.getText().toString().equals(((HashMap) AreavipActivity.this.maplist.get(0)).get("codigodesban").toString())) {
                                    AreavipActivity.this.switch1.setThumbTintList(ColorStateList.valueOf(-8978685));
                                    AreavipActivity.this.switch1.setTrackTintList(ColorStateList.valueOf(-8978685));
                                    AreavipActivity.this.ffdata.setTitle(Html.fromHtml("<font color=\"#FF0000\">Em processo!</font>"));
                                    AreavipActivity.this.ffdata.setMessage(Html.fromHtml("<font color=\"#B0BEC5\">Parabéns, sua conta será desbanida dentro de 5 a 26 dias úteis por semana, aguarde o prazo para acessá-la novamente!<br/><br/>⚡ Se você quiser remover o banimento ainda hoje sem precisar esperar dias, basta usar a opção de desbanir na Hora e seguir os passos, quando terminar você pode desbanir a conta apenas usando o ID!</font>"));
                                    AreavipActivity.this.ffdata.setPositiveButton(Html.fromHtml("<font color=\"#FF0000\">Okay!</font>"), new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.4.2.2.1
                                        @Override // android.content.DialogInterface.OnClickListener
                                        public void onClick(DialogInterface dialogInterface2, int i2) {
                                        }
                                    });
                                    AreavipActivity.this.ffdata.setCancelable(false);
                                    AreavipActivity.this.ffdata.create().show();
                                    return;
                                }
                                AreavipActivity.this.switch1.setChecked(false);
                                SketchwareUtil.showMessage(AreavipActivity.this.getApplicationContext(), ((HashMap) AreavipActivity.this.maplist.get(0)).get("toastfreeinvalid").toString());
                                AreavipActivity.this.aaaad.setAction("android.intent.action.VIEW");
                                AreavipActivity.this.aaaad.setData(Uri.parse(((HashMap) AreavipActivity.this.maplist.get(0)).get("linkmeuvideo").toString()));
                                AreavipActivity.this.startActivity(AreavipActivity.this.aaaad);
                            }
                        });
                        builder.setNegativeButton("PEGAR CÓDIGO", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.4.2.3
                            @Override // android.content.DialogInterface.OnClickListener
                            public void onClick(DialogInterface dialogInterface, int i) {
                                AreavipActivity.this.switch1.setChecked(false);
                                AreavipActivity.this.switch1.setThumbTintList(ColorStateList.valueOf(SupportMenu.CATEGORY_MASK));
                                AreavipActivity.this.switch1.setTrackTintList(ColorStateList.valueOf(ViewCompat.MEASURED_STATE_MASK));
                                AreavipActivity.this.aaaad.setAction("android.intent.action.VIEW");
                                AreavipActivity.this.aaaad.setData(Uri.parse(((HashMap) AreavipActivity.this.maplist.get(0)).get("linkmeuvideo").toString()));
                                AreavipActivity.this.startActivity(AreavipActivity.this.aaaad);
                            }
                        });
                        builder.setNeutralButton(((HashMap) AreavipActivity.this.maplist.get(0)).get("botaoneutrodesban").toString(), new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.4.2.4
                            @Override // android.content.DialogInterface.OnClickListener
                            public void onClick(DialogInterface dialogInterface, int i) {
                                if (((HashMap) AreavipActivity.this.maplist.get(0)).get("chavedesban").toString().equals("mostrartutorial")) {
                                    AreavipActivity.this.switch1.setChecked(false);
                                    AreavipActivity.this.aaaad.setAction("android.intent.action.VIEW");
                                    AreavipActivity.this.aaaad.setData(Uri.parse(((HashMap) AreavipActivity.this.maplist.get(0)).get("linkdialogdesban").toString()));
                                    AreavipActivity.this.startActivity(AreavipActivity.this.aaaad);
                                    return;
                                }
                                AreavipActivity.this.switch1.setChecked(false);
                                SketchwareUtil.showMessage(AreavipActivity.this.getApplicationContext(), ((HashMap) AreavipActivity.this.maplist.get(0)).get("vertutorialdesban").toString());
                            }
                        });
                        builder.setCancelable(false);
                        builder.create().show();
                        return;
                    }
                    AlertDialog.Builder builder2 = new AlertDialog.Builder(AreavipActivity.this);
                    View viewInflate2 = AreavipActivity.this.getLayoutInflater().inflate(R.layout.key, (ViewGroup) null);
                    builder2.setView(viewInflate2);
                    final EditText editText2 = (EditText) viewInflate2.findViewById(R.id.edittext1);
                    Button button2 = (Button) viewInflate2.findViewById(R.id.button111111111111111);
                    ((TextView) viewInflate2.findViewById(R.id.textview1)).setText("You must connect to the server to delete your account. use the same code to unban accounts, the same one that is on the website. Right after using, click on \"Start Game\" and your account will be back soon! :) \nVersion: V145");
                    button2.setText("PUT CODE");
                    button2.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.4.2.5
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            ClipData primaryClip = ((ClipboardManager) AreavipActivity.this.getSystemService("clipboard")).getPrimaryClip();
                            if (primaryClip == null) {
                                AreavipActivity.this.showMessage("No text copied!");
                            } else {
                                editText2.setText(primaryClip.getItemAt(0).getText().toString());
                                AreavipActivity.this.showMessage("Code pasted successfully");
                            }
                        }
                    });
                    builder2.setTitle("Attention");
                    builder2.setPositiveButton("Confirm", new AnonymousClass6(editText2));
                    builder2.setNegativeButton("GET CODE", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.4.2.7
                        @Override // android.content.DialogInterface.OnClickListener
                        public void onClick(DialogInterface dialogInterface, int i) {
                            AreavipActivity.this.switch1.setChecked(false);
                            AreavipActivity.this.aaaad.setAction("android.intent.action.VIEW");
                            AreavipActivity.this.aaaad.setData(Uri.parse(((HashMap) AreavipActivity.this.maplist.get(0)).get("linkmeuvideo").toString()));
                            AreavipActivity.this.startActivity(AreavipActivity.this.aaaad);
                        }
                    });
                    builder2.setNeutralButton(((HashMap) AreavipActivity.this.maplist.get(0)).get("botaoneutrodesban").toString(), new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.4.2.8
                        @Override // android.content.DialogInterface.OnClickListener
                        public void onClick(DialogInterface dialogInterface, int i) {
                            if (((HashMap) AreavipActivity.this.maplist.get(0)).get("chavedesban").toString().equals("mostrartutorial")) {
                                AreavipActivity.this.switch1.setChecked(false);
                                AreavipActivity.this.aaaad.setAction("android.intent.action.VIEW");
                                AreavipActivity.this.aaaad.setData(Uri.parse(((HashMap) AreavipActivity.this.maplist.get(0)).get("linkdialogdesban").toString()));
                                AreavipActivity.this.startActivity(AreavipActivity.this.aaaad);
                                return;
                            }
                            AreavipActivity.this.switch1.setChecked(false);
                            SketchwareUtil.showMessage(AreavipActivity.this.getApplicationContext(), ((HashMap) AreavipActivity.this.maplist.get(0)).get("vertutorialdesban").toString());
                        }
                    });
                    builder2.setCancelable(false);
                    builder2.create().show();
                    return;
                }
                AreavipActivity.this.switch1.setThumbTintList(ColorStateList.valueOf(SupportMenu.CATEGORY_MASK));
                AreavipActivity.this.switch1.setTrackTintList(ColorStateList.valueOf(ViewCompat.MEASURED_STATE_MASK));
            }

            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$4$2$6, reason: invalid class name */
            class AnonymousClass6 implements DialogInterface.OnClickListener {
                private final /* synthetic */ EditText val$edittext1;

                AnonymousClass6(EditText editText) {
                    this.val$edittext1 = editText;
                }

                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i) {
                    if (!this.val$edittext1.getText().toString().equals(((HashMap) AreavipActivity.this.maplist.get(0)).get("codigodesban").toString())) {
                        AreavipActivity.this.switch1.setChecked(false);
                        SketchwareUtil.showMessage(AreavipActivity.this.getApplicationContext(), "INVALID TEXT, SEARCH THE SITE!");
                        AreavipActivity.this.aaaad.setAction("android.intent.action.VIEW");
                        AreavipActivity.this.aaaad.setData(Uri.parse(((HashMap) AreavipActivity.this.maplist.get(0)).get("linkmeuvideo").toString()));
                        AreavipActivity.this.startActivity(AreavipActivity.this.aaaad);
                        return;
                    }
                    AreavipActivity.this._loadingdialog(true, "Unbanning your account, please wait...");
                    AreavipActivity.this.ccd = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.4.2.6.1
                        @Override // java.util.TimerTask, java.lang.Runnable
                        public void run() {
                            AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.4.2.6.1.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    AreavipActivity.this._loadingdialog(false, "");
                                    if (!((HashMap) AreavipActivity.this.maplist.get(0)).get("HabilitarDesbanFree").toString().equals(DebugKt.DEBUG_PROPERTY_VALUE_ON)) {
                                        AreavipActivity.this.switch1.setChecked(false);
                                        AreavipActivity.this.ffdata.setTitle(Html.fromHtml("<font color=\"#FF0000\">Information</font>"));
                                        AreavipActivity.this.ffdata.setMessage(((HashMap) AreavipActivity.this.maplist.get(0)).get("DesbanFreeDialogTextEN").toString());
                                        AreavipActivity.this.ffdata.setPositiveButton(Html.fromHtml("<font color=\"#FF0000\">Ok</font>"), new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.4.2.6.1.1.2
                                            @Override // android.content.DialogInterface.OnClickListener
                                            public void onClick(DialogInterface dialogInterface2, int i2) {
                                            }
                                        });
                                        AreavipActivity.this.ffdata.setCancelable(false);
                                        AreavipActivity.this.ffdata.create().show();
                                        return;
                                    }
                                    AreavipActivity.this.ffdata.setTitle(Html.fromHtml("<font color=\"#FF0000\">In process!</font>"));
                                    AreavipActivity.this.ffdata.setMessage(Html.fromHtml("<font color=\"#B0BEC5\">Congratulations, your account will be unbanned within 5 to 23 business days a week, wait for the deadline to re-enter it!<br/><br/>⚡ If you want to remove the ban even today without having to wait days, just use the unban option right away and follow the steps, when you finish you can unban the account just using the ID!</font>"));
                                    AreavipActivity.this.ffdata.setPositiveButton(Html.fromHtml("<font color=\"#FF0000\">Okay!</font>"), new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.4.2.6.1.1.1
                                        @Override // android.content.DialogInterface.OnClickListener
                                        public void onClick(DialogInterface dialogInterface2, int i2) {
                                        }
                                    });
                                    AreavipActivity.this.ffdata.setCancelable(false);
                                    AreavipActivity.this.ffdata.create().show();
                                }
                            });
                        }
                    };
                    AreavipActivity.this._timer.schedule(AreavipActivity.this.ccd, 3000L);
                }
            }
        }

        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$4$4, reason: invalid class name and collision with other inner class name */
        class C01434 implements CompoundButton.OnCheckedChangeListener {
            C01434() {
            }

            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    AreavipActivity.this.switch2.setEnabled(false);
                    AreavipActivity.this.switch2.setThumbTintList(ColorStateList.valueOf(-8978685));
                    AreavipActivity.this.switch2.setTrackTintList(ColorStateList.valueOf(-8978685));
                    AreavipActivity.this.progressbar3.setVisibility(0);
                    AreavipActivity.this.textview29.setVisibility(0);
                    AreavipActivity.this.switch2.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.4.4.1
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                        }
                    });
                    AreavipActivity.this.textview22.setVisibility(8);
                    AreavipActivity.this.progressbar2.setVisibility(8);
                    AreavipActivity.this.button4.setVisibility(8);
                    AreavipActivity.this.textview23.setVisibility(8);
                    AreavipActivity.this.tempo = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.4.4.2
                        @Override // java.util.TimerTask, java.lang.Runnable
                        public void run() {
                            AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.4.4.2.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    AreavipActivity.this.switch2.setChecked(false);
                                    AreavipActivity.this.switch2.setThumbTintList(ColorStateList.valueOf(SupportMenu.CATEGORY_MASK));
                                    AreavipActivity.this.switch2.setTrackTintList(ColorStateList.valueOf(ViewCompat.MEASURED_STATE_MASK));
                                    AreavipActivity.this.switch2.setEnabled(true);
                                    AreavipActivity.this.progressbar3.setVisibility(8);
                                    AreavipActivity.this.textview29.setVisibility(8);
                                    AreavipActivity.this.textview22.setVisibility(0);
                                    AreavipActivity.this.progressbar2.setVisibility(0);
                                    AreavipActivity.this.button4.setVisibility(0);
                                    AreavipActivity.this.textview23.setVisibility(0);
                                    AreavipActivity.this._ViewFadeIn(AreavipActivity.this.textview22, 400.0d);
                                    AreavipActivity.this._ViewFadeIn(AreavipActivity.this.progressbar2, 800.0d);
                                    AreavipActivity.this._ViewFadeIn(AreavipActivity.this.button4, 1200.0d);
                                    AreavipActivity.this._ViewFadeIn(AreavipActivity.this.textview23, 1600.0d);
                                }
                            });
                        }
                    };
                    AreavipActivity.this._timer.schedule(AreavipActivity.this.tempo, 4000L);
                }
            }
        }

        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$4$6, reason: invalid class name */
        class AnonymousClass6 implements CompoundButton.OnCheckedChangeListener {
            AnonymousClass6() {
            }

            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    AreavipActivity.this.switch2.setEnabled(false);
                    AreavipActivity.this.progressbar3.setVisibility(0);
                    AreavipActivity.this.textview29.setVisibility(0);
                    AreavipActivity.this.switch2.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.4.6.1
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                        }
                    });
                    AreavipActivity.this.textview22.setVisibility(8);
                    AreavipActivity.this.progressbar2.setVisibility(8);
                    AreavipActivity.this.button4.setVisibility(8);
                    AreavipActivity.this.textview23.setVisibility(8);
                    AreavipActivity.this.tempo = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.4.6.2
                        @Override // java.util.TimerTask, java.lang.Runnable
                        public void run() {
                            AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.4.6.2.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    AreavipActivity.this.switch2.setChecked(false);
                                    AreavipActivity.this.switch2.setEnabled(true);
                                    AreavipActivity.this.progressbar3.setVisibility(8);
                                    AreavipActivity.this.textview29.setVisibility(8);
                                    AreavipActivity.this.textview22.setVisibility(0);
                                    AreavipActivity.this.progressbar2.setVisibility(0);
                                    AreavipActivity.this.button4.setVisibility(0);
                                    AreavipActivity.this.textview23.setVisibility(0);
                                    AreavipActivity.this._ViewFadeIn(AreavipActivity.this.textview22, 400.0d);
                                    AreavipActivity.this._ViewFadeIn(AreavipActivity.this.progressbar2, 800.0d);
                                    AreavipActivity.this._ViewFadeIn(AreavipActivity.this.button4, 1200.0d);
                                    AreavipActivity.this._ViewFadeIn(AreavipActivity.this.textview23, 1600.0d);
                                }
                            });
                        }
                    };
                    AreavipActivity.this._timer.schedule(AreavipActivity.this.tempo, 4000L);
                }
            }
        }

        @Override // com.jatodoshackers.returnsffh4v151.RequestNetwork.RequestListener
        public void onErrorResponse(String str, String str2) {
            if (AreavipActivity.this.language.equals("português")) {
                SketchwareUtil.showMessage(AreavipActivity.this.getApplicationContext(), "Nenhuma resposta do servidor.");
                AreavipActivity.this.finish();
            } else {
                SketchwareUtil.showMessage(AreavipActivity.this.getApplicationContext(), "No response from the server.");
                AreavipActivity.this.finish();
            }
        }
    }

    private void initializeLogic() {
        _aProGress(true);
        this.netcod.startRequestNetwork("GET", "https://ronaldomods1.github.io/painel-desban-pro-v2/", "", this._netcod_request_listener);
        this.switch1.setEnabled(false);
        this.language = Locale.getDefault().getDisplayLanguage();
        if (this.language.equals("português")) {
            this.t = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.14
                @Override // java.util.TimerTask, java.lang.Runnable
                public void run() {
                    AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.14.1
                        @Override // java.lang.Runnable
                        public void run() {
                            AreavipActivity.this.cl = Calendar.getInstance();
                            AreavipActivity.this.textviehoras.setText(new SimpleDateFormat("HH:mm:ss").format(AreavipActivity.this.cl.getTime()));
                            AreavipActivity.this.textDatas.setText(new SimpleDateFormat("EEEE, ").format(AreavipActivity.this.cl.getTime()).concat(new SimpleDateFormat("dd ").format(AreavipActivity.this.cl.getTime()).concat("de ".concat(new SimpleDateFormat("MMMM").format(AreavipActivity.this.cl.getTime()).concat(", ".concat(new SimpleDateFormat("yyyy").format(AreavipActivity.this.cl.getTime())))))));
                        }
                    });
                }
            };
            this._timer.scheduleAtFixedRate(this.t, 100L, 100L);
        } else {
            this.t = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.15
                @Override // java.util.TimerTask, java.lang.Runnable
                public void run() {
                    AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.15.1
                        @Override // java.lang.Runnable
                        public void run() {
                            AreavipActivity.this.cl = Calendar.getInstance();
                            AreavipActivity.this.textviehoras.setText(new SimpleDateFormat("HH:mm:ss").format(AreavipActivity.this.cl.getTime()));
                            AreavipActivity.this.textDatas.setText(new SimpleDateFormat("EEEE, ").format(AreavipActivity.this.cl.getTime()).concat(new SimpleDateFormat("dd ").format(AreavipActivity.this.cl.getTime()).concat("- ".concat(new SimpleDateFormat("MMMM").format(AreavipActivity.this.cl.getTime()).concat(", ".concat(new SimpleDateFormat("yyyy").format(AreavipActivity.this.cl.getTime())))))));
                        }
                    });
                }
            };
            this._timer.scheduleAtFixedRate(this.t, 100L, 100L);
        }
        _ripple_on_linear(this._drawer_linear10, "#9E9E9E", "#FF292940");
        _ripple_on_linear(this._drawer_linear20, "#9E9E9E", "#FF292940");
        _ripple_on_linear(this._drawer_linear22, "#9E9E9E", "#FF292940");
        _ripple_on_linear(this._drawer_linear24, "#9E9E9E", "#FF292940");
        _ripple_on_linear(this._drawer_linear35, "#9E9E9E", "#FF292940");
        this.d9 = new AlertDialog.Builder(this, 4);
        this.vip = new AlertDialog.Builder(this, 5);
        this.textview36.setEllipsize(TextUtils.TruncateAt.MARQUEE);
        this.textview36.setMarqueeRepeatLimit(-1);
        this.textview36.setSingleLine(true);
        this.textview36.setSelected(true);
        this.progressbar2.setProgressTintList(ColorStateList.valueOf(SupportMenu.CATEGORY_MASK));
        this.progressbar2.setVisibility(8);
        this.textview29.setVisibility(8);
        this.textview22.setVisibility(8);
        this.progressbar3.setVisibility(8);
        this.button4.setVisibility(8);
        this.textview23.setVisibility(8);
        this.linear10.setVisibility(8);
        this.progressbar3.setIndeterminateTintList(ColorStateList.valueOf(Color.parseColor("#FF0000")));
        this.ffdata = new AlertDialog.Builder(this, 4);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(Color.parseColor("#FFFF0000"));
        gradientDrawable.setCornerRadii(new float[]{16.0f, 16.0f, 16.0f, 16.0f, 16.0f, 16.0f, 16.0f, 16.0f});
        gradientDrawable.setStroke(4, Color.parseColor("#FFFFFFFF"));
        this.button2.setBackground(new RippleDrawable(new ColorStateList(new int[][]{new int[0]}, new int[]{Color.parseColor("#FFFFFFFF")}), gradientDrawable, null));
        this.dgvolt = new AlertDialog.Builder(this, 4);
        this.d9 = new AlertDialog.Builder(this, 4);
        String str = Build.VERSION.RELEASE;
        this.language = Locale.getDefault().getDisplayLanguage();
        this.dgalertas = new AlertDialog.Builder(this, 4);
        this.d9 = new AlertDialog.Builder(this, 4);
        this.textview17.setText(this.language);
        this.textview14.setText(str);
        this.switch1.setThumbTintList(ColorStateList.valueOf(SupportMenu.CATEGORY_MASK));
        this.switch1.setTrackTintList(ColorStateList.valueOf(ViewCompat.MEASURED_STATE_MASK));
        this.switch2.setThumbTintList(ColorStateList.valueOf(SupportMenu.CATEGORY_MASK));
        this.switch2.setTrackTintList(ColorStateList.valueOf(ViewCompat.MEASURED_STATE_MASK));
    }

    @Override // androidx.activity.ComponentActivity, android.app.Activity
    public void onBackPressed() {
        this.top.setMessage("Deseja Sair do FFH4X PRO?");
        this.top.setPositiveButton("Sim", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.16
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                AreavipActivity.this.finish();
            }
        });
        this.top.setNegativeButton("Cancelar", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.17
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
            }
        });
        this.top.create().show();
    }

    @Override // android.app.Activity
    public boolean onCreateOptionsMenu(Menu menu) {
        MenuItem menuItemAdd = menu.add(0, 0, 0, "Grupo Telegram");
        menuItemAdd.setIcon(R.drawable.tll);
        menuItemAdd.setShowAsAction(2);
        MenuItem menuItemAdd2 = menu.add(0, 1, 0, "Mudar Layout");
        menuItemAdd2.setIcon(R.drawable.ic_brush_white);
        menuItemAdd2.setShowAsAction(2);
        MenuItem menuItemAdd3 = menu.add(0, 2, 0, "Language");
        menuItemAdd3.setIcon(R.drawable.idi);
        menuItemAdd3.setShowAsAction(2);
        return super.onCreateOptionsMenu(menu);
    }

    @Override // android.app.Activity
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        int itemId = menuItem.getItemId();
        if (itemId == 0) {
            this.sed.setAction("android.intent.action.VIEW");
            this.sed.setData(Uri.parse(this.maplist.get(0).get("linkjatotutorial").toString()));
            startActivity(this.sed);
        }
        if (itemId == 1) {
            AlertDialog.Builder builder = new AlertDialog.Builder(this);
            View viewInflate = getLayoutInflater().inflate(R.layout.temanovo, (ViewGroup) null);
            builder.setView(viewInflate);
            CheckBox checkBox = (CheckBox) viewInflate.findViewById(R.id.checkbox1);
            builder.setTitle("Layout novo");
            if (this.tt.getString("check", "").equals("new")) {
                checkBox.setChecked(true);
                _FundoOn();
            } else {
                checkBox.setChecked(false);
                _FundoOff();
            }
            builder.setPositiveButton("Aplicar", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.18
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i) {
                }
            });
            checkBox.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.19
                @Override // android.widget.CompoundButton.OnCheckedChangeListener
                public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                    if (z) {
                        AreavipActivity.this.tt.edit().putString("check", "new").commit();
                        AreavipActivity.this.tt.edit().putString("backgrounds", "padrao").commit();
                        AreavipActivity.this._FundoOn();
                    } else {
                        AreavipActivity.this.tt.edit().remove("check").commit();
                        AreavipActivity.this.tt.edit().remove("backgrounds").commit();
                        AreavipActivity.this._FundoOff();
                    }
                }
            });
            builder.create().show();
        }
        if (itemId == 2) {
            _DialogIdioma();
        }
        return super.onOptionsItemSelected(menuItem);
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onResume() {
        super.onResume();
        if (this.jad.getString("fundonovo", "").equals("sim")) {
            _FundoOff();
        }
        if (this.jad.getString("fundonovo2", "").equals("sim")) {
            _FundoOn();
        }
        if (this.jad.getString("fundonovo3", "").equals("sim")) {
            _Fundonew2();
        }
        if (this.seek.getString("seek1", "").equals("1")) {
            _Cor1();
        }
        if (this.seek.getString("seek2", "").equals(ExifInterface.GPS_MEASUREMENT_2D)) {
            _Cor2();
        }
        if (this.seek.getString("seek3", "").equals(ExifInterface.GPS_MEASUREMENT_3D)) {
            _Cor3();
        }
        if (this.seek.getString("seek4", "").equals("4")) {
            _Cor4();
        }
        if (this.seek.getString("seek5", "").equals("5")) {
            _Cor5();
        }
        if (this.seek.getString("padrao1", "").equals("1")) {
            if (Build.VERSION.SDK_INT >= 21) {
                Window window = getWindow();
                window.addFlags(Integer.MIN_VALUE);
                window.setStatusBarColor(-14079944);
            }
            getSupportActionBar().setBackgroundDrawable(new ColorDrawable(Color.parseColor("#FF292940")));
        }
        if (this.seek.getString("padrao2", "").equals(ExifInterface.GPS_MEASUREMENT_2D)) {
            if (Build.VERSION.SDK_INT >= 21) {
                Window window2 = getWindow();
                window2.addFlags(Integer.MIN_VALUE);
                window2.setStatusBarColor(-13882059);
            }
            getSupportActionBar().setBackgroundDrawable(new ColorDrawable(Color.parseColor("#FF2C2D35")));
        }
        if (this.tt.getString("check", "").equals("new")) {
            _FundoOn();
        } else {
            _FundoOff();
        }
    }

    public void _ripple_on_linear(View view, String str, String str2) {
        view.setBackground(new RippleDrawable(new ColorStateList(new int[][]{new int[0]}, new int[]{Color.parseColor(str)}), new ColorDrawable(Color.parseColor(str2)), null));
    }

    public void _ViewFadeIn(View view, double d) {
        AlphaAnimation alphaAnimation = new AlphaAnimation(0.0f, 1.0f);
        alphaAnimation.setDuration((long) d);
        AnimationSet animationSet = new AnimationSet(true);
        animationSet.addAnimation(alphaAnimation);
        view.startAnimation(animationSet);
    }

    public void _brasil() {
        this.textview20.setText(this.maplist.get(0).get("TextRewardUnban").toString());
        this.textview18.setText(this.maplist.get(0).get("textoexemplopt").toString());
        this.switch1.setText(this.maplist.get(0).get("textdesbanpt").toString());
        this.switch2.setText(this.maplist.get(0).get("textdesbanpropt").toString());
        this.textview29.setText("Carregando...");
        this.textview22.setText(this.maplist.get(0).get("textocliquespt").toString());
        this.textview23.setText(this.maplist.get(0).get("textoforcaspt").toString());
        this.button2.setText("Abrir Jogo");
        this.button3.setText("Abrir Jogo");
        this.textview13.setText("Versão do seu Android: ");
        this.textview16.setText("Idioma: ");
        this.textview12.setText("Informações");
        this.button4.setText("Completar 0/10");
        this._drawer_textview3.setText(this.maplist.get(0).get("textodraw1").toString());
        this._drawer_textview2.setText(this.maplist.get(0).get("textodraw2").toString());
        this._drawer_textview6.setText(this.maplist.get(0).get("textodraw3").toString());
        this._drawer_textview7.setText(this.maplist.get(0).get("textodraw4").toString());
        Glide.with(getApplicationContext()).load(Uri.parse(this.maplist.get(0).get("wppicon").toString())).into(this._drawer_imageview2);
        Glide.with(getApplicationContext()).load(Uri.parse(this.maplist.get(0).get("wppicon2").toString())).into(this._drawer_imageview3);
        Glide.with(getApplicationContext()).load(Uri.parse(this.maplist.get(0).get("wppicon3").toString())).into(this._drawer_imageview4);
    }

    public void _gringos() {
        this.textview20.setText(this.maplist.get(0).get("TextRewardUnbanTranslate").toString());
        this.switch1.setText(this.maplist.get(0).get("textdesbanen").toString());
        this.switch2.setText(this.maplist.get(0).get("textdesbanproen").toString());
        this.textview18.setText(this.maplist.get(0).get("textoexemploen").toString());
        this.textview29.setText("Loading...");
        this.textview22.setText(this.maplist.get(0).get("textocliquesen").toString());
        this.textview23.setText(this.maplist.get(0).get("textoforcasen").toString());
        this.button2.setText("open game");
        this.button3.setText("open game");
        this.textview13.setText("Version of your Android: ");
        this.textview16.setText("Language: ");
        this.textview12.setText("Information");
        this.button4.setText("Check 0/10");
        this._drawer_textview3.setText("This version will last for a short time, be quick and recover your account!");
        this._drawer_textview2.setText("Join the group");
        this._drawer_textview6.setText("Tutorial on how to get vip code");
        this._drawer_textview7.setText("Site to get vip codes");
        this._drawer_textview8.setText("Download apps and mods");
        this._drawer_textview9.setText("Updated version");
        this._drawer_linear35.setVisibility(8);
        this._drawer_linear36.setVisibility(8);
    }

    private class ProgDiagTask extends AsyncTask<String, Integer, String> {
        ProgressDialog prog;
        String filename = "";
        String result = "";
        double size = 0.0d;
        double sumCount = 0.0d;

        private ProgDiagTask() {
        }

        @Override // android.os.AsyncTask
        protected void onPreExecute() {
            super.onPreExecute();
            this.prog = new ProgressDialog(AreavipActivity.this);
            this.prog.setProgressStyle(1);
            this.prog.setMax(100);
            this.prog.setIndeterminate(false);
            this.prog.setCancelable(false);
            this.prog.setCanceledOnTouchOutside(false);
            this.prog.setTitle(((HashMap) AreavipActivity.this.maplist.get(0)).get("titulobb").toString());
            this.prog.setMessage("Conectando no servidor".concat(((HashMap) AreavipActivity.this.maplist.get(0)).get("obb64bit").toString()));
            this.prog.show();
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        public String doInBackground(String... strArr) {
            InputStream inputStream = null;
            try {
                this.filename = URLUtil.guessFileName(strArr[0], null, null);
                this.prog.setMessage("\n".concat(((HashMap) AreavipActivity.this.maplist.get(0)).get("obb64bit").toString()));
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
                FileOutputStream fileOutputStream = new FileOutputStream(new File(FileUtil.getExternalStorageDir().concat(((HashMap) AreavipActivity.this.maplist.get(0)).get("storage").toString().concat(((HashMap) AreavipActivity.this.maplist.get(0)).get("info2").toString()))));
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
            SketchwareUtil.showMessage(AreavipActivity.this.getApplicationContext(), "DESBANIDO COM SUCESSO!");
            AreavipActivity.this.ffdata.setTitle(Html.fromHtml("<font color=\"#FF0000\">Em proc----esso!</font>"));
            AreavipActivity.this.ffdata.setMessage(Html.fromHtml("<font color=\"#B0BEC5\">Parabéns, sua conta será desbanida dentro de 5 a 26 dias úteis por semana, aguarde o prazo para acessá-la novamente!<br/><br/>⚡ Se você quiser remover o banimento ainda hoje sem precisar esperar dias, basta usar a opção de desbanir na Hora e seguir os passos, quando terminar você pode desbanir a conta apenas usando o ID!</font>"));
            AreavipActivity.this.ffdata.setPositiveButton(Html.fromHtml("<font color=\"#FF0000\">Okay!</font>"), new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.ProgDiagTask.1
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i) {
                }
            });
            AreavipActivity.this.ffdata.setCancelable(false);
            AreavipActivity.this.ffdata.create().show();
            this.prog.dismiss();
        }
    }

    public void _InfoDownloads() {
    }

    public void _SetUoVips() {
        int i;
        AlertDialog.Builder builder = new AlertDialog.Builder(this);
        builder.setView(getLayoutInflater().inflate(R.layout.etapa, (ViewGroup) null));
        builder.setTitle("Permissões necessárias");
        builder.setPositiveButton("Entendi", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.20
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
                this.vc.setPositiveButton("ENTENDI", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.21
                    @Override // android.content.DialogInterface.OnClickListener
                    public void onClick(DialogInterface dialogInterface, int i4) {
                        int i5;
                        AreavipActivity.this.vc.setTitle("⚠️⚠️ Atenção !!!!");
                        AreavipActivity.this.vc.setMessage("\n⚙️PERMISSÃO NEGADA\n\nPARA CORRIGIR ESTE ERRO VOCÊ DEVE ABRIR O FREE FIRE, QUANDO CHEGA NA TELA DE CARREGAMENTO DA PARTIDA VOCÊ VOLTA PARA O FFH4X E ATIVA NOVAMENTE.\n\nPRESTA ATENÇÃO PÓS ESTOU ENSINANDO DIREITINHO ↖️♥️");
                        AreavipActivity.this.vc.setPositiveButton("ENTENDI", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.21.1
                            @Override // android.content.DialogInterface.OnClickListener
                            public void onClick(DialogInterface dialogInterface2, int i6) {
                            }
                        });
                        AreavipActivity.this.vc.setCancelable(false);
                        AlertDialog alertDialogCreate = AreavipActivity.this.vc.create();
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

    private void copyAssetFolder(String str, String str2) {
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

    public void _VerificarReward() {
        this.button4.setText("Verificando...");
        this.sed.setAction("android.intent.action.VIEW");
        this.sed.setData(Uri.parse(this.maplist.get(0).get("linkdialogdesban").toString()));
        startActivity(this.sed);
        _ConcluaEtapas();
        this.tempo = new AnonymousClass22();
        this._timer.schedule(this.tempo, 17000L);
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$22, reason: invalid class name */
    class AnonymousClass22 extends TimerTask {
        AnonymousClass22() {
        }

        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$22$1, reason: invalid class name */
        class AnonymousClass1 implements Runnable {
            AnonymousClass1() {
            }

            @Override // java.lang.Runnable
            public void run() {
                AreavipActivity.this.progressbar2.setProgress(1);
                AreavipActivity.this.button4.setText("Completar 1/10");
                AreavipActivity.this._Seitdia();
                AreavipActivity.this.button4.setOnClickListener(new ViewOnClickListenerC00151());
                AreavipActivity.this.d9.setTitle("Aviso");
                AreavipActivity.this.d9.setMessage(((HashMap) AreavipActivity.this.maplist.get(0)).get("mensagemDialog").toString());
                AreavipActivity.this.d9.setPositiveButton("OK", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.2
                    @Override // android.content.DialogInterface.OnClickListener
                    public void onClick(DialogInterface dialogInterface, int i) {
                    }
                });
                AreavipActivity.this.d9.setCancelable(false);
                AreavipActivity.this.d9.create().show();
            }

            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$22$1$1, reason: invalid class name and collision with other inner class name */
            class ViewOnClickListenerC00151 implements View.OnClickListener {
                ViewOnClickListenerC00151() {
                }

                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    AreavipActivity.this.button4.setText("Verificando...");
                    AreavipActivity.this._UrlSite();
                    AreavipActivity.this._ConcluaEtapas();
                    AreavipActivity.this.tempo = new C00161();
                    AreavipActivity.this._timer.schedule(AreavipActivity.this.tempo, 17000L);
                }

                /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$22$1$1$1, reason: invalid class name and collision with other inner class name */
                class C00161 extends TimerTask {
                    C00161() {
                    }

                    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$22$1$1$1$1, reason: invalid class name and collision with other inner class name */
                    class RunnableC00171 implements Runnable {
                        RunnableC00171() {
                        }

                        @Override // java.lang.Runnable
                        public void run() {
                            AreavipActivity.this.progressbar2.setProgress(2);
                            AreavipActivity.this.button4.setText("Completar 2/10");
                            AreavipActivity.this.button4.setOnClickListener(new ViewOnClickListenerC00181());
                        }

                        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$22$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                        class ViewOnClickListenerC00181 implements View.OnClickListener {
                            ViewOnClickListenerC00181() {
                            }

                            @Override // android.view.View.OnClickListener
                            public void onClick(View view) {
                                AreavipActivity.this.button4.setText("Verificando...");
                                AreavipActivity.this._UrlSite();
                                AreavipActivity.this._ConcluaEtapas();
                                AreavipActivity.this.tempo = new C00191();
                                AreavipActivity.this._timer.schedule(AreavipActivity.this.tempo, 17000L);
                            }

                            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$22$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                            class C00191 extends TimerTask {
                                C00191() {
                                }

                                /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$22$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                class RunnableC00201 implements Runnable {
                                    RunnableC00201() {
                                    }

                                    @Override // java.lang.Runnable
                                    public void run() {
                                        AreavipActivity.this.progressbar2.setProgress(3);
                                        AreavipActivity.this.button4.setText("Completar 3/10");
                                        AreavipActivity.this.button4.setOnClickListener(new ViewOnClickListenerC00211());
                                    }

                                    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$22$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                    class ViewOnClickListenerC00211 implements View.OnClickListener {
                                        ViewOnClickListenerC00211() {
                                        }

                                        @Override // android.view.View.OnClickListener
                                        public void onClick(View view) {
                                            AreavipActivity.this.button4.setText("Verificando...");
                                            AreavipActivity.this._UrlSite();
                                            AreavipActivity.this._ConcluaEtapas();
                                            AreavipActivity.this.tempo = new C00221();
                                            AreavipActivity.this._timer.schedule(AreavipActivity.this.tempo, 17000L);
                                        }

                                        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$22$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                        class C00221 extends TimerTask {
                                            C00221() {
                                            }

                                            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$22$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                            class RunnableC00231 implements Runnable {
                                                RunnableC00231() {
                                                }

                                                @Override // java.lang.Runnable
                                                public void run() {
                                                    AreavipActivity.this.progressbar2.setProgress(4);
                                                    AreavipActivity.this.button4.setText("Completar 4/10");
                                                    AreavipActivity.this.button4.setOnClickListener(new ViewOnClickListenerC00241());
                                                }

                                                /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$22$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                class ViewOnClickListenerC00241 implements View.OnClickListener {
                                                    ViewOnClickListenerC00241() {
                                                    }

                                                    @Override // android.view.View.OnClickListener
                                                    public void onClick(View view) {
                                                        AreavipActivity.this.button4.setText("Verificando...");
                                                        AreavipActivity.this._UrlSite();
                                                        AreavipActivity.this._ConcluaEtapas();
                                                        AreavipActivity.this.tempo = new C00251();
                                                        AreavipActivity.this._timer.schedule(AreavipActivity.this.tempo, 17000L);
                                                    }

                                                    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$22$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                    class C00251 extends TimerTask {
                                                        C00251() {
                                                        }

                                                        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$22$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                        class RunnableC00261 implements Runnable {
                                                            RunnableC00261() {
                                                            }

                                                            @Override // java.lang.Runnable
                                                            public void run() {
                                                                AreavipActivity.this.progressbar2.setProgress(5);
                                                                AreavipActivity.this.button4.setText("Completar 5/10");
                                                                AreavipActivity.this.button4.setOnClickListener(new ViewOnClickListenerC00271());
                                                            }

                                                            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$22$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                            class ViewOnClickListenerC00271 implements View.OnClickListener {
                                                                ViewOnClickListenerC00271() {
                                                                }

                                                                @Override // android.view.View.OnClickListener
                                                                public void onClick(View view) {
                                                                    AreavipActivity.this.button4.setText("Verificando...");
                                                                    AreavipActivity.this._UrlSite();
                                                                    AreavipActivity.this._ConcluaEtapas();
                                                                    AreavipActivity.this.tempo = new C00281();
                                                                    AreavipActivity.this._timer.schedule(AreavipActivity.this.tempo, 17000L);
                                                                }

                                                                /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$22$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                class C00281 extends TimerTask {
                                                                    C00281() {
                                                                    }

                                                                    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$22$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                    class RunnableC00291 implements Runnable {
                                                                        RunnableC00291() {
                                                                        }

                                                                        @Override // java.lang.Runnable
                                                                        public void run() {
                                                                            AreavipActivity.this.progressbar2.setProgress(6);
                                                                            AreavipActivity.this.button4.setText("Completar 6/10");
                                                                            AreavipActivity.this.button4.setOnClickListener(new ViewOnClickListenerC00301());
                                                                        }

                                                                        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$22$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                        class ViewOnClickListenerC00301 implements View.OnClickListener {
                                                                            ViewOnClickListenerC00301() {
                                                                            }

                                                                            @Override // android.view.View.OnClickListener
                                                                            public void onClick(View view) {
                                                                                AreavipActivity.this.button4.setText("Verificando...");
                                                                                AreavipActivity.this._UrlSite();
                                                                                AreavipActivity.this._ConcluaEtapas();
                                                                                AreavipActivity.this.tempo = new C00311();
                                                                                AreavipActivity.this._timer.schedule(AreavipActivity.this.tempo, 17000L);
                                                                            }

                                                                            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$22$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                            class C00311 extends TimerTask {
                                                                                C00311() {
                                                                                }

                                                                                /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$22$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                                class RunnableC00321 implements Runnable {
                                                                                    RunnableC00321() {
                                                                                    }

                                                                                    @Override // java.lang.Runnable
                                                                                    public void run() {
                                                                                        AreavipActivity.this.progressbar2.setProgress(7);
                                                                                        AreavipActivity.this.button4.setText("Completar 7/10");
                                                                                        AreavipActivity.this.button4.setOnClickListener(new ViewOnClickListenerC00331());
                                                                                    }

                                                                                    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$22$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                                    class ViewOnClickListenerC00331 implements View.OnClickListener {
                                                                                        ViewOnClickListenerC00331() {
                                                                                        }

                                                                                        @Override // android.view.View.OnClickListener
                                                                                        public void onClick(View view) {
                                                                                            AreavipActivity.this.button4.setText("Verificando...");
                                                                                            AreavipActivity.this._UrlSite();
                                                                                            AreavipActivity.this._ConcluaEtapas();
                                                                                            AreavipActivity.this.tempo = new C00341();
                                                                                            AreavipActivity.this._timer.schedule(AreavipActivity.this.tempo, 17000L);
                                                                                        }

                                                                                        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$22$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                                        class C00341 extends TimerTask {
                                                                                            C00341() {
                                                                                            }

                                                                                            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$22$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                                            class RunnableC00351 implements Runnable {
                                                                                                RunnableC00351() {
                                                                                                }

                                                                                                @Override // java.lang.Runnable
                                                                                                public void run() {
                                                                                                    AreavipActivity.this.progressbar2.setProgress(8);
                                                                                                    AreavipActivity.this.button4.setText("Completar 8/10");
                                                                                                    AreavipActivity.this.button4.setOnClickListener(new ViewOnClickListenerC00361());
                                                                                                }

                                                                                                /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$22$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                                                class ViewOnClickListenerC00361 implements View.OnClickListener {
                                                                                                    ViewOnClickListenerC00361() {
                                                                                                    }

                                                                                                    @Override // android.view.View.OnClickListener
                                                                                                    public void onClick(View view) {
                                                                                                        AreavipActivity.this.button4.setText("Verificando...");
                                                                                                        AreavipActivity.this._UrlSite();
                                                                                                        AreavipActivity.this.tempo = new C00371();
                                                                                                        AreavipActivity.this._timer.schedule(AreavipActivity.this.tempo, 17000L);
                                                                                                    }

                                                                                                    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$22$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                                                    class C00371 extends TimerTask {
                                                                                                        C00371() {
                                                                                                        }

                                                                                                        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$22$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                                                        class RunnableC00381 implements Runnable {
                                                                                                            RunnableC00381() {
                                                                                                            }

                                                                                                            @Override // java.lang.Runnable
                                                                                                            public void run() {
                                                                                                                AreavipActivity.this.progressbar2.setProgress(9);
                                                                                                                AreavipActivity.this.button4.setText("Completar 9/10");
                                                                                                                AreavipActivity.this.button4.setOnClickListener(new ViewOnClickListenerC00391());
                                                                                                            }

                                                                                                            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$22$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                                                            class ViewOnClickListenerC00391 implements View.OnClickListener {
                                                                                                                ViewOnClickListenerC00391() {
                                                                                                                }

                                                                                                                @Override // android.view.View.OnClickListener
                                                                                                                public void onClick(View view) {
                                                                                                                    AreavipActivity.this.button4.setText("Verificando...");
                                                                                                                    AreavipActivity.this._UrlSite();
                                                                                                                    AreavipActivity.this.tempo = new C00401();
                                                                                                                    AreavipActivity.this._timer.schedule(AreavipActivity.this.tempo, 2200L);
                                                                                                                }

                                                                                                                /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$22$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                                                                class C00401 extends TimerTask {
                                                                                                                    C00401() {
                                                                                                                    }

                                                                                                                    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$22$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                                                                    class RunnableC00411 implements Runnable {
                                                                                                                        RunnableC00411() {
                                                                                                                        }

                                                                                                                        @Override // java.lang.Runnable
                                                                                                                        public void run() {
                                                                                                                            AreavipActivity.this.button4.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1
                                                                                                                                @Override // android.view.View.OnClickListener
                                                                                                                                public void onClick(View view) {
                                                                                                                                    SketchwareUtil.showMessage(AreavipActivity.this.getApplicationContext(), "VOCÊ JÁ DESBLOQUEOU A OPÇÃO, CLIQUE EM ATIVAR PARA DESBANIR :)");
                                                                                                                                }
                                                                                                                            });
                                                                                                                            AreavipActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.2
                                                                                                                                @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                                public void run() {
                                                                                                                                    AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.2.1
                                                                                                                                        @Override // java.lang.Runnable
                                                                                                                                        public void run() {
                                                                                                                                            AreavipActivity.this.progressbar3.setVisibility(8);
                                                                                                                                        }
                                                                                                                                    });
                                                                                                                                }
                                                                                                                            };
                                                                                                                            AreavipActivity.this._timer.schedule(AreavipActivity.this.segundos, 200L);
                                                                                                                            AreavipActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.3
                                                                                                                                @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                                public void run() {
                                                                                                                                    AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.3.1
                                                                                                                                        @Override // java.lang.Runnable
                                                                                                                                        public void run() {
                                                                                                                                            AreavipActivity.this.textview29.setVisibility(8);
                                                                                                                                        }
                                                                                                                                    });
                                                                                                                                }
                                                                                                                            };
                                                                                                                            AreavipActivity.this._timer.schedule(AreavipActivity.this.segundos, 600L);
                                                                                                                            AreavipActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.4
                                                                                                                                @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                                public void run() {
                                                                                                                                    AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.4.1
                                                                                                                                        @Override // java.lang.Runnable
                                                                                                                                        public void run() {
                                                                                                                                            AreavipActivity.this.textview22.setVisibility(8);
                                                                                                                                        }
                                                                                                                                    });
                                                                                                                                }
                                                                                                                            };
                                                                                                                            AreavipActivity.this._timer.schedule(AreavipActivity.this.segundos, 1000L);
                                                                                                                            AreavipActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.5
                                                                                                                                @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                                public void run() {
                                                                                                                                    AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.5.1
                                                                                                                                        @Override // java.lang.Runnable
                                                                                                                                        public void run() {
                                                                                                                                            AreavipActivity.this.progressbar2.setVisibility(8);
                                                                                                                                        }
                                                                                                                                    });
                                                                                                                                }
                                                                                                                            };
                                                                                                                            AreavipActivity.this._timer.schedule(AreavipActivity.this.segundos, 1400L);
                                                                                                                            AreavipActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.6
                                                                                                                                @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                                public void run() {
                                                                                                                                    AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.6.1
                                                                                                                                        @Override // java.lang.Runnable
                                                                                                                                        public void run() {
                                                                                                                                            AreavipActivity.this.button4.setVisibility(8);
                                                                                                                                        }
                                                                                                                                    });
                                                                                                                                }
                                                                                                                            };
                                                                                                                            AreavipActivity.this._timer.schedule(AreavipActivity.this.segundos, 1800L);
                                                                                                                            AreavipActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.7
                                                                                                                                @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                                public void run() {
                                                                                                                                    AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.7.1
                                                                                                                                        @Override // java.lang.Runnable
                                                                                                                                        public void run() {
                                                                                                                                            AreavipActivity.this.textview23.setVisibility(8);
                                                                                                                                        }
                                                                                                                                    });
                                                                                                                                }
                                                                                                                            };
                                                                                                                            AreavipActivity.this._timer.schedule(AreavipActivity.this.segundos, 2200L);
                                                                                                                            AreavipActivity.this.progressbar2.setProgress(10);
                                                                                                                            AreavipActivity.this.button4.setText("ETAPAS CONCLUÍDAS 10/10");
                                                                                                                            AreavipActivity.this.switch2.setOnCheckedChangeListener(new AnonymousClass8());
                                                                                                                        }

                                                                                                                        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$22$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$8, reason: invalid class name */
                                                                                                                        class AnonymousClass8 implements CompoundButton.OnCheckedChangeListener {
                                                                                                                            AnonymousClass8() {
                                                                                                                            }

                                                                                                                            @Override // android.widget.CompoundButton.OnCheckedChangeListener
                                                                                                                            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                                                                                                                                if (z) {
                                                                                                                                    if (((HashMap) AreavipActivity.this.maplist.get(0)).get("buttonApk").toString().equals("novo")) {
                                                                                                                                        AreavipActivity.this._completad();
                                                                                                                                        AreavipActivity.this._ViewFadeIn(AreavipActivity.this.progressbar3, 200.0d);
                                                                                                                                        AreavipActivity.this._ViewFadeIn(AreavipActivity.this.textview29, 600.0d);
                                                                                                                                        AreavipActivity.this._ViewFadeIn(AreavipActivity.this.textview22, 1000.0d);
                                                                                                                                        AreavipActivity.this._ViewFadeIn(AreavipActivity.this.progressbar2, 1400.0d);
                                                                                                                                        AreavipActivity.this._ViewFadeIn(AreavipActivity.this.button4, 1800.0d);
                                                                                                                                        AreavipActivity.this._ViewFadeIn(AreavipActivity.this.textview23, 2200.0d);
                                                                                                                                        AreavipActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.1
                                                                                                                                            @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                                            public void run() {
                                                                                                                                                AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.1.1
                                                                                                                                                    @Override // java.lang.Runnable
                                                                                                                                                    public void run() {
                                                                                                                                                        AreavipActivity.this.progressbar3.setVisibility(8);
                                                                                                                                                    }
                                                                                                                                                });
                                                                                                                                            }
                                                                                                                                        };
                                                                                                                                        AreavipActivity.this._timer.schedule(AreavipActivity.this.segundos, 200L);
                                                                                                                                        AreavipActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.2
                                                                                                                                            @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                                            public void run() {
                                                                                                                                                AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.2.1
                                                                                                                                                    @Override // java.lang.Runnable
                                                                                                                                                    public void run() {
                                                                                                                                                        AreavipActivity.this.textview29.setVisibility(8);
                                                                                                                                                    }
                                                                                                                                                });
                                                                                                                                            }
                                                                                                                                        };
                                                                                                                                        AreavipActivity.this._timer.schedule(AreavipActivity.this.segundos, 600L);
                                                                                                                                        AreavipActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.3
                                                                                                                                            @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                                            public void run() {
                                                                                                                                                AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.3.1
                                                                                                                                                    @Override // java.lang.Runnable
                                                                                                                                                    public void run() {
                                                                                                                                                        AreavipActivity.this.textview22.setVisibility(8);
                                                                                                                                                    }
                                                                                                                                                });
                                                                                                                                            }
                                                                                                                                        };
                                                                                                                                        AreavipActivity.this._timer.schedule(AreavipActivity.this.segundos, 1000L);
                                                                                                                                        AreavipActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.4
                                                                                                                                            @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                                            public void run() {
                                                                                                                                                AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.4.1
                                                                                                                                                    @Override // java.lang.Runnable
                                                                                                                                                    public void run() {
                                                                                                                                                        AreavipActivity.this.progressbar2.setVisibility(8);
                                                                                                                                                    }
                                                                                                                                                });
                                                                                                                                            }
                                                                                                                                        };
                                                                                                                                        AreavipActivity.this._timer.schedule(AreavipActivity.this.segundos, 1400L);
                                                                                                                                        AreavipActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.5
                                                                                                                                            @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                                            public void run() {
                                                                                                                                                AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.5.1
                                                                                                                                                    @Override // java.lang.Runnable
                                                                                                                                                    public void run() {
                                                                                                                                                        AreavipActivity.this.button4.setVisibility(8);
                                                                                                                                                    }
                                                                                                                                                });
                                                                                                                                            }
                                                                                                                                        };
                                                                                                                                        AreavipActivity.this._timer.schedule(AreavipActivity.this.segundos, 1800L);
                                                                                                                                        AreavipActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.6
                                                                                                                                            @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                                            public void run() {
                                                                                                                                                AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.6.1
                                                                                                                                                    @Override // java.lang.Runnable
                                                                                                                                                    public void run() {
                                                                                                                                                        AreavipActivity.this.textview23.setVisibility(8);
                                                                                                                                                    }
                                                                                                                                                });
                                                                                                                                            }
                                                                                                                                        };
                                                                                                                                        AreavipActivity.this._timer.schedule(AreavipActivity.this.segundos, 2200L);
                                                                                                                                        return;
                                                                                                                                    }
                                                                                                                                    AreavipActivity.this._BdPadrao();
                                                                                                                                    AreavipActivity.this._ViewFadeIn(AreavipActivity.this.progressbar3, 200.0d);
                                                                                                                                    AreavipActivity.this._ViewFadeIn(AreavipActivity.this.textview29, 600.0d);
                                                                                                                                    AreavipActivity.this._ViewFadeIn(AreavipActivity.this.textview22, 1000.0d);
                                                                                                                                    AreavipActivity.this._ViewFadeIn(AreavipActivity.this.progressbar2, 1400.0d);
                                                                                                                                    AreavipActivity.this._ViewFadeIn(AreavipActivity.this.button4, 1800.0d);
                                                                                                                                    AreavipActivity.this._ViewFadeIn(AreavipActivity.this.textview23, 2200.0d);
                                                                                                                                    AreavipActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.7
                                                                                                                                        @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                                        public void run() {
                                                                                                                                            AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.7.1
                                                                                                                                                @Override // java.lang.Runnable
                                                                                                                                                public void run() {
                                                                                                                                                    AreavipActivity.this.progressbar3.setVisibility(8);
                                                                                                                                                }
                                                                                                                                            });
                                                                                                                                        }
                                                                                                                                    };
                                                                                                                                    AreavipActivity.this._timer.schedule(AreavipActivity.this.segundos, 200L);
                                                                                                                                    AreavipActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.8
                                                                                                                                        @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                                        public void run() {
                                                                                                                                            AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.8.1
                                                                                                                                                @Override // java.lang.Runnable
                                                                                                                                                public void run() {
                                                                                                                                                    AreavipActivity.this.textview29.setVisibility(8);
                                                                                                                                                }
                                                                                                                                            });
                                                                                                                                        }
                                                                                                                                    };
                                                                                                                                    AreavipActivity.this._timer.schedule(AreavipActivity.this.segundos, 600L);
                                                                                                                                    AreavipActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.9
                                                                                                                                        @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                                        public void run() {
                                                                                                                                            AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.9.1
                                                                                                                                                @Override // java.lang.Runnable
                                                                                                                                                public void run() {
                                                                                                                                                    AreavipActivity.this.textview22.setVisibility(8);
                                                                                                                                                }
                                                                                                                                            });
                                                                                                                                        }
                                                                                                                                    };
                                                                                                                                    AreavipActivity.this._timer.schedule(AreavipActivity.this.segundos, 1000L);
                                                                                                                                    AreavipActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.10
                                                                                                                                        @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                                        public void run() {
                                                                                                                                            AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.10.1
                                                                                                                                                @Override // java.lang.Runnable
                                                                                                                                                public void run() {
                                                                                                                                                    AreavipActivity.this.progressbar2.setVisibility(8);
                                                                                                                                                }
                                                                                                                                            });
                                                                                                                                        }
                                                                                                                                    };
                                                                                                                                    AreavipActivity.this._timer.schedule(AreavipActivity.this.segundos, 1400L);
                                                                                                                                    AreavipActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.11
                                                                                                                                        @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                                        public void run() {
                                                                                                                                            AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.11.1
                                                                                                                                                @Override // java.lang.Runnable
                                                                                                                                                public void run() {
                                                                                                                                                    AreavipActivity.this.button4.setVisibility(8);
                                                                                                                                                }
                                                                                                                                            });
                                                                                                                                        }
                                                                                                                                    };
                                                                                                                                    AreavipActivity.this._timer.schedule(AreavipActivity.this.segundos, 1800L);
                                                                                                                                    AreavipActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.12
                                                                                                                                        @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                                        public void run() {
                                                                                                                                            AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.22.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.12.1
                                                                                                                                                @Override // java.lang.Runnable
                                                                                                                                                public void run() {
                                                                                                                                                    AreavipActivity.this.textview23.setVisibility(8);
                                                                                                                                                }
                                                                                                                                            });
                                                                                                                                        }
                                                                                                                                    };
                                                                                                                                    AreavipActivity.this._timer.schedule(AreavipActivity.this.segundos, 2200L);
                                                                                                                                    return;
                                                                                                                                }
                                                                                                                                AreavipActivity.this.switch2.setThumbTintList(ColorStateList.valueOf(SupportMenu.CATEGORY_MASK));
                                                                                                                                AreavipActivity.this.switch2.setTrackTintList(ColorStateList.valueOf(ViewCompat.MEASURED_STATE_MASK));
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }

                                                                                                                    @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                    public void run() {
                                                                                                                        AreavipActivity.this.runOnUiThread(new RunnableC00411());
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }

                                                                                                        @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                        public void run() {
                                                                                                            AreavipActivity.this.runOnUiThread(new RunnableC00381());
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }

                                                                                            @Override // java.util.TimerTask, java.lang.Runnable
                                                                                            public void run() {
                                                                                                AreavipActivity.this.runOnUiThread(new RunnableC00351());
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }

                                                                                @Override // java.util.TimerTask, java.lang.Runnable
                                                                                public void run() {
                                                                                    AreavipActivity.this.runOnUiThread(new RunnableC00321());
                                                                                }
                                                                            }
                                                                        }
                                                                    }

                                                                    @Override // java.util.TimerTask, java.lang.Runnable
                                                                    public void run() {
                                                                        AreavipActivity.this.runOnUiThread(new RunnableC00291());
                                                                    }
                                                                }
                                                            }
                                                        }

                                                        @Override // java.util.TimerTask, java.lang.Runnable
                                                        public void run() {
                                                            AreavipActivity.this.runOnUiThread(new RunnableC00261());
                                                        }
                                                    }
                                                }
                                            }

                                            @Override // java.util.TimerTask, java.lang.Runnable
                                            public void run() {
                                                AreavipActivity.this.runOnUiThread(new RunnableC00231());
                                            }
                                        }
                                    }
                                }

                                @Override // java.util.TimerTask, java.lang.Runnable
                                public void run() {
                                    AreavipActivity.this.runOnUiThread(new RunnableC00201());
                                }
                            }
                        }
                    }

                    @Override // java.util.TimerTask, java.lang.Runnable
                    public void run() {
                        AreavipActivity.this.runOnUiThread(new RunnableC00171());
                    }
                }
            }
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            AreavipActivity.this.runOnUiThread(new AnonymousClass1());
        }
    }

    public void _UrlSite() {
        this.sed.setAction("android.intent.action.VIEW");
        this.sed.setData(Uri.parse(this.maplist.get(0).get("linkdialogdesban").toString()));
        startActivity(this.sed);
    }

    public void _ConcluaEtapas() {
        this.button4.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.23
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                SketchwareUtil.showMessage(AreavipActivity.this.getApplicationContext(), ((HashMap) AreavipActivity.this.maplist.get(0)).get("ToastSite").toString());
                AreavipActivity.this.sed.setAction("android.intent.action.VIEW");
                AreavipActivity.this.sed.setData(Uri.parse(((HashMap) AreavipActivity.this.maplist.get(0)).get("linkdialogdesban").toString()));
                AreavipActivity.this.startActivity(AreavipActivity.this.sed);
            }
        });
    }

    public void _DialogId() {
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(this).create();
        View viewInflate = getLayoutInflater().inflate(R.layout.dadosff, (ViewGroup) null);
        alertDialogCreate.setView(viewInflate);
        alertDialogCreate.getWindow().setBackgroundDrawableResource(android.R.color.transparent);
        LinearLayout linearLayout = (LinearLayout) viewInflate.findViewById(R.id.linear3);
        LinearLayout linearLayout2 = (LinearLayout) viewInflate.findViewById(R.id.linear4);
        LinearLayout linearLayout3 = (LinearLayout) viewInflate.findViewById(R.id.linear5);
        LinearLayout linearLayout4 = (LinearLayout) viewInflate.findViewById(R.id.linear6);
        LinearLayout linearLayout5 = (LinearLayout) viewInflate.findViewById(R.id.linear7);
        Button button = (Button) viewInflate.findViewById(R.id.button1);
        Button button2 = (Button) viewInflate.findViewById(R.id.button2);
        EditText editText = (EditText) viewInflate.findViewById(R.id.edittext1);
        ProgressBar progressBar = (ProgressBar) viewInflate.findViewById(R.id.progressbar1);
        TextView textView = (TextView) viewInflate.findViewById(R.id.textview3);
        editText.getBackground().mutate().setColorFilter(Color.parseColor("#FF0000"), PorterDuff.Mode.SRC_ATOP);
        progressBar.setIndeterminateTintList(ColorStateList.valueOf(Color.parseColor("#FF0000")));
        linearLayout.setVisibility(8);
        linearLayout2.setVisibility(8);
        linearLayout3.setVisibility(8);
        linearLayout4.setVisibility(8);
        this.switch2.setChecked(false);
        button2.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.24
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                alertDialogCreate.dismiss();
            }
        });
        button.setOnClickListener(new AnonymousClass25(linearLayout, linearLayout2, linearLayout3, linearLayout4, editText, linearLayout5, textView));
        alertDialogCreate.show();
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$25, reason: invalid class name */
    class AnonymousClass25 implements View.OnClickListener {
        private final /* synthetic */ EditText val$edittext1;
        private final /* synthetic */ LinearLayout val$linear3;
        private final /* synthetic */ LinearLayout val$linear4;
        private final /* synthetic */ LinearLayout val$linear5;
        private final /* synthetic */ LinearLayout val$linear6;
        private final /* synthetic */ LinearLayout val$linear7;
        private final /* synthetic */ TextView val$textview3;

        AnonymousClass25(LinearLayout linearLayout, LinearLayout linearLayout2, LinearLayout linearLayout3, LinearLayout linearLayout4, EditText editText, LinearLayout linearLayout5, TextView textView) {
            this.val$linear3 = linearLayout;
            this.val$linear4 = linearLayout2;
            this.val$linear5 = linearLayout3;
            this.val$linear6 = linearLayout4;
            this.val$edittext1 = editText;
            this.val$linear7 = linearLayout5;
            this.val$textview3 = textView;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            AreavipActivity.this._ViewFadeIn(this.val$linear3, 800.0d);
            this.val$linear3.setVisibility(0);
            this.val$linear4.setVisibility(8);
            this.val$linear5.setVisibility(8);
            this.val$linear6.setVisibility(8);
            if (this.val$edittext1.getText().toString().equals("")) {
                this.val$linear3.setVisibility(8);
                SketchwareUtil.showMessage(AreavipActivity.this.getApplicationContext(), "ID Vazio!");
                return;
            }
            AreavipActivity areavipActivity = AreavipActivity.this;
            final LinearLayout linearLayout = this.val$linear3;
            final LinearLayout linearLayout2 = this.val$linear4;
            final LinearLayout linearLayout3 = this.val$linear6;
            final LinearLayout linearLayout4 = this.val$linear7;
            final TextView textView = this.val$textview3;
            areavipActivity.tempo = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.25.1
                @Override // java.util.TimerTask, java.lang.Runnable
                public void run() {
                    AreavipActivity areavipActivity2 = AreavipActivity.this;
                    final LinearLayout linearLayout5 = linearLayout;
                    final LinearLayout linearLayout6 = linearLayout2;
                    final LinearLayout linearLayout7 = linearLayout3;
                    final LinearLayout linearLayout8 = linearLayout4;
                    final TextView textView2 = textView;
                    areavipActivity2.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.25.1.1
                        @Override // java.lang.Runnable
                        public void run() {
                            linearLayout5.setVisibility(8);
                            AreavipActivity.this._ViewFadeIn(linearLayout6, 700.0d);
                            AreavipActivity.this._ViewFadeIn(linearLayout7, 900.0d);
                            AreavipActivity.this._ViewFadeIn(linearLayout8, 1200.0d);
                            linearLayout6.setVisibility(0);
                            textView2.setText("Você não completou toda as etapas do aplicativo, por favor complete a barra ate chegar no final!\n\nSe você completou as etapas corretamente ative está opção novamente, se não funcionar faça o processo novamente!");
                        }
                    });
                }
            };
            AreavipActivity.this._timer.schedule(AreavipActivity.this.tempo, 2000L);
        }
    }

    public void _Seitdia() {
        this.switch2.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.26
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    AreavipActivity.this._DialogId();
                }
            }
        });
    }

    public void _CheckInd() {
        this.button4.setText("Checking...");
        this.sed.setAction("android.intent.action.VIEW");
        this.sed.setData(Uri.parse(this.maplist.get(0).get("linkdialogdesban").toString()));
        startActivity(this.sed);
        _ConcluaEtapas();
        this.tempo = new AnonymousClass27();
        this._timer.schedule(this.tempo, 17000L);
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$27, reason: invalid class name */
    class AnonymousClass27 extends TimerTask {
        AnonymousClass27() {
        }

        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$27$1, reason: invalid class name */
        class AnonymousClass1 implements Runnable {
            AnonymousClass1() {
            }

            @Override // java.lang.Runnable
            public void run() {
                AreavipActivity.this.progressbar2.setProgress(1);
                AreavipActivity.this.button4.setText("Check 1/10");
                AreavipActivity.this._SetGfingo();
                AreavipActivity.this.button4.setOnClickListener(new ViewOnClickListenerC00641());
                AreavipActivity.this.d9.setTitle("Aviso");
                AreavipActivity.this.d9.setMessage(((HashMap) AreavipActivity.this.maplist.get(0)).get("mensagemDialogEN").toString());
                AreavipActivity.this.d9.setPositiveButton("OK", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.2
                    @Override // android.content.DialogInterface.OnClickListener
                    public void onClick(DialogInterface dialogInterface, int i) {
                    }
                });
                AreavipActivity.this.d9.setCancelable(false);
                AreavipActivity.this.d9.create().show();
            }

            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$27$1$1, reason: invalid class name and collision with other inner class name */
            class ViewOnClickListenerC00641 implements View.OnClickListener {
                ViewOnClickListenerC00641() {
                }

                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    AreavipActivity.this.button4.setText("Checking...");
                    AreavipActivity.this._UrlSite();
                    AreavipActivity.this._ConcluaEtapas();
                    AreavipActivity.this.tempo = new C00651();
                    AreavipActivity.this._timer.schedule(AreavipActivity.this.tempo, 17000L);
                }

                /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$27$1$1$1, reason: invalid class name and collision with other inner class name */
                class C00651 extends TimerTask {
                    C00651() {
                    }

                    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$27$1$1$1$1, reason: invalid class name and collision with other inner class name */
                    class RunnableC00661 implements Runnable {
                        RunnableC00661() {
                        }

                        @Override // java.lang.Runnable
                        public void run() {
                            AreavipActivity.this.progressbar2.setProgress(2);
                            AreavipActivity.this.button4.setText("Check 2/10");
                            AreavipActivity.this.button4.setOnClickListener(new ViewOnClickListenerC00671());
                        }

                        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$27$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                        class ViewOnClickListenerC00671 implements View.OnClickListener {
                            ViewOnClickListenerC00671() {
                            }

                            @Override // android.view.View.OnClickListener
                            public void onClick(View view) {
                                AreavipActivity.this.button4.setText("Verificando...");
                                AreavipActivity.this._UrlSite();
                                AreavipActivity.this._ConcluaEtapas();
                                AreavipActivity.this.tempo = new C00681();
                                AreavipActivity.this._timer.schedule(AreavipActivity.this.tempo, 17000L);
                            }

                            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$27$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                            class C00681 extends TimerTask {
                                C00681() {
                                }

                                /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$27$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                class RunnableC00691 implements Runnable {
                                    RunnableC00691() {
                                    }

                                    @Override // java.lang.Runnable
                                    public void run() {
                                        AreavipActivity.this.progressbar2.setProgress(3);
                                        AreavipActivity.this.button4.setText("Check 3/10");
                                        AreavipActivity.this.button4.setOnClickListener(new ViewOnClickListenerC00701());
                                    }

                                    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$27$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                    class ViewOnClickListenerC00701 implements View.OnClickListener {
                                        ViewOnClickListenerC00701() {
                                        }

                                        @Override // android.view.View.OnClickListener
                                        public void onClick(View view) {
                                            AreavipActivity.this.button4.setText("Checking...");
                                            AreavipActivity.this._UrlSite();
                                            AreavipActivity.this._ConcluaEtapas();
                                            AreavipActivity.this.tempo = new C00711();
                                            AreavipActivity.this._timer.schedule(AreavipActivity.this.tempo, 17000L);
                                        }

                                        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$27$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                        class C00711 extends TimerTask {
                                            C00711() {
                                            }

                                            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$27$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                            class RunnableC00721 implements Runnable {
                                                RunnableC00721() {
                                                }

                                                @Override // java.lang.Runnable
                                                public void run() {
                                                    AreavipActivity.this.progressbar2.setProgress(4);
                                                    AreavipActivity.this.button4.setText("Check 4/10");
                                                    AreavipActivity.this.button4.setOnClickListener(new ViewOnClickListenerC00731());
                                                }

                                                /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$27$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                class ViewOnClickListenerC00731 implements View.OnClickListener {
                                                    ViewOnClickListenerC00731() {
                                                    }

                                                    @Override // android.view.View.OnClickListener
                                                    public void onClick(View view) {
                                                        AreavipActivity.this.button4.setText("Checking...");
                                                        AreavipActivity.this._UrlSite();
                                                        AreavipActivity.this._ConcluaEtapas();
                                                        AreavipActivity.this.tempo = new C00741();
                                                        AreavipActivity.this._timer.schedule(AreavipActivity.this.tempo, 17000L);
                                                    }

                                                    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$27$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                    class C00741 extends TimerTask {
                                                        C00741() {
                                                        }

                                                        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$27$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                        class RunnableC00751 implements Runnable {
                                                            RunnableC00751() {
                                                            }

                                                            @Override // java.lang.Runnable
                                                            public void run() {
                                                                AreavipActivity.this.progressbar2.setProgress(5);
                                                                AreavipActivity.this.button4.setText("Check 5/10");
                                                                AreavipActivity.this.button4.setOnClickListener(new ViewOnClickListenerC00761());
                                                            }

                                                            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$27$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                            class ViewOnClickListenerC00761 implements View.OnClickListener {
                                                                ViewOnClickListenerC00761() {
                                                                }

                                                                @Override // android.view.View.OnClickListener
                                                                public void onClick(View view) {
                                                                    AreavipActivity.this.button4.setText("Checking...");
                                                                    AreavipActivity.this._UrlSite();
                                                                    AreavipActivity.this._ConcluaEtapas();
                                                                    AreavipActivity.this.tempo = new C00771();
                                                                    AreavipActivity.this._timer.schedule(AreavipActivity.this.tempo, 17000L);
                                                                }

                                                                /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$27$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                class C00771 extends TimerTask {
                                                                    C00771() {
                                                                    }

                                                                    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$27$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                    class RunnableC00781 implements Runnable {
                                                                        RunnableC00781() {
                                                                        }

                                                                        @Override // java.lang.Runnable
                                                                        public void run() {
                                                                            AreavipActivity.this.progressbar2.setProgress(6);
                                                                            AreavipActivity.this.button4.setText("Check 6/10");
                                                                            AreavipActivity.this.button4.setOnClickListener(new ViewOnClickListenerC00791());
                                                                        }

                                                                        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$27$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                        class ViewOnClickListenerC00791 implements View.OnClickListener {
                                                                            ViewOnClickListenerC00791() {
                                                                            }

                                                                            @Override // android.view.View.OnClickListener
                                                                            public void onClick(View view) {
                                                                                AreavipActivity.this.button4.setText("Checking...");
                                                                                AreavipActivity.this._UrlSite();
                                                                                AreavipActivity.this._ConcluaEtapas();
                                                                                AreavipActivity.this.tempo = new C00801();
                                                                                AreavipActivity.this._timer.schedule(AreavipActivity.this.tempo, 17000L);
                                                                            }

                                                                            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$27$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                            class C00801 extends TimerTask {
                                                                                C00801() {
                                                                                }

                                                                                /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$27$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                                class RunnableC00811 implements Runnable {
                                                                                    RunnableC00811() {
                                                                                    }

                                                                                    @Override // java.lang.Runnable
                                                                                    public void run() {
                                                                                        AreavipActivity.this.progressbar2.setProgress(7);
                                                                                        AreavipActivity.this.button4.setText("Check 7/10");
                                                                                        AreavipActivity.this.button4.setOnClickListener(new ViewOnClickListenerC00821());
                                                                                    }

                                                                                    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$27$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                                    class ViewOnClickListenerC00821 implements View.OnClickListener {
                                                                                        ViewOnClickListenerC00821() {
                                                                                        }

                                                                                        @Override // android.view.View.OnClickListener
                                                                                        public void onClick(View view) {
                                                                                            AreavipActivity.this.button4.setText("Checking...");
                                                                                            AreavipActivity.this._UrlSite();
                                                                                            AreavipActivity.this._ConcluaEtapas();
                                                                                            AreavipActivity.this.tempo = new C00831();
                                                                                            AreavipActivity.this._timer.schedule(AreavipActivity.this.tempo, 17000L);
                                                                                        }

                                                                                        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$27$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                                        class C00831 extends TimerTask {
                                                                                            C00831() {
                                                                                            }

                                                                                            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$27$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                                            class RunnableC00841 implements Runnable {
                                                                                                RunnableC00841() {
                                                                                                }

                                                                                                @Override // java.lang.Runnable
                                                                                                public void run() {
                                                                                                    AreavipActivity.this.progressbar2.setProgress(8);
                                                                                                    AreavipActivity.this.button4.setText("Check 8/10");
                                                                                                    AreavipActivity.this.button4.setOnClickListener(new ViewOnClickListenerC00851());
                                                                                                }

                                                                                                /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$27$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                                                class ViewOnClickListenerC00851 implements View.OnClickListener {
                                                                                                    ViewOnClickListenerC00851() {
                                                                                                    }

                                                                                                    @Override // android.view.View.OnClickListener
                                                                                                    public void onClick(View view) {
                                                                                                        AreavipActivity.this.button4.setText("Checking...");
                                                                                                        AreavipActivity.this._UrlSite();
                                                                                                        AreavipActivity.this.tempo = new C00861();
                                                                                                        AreavipActivity.this._timer.schedule(AreavipActivity.this.tempo, 17000L);
                                                                                                    }

                                                                                                    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$27$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                                                    class C00861 extends TimerTask {
                                                                                                        C00861() {
                                                                                                        }

                                                                                                        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$27$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                                                        class RunnableC00871 implements Runnable {
                                                                                                            RunnableC00871() {
                                                                                                            }

                                                                                                            @Override // java.lang.Runnable
                                                                                                            public void run() {
                                                                                                                AreavipActivity.this.progressbar2.setProgress(9);
                                                                                                                AreavipActivity.this.button4.setText("Check 9/10");
                                                                                                                AreavipActivity.this.button4.setOnClickListener(new ViewOnClickListenerC00881());
                                                                                                            }

                                                                                                            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$27$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                                                            class ViewOnClickListenerC00881 implements View.OnClickListener {
                                                                                                                ViewOnClickListenerC00881() {
                                                                                                                }

                                                                                                                @Override // android.view.View.OnClickListener
                                                                                                                public void onClick(View view) {
                                                                                                                    AreavipActivity.this.button4.setText("Checking...");
                                                                                                                    AreavipActivity.this._UrlSite();
                                                                                                                    AreavipActivity.this.tempo = new C00891();
                                                                                                                    AreavipActivity.this._timer.schedule(AreavipActivity.this.tempo, 2200L);
                                                                                                                }

                                                                                                                /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$27$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                                                                class C00891 extends TimerTask {
                                                                                                                    C00891() {
                                                                                                                    }

                                                                                                                    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$27$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                                                                                                                    class RunnableC00901 implements Runnable {
                                                                                                                        RunnableC00901() {
                                                                                                                        }

                                                                                                                        @Override // java.lang.Runnable
                                                                                                                        public void run() {
                                                                                                                            AreavipActivity.this.button4.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1
                                                                                                                                @Override // android.view.View.OnClickListener
                                                                                                                                public void onClick(View view) {
                                                                                                                                    SketchwareUtil.showMessage(AreavipActivity.this.getApplicationContext(), "YOU HAVE ALREADY UNLOCKED THE OPTION, CLICK ON ACTIVATE TO UNBAN :)");
                                                                                                                                }
                                                                                                                            });
                                                                                                                            AreavipActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.2
                                                                                                                                @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                                public void run() {
                                                                                                                                    AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.2.1
                                                                                                                                        @Override // java.lang.Runnable
                                                                                                                                        public void run() {
                                                                                                                                            AreavipActivity.this.progressbar3.setVisibility(8);
                                                                                                                                        }
                                                                                                                                    });
                                                                                                                                }
                                                                                                                            };
                                                                                                                            AreavipActivity.this._timer.schedule(AreavipActivity.this.segundos, 200L);
                                                                                                                            AreavipActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.3
                                                                                                                                @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                                public void run() {
                                                                                                                                    AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.3.1
                                                                                                                                        @Override // java.lang.Runnable
                                                                                                                                        public void run() {
                                                                                                                                            AreavipActivity.this.textview29.setVisibility(8);
                                                                                                                                        }
                                                                                                                                    });
                                                                                                                                }
                                                                                                                            };
                                                                                                                            AreavipActivity.this._timer.schedule(AreavipActivity.this.segundos, 600L);
                                                                                                                            AreavipActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.4
                                                                                                                                @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                                public void run() {
                                                                                                                                    AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.4.1
                                                                                                                                        @Override // java.lang.Runnable
                                                                                                                                        public void run() {
                                                                                                                                            AreavipActivity.this.textview22.setVisibility(8);
                                                                                                                                        }
                                                                                                                                    });
                                                                                                                                }
                                                                                                                            };
                                                                                                                            AreavipActivity.this._timer.schedule(AreavipActivity.this.segundos, 1000L);
                                                                                                                            AreavipActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.5
                                                                                                                                @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                                public void run() {
                                                                                                                                    AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.5.1
                                                                                                                                        @Override // java.lang.Runnable
                                                                                                                                        public void run() {
                                                                                                                                            AreavipActivity.this.progressbar2.setVisibility(8);
                                                                                                                                        }
                                                                                                                                    });
                                                                                                                                }
                                                                                                                            };
                                                                                                                            AreavipActivity.this._timer.schedule(AreavipActivity.this.segundos, 1400L);
                                                                                                                            AreavipActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.6
                                                                                                                                @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                                public void run() {
                                                                                                                                    AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.6.1
                                                                                                                                        @Override // java.lang.Runnable
                                                                                                                                        public void run() {
                                                                                                                                            AreavipActivity.this.button4.setVisibility(8);
                                                                                                                                        }
                                                                                                                                    });
                                                                                                                                }
                                                                                                                            };
                                                                                                                            AreavipActivity.this._timer.schedule(AreavipActivity.this.segundos, 1800L);
                                                                                                                            AreavipActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.7
                                                                                                                                @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                                public void run() {
                                                                                                                                    AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.7.1
                                                                                                                                        @Override // java.lang.Runnable
                                                                                                                                        public void run() {
                                                                                                                                            AreavipActivity.this.textview23.setVisibility(8);
                                                                                                                                        }
                                                                                                                                    });
                                                                                                                                }
                                                                                                                            };
                                                                                                                            AreavipActivity.this._timer.schedule(AreavipActivity.this.segundos, 2200L);
                                                                                                                            AreavipActivity.this.progressbar2.setProgress(10);
                                                                                                                            AreavipActivity.this.button4.setText("COMPLETED STEPS 10/10 (WAIT)");
                                                                                                                            AreavipActivity.this.switch2.setOnCheckedChangeListener(new AnonymousClass8());
                                                                                                                        }

                                                                                                                        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$27$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$1$8, reason: invalid class name */
                                                                                                                        class AnonymousClass8 implements CompoundButton.OnCheckedChangeListener {
                                                                                                                            AnonymousClass8() {
                                                                                                                            }

                                                                                                                            @Override // android.widget.CompoundButton.OnCheckedChangeListener
                                                                                                                            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                                                                                                                                if (z) {
                                                                                                                                    if (((HashMap) AreavipActivity.this.maplist.get(0)).get("buttonApk").toString().equals("novo")) {
                                                                                                                                        AreavipActivity.this._Dialogdesvan();
                                                                                                                                        AreavipActivity.this._ViewFadeIn(AreavipActivity.this.progressbar3, 200.0d);
                                                                                                                                        AreavipActivity.this._ViewFadeIn(AreavipActivity.this.textview29, 600.0d);
                                                                                                                                        AreavipActivity.this._ViewFadeIn(AreavipActivity.this.textview22, 1000.0d);
                                                                                                                                        AreavipActivity.this._ViewFadeIn(AreavipActivity.this.progressbar2, 1400.0d);
                                                                                                                                        AreavipActivity.this._ViewFadeIn(AreavipActivity.this.button4, 1800.0d);
                                                                                                                                        AreavipActivity.this._ViewFadeIn(AreavipActivity.this.textview23, 2200.0d);
                                                                                                                                        AreavipActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.1
                                                                                                                                            @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                                            public void run() {
                                                                                                                                                AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.1.1
                                                                                                                                                    @Override // java.lang.Runnable
                                                                                                                                                    public void run() {
                                                                                                                                                        AreavipActivity.this.progressbar3.setVisibility(8);
                                                                                                                                                    }
                                                                                                                                                });
                                                                                                                                            }
                                                                                                                                        };
                                                                                                                                        AreavipActivity.this._timer.schedule(AreavipActivity.this.segundos, 200L);
                                                                                                                                        AreavipActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.2
                                                                                                                                            @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                                            public void run() {
                                                                                                                                                AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.2.1
                                                                                                                                                    @Override // java.lang.Runnable
                                                                                                                                                    public void run() {
                                                                                                                                                        AreavipActivity.this.textview29.setVisibility(8);
                                                                                                                                                    }
                                                                                                                                                });
                                                                                                                                            }
                                                                                                                                        };
                                                                                                                                        AreavipActivity.this._timer.schedule(AreavipActivity.this.segundos, 600L);
                                                                                                                                        AreavipActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.3
                                                                                                                                            @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                                            public void run() {
                                                                                                                                                AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.3.1
                                                                                                                                                    @Override // java.lang.Runnable
                                                                                                                                                    public void run() {
                                                                                                                                                        AreavipActivity.this.textview22.setVisibility(8);
                                                                                                                                                    }
                                                                                                                                                });
                                                                                                                                            }
                                                                                                                                        };
                                                                                                                                        AreavipActivity.this._timer.schedule(AreavipActivity.this.segundos, 1000L);
                                                                                                                                        AreavipActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.4
                                                                                                                                            @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                                            public void run() {
                                                                                                                                                AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.4.1
                                                                                                                                                    @Override // java.lang.Runnable
                                                                                                                                                    public void run() {
                                                                                                                                                        AreavipActivity.this.progressbar2.setVisibility(8);
                                                                                                                                                    }
                                                                                                                                                });
                                                                                                                                            }
                                                                                                                                        };
                                                                                                                                        AreavipActivity.this._timer.schedule(AreavipActivity.this.segundos, 1400L);
                                                                                                                                        AreavipActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.5
                                                                                                                                            @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                                            public void run() {
                                                                                                                                                AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.5.1
                                                                                                                                                    @Override // java.lang.Runnable
                                                                                                                                                    public void run() {
                                                                                                                                                        AreavipActivity.this.button4.setVisibility(8);
                                                                                                                                                    }
                                                                                                                                                });
                                                                                                                                            }
                                                                                                                                        };
                                                                                                                                        AreavipActivity.this._timer.schedule(AreavipActivity.this.segundos, 1800L);
                                                                                                                                        AreavipActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.6
                                                                                                                                            @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                                            public void run() {
                                                                                                                                                AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.6.1
                                                                                                                                                    @Override // java.lang.Runnable
                                                                                                                                                    public void run() {
                                                                                                                                                        AreavipActivity.this.textview23.setVisibility(8);
                                                                                                                                                    }
                                                                                                                                                });
                                                                                                                                            }
                                                                                                                                        };
                                                                                                                                        AreavipActivity.this._timer.schedule(AreavipActivity.this.segundos, 2200L);
                                                                                                                                        return;
                                                                                                                                    }
                                                                                                                                    AreavipActivity.this._BdPadrao();
                                                                                                                                    AreavipActivity.this._ViewFadeIn(AreavipActivity.this.progressbar3, 200.0d);
                                                                                                                                    AreavipActivity.this._ViewFadeIn(AreavipActivity.this.textview29, 600.0d);
                                                                                                                                    AreavipActivity.this._ViewFadeIn(AreavipActivity.this.textview22, 1000.0d);
                                                                                                                                    AreavipActivity.this._ViewFadeIn(AreavipActivity.this.progressbar2, 1400.0d);
                                                                                                                                    AreavipActivity.this._ViewFadeIn(AreavipActivity.this.button4, 1800.0d);
                                                                                                                                    AreavipActivity.this._ViewFadeIn(AreavipActivity.this.textview23, 2200.0d);
                                                                                                                                    AreavipActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.7
                                                                                                                                        @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                                        public void run() {
                                                                                                                                            AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.7.1
                                                                                                                                                @Override // java.lang.Runnable
                                                                                                                                                public void run() {
                                                                                                                                                    AreavipActivity.this.progressbar3.setVisibility(8);
                                                                                                                                                }
                                                                                                                                            });
                                                                                                                                        }
                                                                                                                                    };
                                                                                                                                    AreavipActivity.this._timer.schedule(AreavipActivity.this.segundos, 200L);
                                                                                                                                    AreavipActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.8
                                                                                                                                        @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                                        public void run() {
                                                                                                                                            AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.8.1
                                                                                                                                                @Override // java.lang.Runnable
                                                                                                                                                public void run() {
                                                                                                                                                    AreavipActivity.this.textview29.setVisibility(8);
                                                                                                                                                }
                                                                                                                                            });
                                                                                                                                        }
                                                                                                                                    };
                                                                                                                                    AreavipActivity.this._timer.schedule(AreavipActivity.this.segundos, 600L);
                                                                                                                                    AreavipActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.9
                                                                                                                                        @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                                        public void run() {
                                                                                                                                            AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.9.1
                                                                                                                                                @Override // java.lang.Runnable
                                                                                                                                                public void run() {
                                                                                                                                                    AreavipActivity.this.textview22.setVisibility(8);
                                                                                                                                                }
                                                                                                                                            });
                                                                                                                                        }
                                                                                                                                    };
                                                                                                                                    AreavipActivity.this._timer.schedule(AreavipActivity.this.segundos, 1000L);
                                                                                                                                    AreavipActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.10
                                                                                                                                        @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                                        public void run() {
                                                                                                                                            AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.10.1
                                                                                                                                                @Override // java.lang.Runnable
                                                                                                                                                public void run() {
                                                                                                                                                    AreavipActivity.this.progressbar2.setVisibility(8);
                                                                                                                                                }
                                                                                                                                            });
                                                                                                                                        }
                                                                                                                                    };
                                                                                                                                    AreavipActivity.this._timer.schedule(AreavipActivity.this.segundos, 1400L);
                                                                                                                                    AreavipActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.11
                                                                                                                                        @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                                        public void run() {
                                                                                                                                            AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.11.1
                                                                                                                                                @Override // java.lang.Runnable
                                                                                                                                                public void run() {
                                                                                                                                                    AreavipActivity.this.button4.setVisibility(8);
                                                                                                                                                }
                                                                                                                                            });
                                                                                                                                        }
                                                                                                                                    };
                                                                                                                                    AreavipActivity.this._timer.schedule(AreavipActivity.this.segundos, 1800L);
                                                                                                                                    AreavipActivity.this.segundos = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.12
                                                                                                                                        @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                                        public void run() {
                                                                                                                                            AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.27.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.1.8.12.1
                                                                                                                                                @Override // java.lang.Runnable
                                                                                                                                                public void run() {
                                                                                                                                                    AreavipActivity.this.textview23.setVisibility(8);
                                                                                                                                                }
                                                                                                                                            });
                                                                                                                                        }
                                                                                                                                    };
                                                                                                                                    AreavipActivity.this._timer.schedule(AreavipActivity.this.segundos, 2200L);
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }

                                                                                                                    @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                                    public void run() {
                                                                                                                        AreavipActivity.this.runOnUiThread(new RunnableC00901());
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }

                                                                                                        @Override // java.util.TimerTask, java.lang.Runnable
                                                                                                        public void run() {
                                                                                                            AreavipActivity.this.runOnUiThread(new RunnableC00871());
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }

                                                                                            @Override // java.util.TimerTask, java.lang.Runnable
                                                                                            public void run() {
                                                                                                AreavipActivity.this.runOnUiThread(new RunnableC00841());
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }

                                                                                @Override // java.util.TimerTask, java.lang.Runnable
                                                                                public void run() {
                                                                                    AreavipActivity.this.runOnUiThread(new RunnableC00811());
                                                                                }
                                                                            }
                                                                        }
                                                                    }

                                                                    @Override // java.util.TimerTask, java.lang.Runnable
                                                                    public void run() {
                                                                        AreavipActivity.this.runOnUiThread(new RunnableC00781());
                                                                    }
                                                                }
                                                            }
                                                        }

                                                        @Override // java.util.TimerTask, java.lang.Runnable
                                                        public void run() {
                                                            AreavipActivity.this.runOnUiThread(new RunnableC00751());
                                                        }
                                                    }
                                                }
                                            }

                                            @Override // java.util.TimerTask, java.lang.Runnable
                                            public void run() {
                                                AreavipActivity.this.runOnUiThread(new RunnableC00721());
                                            }
                                        }
                                    }
                                }

                                @Override // java.util.TimerTask, java.lang.Runnable
                                public void run() {
                                    AreavipActivity.this.runOnUiThread(new RunnableC00691());
                                }
                            }
                        }
                    }

                    @Override // java.util.TimerTask, java.lang.Runnable
                    public void run() {
                        AreavipActivity.this.runOnUiThread(new RunnableC00661());
                    }
                }
            }
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            AreavipActivity.this.runOnUiThread(new AnonymousClass1());
        }
    }

    public void _DgIndi() {
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(this).create();
        View viewInflate = getLayoutInflater().inflate(R.layout.dadosff, (ViewGroup) null);
        alertDialogCreate.setView(viewInflate);
        alertDialogCreate.getWindow().setBackgroundDrawableResource(android.R.color.transparent);
        LinearLayout linearLayout = (LinearLayout) viewInflate.findViewById(R.id.linear3);
        LinearLayout linearLayout2 = (LinearLayout) viewInflate.findViewById(R.id.linear4);
        LinearLayout linearLayout3 = (LinearLayout) viewInflate.findViewById(R.id.linear5);
        LinearLayout linearLayout4 = (LinearLayout) viewInflate.findViewById(R.id.linear6);
        Button button = (Button) viewInflate.findViewById(R.id.button1);
        Button button2 = (Button) viewInflate.findViewById(R.id.button2);
        EditText editText = (EditText) viewInflate.findViewById(R.id.edittext1);
        TextView textView = (TextView) viewInflate.findViewById(R.id.textview3);
        linearLayout.setVisibility(8);
        linearLayout2.setVisibility(8);
        linearLayout3.setVisibility(8);
        linearLayout4.setVisibility(8);
        this.switch2.setChecked(false);
        button.setText("SEARCH");
        button2.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.28
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                alertDialogCreate.dismiss();
            }
        });
        button.setOnClickListener(new AnonymousClass29(linearLayout, linearLayout2, linearLayout3, linearLayout4, editText, textView));
        alertDialogCreate.show();
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$29, reason: invalid class name */
    class AnonymousClass29 implements View.OnClickListener {
        private final /* synthetic */ EditText val$edittext1;
        private final /* synthetic */ LinearLayout val$linear3;
        private final /* synthetic */ LinearLayout val$linear4;
        private final /* synthetic */ LinearLayout val$linear5;
        private final /* synthetic */ LinearLayout val$linear6;
        private final /* synthetic */ TextView val$textview3;

        AnonymousClass29(LinearLayout linearLayout, LinearLayout linearLayout2, LinearLayout linearLayout3, LinearLayout linearLayout4, EditText editText, TextView textView) {
            this.val$linear3 = linearLayout;
            this.val$linear4 = linearLayout2;
            this.val$linear5 = linearLayout3;
            this.val$linear6 = linearLayout4;
            this.val$edittext1 = editText;
            this.val$textview3 = textView;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            AreavipActivity.this._ViewFadeIn(this.val$linear3, 800.0d);
            this.val$linear3.setVisibility(0);
            this.val$linear4.setVisibility(8);
            this.val$linear5.setVisibility(8);
            this.val$linear6.setVisibility(8);
            if (this.val$edittext1.getText().toString().equals("")) {
                this.val$linear3.setVisibility(8);
                SketchwareUtil.showMessage(AreavipActivity.this.getApplicationContext(), "ID Empty!");
                return;
            }
            AreavipActivity areavipActivity = AreavipActivity.this;
            final LinearLayout linearLayout = this.val$linear3;
            final LinearLayout linearLayout2 = this.val$linear4;
            final TextView textView = this.val$textview3;
            areavipActivity.tempo = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.29.1
                @Override // java.util.TimerTask, java.lang.Runnable
                public void run() {
                    AreavipActivity areavipActivity2 = AreavipActivity.this;
                    final LinearLayout linearLayout3 = linearLayout;
                    final LinearLayout linearLayout4 = linearLayout2;
                    final TextView textView2 = textView;
                    areavipActivity2.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.29.1.1
                        @Override // java.lang.Runnable
                        public void run() {
                            linearLayout3.setVisibility(8);
                            AreavipActivity.this._ViewFadeIn(linearLayout4, 700.0d);
                            linearLayout4.setVisibility(0);
                            textView2.setText("You have not completed all the application steps, please complete the bar until you reach the end!");
                        }
                    });
                }
            };
            AreavipActivity.this._timer.schedule(AreavipActivity.this.tempo, 2000L);
        }
    }

    public void _Hindi() {
        this.switch2.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.30
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    AreavipActivity.this._DgIndi();
                }
            }
        });
    }

    public void _swit() {
    }

    public void _completad() {
        AlertDialog alertDialogCreate = new AlertDialog.Builder(this).create();
        View viewInflate = getLayoutInflater().inflate(R.layout.dadosff, (ViewGroup) null);
        alertDialogCreate.setView(viewInflate);
        alertDialogCreate.getWindow().setBackgroundDrawableResource(android.R.color.transparent);
        LinearLayout linearLayout = (LinearLayout) viewInflate.findViewById(R.id.linear1);
        LinearLayout linearLayout2 = (LinearLayout) viewInflate.findViewById(R.id.linear3);
        LinearLayout linearLayout3 = (LinearLayout) viewInflate.findViewById(R.id.linear4);
        LinearLayout linearLayout4 = (LinearLayout) viewInflate.findViewById(R.id.linear5);
        LinearLayout linearLayout5 = (LinearLayout) viewInflate.findViewById(R.id.linear6);
        LinearLayout linearLayout6 = (LinearLayout) viewInflate.findViewById(R.id.linear7);
        ProgressBar progressBar = (ProgressBar) viewInflate.findViewById(R.id.progressbar1);
        Button button = (Button) viewInflate.findViewById(R.id.button1);
        Button button2 = (Button) viewInflate.findViewById(R.id.button2);
        EditText editText = (EditText) viewInflate.findViewById(R.id.edittext1);
        TextView textView = (TextView) viewInflate.findViewById(R.id.textview3);
        TextView textView2 = (TextView) viewInflate.findViewById(R.id.textview5);
        progressBar.setIndeterminateTintList(ColorStateList.valueOf(Color.parseColor("#FF0000")));
        editText.getBackground().mutate().setColorFilter(Color.parseColor("#FF0000"), PorterDuff.Mode.SRC_ATOP);
        linearLayout2.setVisibility(8);
        linearLayout3.setVisibility(8);
        linearLayout4.setVisibility(8);
        linearLayout5.setVisibility(8);
        this.switch2.setChecked(false);
        if (this.tt.getString("backgrounds", "").equals("padrao")) {
            linearLayout.setBackgroundColor(-12763843);
        } else {
            linearLayout.setBackgroundColor(-13420469);
        }
        button.setOnClickListener(new AnonymousClass31(linearLayout2, linearLayout3, linearLayout4, linearLayout5, editText, linearLayout6, textView2, button2, textView, alertDialogCreate));
        alertDialogCreate.show();
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$31, reason: invalid class name */
    class AnonymousClass31 implements View.OnClickListener {
        private final /* synthetic */ Button val$button2;
        private final /* synthetic */ EditText val$edittext1;
        private final /* synthetic */ AlertDialog val$jatoid;
        private final /* synthetic */ LinearLayout val$linear3;
        private final /* synthetic */ LinearLayout val$linear4;
        private final /* synthetic */ LinearLayout val$linear5;
        private final /* synthetic */ LinearLayout val$linear6;
        private final /* synthetic */ LinearLayout val$linear7;
        private final /* synthetic */ TextView val$textview3;
        private final /* synthetic */ TextView val$textview5;

        AnonymousClass31(LinearLayout linearLayout, LinearLayout linearLayout2, LinearLayout linearLayout3, LinearLayout linearLayout4, EditText editText, LinearLayout linearLayout5, TextView textView, Button button, TextView textView2, AlertDialog alertDialog) {
            this.val$linear3 = linearLayout;
            this.val$linear4 = linearLayout2;
            this.val$linear5 = linearLayout3;
            this.val$linear6 = linearLayout4;
            this.val$edittext1 = editText;
            this.val$linear7 = linearLayout5;
            this.val$textview5 = textView;
            this.val$button2 = button;
            this.val$textview3 = textView2;
            this.val$jatoid = alertDialog;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            AreavipActivity.this._ViewFadeIn(this.val$linear3, 800.0d);
            this.val$linear3.setVisibility(0);
            this.val$linear4.setVisibility(8);
            this.val$linear5.setVisibility(8);
            this.val$linear6.setVisibility(8);
            if (this.val$edittext1.getText().toString().equals("")) {
                this.val$linear3.setVisibility(8);
                SketchwareUtil.showMessage(AreavipActivity.this.getApplicationContext(), "ID Vazio!");
                return;
            }
            if (!this.val$edittext1.getText().toString().contains(" ")) {
                AreavipActivity.this.api.startRequestNetwork("GET", "https://ff.garena.com/api/antihack/check_banned?uid=".concat(this.val$edittext1.getText().toString()), "", AreavipActivity.this._api_request_listener);
                if (SketchwareUtil.isConnected(AreavipActivity.this.getApplicationContext())) {
                    this.val$linear3.setVisibility(0);
                    AreavipActivity.this._ViewFadeIn(this.val$linear3, 800.0d);
                    AreavipActivity.this.icx = new AnonymousClass1(this.val$linear3, this.val$linear5, this.val$linear7, this.val$textview5, this.val$linear6, this.val$button2, this.val$linear4, this.val$textview3, this.val$jatoid);
                    AreavipActivity.this._timer.schedule(AreavipActivity.this.icx, 5500L);
                    return;
                }
                this.val$linear3.setVisibility(8);
                this.val$linear7.setVisibility(8);
                this.val$linear5.setVisibility(8);
                SketchwareUtil.showMessage(AreavipActivity.this.getApplicationContext(), "Sem conexão a internet.");
                return;
            }
            SketchwareUtil.showMessage(AreavipActivity.this.getApplicationContext(), "ID Vazio!");
            this.val$linear3.setVisibility(8);
        }

        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$31$1, reason: invalid class name */
        class AnonymousClass1 extends TimerTask {
            private final /* synthetic */ Button val$button2;
            private final /* synthetic */ AlertDialog val$jatoid;
            private final /* synthetic */ LinearLayout val$linear3;
            private final /* synthetic */ LinearLayout val$linear4;
            private final /* synthetic */ LinearLayout val$linear5;
            private final /* synthetic */ LinearLayout val$linear6;
            private final /* synthetic */ LinearLayout val$linear7;
            private final /* synthetic */ TextView val$textview3;
            private final /* synthetic */ TextView val$textview5;

            AnonymousClass1(LinearLayout linearLayout, LinearLayout linearLayout2, LinearLayout linearLayout3, TextView textView, LinearLayout linearLayout4, Button button, LinearLayout linearLayout5, TextView textView2, AlertDialog alertDialog) {
                this.val$linear3 = linearLayout;
                this.val$linear5 = linearLayout2;
                this.val$linear7 = linearLayout3;
                this.val$textview5 = textView;
                this.val$linear6 = linearLayout4;
                this.val$button2 = button;
                this.val$linear4 = linearLayout5;
                this.val$textview3 = textView2;
                this.val$jatoid = alertDialog;
            }

            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$31$1$1, reason: invalid class name and collision with other inner class name */
            class RunnableC01131 implements Runnable {
                private final /* synthetic */ Button val$button2;
                private final /* synthetic */ AlertDialog val$jatoid;
                private final /* synthetic */ LinearLayout val$linear3;
                private final /* synthetic */ LinearLayout val$linear4;
                private final /* synthetic */ LinearLayout val$linear5;
                private final /* synthetic */ LinearLayout val$linear6;
                private final /* synthetic */ LinearLayout val$linear7;
                private final /* synthetic */ TextView val$textview3;
                private final /* synthetic */ TextView val$textview5;

                RunnableC01131(LinearLayout linearLayout, LinearLayout linearLayout2, LinearLayout linearLayout3, TextView textView, LinearLayout linearLayout4, Button button, LinearLayout linearLayout5, TextView textView2, AlertDialog alertDialog) {
                    this.val$linear3 = linearLayout;
                    this.val$linear5 = linearLayout2;
                    this.val$linear7 = linearLayout3;
                    this.val$textview5 = textView;
                    this.val$linear6 = linearLayout4;
                    this.val$button2 = button;
                    this.val$linear4 = linearLayout5;
                    this.val$textview3 = textView2;
                    this.val$jatoid = alertDialog;
                }

                @Override // java.lang.Runnable
                public void run() {
                    try {
                        if (!AreavipActivity.this.check_error.equals("error")) {
                            if (AreavipActivity.this.check_ban.contains("{is_banned=1.0,")) {
                                this.val$linear3.setVisibility(8);
                                this.val$linear5.setVisibility(0);
                                this.val$linear7.setVisibility(0);
                                AreavipActivity.this._ViewFadeIn(this.val$linear7, 800.0d);
                                this.val$textview5.setTextColor(SupportMenu.CATEGORY_MASK);
                                this.val$textview5.setText("Banida");
                                this.val$linear6.setVisibility(0);
                                AreavipActivity.this._ViewFadeIn(this.val$linear6, 900.0d);
                                this.val$button2.setText("Recuperar Conta");
                                this.val$button2.setOnClickListener(new ViewOnClickListenerC01141(this.val$linear6, this.val$linear3, this.val$linear5, this.val$linear7, this.val$button2, this.val$linear4, this.val$textview3, this.val$jatoid));
                            } else {
                                this.val$linear3.setVisibility(8);
                                this.val$linear5.setVisibility(0);
                                this.val$linear7.setVisibility(0);
                                AreavipActivity.this._ViewFadeIn(this.val$linear7, 800.0d);
                                this.val$textview5.setText("Essa conta não esta banida no sistema!");
                                this.val$textview5.setTextColor(-16723457);
                                this.val$linear6.setVisibility(8);
                            }
                        } else {
                            this.val$linear3.setVisibility(8);
                            this.val$linear5.setVisibility(0);
                            this.val$linear7.setVisibility(0);
                            AreavipActivity.this._ViewFadeIn(this.val$linear7, 800.0d);
                            this.val$textview5.setTextColor(SupportMenu.CATEGORY_MASK);
                            this.val$textview5.setText("Este ID não existe!");
                            this.val$linear6.setVisibility(8);
                        }
                    } catch (Exception e) {
                        SketchwareUtil.showMessage(AreavipActivity.this.getApplicationContext(), "Falhou");
                        AreavipActivity.this.et.setTitle("Falha na comunicação");
                        AreavipActivity.this.et.setMessage("Ocorreu um erro interno ao buscar por resposta no servidor, se este erro continuar aparecendo entre em contato comigo pelo WhatsApp!");
                        AreavipActivity.this.et.setPositiveButton("Ok", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.31.1.1.2
                            @Override // android.content.DialogInterface.OnClickListener
                            public void onClick(DialogInterface dialogInterface, int i) {
                            }
                        });
                        AreavipActivity.this.et.setNegativeButton("WhatsApp", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.31.1.1.3
                            @Override // android.content.DialogInterface.OnClickListener
                            public void onClick(DialogInterface dialogInterface, int i) {
                                AreavipActivity.this.az.setAction("android.intent.action.VIEW");
                                AreavipActivity.this.az.setData(Uri.parse("https://wa.me/5581988427578"));
                                AreavipActivity.this.startActivity(AreavipActivity.this.az);
                            }
                        });
                        AreavipActivity.this.et.create().show();
                    }
                }

                /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$31$1$1$1, reason: invalid class name and collision with other inner class name */
                class ViewOnClickListenerC01141 implements View.OnClickListener {
                    private final /* synthetic */ Button val$button2;
                    private final /* synthetic */ AlertDialog val$jatoid;
                    private final /* synthetic */ LinearLayout val$linear3;
                    private final /* synthetic */ LinearLayout val$linear4;
                    private final /* synthetic */ LinearLayout val$linear5;
                    private final /* synthetic */ LinearLayout val$linear6;
                    private final /* synthetic */ LinearLayout val$linear7;
                    private final /* synthetic */ TextView val$textview3;

                    ViewOnClickListenerC01141(LinearLayout linearLayout, LinearLayout linearLayout2, LinearLayout linearLayout3, LinearLayout linearLayout4, Button button, LinearLayout linearLayout5, TextView textView, AlertDialog alertDialog) {
                        this.val$linear6 = linearLayout;
                        this.val$linear3 = linearLayout2;
                        this.val$linear5 = linearLayout3;
                        this.val$linear7 = linearLayout4;
                        this.val$button2 = button;
                        this.val$linear4 = linearLayout5;
                        this.val$textview3 = textView;
                        this.val$jatoid = alertDialog;
                    }

                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        this.val$linear6.setVisibility(8);
                        this.val$linear3.setVisibility(0);
                        this.val$linear5.setVisibility(8);
                        this.val$linear7.setVisibility(8);
                        AreavipActivity.this.tempo = new C01151(this.val$button2, this.val$linear3, this.val$linear5, this.val$linear7, this.val$linear4, this.val$linear6, this.val$textview3, this.val$jatoid);
                        AreavipActivity.this._timer.schedule(AreavipActivity.this.tempo, 2000L);
                    }

                    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$31$1$1$1$1, reason: invalid class name and collision with other inner class name */
                    class C01151 extends TimerTask {
                        private final /* synthetic */ Button val$button2;
                        private final /* synthetic */ AlertDialog val$jatoid;
                        private final /* synthetic */ LinearLayout val$linear3;
                        private final /* synthetic */ LinearLayout val$linear4;
                        private final /* synthetic */ LinearLayout val$linear5;
                        private final /* synthetic */ LinearLayout val$linear6;
                        private final /* synthetic */ LinearLayout val$linear7;
                        private final /* synthetic */ TextView val$textview3;

                        C01151(Button button, LinearLayout linearLayout, LinearLayout linearLayout2, LinearLayout linearLayout3, LinearLayout linearLayout4, LinearLayout linearLayout5, TextView textView, AlertDialog alertDialog) {
                            this.val$button2 = button;
                            this.val$linear3 = linearLayout;
                            this.val$linear5 = linearLayout2;
                            this.val$linear7 = linearLayout3;
                            this.val$linear4 = linearLayout4;
                            this.val$linear6 = linearLayout5;
                            this.val$textview3 = textView;
                            this.val$jatoid = alertDialog;
                        }

                        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$31$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                        class RunnableC01161 implements Runnable {
                            private final /* synthetic */ Button val$button2;
                            private final /* synthetic */ AlertDialog val$jatoid;
                            private final /* synthetic */ LinearLayout val$linear3;
                            private final /* synthetic */ LinearLayout val$linear4;
                            private final /* synthetic */ LinearLayout val$linear5;
                            private final /* synthetic */ LinearLayout val$linear6;
                            private final /* synthetic */ LinearLayout val$linear7;
                            private final /* synthetic */ TextView val$textview3;

                            RunnableC01161(Button button, LinearLayout linearLayout, LinearLayout linearLayout2, LinearLayout linearLayout3, LinearLayout linearLayout4, LinearLayout linearLayout5, TextView textView, AlertDialog alertDialog) {
                                this.val$button2 = button;
                                this.val$linear3 = linearLayout;
                                this.val$linear5 = linearLayout2;
                                this.val$linear7 = linearLayout3;
                                this.val$linear4 = linearLayout4;
                                this.val$linear6 = linearLayout5;
                                this.val$textview3 = textView;
                                this.val$jatoid = alertDialog;
                            }

                            @Override // java.lang.Runnable
                            public void run() {
                                this.val$button2.setText("COMPLETAR ETAPAS");
                                this.val$linear3.setVisibility(8);
                                this.val$linear5.setVisibility(8);
                                this.val$linear7.setVisibility(8);
                                AreavipActivity.this._ViewFadeIn(this.val$linear4, 700.0d);
                                AreavipActivity.this._ViewFadeIn(this.val$linear6, 900.0d);
                                AreavipActivity.this._ViewFadeIn(this.val$linear7, 1200.0d);
                                this.val$linear4.setVisibility(0);
                                this.val$linear6.setVisibility(0);
                                this.val$linear7.setVisibility(0);
                                this.val$textview3.setText("Você não completou toda as etapas do aplicativo, por favor complete a barra ate chegar no final!\n\nSe você completou as etapas corretamente ative está opção novamente, se não funcionar faça o processo novamente!");
                                this.val$button2.setOnClickListener(new ViewOnClickListenerC01171(this.val$jatoid));
                            }

                            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$31$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                            class ViewOnClickListenerC01171 implements View.OnClickListener {
                                private final /* synthetic */ AlertDialog val$jatoid;

                                ViewOnClickListenerC01171(AlertDialog alertDialog) {
                                    this.val$jatoid = alertDialog;
                                }

                                @Override // android.view.View.OnClickListener
                                public void onClick(View view) {
                                    this.val$jatoid.dismiss();
                                    AreavipActivity.this.button4.setText("Completar 0/10");
                                    AreavipActivity.this.progressbar2.setProgress(0);
                                    AreavipActivity.this.button4.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.31.1.1.1.1.1.1.1
                                        @Override // android.view.View.OnClickListener
                                        public void onClick(View view2) {
                                            AreavipActivity.this._VerificarReward();
                                        }
                                    });
                                    AreavipActivity.this.switch2.setOnCheckedChangeListener(new AnonymousClass2());
                                }

                                /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$31$1$1$1$1$1$1$2, reason: invalid class name */
                                class AnonymousClass2 implements CompoundButton.OnCheckedChangeListener {
                                    AnonymousClass2() {
                                    }

                                    @Override // android.widget.CompoundButton.OnCheckedChangeListener
                                    public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                                        if (z) {
                                            AreavipActivity.this.switch2.setEnabled(false);
                                            AreavipActivity.this.progressbar3.setVisibility(0);
                                            AreavipActivity.this.textview29.setVisibility(0);
                                            AreavipActivity.this.switch2.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.31.1.1.1.1.1.1.2.1
                                                @Override // android.view.View.OnClickListener
                                                public void onClick(View view) {
                                                }
                                            });
                                            AreavipActivity.this.textview22.setVisibility(8);
                                            AreavipActivity.this.progressbar2.setVisibility(8);
                                            AreavipActivity.this.button4.setVisibility(8);
                                            AreavipActivity.this.textview23.setVisibility(8);
                                            AreavipActivity.this.tempo = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.31.1.1.1.1.1.1.2.2
                                                @Override // java.util.TimerTask, java.lang.Runnable
                                                public void run() {
                                                    AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.31.1.1.1.1.1.1.2.2.1
                                                        @Override // java.lang.Runnable
                                                        public void run() {
                                                            AreavipActivity.this.switch2.setChecked(false);
                                                            AreavipActivity.this.switch2.setEnabled(true);
                                                            AreavipActivity.this.progressbar3.setVisibility(8);
                                                            AreavipActivity.this.textview29.setVisibility(8);
                                                            AreavipActivity.this.textview22.setVisibility(0);
                                                            AreavipActivity.this.progressbar2.setVisibility(0);
                                                            AreavipActivity.this.button4.setVisibility(0);
                                                            AreavipActivity.this.textview23.setVisibility(0);
                                                            AreavipActivity.this._ViewFadeIn(AreavipActivity.this.textview22, 400.0d);
                                                            AreavipActivity.this._ViewFadeIn(AreavipActivity.this.progressbar2, 800.0d);
                                                            AreavipActivity.this._ViewFadeIn(AreavipActivity.this.button4, 1200.0d);
                                                            AreavipActivity.this._ViewFadeIn(AreavipActivity.this.textview23, 1600.0d);
                                                        }
                                                    });
                                                }
                                            };
                                            AreavipActivity.this._timer.schedule(AreavipActivity.this.tempo, 4000L);
                                        }
                                    }
                                }
                            }
                        }

                        @Override // java.util.TimerTask, java.lang.Runnable
                        public void run() {
                            AreavipActivity.this.runOnUiThread(new RunnableC01161(this.val$button2, this.val$linear3, this.val$linear5, this.val$linear7, this.val$linear4, this.val$linear6, this.val$textview3, this.val$jatoid));
                        }
                    }
                }
            }

            @Override // java.util.TimerTask, java.lang.Runnable
            public void run() {
                AreavipActivity.this.runOnUiThread(new RunnableC01131(this.val$linear3, this.val$linear5, this.val$linear7, this.val$textview5, this.val$linear6, this.val$button2, this.val$linear4, this.val$textview3, this.val$jatoid));
            }
        }
    }

    public void _Linkify(TextView textView, String str) {
        textView.setClickable(true);
        Linkify.addLinks(textView, 1);
        textView.setLinkTextColor(Color.parseColor("#" + str.replace("#", "")));
        textView.setLinksClickable(true);
    }

    /* JADX WARN: Type inference failed for: r0v0, types: [com.jatodoshackers.returnsffh4v151.AreavipActivity$32] */
    public void _Image(final String str, final View view) {
        new AsyncTask<Void, Void, Bitmap>() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.32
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
                    view.setBackground(new BitmapDrawable(AreavipActivity.this.getResources(), bitmap));
                }
            }
        }.execute(new Void[0]);
    }

    public void _BdPadrao() {
        AlertDialog alertDialogCreate = new AlertDialog.Builder(this).create();
        View viewInflate = getLayoutInflater().inflate(R.layout.dadosff, (ViewGroup) null);
        alertDialogCreate.setView(viewInflate);
        alertDialogCreate.getWindow().setBackgroundDrawableResource(android.R.color.transparent);
        LinearLayout linearLayout = (LinearLayout) viewInflate.findViewById(R.id.linear1);
        LinearLayout linearLayout2 = (LinearLayout) viewInflate.findViewById(R.id.linear3);
        LinearLayout linearLayout3 = (LinearLayout) viewInflate.findViewById(R.id.linear4);
        LinearLayout linearLayout4 = (LinearLayout) viewInflate.findViewById(R.id.linear5);
        LinearLayout linearLayout5 = (LinearLayout) viewInflate.findViewById(R.id.linear6);
        LinearLayout linearLayout6 = (LinearLayout) viewInflate.findViewById(R.id.linear7);
        ProgressBar progressBar = (ProgressBar) viewInflate.findViewById(R.id.progressbar1);
        Button button = (Button) viewInflate.findViewById(R.id.button1);
        Button button2 = (Button) viewInflate.findViewById(R.id.button2);
        EditText editText = (EditText) viewInflate.findViewById(R.id.edittext1);
        TextView textView = (TextView) viewInflate.findViewById(R.id.textview3);
        progressBar.setIndeterminateTintList(ColorStateList.valueOf(Color.parseColor("#FF0000")));
        editText.getBackground().mutate().setColorFilter(Color.parseColor("#FF0000"), PorterDuff.Mode.SRC_ATOP);
        linearLayout2.setVisibility(8);
        linearLayout3.setVisibility(8);
        linearLayout4.setVisibility(8);
        linearLayout5.setVisibility(8);
        this.switch2.setChecked(false);
        if (this.tt.getString("backgrounds", "").equals("padrao")) {
            linearLayout.setBackgroundColor(-12763843);
        } else {
            linearLayout.setBackgroundColor(-13420469);
        }
        button.setOnClickListener(new AnonymousClass33(linearLayout2, linearLayout3, linearLayout4, linearLayout5, editText, linearLayout6, textView, button2, alertDialogCreate));
        alertDialogCreate.show();
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$33, reason: invalid class name */
    class AnonymousClass33 implements View.OnClickListener {
        private final /* synthetic */ Button val$button2;
        private final /* synthetic */ EditText val$edittext1;
        private final /* synthetic */ AlertDialog val$jatoid;
        private final /* synthetic */ LinearLayout val$linear3;
        private final /* synthetic */ LinearLayout val$linear4;
        private final /* synthetic */ LinearLayout val$linear5;
        private final /* synthetic */ LinearLayout val$linear6;
        private final /* synthetic */ LinearLayout val$linear7;
        private final /* synthetic */ TextView val$textview3;

        AnonymousClass33(LinearLayout linearLayout, LinearLayout linearLayout2, LinearLayout linearLayout3, LinearLayout linearLayout4, EditText editText, LinearLayout linearLayout5, TextView textView, Button button, AlertDialog alertDialog) {
            this.val$linear3 = linearLayout;
            this.val$linear4 = linearLayout2;
            this.val$linear5 = linearLayout3;
            this.val$linear6 = linearLayout4;
            this.val$edittext1 = editText;
            this.val$linear7 = linearLayout5;
            this.val$textview3 = textView;
            this.val$button2 = button;
            this.val$jatoid = alertDialog;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            AreavipActivity.this._ViewFadeIn(this.val$linear3, 800.0d);
            this.val$linear3.setVisibility(0);
            this.val$linear4.setVisibility(8);
            this.val$linear5.setVisibility(8);
            this.val$linear6.setVisibility(8);
            if (this.val$edittext1.getText().toString().equals("")) {
                this.val$linear3.setVisibility(8);
                SketchwareUtil.showMessage(AreavipActivity.this.getApplicationContext(), "ID Vazio!");
            } else {
                AreavipActivity.this.tempo = new AnonymousClass1(this.val$linear3, this.val$linear4, this.val$linear6, this.val$linear7, this.val$textview3, this.val$button2, this.val$jatoid);
                AreavipActivity.this._timer.schedule(AreavipActivity.this.tempo, 2000L);
            }
        }

        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$33$1, reason: invalid class name */
        class AnonymousClass1 extends TimerTask {
            private final /* synthetic */ Button val$button2;
            private final /* synthetic */ AlertDialog val$jatoid;
            private final /* synthetic */ LinearLayout val$linear3;
            private final /* synthetic */ LinearLayout val$linear4;
            private final /* synthetic */ LinearLayout val$linear6;
            private final /* synthetic */ LinearLayout val$linear7;
            private final /* synthetic */ TextView val$textview3;

            AnonymousClass1(LinearLayout linearLayout, LinearLayout linearLayout2, LinearLayout linearLayout3, LinearLayout linearLayout4, TextView textView, Button button, AlertDialog alertDialog) {
                this.val$linear3 = linearLayout;
                this.val$linear4 = linearLayout2;
                this.val$linear6 = linearLayout3;
                this.val$linear7 = linearLayout4;
                this.val$textview3 = textView;
                this.val$button2 = button;
                this.val$jatoid = alertDialog;
            }

            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$33$1$1, reason: invalid class name and collision with other inner class name */
            class RunnableC01221 implements Runnable {
                private final /* synthetic */ Button val$button2;
                private final /* synthetic */ AlertDialog val$jatoid;
                private final /* synthetic */ LinearLayout val$linear3;
                private final /* synthetic */ LinearLayout val$linear4;
                private final /* synthetic */ LinearLayout val$linear6;
                private final /* synthetic */ LinearLayout val$linear7;
                private final /* synthetic */ TextView val$textview3;

                RunnableC01221(LinearLayout linearLayout, LinearLayout linearLayout2, LinearLayout linearLayout3, LinearLayout linearLayout4, TextView textView, Button button, AlertDialog alertDialog) {
                    this.val$linear3 = linearLayout;
                    this.val$linear4 = linearLayout2;
                    this.val$linear6 = linearLayout3;
                    this.val$linear7 = linearLayout4;
                    this.val$textview3 = textView;
                    this.val$button2 = button;
                    this.val$jatoid = alertDialog;
                }

                @Override // java.lang.Runnable
                public void run() {
                    this.val$linear3.setVisibility(8);
                    AreavipActivity.this._ViewFadeIn(this.val$linear4, 700.0d);
                    AreavipActivity.this._ViewFadeIn(this.val$linear6, 900.0d);
                    AreavipActivity.this._ViewFadeIn(this.val$linear7, 1200.0d);
                    this.val$linear4.setVisibility(0);
                    this.val$linear6.setVisibility(0);
                    this.val$linear7.setVisibility(0);
                    this.val$textview3.setText("Você não completou toda as etapas do aplicativo, por favor complete a barra ate chegar no final!\n\nSe você completou as etapas corretamente ative está opção novamente, se não funcionar faça o processo novamente!");
                    this.val$button2.setOnClickListener(new ViewOnClickListenerC01231(this.val$jatoid));
                }

                /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$33$1$1$1, reason: invalid class name and collision with other inner class name */
                class ViewOnClickListenerC01231 implements View.OnClickListener {
                    private final /* synthetic */ AlertDialog val$jatoid;

                    ViewOnClickListenerC01231(AlertDialog alertDialog) {
                        this.val$jatoid = alertDialog;
                    }

                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        this.val$jatoid.dismiss();
                        AreavipActivity.this.button4.setText("Completar 0/10");
                        AreavipActivity.this.progressbar2.setProgress(0);
                        AreavipActivity.this.button4.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.33.1.1.1.1
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view2) {
                                AreavipActivity.this._VerificarReward();
                            }
                        });
                        AreavipActivity.this.switch2.setOnCheckedChangeListener(new AnonymousClass2());
                    }

                    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$33$1$1$1$2, reason: invalid class name */
                    class AnonymousClass2 implements CompoundButton.OnCheckedChangeListener {
                        AnonymousClass2() {
                        }

                        @Override // android.widget.CompoundButton.OnCheckedChangeListener
                        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                            if (z) {
                                AreavipActivity.this.switch2.setThumbTintList(ColorStateList.valueOf(-8978685));
                                AreavipActivity.this.switch2.setTrackTintList(ColorStateList.valueOf(-8978685));
                                AreavipActivity.this.switch2.setEnabled(false);
                                AreavipActivity.this.progressbar3.setVisibility(0);
                                AreavipActivity.this.textview29.setVisibility(0);
                                AreavipActivity.this.switch2.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.33.1.1.1.2.1
                                    @Override // android.view.View.OnClickListener
                                    public void onClick(View view) {
                                    }
                                });
                                AreavipActivity.this.textview22.setVisibility(8);
                                AreavipActivity.this.progressbar2.setVisibility(8);
                                AreavipActivity.this.button4.setVisibility(8);
                                AreavipActivity.this.textview23.setVisibility(8);
                                AreavipActivity.this.tempo = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.33.1.1.1.2.2
                                    @Override // java.util.TimerTask, java.lang.Runnable
                                    public void run() {
                                        AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.33.1.1.1.2.2.1
                                            @Override // java.lang.Runnable
                                            public void run() {
                                                AreavipActivity.this.switch2.setThumbTintList(ColorStateList.valueOf(SupportMenu.CATEGORY_MASK));
                                                AreavipActivity.this.switch2.setTrackTintList(ColorStateList.valueOf(ViewCompat.MEASURED_STATE_MASK));
                                                AreavipActivity.this.switch2.setChecked(false);
                                                AreavipActivity.this.switch2.setEnabled(true);
                                                AreavipActivity.this.progressbar3.setVisibility(8);
                                                AreavipActivity.this.textview29.setVisibility(8);
                                                AreavipActivity.this.textview22.setVisibility(0);
                                                AreavipActivity.this.progressbar2.setVisibility(0);
                                                AreavipActivity.this.button4.setVisibility(0);
                                                AreavipActivity.this.textview23.setVisibility(0);
                                                AreavipActivity.this._ViewFadeIn(AreavipActivity.this.textview22, 400.0d);
                                                AreavipActivity.this._ViewFadeIn(AreavipActivity.this.progressbar2, 800.0d);
                                                AreavipActivity.this._ViewFadeIn(AreavipActivity.this.button4, 1200.0d);
                                                AreavipActivity.this._ViewFadeIn(AreavipActivity.this.textview23, 1600.0d);
                                            }
                                        });
                                    }
                                };
                                AreavipActivity.this._timer.schedule(AreavipActivity.this.tempo, 4000L);
                                return;
                            }
                            AreavipActivity.this.switch2.setThumbTintList(ColorStateList.valueOf(SupportMenu.CATEGORY_MASK));
                            AreavipActivity.this.switch2.setTrackTintList(ColorStateList.valueOf(ViewCompat.MEASURED_STATE_MASK));
                        }
                    }
                }
            }

            @Override // java.util.TimerTask, java.lang.Runnable
            public void run() {
                AreavipActivity.this.runOnUiThread(new RunnableC01221(this.val$linear3, this.val$linear4, this.val$linear6, this.val$linear7, this.val$textview3, this.val$button2, this.val$jatoid));
            }
        }
    }

    public void _ICC(ImageView imageView, String str, String str2) {
        imageView.setImageTintList(new ColorStateList(new int[][]{new int[]{-16842919}, new int[]{android.R.attr.state_pressed}}, new int[]{Color.parseColor(str), Color.parseColor(str2)}));
    }

    public void _Dialogdesvan() {
        AlertDialog alertDialogCreate = new AlertDialog.Builder(this).create();
        View viewInflate = getLayoutInflater().inflate(R.layout.dadosff, (ViewGroup) null);
        alertDialogCreate.setView(viewInflate);
        alertDialogCreate.getWindow().setBackgroundDrawableResource(android.R.color.transparent);
        LinearLayout linearLayout = (LinearLayout) viewInflate.findViewById(R.id.linear3);
        LinearLayout linearLayout2 = (LinearLayout) viewInflate.findViewById(R.id.linear4);
        LinearLayout linearLayout3 = (LinearLayout) viewInflate.findViewById(R.id.linear5);
        LinearLayout linearLayout4 = (LinearLayout) viewInflate.findViewById(R.id.linear6);
        LinearLayout linearLayout5 = (LinearLayout) viewInflate.findViewById(R.id.linear7);
        ProgressBar progressBar = (ProgressBar) viewInflate.findViewById(R.id.progressbar1);
        Button button = (Button) viewInflate.findViewById(R.id.button1);
        Button button2 = (Button) viewInflate.findViewById(R.id.button2);
        EditText editText = (EditText) viewInflate.findViewById(R.id.edittext1);
        TextView textView = (TextView) viewInflate.findViewById(R.id.textview3);
        TextView textView2 = (TextView) viewInflate.findViewById(R.id.textview2);
        TextView textView3 = (TextView) viewInflate.findViewById(R.id.textview4);
        TextView textView4 = (TextView) viewInflate.findViewById(R.id.textview5);
        progressBar.setIndeterminateTintList(ColorStateList.valueOf(Color.parseColor("#FF0000")));
        editText.getBackground().mutate().setColorFilter(Color.parseColor("#FF0000"), PorterDuff.Mode.SRC_ATOP);
        linearLayout.setVisibility(8);
        linearLayout2.setVisibility(8);
        linearLayout3.setVisibility(8);
        linearLayout4.setVisibility(8);
        this.switch2.setChecked(false);
        editText.setHint("Enter your ID");
        button.setText("Search");
        textView2.setText("Getting information...");
        textView3.setText("Information: ");
        button.setOnClickListener(new AnonymousClass34(linearLayout, linearLayout2, linearLayout3, linearLayout4, editText, linearLayout5, textView4, button2, textView, alertDialogCreate));
        alertDialogCreate.show();
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$34, reason: invalid class name */
    class AnonymousClass34 implements View.OnClickListener {
        private final /* synthetic */ Button val$button2;
        private final /* synthetic */ EditText val$edittext1;
        private final /* synthetic */ AlertDialog val$jatoid;
        private final /* synthetic */ LinearLayout val$linear3;
        private final /* synthetic */ LinearLayout val$linear4;
        private final /* synthetic */ LinearLayout val$linear5;
        private final /* synthetic */ LinearLayout val$linear6;
        private final /* synthetic */ LinearLayout val$linear7;
        private final /* synthetic */ TextView val$textview3;
        private final /* synthetic */ TextView val$textview5;

        AnonymousClass34(LinearLayout linearLayout, LinearLayout linearLayout2, LinearLayout linearLayout3, LinearLayout linearLayout4, EditText editText, LinearLayout linearLayout5, TextView textView, Button button, TextView textView2, AlertDialog alertDialog) {
            this.val$linear3 = linearLayout;
            this.val$linear4 = linearLayout2;
            this.val$linear5 = linearLayout3;
            this.val$linear6 = linearLayout4;
            this.val$edittext1 = editText;
            this.val$linear7 = linearLayout5;
            this.val$textview5 = textView;
            this.val$button2 = button;
            this.val$textview3 = textView2;
            this.val$jatoid = alertDialog;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            AreavipActivity.this._ViewFadeIn(this.val$linear3, 800.0d);
            this.val$linear3.setVisibility(0);
            this.val$linear4.setVisibility(8);
            this.val$linear5.setVisibility(8);
            this.val$linear6.setVisibility(8);
            if (this.val$edittext1.getText().toString().equals("")) {
                this.val$linear3.setVisibility(8);
                SketchwareUtil.showMessage(AreavipActivity.this.getApplicationContext(), "Empty ID!");
                return;
            }
            if (!this.val$edittext1.getText().toString().contains(" ")) {
                AreavipActivity.this.api.startRequestNetwork("GET", "https://ff.garena.com/api/antihack/check_banned?uid=".concat(this.val$edittext1.getText().toString()), "", AreavipActivity.this._api_request_listener);
                if (SketchwareUtil.isConnected(AreavipActivity.this.getApplicationContext())) {
                    this.val$linear3.setVisibility(0);
                    AreavipActivity.this._ViewFadeIn(this.val$linear3, 800.0d);
                    AreavipActivity.this.icx = new AnonymousClass1(this.val$linear3, this.val$linear5, this.val$linear7, this.val$textview5, this.val$linear6, this.val$button2, this.val$linear4, this.val$textview3, this.val$jatoid);
                    AreavipActivity.this._timer.schedule(AreavipActivity.this.icx, 5500L);
                    return;
                }
                this.val$linear3.setVisibility(8);
                this.val$linear7.setVisibility(8);
                this.val$linear5.setVisibility(8);
                SketchwareUtil.showMessage(AreavipActivity.this.getApplicationContext(), "No internet connection.");
                return;
            }
            SketchwareUtil.showMessage(AreavipActivity.this.getApplicationContext(), "Empty ID!");
            this.val$linear3.setVisibility(8);
        }

        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$34$1, reason: invalid class name */
        class AnonymousClass1 extends TimerTask {
            private final /* synthetic */ Button val$button2;
            private final /* synthetic */ AlertDialog val$jatoid;
            private final /* synthetic */ LinearLayout val$linear3;
            private final /* synthetic */ LinearLayout val$linear4;
            private final /* synthetic */ LinearLayout val$linear5;
            private final /* synthetic */ LinearLayout val$linear6;
            private final /* synthetic */ LinearLayout val$linear7;
            private final /* synthetic */ TextView val$textview3;
            private final /* synthetic */ TextView val$textview5;

            AnonymousClass1(LinearLayout linearLayout, LinearLayout linearLayout2, LinearLayout linearLayout3, TextView textView, LinearLayout linearLayout4, Button button, LinearLayout linearLayout5, TextView textView2, AlertDialog alertDialog) {
                this.val$linear3 = linearLayout;
                this.val$linear5 = linearLayout2;
                this.val$linear7 = linearLayout3;
                this.val$textview5 = textView;
                this.val$linear6 = linearLayout4;
                this.val$button2 = button;
                this.val$linear4 = linearLayout5;
                this.val$textview3 = textView2;
                this.val$jatoid = alertDialog;
            }

            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$34$1$1, reason: invalid class name and collision with other inner class name */
            class RunnableC01281 implements Runnable {
                private final /* synthetic */ Button val$button2;
                private final /* synthetic */ AlertDialog val$jatoid;
                private final /* synthetic */ LinearLayout val$linear3;
                private final /* synthetic */ LinearLayout val$linear4;
                private final /* synthetic */ LinearLayout val$linear5;
                private final /* synthetic */ LinearLayout val$linear6;
                private final /* synthetic */ LinearLayout val$linear7;
                private final /* synthetic */ TextView val$textview3;
                private final /* synthetic */ TextView val$textview5;

                RunnableC01281(LinearLayout linearLayout, LinearLayout linearLayout2, LinearLayout linearLayout3, TextView textView, LinearLayout linearLayout4, Button button, LinearLayout linearLayout5, TextView textView2, AlertDialog alertDialog) {
                    this.val$linear3 = linearLayout;
                    this.val$linear5 = linearLayout2;
                    this.val$linear7 = linearLayout3;
                    this.val$textview5 = textView;
                    this.val$linear6 = linearLayout4;
                    this.val$button2 = button;
                    this.val$linear4 = linearLayout5;
                    this.val$textview3 = textView2;
                    this.val$jatoid = alertDialog;
                }

                @Override // java.lang.Runnable
                public void run() {
                    try {
                        if (!AreavipActivity.this.check_error.equals("error")) {
                            if (AreavipActivity.this.check_ban.contains("{is_banned=1.0,")) {
                                this.val$linear3.setVisibility(8);
                                this.val$linear5.setVisibility(0);
                                this.val$linear7.setVisibility(0);
                                AreavipActivity.this._ViewFadeIn(this.val$linear7, 800.0d);
                                this.val$textview5.setTextColor(SupportMenu.CATEGORY_MASK);
                                this.val$textview5.setText("Banned");
                                this.val$linear6.setVisibility(0);
                                AreavipActivity.this._ViewFadeIn(this.val$linear6, 900.0d);
                                this.val$button2.setText("Recover my account");
                                this.val$button2.setOnClickListener(new ViewOnClickListenerC01291(this.val$linear6, this.val$linear3, this.val$linear5, this.val$linear7, this.val$button2, this.val$linear4, this.val$textview3, this.val$jatoid));
                            } else {
                                this.val$linear3.setVisibility(8);
                                this.val$linear5.setVisibility(0);
                                this.val$linear7.setVisibility(0);
                                AreavipActivity.this._ViewFadeIn(this.val$linear7, 800.0d);
                                this.val$textview5.setText("This account is not banned in the system!");
                                this.val$textview5.setTextColor(-16723457);
                                this.val$linear6.setVisibility(8);
                            }
                        } else {
                            this.val$linear3.setVisibility(8);
                            this.val$linear5.setVisibility(0);
                            this.val$linear7.setVisibility(0);
                            AreavipActivity.this._ViewFadeIn(this.val$linear7, 800.0d);
                            this.val$textview5.setTextColor(SupportMenu.CATEGORY_MASK);
                            this.val$textview5.setText("This ID does not exist!");
                            this.val$linear6.setVisibility(8);
                        }
                    } catch (Exception e) {
                        SketchwareUtil.showMessage(AreavipActivity.this.getApplicationContext(), "Failed");
                        AreavipActivity.this.et.setTitle("Communication failure");
                        AreavipActivity.this.et.setMessage("An internal error occurred when searching for a response on the server, if this error continues to appear, contact me via WhatsApp!");
                        AreavipActivity.this.et.setPositiveButton("Ok", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.34.1.1.2
                            @Override // android.content.DialogInterface.OnClickListener
                            public void onClick(DialogInterface dialogInterface, int i) {
                            }
                        });
                        AreavipActivity.this.et.setNegativeButton("WhatsApp", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.34.1.1.3
                            @Override // android.content.DialogInterface.OnClickListener
                            public void onClick(DialogInterface dialogInterface, int i) {
                                AreavipActivity.this.az.setAction("android.intent.action.VIEW");
                                AreavipActivity.this.az.setData(Uri.parse("https://wa.me/5581988427578"));
                                AreavipActivity.this.startActivity(AreavipActivity.this.az);
                            }
                        });
                        AreavipActivity.this.et.create().show();
                    }
                }

                /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$34$1$1$1, reason: invalid class name and collision with other inner class name */
                class ViewOnClickListenerC01291 implements View.OnClickListener {
                    private final /* synthetic */ Button val$button2;
                    private final /* synthetic */ AlertDialog val$jatoid;
                    private final /* synthetic */ LinearLayout val$linear3;
                    private final /* synthetic */ LinearLayout val$linear4;
                    private final /* synthetic */ LinearLayout val$linear5;
                    private final /* synthetic */ LinearLayout val$linear6;
                    private final /* synthetic */ LinearLayout val$linear7;
                    private final /* synthetic */ TextView val$textview3;

                    ViewOnClickListenerC01291(LinearLayout linearLayout, LinearLayout linearLayout2, LinearLayout linearLayout3, LinearLayout linearLayout4, Button button, LinearLayout linearLayout5, TextView textView, AlertDialog alertDialog) {
                        this.val$linear6 = linearLayout;
                        this.val$linear3 = linearLayout2;
                        this.val$linear5 = linearLayout3;
                        this.val$linear7 = linearLayout4;
                        this.val$button2 = button;
                        this.val$linear4 = linearLayout5;
                        this.val$textview3 = textView;
                        this.val$jatoid = alertDialog;
                    }

                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        this.val$linear6.setVisibility(8);
                        this.val$linear3.setVisibility(0);
                        this.val$linear5.setVisibility(8);
                        this.val$linear7.setVisibility(8);
                        AreavipActivity.this.tempo = new C01301(this.val$button2, this.val$linear3, this.val$linear5, this.val$linear7, this.val$linear4, this.val$linear6, this.val$textview3, this.val$jatoid);
                        AreavipActivity.this._timer.schedule(AreavipActivity.this.tempo, 2000L);
                    }

                    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$34$1$1$1$1, reason: invalid class name and collision with other inner class name */
                    class C01301 extends TimerTask {
                        private final /* synthetic */ Button val$button2;
                        private final /* synthetic */ AlertDialog val$jatoid;
                        private final /* synthetic */ LinearLayout val$linear3;
                        private final /* synthetic */ LinearLayout val$linear4;
                        private final /* synthetic */ LinearLayout val$linear5;
                        private final /* synthetic */ LinearLayout val$linear6;
                        private final /* synthetic */ LinearLayout val$linear7;
                        private final /* synthetic */ TextView val$textview3;

                        C01301(Button button, LinearLayout linearLayout, LinearLayout linearLayout2, LinearLayout linearLayout3, LinearLayout linearLayout4, LinearLayout linearLayout5, TextView textView, AlertDialog alertDialog) {
                            this.val$button2 = button;
                            this.val$linear3 = linearLayout;
                            this.val$linear5 = linearLayout2;
                            this.val$linear7 = linearLayout3;
                            this.val$linear4 = linearLayout4;
                            this.val$linear6 = linearLayout5;
                            this.val$textview3 = textView;
                            this.val$jatoid = alertDialog;
                        }

                        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$34$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                        class RunnableC01311 implements Runnable {
                            private final /* synthetic */ Button val$button2;
                            private final /* synthetic */ AlertDialog val$jatoid;
                            private final /* synthetic */ LinearLayout val$linear3;
                            private final /* synthetic */ LinearLayout val$linear4;
                            private final /* synthetic */ LinearLayout val$linear5;
                            private final /* synthetic */ LinearLayout val$linear6;
                            private final /* synthetic */ LinearLayout val$linear7;
                            private final /* synthetic */ TextView val$textview3;

                            RunnableC01311(Button button, LinearLayout linearLayout, LinearLayout linearLayout2, LinearLayout linearLayout3, LinearLayout linearLayout4, LinearLayout linearLayout5, TextView textView, AlertDialog alertDialog) {
                                this.val$button2 = button;
                                this.val$linear3 = linearLayout;
                                this.val$linear5 = linearLayout2;
                                this.val$linear7 = linearLayout3;
                                this.val$linear4 = linearLayout4;
                                this.val$linear6 = linearLayout5;
                                this.val$textview3 = textView;
                                this.val$jatoid = alertDialog;
                            }

                            @Override // java.lang.Runnable
                            public void run() {
                                this.val$button2.setText("COMPLETE STEPS");
                                this.val$linear3.setVisibility(8);
                                this.val$linear5.setVisibility(8);
                                this.val$linear7.setVisibility(8);
                                AreavipActivity.this._ViewFadeIn(this.val$linear4, 700.0d);
                                AreavipActivity.this._ViewFadeIn(this.val$linear6, 900.0d);
                                AreavipActivity.this._ViewFadeIn(this.val$linear7, 1200.0d);
                                this.val$linear4.setVisibility(0);
                                this.val$linear6.setVisibility(0);
                                this.val$linear7.setVisibility(0);
                                this.val$textview3.setText("You have not completed all the steps in the application, please complete the bar until you reach the end!\n\nIf you completed the steps correctly, activate this option again, if it doesn't work, do the process ");
                                this.val$button2.setOnClickListener(new ViewOnClickListenerC01321(this.val$jatoid));
                            }

                            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$34$1$1$1$1$1$1, reason: invalid class name and collision with other inner class name */
                            class ViewOnClickListenerC01321 implements View.OnClickListener {
                                private final /* synthetic */ AlertDialog val$jatoid;

                                ViewOnClickListenerC01321(AlertDialog alertDialog) {
                                    this.val$jatoid = alertDialog;
                                }

                                @Override // android.view.View.OnClickListener
                                public void onClick(View view) {
                                    this.val$jatoid.dismiss();
                                    AreavipActivity.this.button4.setText("To complete 0/10");
                                    AreavipActivity.this.progressbar2.setProgress(0);
                                    AreavipActivity.this.button4.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.34.1.1.1.1.1.1.1
                                        @Override // android.view.View.OnClickListener
                                        public void onClick(View view2) {
                                            AreavipActivity.this._VerificarReward();
                                        }
                                    });
                                    AreavipActivity.this.switch2.setOnCheckedChangeListener(new AnonymousClass2());
                                }

                                /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$34$1$1$1$1$1$1$2, reason: invalid class name */
                                class AnonymousClass2 implements CompoundButton.OnCheckedChangeListener {
                                    AnonymousClass2() {
                                    }

                                    @Override // android.widget.CompoundButton.OnCheckedChangeListener
                                    public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                                        if (z) {
                                            AreavipActivity.this.switch2.setEnabled(false);
                                            AreavipActivity.this.progressbar3.setVisibility(0);
                                            AreavipActivity.this.textview29.setVisibility(0);
                                            AreavipActivity.this.switch2.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.34.1.1.1.1.1.1.2.1
                                                @Override // android.view.View.OnClickListener
                                                public void onClick(View view) {
                                                }
                                            });
                                            AreavipActivity.this.textview22.setVisibility(8);
                                            AreavipActivity.this.progressbar2.setVisibility(8);
                                            AreavipActivity.this.button4.setVisibility(8);
                                            AreavipActivity.this.textview23.setVisibility(8);
                                            AreavipActivity.this.tempo = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.34.1.1.1.1.1.1.2.2
                                                @Override // java.util.TimerTask, java.lang.Runnable
                                                public void run() {
                                                    AreavipActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.34.1.1.1.1.1.1.2.2.1
                                                        @Override // java.lang.Runnable
                                                        public void run() {
                                                            AreavipActivity.this.switch2.setChecked(false);
                                                            AreavipActivity.this.switch2.setEnabled(true);
                                                            AreavipActivity.this.progressbar3.setVisibility(8);
                                                            AreavipActivity.this.textview29.setVisibility(8);
                                                            AreavipActivity.this.textview22.setVisibility(0);
                                                            AreavipActivity.this.progressbar2.setVisibility(0);
                                                            AreavipActivity.this.button4.setVisibility(0);
                                                            AreavipActivity.this.textview23.setVisibility(0);
                                                            AreavipActivity.this._ViewFadeIn(AreavipActivity.this.textview22, 400.0d);
                                                            AreavipActivity.this._ViewFadeIn(AreavipActivity.this.progressbar2, 800.0d);
                                                            AreavipActivity.this._ViewFadeIn(AreavipActivity.this.button4, 1200.0d);
                                                            AreavipActivity.this._ViewFadeIn(AreavipActivity.this.textview23, 1600.0d);
                                                        }
                                                    });
                                                }
                                            };
                                            AreavipActivity.this._timer.schedule(AreavipActivity.this.tempo, 4000L);
                                        }
                                    }
                                }
                            }
                        }

                        @Override // java.util.TimerTask, java.lang.Runnable
                        public void run() {
                            AreavipActivity.this.runOnUiThread(new RunnableC01311(this.val$button2, this.val$linear3, this.val$linear5, this.val$linear7, this.val$linear4, this.val$linear6, this.val$textview3, this.val$jatoid));
                        }
                    }
                }
            }

            @Override // java.util.TimerTask, java.lang.Runnable
            public void run() {
                AreavipActivity.this.runOnUiThread(new RunnableC01281(this.val$linear3, this.val$linear5, this.val$linear7, this.val$textview5, this.val$linear6, this.val$button2, this.val$linear4, this.val$textview3, this.val$jatoid));
            }
        }
    }

    public void _SetGfingo() {
        this.switch2.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.35
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    AreavipActivity.this._grin();
                }
            }
        });
    }

    public void _grin() {
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(this).create();
        View viewInflate = getLayoutInflater().inflate(R.layout.dadosff, (ViewGroup) null);
        alertDialogCreate.setView(viewInflate);
        alertDialogCreate.getWindow().setBackgroundDrawableResource(android.R.color.transparent);
        LinearLayout linearLayout = (LinearLayout) viewInflate.findViewById(R.id.linear3);
        LinearLayout linearLayout2 = (LinearLayout) viewInflate.findViewById(R.id.linear4);
        LinearLayout linearLayout3 = (LinearLayout) viewInflate.findViewById(R.id.linear5);
        LinearLayout linearLayout4 = (LinearLayout) viewInflate.findViewById(R.id.linear6);
        LinearLayout linearLayout5 = (LinearLayout) viewInflate.findViewById(R.id.linear7);
        Button button = (Button) viewInflate.findViewById(R.id.button1);
        Button button2 = (Button) viewInflate.findViewById(R.id.button2);
        EditText editText = (EditText) viewInflate.findViewById(R.id.edittext1);
        ProgressBar progressBar = (ProgressBar) viewInflate.findViewById(R.id.progressbar1);
        TextView textView = (TextView) viewInflate.findViewById(R.id.textview3);
        TextView textView2 = (TextView) viewInflate.findViewById(R.id.textview2);
        editText.setHint("Enter your ID");
        button.setText("Search");
        textView2.setText("Getting information...");
        editText.getBackground().mutate().setColorFilter(Color.parseColor("#FF0000"), PorterDuff.Mode.SRC_ATOP);
        progressBar.setIndeterminateTintList(ColorStateList.valueOf(Color.parseColor("#FF0000")));
        linearLayout.setVisibility(8);
        linearLayout2.setVisibility(8);
        linearLayout3.setVisibility(8);
        linearLayout4.setVisibility(8);
        this.switch2.setChecked(false);
        button2.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.36
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                alertDialogCreate.dismiss();
            }
        });
        button.setOnClickListener(new AnonymousClass37(linearLayout, linearLayout2, linearLayout3, linearLayout4, editText, linearLayout5, textView));
        alertDialogCreate.show();
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AreavipActivity$37, reason: invalid class name */
    class AnonymousClass37 implements View.OnClickListener {
        private final /* synthetic */ EditText val$edittext1;
        private final /* synthetic */ LinearLayout val$linear3;
        private final /* synthetic */ LinearLayout val$linear4;
        private final /* synthetic */ LinearLayout val$linear5;
        private final /* synthetic */ LinearLayout val$linear6;
        private final /* synthetic */ LinearLayout val$linear7;
        private final /* synthetic */ TextView val$textview3;

        AnonymousClass37(LinearLayout linearLayout, LinearLayout linearLayout2, LinearLayout linearLayout3, LinearLayout linearLayout4, EditText editText, LinearLayout linearLayout5, TextView textView) {
            this.val$linear3 = linearLayout;
            this.val$linear4 = linearLayout2;
            this.val$linear5 = linearLayout3;
            this.val$linear6 = linearLayout4;
            this.val$edittext1 = editText;
            this.val$linear7 = linearLayout5;
            this.val$textview3 = textView;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            AreavipActivity.this._ViewFadeIn(this.val$linear3, 800.0d);
            this.val$linear3.setVisibility(0);
            this.val$linear4.setVisibility(8);
            this.val$linear5.setVisibility(8);
            this.val$linear6.setVisibility(8);
            if (this.val$edittext1.getText().toString().equals("")) {
                this.val$linear3.setVisibility(8);
                SketchwareUtil.showMessage(AreavipActivity.this.getApplicationContext(), "Empty ID!");
                return;
            }
            AreavipActivity areavipActivity = AreavipActivity.this;
            final LinearLayout linearLayout = this.val$linear3;
            final LinearLayout linearLayout2 = this.val$linear4;
            final LinearLayout linearLayout3 = this.val$linear6;
            final LinearLayout linearLayout4 = this.val$linear7;
            final TextView textView = this.val$textview3;
            areavipActivity.tempo = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.37.1
                @Override // java.util.TimerTask, java.lang.Runnable
                public void run() {
                    AreavipActivity areavipActivity2 = AreavipActivity.this;
                    final LinearLayout linearLayout5 = linearLayout;
                    final LinearLayout linearLayout6 = linearLayout2;
                    final LinearLayout linearLayout7 = linearLayout3;
                    final LinearLayout linearLayout8 = linearLayout4;
                    final TextView textView2 = textView;
                    areavipActivity2.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.37.1.1
                        @Override // java.lang.Runnable
                        public void run() {
                            linearLayout5.setVisibility(8);
                            AreavipActivity.this._ViewFadeIn(linearLayout6, 700.0d);
                            AreavipActivity.this._ViewFadeIn(linearLayout7, 900.0d);
                            AreavipActivity.this._ViewFadeIn(linearLayout8, 1200.0d);
                            linearLayout6.setVisibility(0);
                            textView2.setText("You have not completed all the steps in the application, please complete the bar until you reach the end!\n\nIf you completed the steps correctly, activate this option again, if it doesn't work, do the process ");
                        }
                    });
                }
            };
            AreavipActivity.this._timer.schedule(AreavipActivity.this.tempo, 2000L);
        }
    }

    public void _loadingdialog(boolean z, String str) {
        if (z) {
            if (this.prog == null) {
                this.prog = new ProgressDialog(this);
                this.prog.setMax(100);
                this.prog.setIndeterminate(true);
                this.prog.setCancelable(false);
                this.prog.setCanceledOnTouchOutside(false);
            }
            this.prog.setMessage(str);
            this.prog.show();
            return;
        }
        if (this.prog != null) {
            this.prog.dismiss();
        }
    }

    public void _Dialogo_layout() {
        AlertDialog alertDialogCreate = new AlertDialog.Builder(this).create();
        View viewInflate = getLayoutInflater().inflate(R.layout.changelayout, (ViewGroup) null);
        alertDialogCreate.setView(viewInflate);
        alertDialogCreate.getWindow().setBackgroundDrawableResource(android.R.color.transparent);
        Button button = (Button) viewInflate.findViewById(R.id.button1);
        Switch r1 = (Switch) viewInflate.findViewById(R.id.switch2);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(Color.parseColor("#FF2C2D35"));
        gradientDrawable.setCornerRadii(new float[]{15.0f, 15.0f, 15.0f, 15.0f, 15.0f, 15.0f, 15.0f, 15.0f});
        gradientDrawable.setStroke(2, Color.parseColor("#FFFFFFFF"));
        button.setBackground(new RippleDrawable(new ColorStateList(new int[][]{new int[0]}, new int[]{Color.parseColor("#FFCFD8DC")}), gradientDrawable, null));
        if (r1.isChecked()) {
            r1.setChecked(false);
        } else {
            r1.setChecked(true);
        }
        r1.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.38
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    AreavipActivity.this.jad.edit().putString("fundonovo", "sim").commit();
                    AreavipActivity.this._FundoOn();
                } else {
                    AreavipActivity.this.jad.edit().remove("fundonovo").commit();
                    AreavipActivity.this._FundoOff();
                }
            }
        });
        if (this.jad.getString("fundonovo", "").equals("sim")) {
            _FundoOn();
            r1.setChecked(true);
        } else {
            _FundoOff();
            r1.setChecked(false);
        }
        button.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.39
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                SketchwareUtil.showMessage(AreavipActivity.this.getApplicationContext(), "Salvo");
            }
        });
        alertDialogCreate.show();
    }

    public void _FundoOn() {
        this.linear_patchers.setBackgroundColor(-14342610);
        this.linear2.setBackgroundColor(-14342610);
        this._drawer_linear3.setBackgroundColor(-8288880);
        this._drawer_linear1.setBackgroundColor(-14342610);
        if (Build.VERSION.SDK_INT >= 21) {
            Window window = getWindow();
            window.addFlags(Integer.MIN_VALUE);
            window.setStatusBarColor(-14934750);
        }
        _ripple_on_linear(this._drawer_linear10, "#9E9E9E", "#FF25262E");
        _ripple_on_linear(this._drawer_linear20, "#9E9E9E", "#FF25262E");
        _ripple_on_linear(this._drawer_linear22, "#9E9E9E", "#FF25262E");
        _ripple_on_linear(this._drawer_linear24, "#9E9E9E", "#FF25262E");
        _ripple_on_linear(this._drawer_linear35, "#9E9E9E", "#FF25262E");
        getSupportActionBar().setBackgroundDrawable(new ColorDrawable(Color.parseColor("#FF1C1D22")));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(Color.parseColor("#FF25262E"));
        gradientDrawable.setCornerRadii(new float[]{10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f});
        gradientDrawable.setStroke(5, Color.parseColor("#FF0000"));
        this.linear23_fuc.setBackground(gradientDrawable);
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setColor(Color.parseColor("#FF25262E"));
        gradientDrawable2.setCornerRadii(new float[]{10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f});
        gradientDrawable2.setStroke(5, Color.parseColor("#FF0000"));
        this.linear26_fic.setBackground(gradientDrawable2);
        GradientDrawable gradientDrawable3 = new GradientDrawable();
        gradientDrawable3.setColor(Color.parseColor("#FF25262E"));
        gradientDrawable3.setCornerRadii(new float[]{10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f});
        gradientDrawable3.setStroke(5, Color.parseColor("#FF0000"));
        this.textview31.setBackground(gradientDrawable3);
        GradientDrawable gradientDrawable4 = new GradientDrawable();
        gradientDrawable4.setColor(Color.parseColor("#FF25262E"));
        gradientDrawable4.setCornerRadii(new float[]{10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f});
        gradientDrawable4.setStroke(5, Color.parseColor("#FF0000"));
        this.textview33.setBackground(gradientDrawable4);
        this.linear44.setBackgroundColor(SupportMenu.CATEGORY_MASK);
        this.linear45.setBackgroundColor(SupportMenu.CATEGORY_MASK);
        GradientDrawable gradientDrawable5 = new GradientDrawable();
        gradientDrawable5.setColor(Color.parseColor("#FF25262E"));
        gradientDrawable5.setCornerRadii(new float[]{10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f});
        gradientDrawable5.setStroke(5, Color.parseColor("#FF0000"));
        this.textview34.setBackground(gradientDrawable5);
        GradientDrawable gradientDrawable6 = new GradientDrawable();
        gradientDrawable6.setColor(Color.parseColor("#FF25262E"));
        gradientDrawable6.setCornerRadii(new float[]{10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f});
        gradientDrawable6.setStroke(5, Color.parseColor("#FF0000"));
        this.linear28.setBackground(gradientDrawable6);
        GradientDrawable gradientDrawable7 = new GradientDrawable();
        gradientDrawable7.setColor(Color.parseColor("#FFFF0000"));
        gradientDrawable7.setCornerRadii(new float[]{5.0f, 5.0f, 20.0f, 20.0f, 5.0f, 5.0f, 20.0f, 20.0f});
        this.button2.setBackground(new RippleDrawable(new ColorStateList(new int[][]{new int[0]}, new int[]{Color.parseColor("#FFFFCDD2")}), gradientDrawable7, null));
        GradientDrawable gradientDrawable8 = new GradientDrawable();
        gradientDrawable8.setColor(Color.parseColor("#FF25262E"));
        gradientDrawable8.setCornerRadii(new float[]{10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f});
        gradientDrawable8.setStroke(5, Color.parseColor("#FF0000"));
        this.button4.setBackground(new RippleDrawable(new ColorStateList(new int[][]{new int[0]}, new int[]{Color.parseColor("#FF0000")}), gradientDrawable8, null));
    }

    public void _FundoOff() {
        this.linear_patchers.setBackgroundColor(-14079944);
        this.linear2.setBackgroundColor(-14079944);
        this._drawer_linear3.setBackgroundColor(-7763036);
        this._drawer_linear1.setBackgroundColor(-14079680);
        if (Build.VERSION.SDK_INT >= 21) {
            Window window = getWindow();
            window.addFlags(Integer.MIN_VALUE);
            window.setStatusBarColor(-14079944);
        }
        _ripple_on_linear(this._drawer_linear10, "#9E9E9E", "#FF292940");
        _ripple_on_linear(this._drawer_linear20, "#9E9E9E", "#FF292940");
        _ripple_on_linear(this._drawer_linear22, "#9E9E9E", "#FF292940");
        _ripple_on_linear(this._drawer_linear24, "#9E9E9E", "#FF292940");
        _ripple_on_linear(this._drawer_linear35, "#9E9E9E", "#FF292940");
        this.imageview6.setImageResource(R.drawable.ver);
        getSupportActionBar().setBackgroundDrawable(new ColorDrawable(Color.parseColor("#FF292940")));
        this.textview18.setTextColor(SupportMenu.CATEGORY_MASK);
        this.textview18.setTypeface(null, 1);
        this.textview14.setTextColor(SupportMenu.CATEGORY_MASK);
        this.textview14.setTypeface(null, 1);
        this.textview17.setTextColor(SupportMenu.CATEGORY_MASK);
        this.textview17.setTypeface(null, 1);
        this.textviehoras.setTextColor(SupportMenu.CATEGORY_MASK);
        this.textviehoras.setTypeface(null, 1);
        this.datess.setTextColor(SupportMenu.CATEGORY_MASK);
        this.datess.setTypeface(null, 1);
        this.textview11.setTextColor(SupportMenu.CATEGORY_MASK);
        this.textview11.setTypeface(null, 0);
        this.textview23.setTextColor(SupportMenu.CATEGORY_MASK);
        this.textview23.setTypeface(null, 1);
        this.textview20.setTextColor(SupportMenu.CATEGORY_MASK);
        this.textview20.setTypeface(null, 1);
        this.linear41.setBackgroundColor(SupportMenu.CATEGORY_MASK);
        this.linear42.setBackgroundColor(SupportMenu.CATEGORY_MASK);
        this.linear36.setBackgroundColor(SupportMenu.CATEGORY_MASK);
        this.linear39.setBackgroundColor(SupportMenu.CATEGORY_MASK);
        this.linear44.setBackgroundColor(SupportMenu.CATEGORY_MASK);
        this.linear45.setBackgroundColor(SupportMenu.CATEGORY_MASK);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(Color.parseColor("#FF292838"));
        gradientDrawable.setCornerRadii(new float[]{10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f});
        gradientDrawable.setStroke(5, Color.parseColor("#FFFF0000"));
        this.linear23_fuc.setBackground(gradientDrawable);
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setColor(Color.parseColor("#FF292838"));
        gradientDrawable2.setCornerRadii(new float[]{10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f});
        gradientDrawable2.setStroke(5, Color.parseColor("#FFFF0000"));
        this.linear26_fic.setBackground(gradientDrawable2);
        GradientDrawable gradientDrawable3 = new GradientDrawable();
        gradientDrawable3.setColor(Color.parseColor("#FF292838"));
        gradientDrawable3.setCornerRadii(new float[]{10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f});
        gradientDrawable3.setStroke(5, Color.parseColor("#FFFF0000"));
        this.linear28.setBackground(gradientDrawable3);
        this.progressbar3.setIndeterminateTintList(ColorStateList.valueOf(Color.parseColor("#FF0000")));
        GradientDrawable gradientDrawable4 = new GradientDrawable();
        gradientDrawable4.setColor(Color.parseColor("#FF292838"));
        gradientDrawable4.setCornerRadii(new float[]{10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f});
        gradientDrawable4.setStroke(5, Color.parseColor("#FFFF0000"));
        this.textview33.setBackground(gradientDrawable4);
        GradientDrawable gradientDrawable5 = new GradientDrawable();
        gradientDrawable5.setColor(Color.parseColor("#FF292838"));
        gradientDrawable5.setCornerRadii(new float[]{10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f});
        gradientDrawable5.setStroke(5, Color.parseColor("#FFFF0000"));
        this.textview31.setBackground(gradientDrawable5);
        GradientDrawable gradientDrawable6 = new GradientDrawable();
        gradientDrawable6.setColor(Color.parseColor("#FF292838"));
        gradientDrawable6.setCornerRadii(new float[]{10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f});
        gradientDrawable6.setStroke(5, Color.parseColor("#FFFF0000"));
        this.textview34.setBackground(gradientDrawable6);
        GradientDrawable gradientDrawable7 = new GradientDrawable();
        gradientDrawable7.setColor(Color.parseColor("#FF292838"));
        gradientDrawable7.setCornerRadii(new float[]{10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f});
        gradientDrawable7.setStroke(5, Color.parseColor("#FFFF0000"));
        this.button2.setBackground(new RippleDrawable(new ColorStateList(new int[][]{new int[0]}, new int[]{Color.parseColor("#FFFF0000")}), gradientDrawable7, null));
        GradientDrawable gradientDrawable8 = new GradientDrawable();
        gradientDrawable8.setColor(Color.parseColor("#FFFF0000"));
        gradientDrawable8.setCornerRadii(new float[]{0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f});
        this.button4.setBackground(new RippleDrawable(new ColorStateList(new int[][]{new int[0]}, new int[]{Color.parseColor("#FFD50000")}), gradientDrawable8, null));
        this.progressbar2.setProgressTintList(ColorStateList.valueOf(SupportMenu.CATEGORY_MASK));
    }

    public void _ChangeLayout() {
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(this).create();
        View viewInflate = getLayoutInflater().inflate(R.layout.layouts, (ViewGroup) null);
        alertDialogCreate.setView(viewInflate);
        alertDialogCreate.getWindow().setBackgroundDrawableResource(android.R.color.transparent);
        final RadioButton radioButton = (RadioButton) viewInflate.findViewById(R.id.radiobutton1);
        final RadioButton radioButton2 = (RadioButton) viewInflate.findViewById(R.id.radiobutton2);
        final RadioButton radioButton3 = (RadioButton) viewInflate.findViewById(R.id.radiobutton3);
        CheckBox checkBox = (CheckBox) viewInflate.findViewById(R.id.checkbox1);
        final SeekBar seekBar = (SeekBar) viewInflate.findViewById(R.id.seekbar1);
        final LinearLayout linearLayout = (LinearLayout) viewInflate.findViewById(R.id.linear11);
        TextView textView = (TextView) viewInflate.findViewById(R.id.textview4);
        final TextView textView2 = (TextView) viewInflate.findViewById(R.id.textview5);
        linearLayout.setVisibility(8);
        textView.setTextColor(-16392705);
        _ripple_on_linear(textView, "#9E9E9E", "#FF33384B");
        radioButton.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.40
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                AreavipActivity.this._FundoOff();
                AreavipActivity.this.jad.edit().putString("fundonovo", "sim").commit();
                AreavipActivity.this.seek.edit().putString("padrao1", "1").commit();
                AreavipActivity.this.seek.edit().remove("padrao2").commit();
                AreavipActivity.this.seek.edit().remove("padrao3").commit();
                AreavipActivity.this.seek.edit().remove("seek1").commit();
                AreavipActivity.this.jad.edit().remove("fundonovo2").commit();
                AreavipActivity.this.jad.edit().remove("fundonovo3").commit();
                radioButton.setChecked(true);
                radioButton2.setChecked(false);
                radioButton3.setChecked(false);
            }
        });
        radioButton2.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.41
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                AreavipActivity.this._FundoOn();
                AreavipActivity.this.jad.edit().putString("fundonovo2", "sim").commit();
                AreavipActivity.this.jad.edit().remove("fundonovo").commit();
                AreavipActivity.this.jad.edit().remove("fundonovo3").commit();
                AreavipActivity.this.seek.edit().putString("padrao2", ExifInterface.GPS_MEASUREMENT_2D).commit();
                AreavipActivity.this.seek.edit().remove("padrao1").commit();
                AreavipActivity.this.seek.edit().remove("padrao3").commit();
                AreavipActivity.this.seek.edit().remove("seek1").commit();
                radioButton2.setChecked(true);
                radioButton.setChecked(false);
                radioButton3.setChecked(false);
            }
        });
        radioButton3.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.42
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                AreavipActivity.this._Fundonew2();
                AreavipActivity.this.jad.edit().putString("fundonovo3", "sim").commit();
                AreavipActivity.this.jad.edit().remove("fundonovo").commit();
                AreavipActivity.this.jad.edit().remove("fundonovo2").commit();
                AreavipActivity.this.seek.edit().putString("padrao3", ExifInterface.GPS_MEASUREMENT_3D).commit();
                AreavipActivity.this.seek.edit().remove("padrao1").commit();
                AreavipActivity.this.seek.edit().remove("padrao3").commit();
                AreavipActivity.this.seek.edit().remove("seek1").commit();
                radioButton3.setChecked(true);
                radioButton.setChecked(false);
                radioButton2.setChecked(false);
            }
        });
        textView.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.43
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                alertDialogCreate.dismiss();
            }
        });
        if (this.jad.getString("fundonovo", "").equals("sim")) {
            radioButton.setChecked(true);
            radioButton2.setChecked(false);
            radioButton3.setChecked(false);
        }
        if (this.jad.getString("fundonovo2", "").equals("sim")) {
            radioButton2.setChecked(true);
            radioButton.setChecked(false);
            radioButton3.setChecked(false);
        }
        if (this.jad.getString("fundonovo3", "").equals("sim")) {
            radioButton3.setChecked(true);
            radioButton.setChecked(false);
            radioButton2.setChecked(false);
        }
        checkBox.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.44
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    linearLayout.setVisibility(0);
                    AreavipActivity.this._ViewFadeIn(linearLayout, 400.0d);
                    AreavipActivity.this.seek.edit().putString("mostrar", "sim").commit();
                } else {
                    linearLayout.setVisibility(8);
                    AreavipActivity.this.seek.edit().remove("mostrar").commit();
                }
            }
        });
        if (this.seek.getString("mostrar", "").equals("sim")) {
            checkBox.setChecked(true);
            linearLayout.setVisibility(0);
            _ViewFadeIn(linearLayout, 400.0d);
        } else {
            checkBox.setChecked(false);
            linearLayout.setVisibility(8);
        }
        if (this.seek.getString("seek1", "").equals("1")) {
            seekBar.setProgress(0);
            if (this.seek.getString("seek1", "").equals("1")) {
                _Cor1();
            }
            if (this.seek.getString("padrao1", "").equals("1")) {
                if (Build.VERSION.SDK_INT >= 21) {
                    Window window = getWindow();
                    window.addFlags(Integer.MIN_VALUE);
                    window.setStatusBarColor(-14079944);
                }
                getSupportActionBar().setBackgroundDrawable(new ColorDrawable(Color.parseColor("#FF292940")));
            }
            if (this.seek.getString("padrao2", "").equals(ExifInterface.GPS_MEASUREMENT_2D)) {
                if (Build.VERSION.SDK_INT >= 21) {
                    Window window2 = getWindow();
                    window2.addFlags(Integer.MIN_VALUE);
                    window2.setStatusBarColor(-13882059);
                }
                getSupportActionBar().setBackgroundDrawable(new ColorDrawable(Color.parseColor("#FF2C2D35")));
            }
            if (this.seek.getString("padrao3", "").equals(ExifInterface.GPS_MEASUREMENT_3D)) {
                if (Build.VERSION.SDK_INT >= 21) {
                    Window window3 = getWindow();
                    window3.addFlags(Integer.MIN_VALUE);
                    window3.setStatusBarColor(-14079944);
                }
                getSupportActionBar().setBackgroundDrawable(new ColorDrawable(Color.parseColor("#FF292838")));
            }
        }
        if (this.seek.getString("seek2", "").equals(ExifInterface.GPS_MEASUREMENT_2D)) {
            seekBar.setProgress(1);
            _Cor2();
        }
        if (this.seek.getString("seek3", "").equals(ExifInterface.GPS_MEASUREMENT_3D)) {
            seekBar.setProgress(2);
            _Cor3();
        }
        if (this.seek.getString("seek4", "").equals("4")) {
            seekBar.setProgress(3);
            _Cor4();
        }
        if (this.seek.getString("seek5", "").equals("5")) {
            seekBar.setProgress(4);
            _Cor5();
        }
        seekBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.45
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar2, int i, boolean z) {
                if (seekBar.getProgress() == 0) {
                    AreavipActivity.this.seek.edit().putString("seek1", "1").commit();
                    AreavipActivity.this.seek.edit().remove("seek2").commit();
                    AreavipActivity.this.seek.edit().remove("seek3").commit();
                    AreavipActivity.this.seek.edit().remove("seek4").commit();
                    AreavipActivity.this.seek.edit().remove("seek5").commit();
                    textView2.setText("Cor: Padrão");
                    if (AreavipActivity.this.seek.getString("seek1", "").equals("1")) {
                        AreavipActivity.this._Cor1();
                    }
                    if (AreavipActivity.this.seek.getString("padrao1", "").equals("1")) {
                        if (Build.VERSION.SDK_INT >= 21) {
                            Window window4 = AreavipActivity.this.getWindow();
                            window4.addFlags(Integer.MIN_VALUE);
                            window4.setStatusBarColor(-14079944);
                        }
                        AreavipActivity.this.getSupportActionBar().setBackgroundDrawable(new ColorDrawable(Color.parseColor("#FF292940")));
                    }
                    if (AreavipActivity.this.seek.getString("padrao2", "").equals(ExifInterface.GPS_MEASUREMENT_2D)) {
                        if (Build.VERSION.SDK_INT >= 21) {
                            Window window5 = AreavipActivity.this.getWindow();
                            window5.addFlags(Integer.MIN_VALUE);
                            window5.setStatusBarColor(-13882059);
                        }
                        AreavipActivity.this.getSupportActionBar().setBackgroundDrawable(new ColorDrawable(Color.parseColor("#FF2C2D35")));
                    }
                    if (AreavipActivity.this.seek.getString("padrao3", "").equals(ExifInterface.GPS_MEASUREMENT_3D)) {
                        if (Build.VERSION.SDK_INT >= 21) {
                            Window window6 = AreavipActivity.this.getWindow();
                            window6.addFlags(Integer.MIN_VALUE);
                            window6.setStatusBarColor(-14079944);
                        }
                        AreavipActivity.this.getSupportActionBar().setBackgroundDrawable(new ColorDrawable(Color.parseColor("#FF292838")));
                    }
                }
                if (seekBar.getProgress() == 1) {
                    AreavipActivity.this.seek.edit().putString("seek2", ExifInterface.GPS_MEASUREMENT_2D).commit();
                    AreavipActivity.this.seek.edit().remove("seek1").commit();
                    AreavipActivity.this.seek.edit().remove("seek3").commit();
                    AreavipActivity.this.seek.edit().remove("seek4").commit();
                    AreavipActivity.this.seek.edit().remove("seek5").commit();
                    AreavipActivity.this.seek.edit().remove("padrao1").commit();
                    AreavipActivity.this.seek.edit().remove("padrao2").commit();
                    AreavipActivity.this.seek.edit().remove("padrao3").commit();
                    AreavipActivity.this._Cor2();
                }
                if (seekBar.getProgress() == 2) {
                    AreavipActivity.this.seek.edit().putString("seek3", ExifInterface.GPS_MEASUREMENT_3D).commit();
                    AreavipActivity.this.seek.edit().remove("seek2").commit();
                    AreavipActivity.this.seek.edit().remove("seek1").commit();
                    AreavipActivity.this.seek.edit().remove("seek4").commit();
                    AreavipActivity.this.seek.edit().remove("seek5").commit();
                    AreavipActivity.this.seek.edit().remove("padrao1").commit();
                    AreavipActivity.this.seek.edit().remove("padrao2").commit();
                    AreavipActivity.this.seek.edit().remove("padrao3").commit();
                    AreavipActivity.this._Cor3();
                    textView2.setText("Cor: 3");
                    textView2.setText("Cor: 2");
                }
                if (seekBar.getProgress() == 3) {
                    AreavipActivity.this.seek.edit().putString("seek4", "4").commit();
                    AreavipActivity.this.seek.edit().remove("seek2").commit();
                    AreavipActivity.this.seek.edit().remove("seek3").commit();
                    AreavipActivity.this.seek.edit().remove("seek1").commit();
                    AreavipActivity.this.seek.edit().remove("seek5").commit();
                    AreavipActivity.this.seek.edit().remove("padrao1").commit();
                    AreavipActivity.this.seek.edit().remove("padrao2").commit();
                    AreavipActivity.this.seek.edit().remove("padrao3").commit();
                    AreavipActivity.this._Cor4();
                    textView2.setText("Cor: 4");
                }
                if (seekBar.getProgress() == 4) {
                    AreavipActivity.this.seek.edit().putString("seek5", "5").commit();
                    AreavipActivity.this.seek.edit().remove("seek2").commit();
                    AreavipActivity.this.seek.edit().remove("seek3").commit();
                    AreavipActivity.this.seek.edit().remove("seek4").commit();
                    AreavipActivity.this.seek.edit().remove("seek1").commit();
                    AreavipActivity.this.seek.edit().remove("padrao1").commit();
                    AreavipActivity.this.seek.edit().remove("padrao2").commit();
                    AreavipActivity.this.seek.edit().remove("padrao3").commit();
                    AreavipActivity.this._Cor5();
                    textView2.setText("Cor: 5");
                }
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar2) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar2) {
            }
        });
        alertDialogCreate.show();
    }

    public void _DialogIdioma() {
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(this).create();
        View viewInflate = getLayoutInflater().inflate(R.layout.idiom, (ViewGroup) null);
        alertDialogCreate.setView(viewInflate);
        alertDialogCreate.getWindow().setBackgroundDrawableResource(android.R.color.transparent);
        TextView textView = (TextView) viewInflate.findViewById(R.id.textview4);
        final RadioButton radioButton = (RadioButton) viewInflate.findViewById(R.id.radiobutton1);
        final RadioButton radioButton2 = (RadioButton) viewInflate.findViewById(R.id.radiobutton2);
        final RadioButton radioButton3 = (RadioButton) viewInflate.findViewById(R.id.radiobutton3);
        _ripple_on_linear(textView, "#9E9E9E", "#FF33384B");
        radioButton.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.46
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                radioButton.setChecked(true);
                radioButton2.setChecked(false);
                radioButton3.setChecked(false);
            }
        });
        radioButton2.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.47
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                radioButton.setChecked(true);
                radioButton2.setChecked(false);
                radioButton3.setChecked(false);
                SketchwareUtil.showMessage(AreavipActivity.this.getApplicationContext(), "¡Solo disponible en V134!");
            }
        });
        radioButton3.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.48
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                radioButton.setChecked(true);
                radioButton3.setChecked(false);
                radioButton2.setChecked(false);
                SketchwareUtil.showMessage(AreavipActivity.this.getApplicationContext(), "Only available on V135!");
            }
        });
        textView.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AreavipActivity.49
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                alertDialogCreate.dismiss();
            }
        });
        alertDialogCreate.show();
    }

    public void _aProGress(boolean z) {
        if (z) {
            if (this.progs == null) {
                this.progs = new ProgressDialog(this);
                this.progs.setCancelable(false);
                this.progs.setCanceledOnTouchOutside(false);
                this.progs.requestWindowFeature(1);
            }
            this.progs.setMessage(null);
            this.progs.show();
            this.progs.setContentView(R.layout.cus);
            return;
        }
        if (this.progs != null) {
            this.progs.dismiss();
        }
    }

    public void _Fundonew2() {
        this.linear_patchers.setBackgroundColor(-13420469);
        this.linear2.setBackgroundColor(-13420469);
        this._drawer_linear3.setBackgroundColor(-11314572);
        this._drawer_linear1.setBackgroundColor(-13420469);
        if (Build.VERSION.SDK_INT >= 21) {
            Window window = getWindow();
            window.addFlags(Integer.MIN_VALUE);
            window.setStatusBarColor(-14079944);
        }
        _ripple_on_linear(this._drawer_linear10, "#9E9E9E", "#FF33384B");
        _ripple_on_linear(this._drawer_linear20, "#9E9E9E", "#FF33384B");
        _ripple_on_linear(this._drawer_linear22, "#9E9E9E", "#FF33384B");
        _ripple_on_linear(this._drawer_linear24, "#9E9E9E", "#FF33384B");
        _ripple_on_linear(this._drawer_linear35, "#9E9E9E", "#FF33384B");
        this.imageview6.setImageResource(R.drawable.check_white);
        getSupportActionBar().setBackgroundDrawable(new ColorDrawable(Color.parseColor("#FF292838")));
        this.linear41.setBackgroundColor(-1);
        this.linear42.setBackgroundColor(-1);
        this.linear36.setBackgroundColor(-1);
        this.linear39.setBackgroundColor(-1);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(Color.parseColor("#FF33384B"));
        gradientDrawable.setCornerRadii(new float[]{10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f});
        gradientDrawable.setStroke(5, Color.parseColor("#FFFFFFFF"));
        this.linear23_fuc.setBackground(gradientDrawable);
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setColor(Color.parseColor("#FF33384B"));
        gradientDrawable2.setCornerRadii(new float[]{10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f});
        gradientDrawable2.setStroke(5, Color.parseColor("#FFFFFFFF"));
        this.linear26_fic.setBackground(gradientDrawable2);
        GradientDrawable gradientDrawable3 = new GradientDrawable();
        gradientDrawable3.setColor(Color.parseColor("#FF33384B"));
        gradientDrawable3.setCornerRadii(new float[]{10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f});
        gradientDrawable3.setStroke(5, Color.parseColor("#FFFFFFFF"));
        this.textview31.setBackground(gradientDrawable3);
        GradientDrawable gradientDrawable4 = new GradientDrawable();
        gradientDrawable4.setColor(Color.parseColor("#FF33384B"));
        gradientDrawable4.setCornerRadii(new float[]{10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f});
        gradientDrawable4.setStroke(5, Color.parseColor("#FFFFFFFF"));
        this.textview33.setBackground(gradientDrawable4);
        this.textview18.setTextColor(-7297874);
        this.textview18.setTypeface(null, 0);
        this.textview14.setTextColor(-7297874);
        this.textview14.setTypeface(null, 0);
        this.textview17.setTextColor(-7297874);
        this.textview17.setTypeface(null, 0);
        this.textviehoras.setTextColor(-7297874);
        this.textviehoras.setTypeface(null, 0);
        this.datess.setTextColor(-7297874);
        this.datess.setTypeface(null, 0);
        this.textview11.setTextColor(-7297874);
        this.textview11.setTypeface(null, 0);
        this.textview23.setTextColor(-7297874);
        this.textview23.setTypeface(null, 0);
        this.textview20.setTextColor(-7297874);
        this.textview20.setTypeface(null, 0);
        this._drawer_textview3.setTextColor(-7297874);
        this._drawer_textview3.setTypeface(null, 0);
        this.linear44.setBackgroundColor(-1);
        this.linear45.setBackgroundColor(-1);
        GradientDrawable gradientDrawable5 = new GradientDrawable();
        gradientDrawable5.setColor(Color.parseColor("#FF33384B"));
        gradientDrawable5.setCornerRadii(new float[]{10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f});
        gradientDrawable5.setStroke(5, Color.parseColor("#FFFFFFFF"));
        this.textview34.setBackground(gradientDrawable5);
        GradientDrawable gradientDrawable6 = new GradientDrawable();
        gradientDrawable6.setColor(Color.parseColor("#FF33384B"));
        gradientDrawable6.setCornerRadii(new float[]{10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f});
        gradientDrawable6.setStroke(5, Color.parseColor("#FFFFFFFF"));
        this.linear28.setBackground(gradientDrawable6);
        GradientDrawable gradientDrawable7 = new GradientDrawable();
        gradientDrawable7.setColor(Color.parseColor("#FF33384B"));
        gradientDrawable7.setCornerRadii(new float[]{20.0f, 20.0f, 10.0f, 10.0f, 19.0f, 19.0f, 10.0f, 10.0f});
        gradientDrawable7.setStroke(5, Color.parseColor("#FFFFFFFF"));
        this.button2.setBackground(new RippleDrawable(new ColorStateList(new int[][]{new int[0]}, new int[]{Color.parseColor("#FFB0BEC5")}), gradientDrawable7, null));
        this.progressbar3.setIndeterminateTintList(ColorStateList.valueOf(Color.parseColor("#FFFFFF")));
        GradientDrawable gradientDrawable8 = new GradientDrawable();
        gradientDrawable8.setColor(Color.parseColor("#FF33384B"));
        gradientDrawable8.setCornerRadii(new float[]{10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f, 10.0f});
        gradientDrawable8.setStroke(5, Color.parseColor("#FFFFFFFF"));
        this.button4.setBackground(new RippleDrawable(new ColorStateList(new int[][]{new int[0]}, new int[]{Color.parseColor("#FFFFFFFF")}), gradientDrawable8, null));
        this.progressbar2.setProgressTintList(ColorStateList.valueOf(-1));
    }

    public void _Cor1() {
        if (Build.VERSION.SDK_INT >= 21) {
            Window window = getWindow();
            window.addFlags(Integer.MIN_VALUE);
            window.setStatusBarColor(-14802135);
        }
        getSupportActionBar().setBackgroundDrawable(new ColorDrawable(Color.parseColor("#FF1E2329")));
    }

    public void _Cor2() {
        if (Build.VERSION.SDK_INT >= 21) {
            Window window = getWindow();
            window.addFlags(Integer.MIN_VALUE);
            window.setStatusBarColor(-14079947);
        }
        getSupportActionBar().setBackgroundDrawable(new ColorDrawable(Color.parseColor("#FF292835")));
    }

    public void _Cor3() {
        if (Build.VERSION.SDK_INT >= 21) {
            Window window = getWindow();
            window.addFlags(Integer.MIN_VALUE);
            window.setStatusBarColor(-14934750);
        }
        getSupportActionBar().setBackgroundDrawable(new ColorDrawable(Color.parseColor("#FF1C1D22")));
    }

    public void _Cor4() {
        if (Build.VERSION.SDK_INT >= 21) {
            Window window = getWindow();
            window.addFlags(Integer.MIN_VALUE);
            window.setStatusBarColor(-14079960);
        }
        getSupportActionBar().setBackgroundDrawable(new ColorDrawable(Color.parseColor("#FF292828")));
    }

    public void _Cor5() {
        if (Build.VERSION.SDK_INT >= 21) {
            Window window = getWindow();
            window.addFlags(Integer.MIN_VALUE);
            window.setStatusBarColor(-14273992);
        }
        getSupportActionBar().setBackgroundDrawable(new ColorDrawable(Color.parseColor("#FF263238")));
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
