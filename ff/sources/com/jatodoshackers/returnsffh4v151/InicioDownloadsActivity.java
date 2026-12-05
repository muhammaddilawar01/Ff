package com.jatodoshackers.returnsffh4v151;

import android.animation.Animator;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.res.ColorStateList;
import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PathMeasure;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.SparseBooleanArray;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewPropertyAnimator;
import android.view.animation.LinearInterpolator;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.Switch;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;
import androidx.cardview.widget.CardView;
import androidx.core.app.NotificationCompat;
import com.bumptech.glide.Glide;
import com.google.android.material.floatingactionbutton.FloatingActionButton;
import com.google.firebase.FirebaseApp;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Random;
import java.util.Timer;
import java.util.TimerTask;
import org.apache.http.cookie.ClientCookie;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes88.dex */
public class InicioDownloadsActivity extends AppCompatActivity {
    private FloatingActionButton _fab;
    private Button button1;
    private CardView cardview1;
    private CardView cardview2;
    private CardView cardview3;
    private CardView cardview4;
    private ImageView imageview1;
    private ImageView imageview10;
    private ImageView imageview11;
    private ImageView imageview12;
    private ImageView imageview14;
    private ImageView imageview16;
    private ImageView imageview2;
    private ImageView imageview3;
    private ImageView imageview4;
    private ImageView imageview7;
    private ImageView imageview8;
    private ImageView imageviewApp2;
    private ImageView imageviewApp3;
    private ImageView imageviewApp4;
    private LinearLayout linear1;
    private LinearLayout linear4;
    private LinearLayout linear61;
    private LinearLayout linear62;
    private LinearLayout linear64;
    private LinearLayout linear65;
    private LinearLayout linear66_mods;
    private LinearLayout linear67;
    private LinearLayout linear68;
    private LinearLayout linear7;
    private LinearLayout linear73;
    private LinearLayout linear74;
    private LinearLayout linear75;
    private LinearLayout linear76;
    private LinearLayout linear78;
    private LinearLayout linear79;
    private LinearLayout linear80;
    private LinearLayout linear82;
    private LinearLayout linear83;
    private LinearLayout linear83_nett;
    private LinearLayout linear84;
    private LinearLayout linear85;
    private LinearLayout linear86;
    private LinearLayout linear87;
    private LinearLayout linear88;
    private LinearLayout linear89;
    private LinearLayout linear90;
    private LinearLayout linear91_linha3;
    private TimerTask minitienpo;
    private ProgressBar progressbar1;
    private Switch switch1;
    private TextView textDataApp;
    private TextView textDataApp3;
    private TextView textDataApp4;
    private TextView textDescapp2;
    private TextView textDescapp33;
    private TextView textDescapp44;
    private TextView textTitle2;
    private TextView textTitle3;
    private TextView textTitle4;
    private TextView textview13;
    private TextView textview14;
    private TextView textview15;
    private TextView textview16;
    private TextView textview17;
    private TextView textview2;
    private TextView textview21;
    private TextView textview25;
    private TextView textview26;
    private TextView textview5;
    private TextView textview7;
    private TextView textview8;
    private TextView textview9;
    private ScrollView vscroll1;
    private WebView webview1;
    private Timer _timer = new Timer();
    private HashMap<String, Object> map_jato1 = new HashMap<>();
    private String grup = "";
    private ArrayList<HashMap<String, Object>> listmap_jato = new ArrayList<>();
    private ArrayList<String> string_jato_mods = new ArrayList<>();
    private ArrayList<HashMap<String, Object>> listmap_jato1 = new ArrayList<>();
    private ArrayList<String> string_jato_mods1 = new ArrayList<>();
    private ArrayList<String> string = new ArrayList<>();
    private ArrayList<HashMap<String, Object>> maplist = new ArrayList<>();
    private Intent jatointent = new Intent();
    private Intent tlg = new Intent();
    private Intent ytb = new Intent();
    private Intent instas = new Intent();
    private Intent testes = new Intent();
    private Intent rato = new Intent();

    public interface AnimationSetupCallback {
        void onSetupAnimation(TitanicTextView titanicTextView);
    }

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.inicio_downloads);
        initialize(bundle);
        FirebaseApp.initializeApp(this);
        initializeLogic();
    }

    private void initialize(Bundle bundle) {
        this._fab = (FloatingActionButton) findViewById(R.id._fab);
        this.linear1 = (LinearLayout) findViewById(R.id.linear1);
        this.linear4 = (LinearLayout) findViewById(R.id.linear4);
        this.linear7 = (LinearLayout) findViewById(R.id.linear7);
        this.switch1 = (Switch) findViewById(R.id.switch1);
        this.textview2 = (TextView) findViewById(R.id.textview2);
        this.linear78 = (LinearLayout) findViewById(R.id.linear78);
        this.linear79 = (LinearLayout) findViewById(R.id.linear79);
        this.linear83_nett = (LinearLayout) findViewById(R.id.linear83_nett);
        this.linear65 = (LinearLayout) findViewById(R.id.linear65);
        this.imageview1 = (ImageView) findViewById(R.id.imageview1);
        this.webview1 = (WebView) findViewById(R.id.webview1);
        this.webview1.getSettings().setJavaScriptEnabled(true);
        this.webview1.getSettings().setSupportZoom(true);
        this.linear61 = (LinearLayout) findViewById(R.id.linear61);
        this.linear83 = (LinearLayout) findViewById(R.id.linear83);
        this.imageview4 = (ImageView) findViewById(R.id.imageview4);
        this.textview26 = (TextView) findViewById(R.id.textview26);
        this.imageview12 = (ImageView) findViewById(R.id.imageview12);
        this.textview16 = (TextView) findViewById(R.id.textview16);
        this.progressbar1 = (ProgressBar) findViewById(R.id.progressbar1);
        this.imageview11 = (ImageView) findViewById(R.id.imageview11);
        this.textview15 = (TextView) findViewById(R.id.textview15);
        this.button1 = (Button) findViewById(R.id.button1);
        this.vscroll1 = (ScrollView) findViewById(R.id.vscroll1);
        this.linear66_mods = (LinearLayout) findViewById(R.id.linear66_mods);
        this.linear67 = (LinearLayout) findViewById(R.id.linear67);
        this.linear80 = (LinearLayout) findViewById(R.id.linear80);
        this.linear73 = (LinearLayout) findViewById(R.id.linear73);
        this.linear82 = (LinearLayout) findViewById(R.id.linear82);
        this.linear84 = (LinearLayout) findViewById(R.id.linear84);
        this.linear91_linha3 = (LinearLayout) findViewById(R.id.linear91_linha3);
        this.linear87 = (LinearLayout) findViewById(R.id.linear87);
        this.linear90 = (LinearLayout) findViewById(R.id.linear90);
        this.cardview2 = (CardView) findViewById(R.id.cardview2);
        this.linear68 = (LinearLayout) findViewById(R.id.linear68);
        this.linear76 = (LinearLayout) findViewById(R.id.linear76);
        this.imageview10 = (ImageView) findViewById(R.id.imageview10);
        this.textview17 = (TextView) findViewById(R.id.textview17);
        this.textview8 = (TextView) findViewById(R.id.textview8);
        this.textview9 = (TextView) findViewById(R.id.textview9);
        this.imageview8 = (ImageView) findViewById(R.id.imageview8);
        this.textview14 = (TextView) findViewById(R.id.textview14);
        this.cardview1 = (CardView) findViewById(R.id.cardview1);
        this.linear74 = (LinearLayout) findViewById(R.id.linear74);
        this.linear75 = (LinearLayout) findViewById(R.id.linear75);
        this.imageviewApp2 = (ImageView) findViewById(R.id.imageviewApp2);
        this.textTitle2 = (TextView) findViewById(R.id.textTitle2);
        this.textDataApp = (TextView) findViewById(R.id.textDataApp);
        this.textDescapp2 = (TextView) findViewById(R.id.textDescapp2);
        this.imageview7 = (ImageView) findViewById(R.id.imageview7);
        this.textview13 = (TextView) findViewById(R.id.textview13);
        this.cardview3 = (CardView) findViewById(R.id.cardview3);
        this.linear85 = (LinearLayout) findViewById(R.id.linear85);
        this.linear86 = (LinearLayout) findViewById(R.id.linear86);
        this.imageviewApp3 = (ImageView) findViewById(R.id.imageviewApp3);
        this.textTitle3 = (TextView) findViewById(R.id.textTitle3);
        this.textDataApp3 = (TextView) findViewById(R.id.textDataApp3);
        this.textDescapp33 = (TextView) findViewById(R.id.textDescapp33);
        this.imageview14 = (ImageView) findViewById(R.id.imageview14);
        this.textview21 = (TextView) findViewById(R.id.textview21);
        this.cardview4 = (CardView) findViewById(R.id.cardview4);
        this.linear88 = (LinearLayout) findViewById(R.id.linear88);
        this.linear89 = (LinearLayout) findViewById(R.id.linear89);
        this.imageviewApp4 = (ImageView) findViewById(R.id.imageviewApp4);
        this.textTitle4 = (TextView) findViewById(R.id.textTitle4);
        this.textDataApp4 = (TextView) findViewById(R.id.textDataApp4);
        this.textDescapp44 = (TextView) findViewById(R.id.textDescapp44);
        this.imageview16 = (ImageView) findViewById(R.id.imageview16);
        this.textview25 = (TextView) findViewById(R.id.textview25);
        this.linear62 = (LinearLayout) findViewById(R.id.linear62);
        this.linear64 = (LinearLayout) findViewById(R.id.linear64);
        this.imageview2 = (ImageView) findViewById(R.id.imageview2);
        this.textview5 = (TextView) findViewById(R.id.textview5);
        this.imageview3 = (ImageView) findViewById(R.id.imageview3);
        this.textview7 = (TextView) findViewById(R.id.textview7);
        this.imageview1.setOnLongClickListener(new View.OnLongClickListener() { // from class: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity.1
            @Override // android.view.View.OnLongClickListener
            public boolean onLongClick(View view) {
                SketchwareUtil.showMessage(InicioDownloadsActivity.this.getApplicationContext(), "JATO DOS MODS");
                return true;
            }
        });
        this.webview1.setWebViewClient(new WebViewClient() { // from class: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity.2
            @Override // android.webkit.WebViewClient
            public void onPageStarted(WebView webView, String str, Bitmap bitmap) {
                super.onPageStarted(webView, str, bitmap);
            }

            @Override // android.webkit.WebViewClient
            public void onPageFinished(WebView webView, String str) {
                super.onPageFinished(webView, str);
            }
        });
        this.imageview4.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
            }
        });
        this.button1.setOnClickListener(new AnonymousClass4());
        this.linear67.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity.5
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                InicioDownloadsActivity.this.jatointent.setClass(InicioDownloadsActivity.this.getApplicationContext(), AppsActivity.class);
                InicioDownloadsActivity.this.jatointent.putExtra("nomeapp", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("txtFfh4xPro").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("textonovidades", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("txtFfh4xProDesc").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("textdownloadd", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("textdown").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("linkapk", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("linkdownffh4xpro").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("game", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("packageffh4x").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("nomepath", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("textffh4xapk").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("versao", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("versaoffh4x").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("imagemurl", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("imgFfh4xPro").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("imgdestaque1", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("imgffh4x1").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("imgdestaque2", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("imgffh4x2").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("imgdestaque3", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("imgffh4x3").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("blockbuttondownload", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("blockdownffh4x").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("msgdialog", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("dialogffh4x").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("datadelancamento", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("txtlanffh4x").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("dataatualizada", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("txtupdateffh4x").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("textatualizado", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("textupdate1").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("textseguro", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("textseguro1").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("textdata", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("textdata1").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("imagemsegura", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("imgseguro").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("imagemversoes", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("imgversoes").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("imagemfolders", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("imgfolder").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("appoudata", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("downloaddata1").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("textheader", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("txtheader1").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("linkvideo", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("linktutorial1").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("textovideo", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("textovideo1").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("dgdownsucess", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("dialogdatasucess1").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("mostrartutorial", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("exibirData1").toString());
                InicioDownloadsActivity.this.startActivity(InicioDownloadsActivity.this.jatointent);
            }
        });
        this.linear73.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity.6
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                InicioDownloadsActivity.this.jatointent.setClass(InicioDownloadsActivity.this.getApplicationContext(), AppsActivity.class);
                InicioDownloadsActivity.this.jatointent.putExtra("nomeapp", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("txtTitle2").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("textonovidades", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("txtDesc2").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("textdownloadd", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("txtButton2").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("linkapk", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("linkdownload2").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("game", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("package2").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("nomepath", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("textpath2").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("versao", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("versaoapp2").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("imagemurl", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("imgApp2").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("imgdestaque1", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("imgg1").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("imgdestaque2", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("imgg2").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("imgdestaque3", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("imgg3").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("blockbuttondownload", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("blockdownapp2").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("msgdialog", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("dialogapp2").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("datadelancamento", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("txtlancamento2").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("dataatualizada", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("txtatlzd2").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("textatualizado", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("textInfoData2").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("textseguro", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("textseguro1").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("textdata", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("textdata1").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("imagemsegura", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("imgseguro").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("imagemversoes", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("imgversoes").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("imagemfolders", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("imgfolder").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("appoudata", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("downloaddata2").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("textheader", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("txtheader2").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("linkvideo", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("linktutorial2").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("textovideo", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("textovideo2").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("dgdownsucess", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("dialogdatasucess2").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("mostrartutorial", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("exibirData2").toString());
                InicioDownloadsActivity.this.startActivity(InicioDownloadsActivity.this.jatointent);
            }
        });
        this.linear84.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity.7
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                InicioDownloadsActivity.this.jatointent.setClass(InicioDownloadsActivity.this.getApplicationContext(), AppsActivity.class);
                InicioDownloadsActivity.this.jatointent.putExtra("nomeapp", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("vtxtTitle3").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("textonovidades", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("vtxtDesc3").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("textdownloadd", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("vtxtButton3").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("linkapk", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("vlinkdownload3").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("game", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("vpackage3").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("nomepath", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("vtextpath3").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("versao", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("vversaoapp3").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("imagemurl", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("vimgApp3").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("imgdestaque1", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("vimgg13").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("imgdestaque2", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("vimgg23").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("imgdestaque3", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("vimgg33").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("blockbuttondownload", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("vblockdownapp3").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("msgdialog", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("vdialogapp3").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("datadelancamento", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("vtxtlancamento3").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("dataatualizada", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("vtxtatlzd3").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("textatualizado", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("vtextInfoData3").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("textseguro", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("textseguro1").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("textdata", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("textdata1").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("imagemsegura", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("imgseguro").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("imagemversoes", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("imgversoes").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("imagemfolders", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("imgfolder").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("appoudata", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("vdownloaddata3").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("textheader", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("vtxtheader3").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("linkvideo", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("vlinktutorial3").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("textovideo", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("vtextovideo3").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("dgdownsucess", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("vdialogdatasucess3").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("mostrartutorial", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("vexibirData3").toString());
                InicioDownloadsActivity.this.startActivity(InicioDownloadsActivity.this.jatointent);
            }
        });
        this.linear87.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity.8
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                InicioDownloadsActivity.this.jatointent.setClass(InicioDownloadsActivity.this.getApplicationContext(), AppsActivity.class);
                InicioDownloadsActivity.this.jatointent.putExtra("nomeapp", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("xtxtTitle4").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("textonovidades", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("xtxtDesc4").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("textdownloadd", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("xtxtButton4").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("linkapk", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("xlinkdownload4").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("game", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("xpackage4").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("nomepath", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("xtextpath4").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("versao", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("xversaoapp4").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("imagemurl", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("ximgApp4").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("imgdestaque1", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("ximgg14").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("imgdestaque2", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("ximgg24").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("imgdestaque3", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("ximgg34").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("blockbuttondownload", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("xblockdownapp4").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("msgdialog", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("xdialogapp4").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("datadelancamento", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("xtxtlancamento4").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("dataatualizada", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("xtxtatlzd4").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("textatualizado", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("xtextInfoData4").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("textseguro", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("textseguro1").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("textdata", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("textdata1").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("imagemsegura", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("imgseguro").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("imagemversoes", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("imgversoes").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("imagemfolders", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("imgfolder").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("appoudata", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("xdownloaddata4").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("textheader", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("xtxtheader4").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("linkvideo", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("xlinktutorial4").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("textovideo", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("xtextovideo4").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("dgdownsucess", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("xdialogdatasucess4").toString());
                InicioDownloadsActivity.this.jatointent.putExtra("mostrartutorial", ((HashMap) InicioDownloadsActivity.this.maplist.get(0)).get("xexibirData4").toString());
                InicioDownloadsActivity.this.startActivity(InicioDownloadsActivity.this.jatointent);
            }
        });
        this.linear62.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity.9
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                InicioDownloadsActivity.this.ytb.setAction("android.intent.action.VIEW");
                InicioDownloadsActivity.this.ytb.setData(Uri.parse("https://t.me/jatodoshackersgrupo"));
                InicioDownloadsActivity.this.startActivity(InicioDownloadsActivity.this.ytb);
            }
        });
        this.linear64.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity.10
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                InicioDownloadsActivity.this.instas.setAction("android.intent.action.VIEW");
                InicioDownloadsActivity.this.instas.setData(Uri.parse("https://www.instagram.com/jatomods"));
                InicioDownloadsActivity.this.startActivity(InicioDownloadsActivity.this.instas);
            }
        });
        this._fab.setOnClickListener(new AnonymousClass11());
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity$4, reason: invalid class name */
    class AnonymousClass4 implements View.OnClickListener {
        AnonymousClass4() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            InicioDownloadsActivity.this.linear83_nett.setVisibility(8);
            InicioDownloadsActivity.this.linear66_mods.setVisibility(8);
            InicioDownloadsActivity.this.linear79.setVisibility(0);
            InicioDownloadsActivity.this.minitienpo = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity.4.1
                @Override // java.util.TimerTask, java.lang.Runnable
                public void run() {
                    InicioDownloadsActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity.4.1.1
                        @Override // java.lang.Runnable
                        public void run() {
                            InicioDownloadsActivity.this.linear66_mods.setVisibility(0);
                        }
                    });
                }
            };
            InicioDownloadsActivity.this._timer.schedule(InicioDownloadsActivity.this.minitienpo, 999L);
        }
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity$11, reason: invalid class name */
    class AnonymousClass11 implements View.OnClickListener {
        AnonymousClass11() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            InicioDownloadsActivity.this.linear83_nett.setVisibility(8);
            InicioDownloadsActivity.this.linear66_mods.setVisibility(8);
            InicioDownloadsActivity.this.linear79.setVisibility(0);
            InicioDownloadsActivity.this.minitienpo = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity.11.1
                @Override // java.util.TimerTask, java.lang.Runnable
                public void run() {
                    InicioDownloadsActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity.11.1.1
                        @Override // java.lang.Runnable
                        public void run() {
                            InicioDownloadsActivity.this.linear66_mods.setVisibility(0);
                        }
                    });
                }
            };
            InicioDownloadsActivity.this._timer.schedule(InicioDownloadsActivity.this.minitienpo, 999L);
        }
    }

    private void initializeLogic() {
        float f = getResources().getDisplayMetrics().density;
        if (Build.VERSION.SDK_INT >= 21) {
            getWindow().setStatusBarColor(-16446956);
            getWindow().setNavigationBarColor(-16446956);
        }
        final C1U c1u = new C1U(f, this);
        FrameLayout frameLayout = new FrameLayout(this);
        frameLayout.setBackground(c1u.gradient(new int[]{-16446956, -16117728, -15656921}));
        frameLayout.addView(new View(this) { // from class: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity.1JatoParticles
            float[] drift;
            float[] pr;
            float[] px;
            float[] py;
            float[] speed;
            Paint p = new Paint(1);
            Random rnd = new Random();
            int total = 42;

            {
                setClickable(false);
                setFocusable(false);
            }

            @Override // android.view.View
            protected void onSizeChanged(int i, int i2, int i3, int i4) {
                super.onSizeChanged(i, i2, i3, i4);
                this.px = new float[this.total];
                this.py = new float[this.total];
                this.pr = new float[this.total];
                this.speed = new float[this.total];
                this.drift = new float[this.total];
                for (int i5 = 0; i5 < this.total; i5++) {
                    this.px[i5] = this.rnd.nextInt(Math.max(1, i));
                    this.py[i5] = this.rnd.nextInt(Math.max(1, i2));
                    this.pr[i5] = c1u.dp(0.7f + (this.rnd.nextFloat() * 1.5f));
                    this.speed[i5] = 0.22f + (this.rnd.nextFloat() * 0.48f);
                    this.drift[i5] = 0.12f + (this.rnd.nextFloat() * 0.28f);
                }
            }

            @Override // android.view.View
            protected void onDraw(Canvas canvas) {
                super.onDraw(canvas);
                if (this.px != null) {
                    for (int i = 0; i < this.total; i++) {
                        if (i % 5 == 0) {
                            this.p.setColor(1174349368);
                        } else if (i % 3 == 0) {
                            this.p.setColor(587202559);
                        } else {
                            this.p.setColor(406737774);
                        }
                        this.p.setStyle(Paint.Style.FILL);
                        canvas.drawCircle(this.px[i], this.py[i], this.pr[i], this.p);
                        float[] fArr = this.py;
                        fArr[i] = fArr[i] - this.speed[i];
                        float[] fArr2 = this.px;
                        fArr2[i] = fArr2[i] + (((float) Math.sin((this.py[i] + (i * 17.0f)) / 50.0f)) * this.drift[i]);
                        if (this.py[i] < (-c1u.dp(8.0f))) {
                            this.py[i] = getHeight() + c1u.dp(8.0f);
                            this.px[i] = this.rnd.nextInt(Math.max(1, getWidth()));
                        }
                    }
                    postInvalidateDelayed(34L);
                }
            }
        }, new FrameLayout.LayoutParams(-1, -1));
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setBackgroundColor(0);
        linearLayout.setOrientation(1);
        frameLayout.addView(linearLayout, new FrameLayout.LayoutParams(-1, -1));
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.setPadding(c1u.dp(13.0f), c1u.dp(10.0f), c1u.dp(13.0f), c1u.dp(9.0f));
        linearLayout2.setBackgroundColor(-234550764);
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(-1, c1u.dp(82.0f)));
        ImageView imageView = new ImageView(this);
        imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
        imageView.setBackground(c1u.stroke(-13957104, 14.0f, -1996546515, 1.0f));
        linearLayout2.addView(imageView, new LinearLayout.LayoutParams(c1u.dp(50.0f), c1u.dp(50.0f)));
        LinearLayout linearLayout3 = new LinearLayout(this);
        linearLayout3.setOrientation(1);
        linearLayout3.setGravity(16);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams.setMargins(c1u.dp(10.0f), 0, c1u.dp(7.0f), 0);
        linearLayout2.addView(linearLayout3, layoutParams);
        final TextView textViewTv = c1u.tv("Jato Downloads", 20, -1, 1);
        textViewTv.setSingleLine(true);
        linearLayout3.addView(textViewTv);
        TextView textViewTv2 = c1u.tv("Downloads atualizados em um só lugar.", 10, -6641731, 0);
        textViewTv2.setSingleLine(true);
        textViewTv2.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout3.addView(textViewTv2);
        final Handler handler = new Handler(Looper.getMainLooper());
        final int[] iArr = new int[1];
        handler.post(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity.12
            @Override // java.lang.Runnable
            public void run() {
                if (!this.isFinishing()) {
                    if (Build.VERSION.SDK_INT < 17 || !this.isDestroyed()) {
                        int i = iArr[0] % 4;
                        if (i == 0) {
                            textViewTv.setShadowLayer(c1u.dp(1.5f), 0.0f, 0.0f, 1157570093);
                            textViewTv.setAlpha(1.0f);
                        } else if (i == 1) {
                            textViewTv.setShadowLayer(c1u.dp(4.0f), 0.0f, 0.0f, -1996546515);
                            textViewTv.setAlpha(0.97f);
                        } else if (i == 2) {
                            textViewTv.setShadowLayer(c1u.dp(7.0f), 0.0f, 0.0f, -855695827);
                            textViewTv.setAlpha(1.0f);
                        } else {
                            textViewTv.setShadowLayer(c1u.dp(3.0f), 0.0f, 0.0f, 1727995437);
                            textViewTv.setAlpha(0.985f);
                        }
                        int[] iArr2 = iArr;
                        iArr2[0] = iArr2[0] + 1;
                        handler.postDelayed(this, 520L);
                    }
                }
            }
        });
        LinearLayout linearLayout4 = new LinearLayout(this);
        linearLayout4.setOrientation(0);
        linearLayout4.setGravity(16);
        linearLayout4.setPadding(c1u.dp(9.0f), 0, c1u.dp(10.0f), 0);
        linearLayout4.setMinimumWidth(c1u.dp(88.0f));
        linearLayout4.setBackground(c1u.stroke(572049756, 19.0f, 1427687772, 1.0f));
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-2, c1u.dp(38.0f));
        layoutParams2.gravity = 16;
        linearLayout2.addView(linearLayout4, layoutParams2);
        View view = new View(this) { // from class: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity.1StatusDot
            Paint p = new Paint(1);

            @Override // android.view.View
            protected void onDraw(Canvas canvas) {
                super.onDraw(canvas);
                float fMin = Math.min(getWidth(), getHeight()) * 0.25f;
                this.p.setStyle(Paint.Style.FILL);
                this.p.setColor(-12393112);
                canvas.drawCircle(getWidth() / 2.0f, getHeight() / 2.0f, fMin, this.p);
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(c1u.dp(1.0f));
                this.p.setColor(1715660136);
                canvas.drawCircle(getWidth() / 2.0f, getHeight() / 2.0f, fMin * 1.65f, this.p);
            }
        };
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(c1u.dp(18.0f), c1u.dp(18.0f));
        layoutParams3.gravity = 16;
        linearLayout4.addView(view, layoutParams3);
        TextView textViewTv3 = c1u.tv("Online", 11, -9244022, 1);
        textViewTv3.setIncludeFontPadding(false);
        textViewTv3.setGravity(16);
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams4.gravity = 16;
        layoutParams4.setMargins(c1u.dp(3.0f), 0, 0, 0);
        linearLayout4.addView(textViewTv3, layoutParams4);
        LinearLayout linearLayout5 = new LinearLayout(this);
        linearLayout5.setOrientation(0);
        linearLayout5.setGravity(16);
        linearLayout5.setPadding(c1u.dp(13.0f), c1u.dp(12.0f), c1u.dp(13.0f), c1u.dp(8.0f));
        linearLayout.addView(linearLayout5, new LinearLayout.LayoutParams(-1, -2));
        FrameLayout frameLayout2 = new FrameLayout(this);
        frameLayout2.setBackground(c1u.stroke(856758311, 13.0f, -1996546515, 1.0f));
        frameLayout2.addView(new C1IconView(this, 1, -44192, c1u), new FrameLayout.LayoutParams(-1, -1));
        linearLayout5.addView(frameLayout2, new LinearLayout.LayoutParams(c1u.dp(42.0f), c1u.dp(42.0f)));
        LinearLayout linearLayout6 = new LinearLayout(this);
        linearLayout6.setOrientation(1);
        LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams5.setMargins(c1u.dp(10.0f), 0, 0, 0);
        linearLayout5.addView(linearLayout6, layoutParams5);
        linearLayout6.addView(c1u.tv("Lista de aplicativos", 17, -1, 1));
        linearLayout6.addView(c1u.tv("Atualizado diretamente pelo servidor.", 10, -6641731, 0));
        final ScrollView scrollView = new ScrollView(this);
        scrollView.setFillViewport(true);
        scrollView.setOverScrollMode(2);
        linearLayout.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        final LinearLayout linearLayout7 = new LinearLayout(this);
        linearLayout7.setOrientation(1);
        linearLayout7.setPadding(c1u.dp(12.0f), c1u.dp(4.0f), c1u.dp(12.0f), c1u.dp(18.0f));
        scrollView.addView(linearLayout7, new FrameLayout.LayoutParams(-1, -2));
        LinearLayout linearLayout8 = new LinearLayout(this);
        linearLayout8.setOrientation(0);
        linearLayout8.setGravity(17);
        linearLayout8.setPadding(c1u.dp(8.0f), c1u.dp(5.0f), c1u.dp(8.0f), c1u.dp(5.0f));
        linearLayout8.setBackground(c1u.stroke(-267315161, 18.0f, 574243670, 1.0f));
        LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(-1, c1u.dp(70.0f));
        layoutParams6.setMargins(c1u.dp(8.0f), 0, c1u.dp(8.0f), c1u.dp(7.0f));
        linearLayout.addView(linearLayout8, layoutParams6);
        final String[] strArr = {"", "", ""};
        ImageView[] imageViewArr = new ImageView[3];
        LinearLayout[] linearLayoutArr = new LinearLayout[3];
        String[] strArr2 = {"Telegram", "Instagram", "WhatsApp"};
        for (final int i = 0; i < 3; i++) {
            LinearLayout linearLayout9 = new LinearLayout(this);
            linearLayout9.setOrientation(1);
            linearLayout9.setGravity(17);
            linearLayout9.setClickable(true);
            linearLayout9.setPadding(c1u.dp(4.0f), c1u.dp(3.0f), c1u.dp(4.0f), c1u.dp(3.0f));
            linearLayoutArr[i] = linearLayout9;
            linearLayout8.addView(linearLayout9, new LinearLayout.LayoutParams(0, -1, 1.0f));
            ImageView imageView2 = new ImageView(this);
            imageView2.setScaleType(ImageView.ScaleType.CENTER_CROP);
            imageView2.setBackground(c1u.stroke(-14669254, 12.0f, 860246888, 1.0f));
            imageViewArr[i] = imageView2;
            linearLayout9.addView(imageView2, new LinearLayout.LayoutParams(c1u.dp(30.0f), c1u.dp(30.0f)));
            TextView textViewTv4 = c1u.tv(strArr2[i], 10, -2235668, 1);
            textViewTv4.setGravity(17);
            linearLayout9.addView(textViewTv4);
            linearLayout9.setOnTouchListener(new View.OnTouchListener() { // from class: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity.13
                @Override // android.view.View.OnTouchListener
                public boolean onTouch(View view2, MotionEvent motionEvent) {
                    if (motionEvent.getAction() == 0) {
                        view2.setBackground(c1u.stroke(857745722, 16.0f, 1442782765, 1.0f));
                        view2.animate().scaleX(0.95f).scaleY(0.95f).alpha(0.82f).setDuration(80L).start();
                    } else if (motionEvent.getAction() == 1) {
                        view2.setBackgroundColor(0);
                        view2.animate().scaleX(1.0f).scaleY(1.0f).alpha(1.0f).setDuration(110L).start();
                        String str = strArr[i];
                        if (str == null || str.trim().equals("")) {
                            Toast.makeText(InicioDownloadsActivity.this.getApplicationContext(), "Link ainda não configurado no painel.", 0).show();
                        } else {
                            try {
                                InicioDownloadsActivity.this.startActivity(new Intent("android.intent.action.VIEW", Uri.parse(str)));
                            } catch (Exception e) {
                            }
                        }
                    } else if (motionEvent.getAction() == 3) {
                        view2.setBackgroundColor(0);
                        view2.animate().scaleX(1.0f).scaleY(1.0f).alpha(1.0f).setDuration(110L).start();
                    }
                    return true;
                }
            });
        }
        final LinearLayout linearLayout10 = new LinearLayout(this);
        linearLayout10.setOrientation(0);
        linearLayout10.setGravity(17);
        linearLayout10.setPadding(c1u.dp(12.0f), c1u.dp(6.0f), c1u.dp(12.0f), c1u.dp(6.0f));
        linearLayout10.setBackground(c1u.stroke(-267315161, 18.0f, 1442782765, 1.0f));
        linearLayout10.setVisibility(8);
        linearLayout10.setAlpha(0.0f);
        ProgressBar progressBar = new ProgressBar(this);
        if (Build.VERSION.SDK_INT >= 21) {
            progressBar.getIndeterminateDrawable().setTint(-57811);
        }
        linearLayout10.addView(progressBar, new LinearLayout.LayoutParams(c1u.dp(25.0f), c1u.dp(25.0f)));
        final TextView textViewTv5 = c1u.tv("Puxe para atualizar", 11, -1, 1);
        textViewTv5.setGravity(16);
        LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams7.setMargins(c1u.dp(8.0f), 0, 0, 0);
        linearLayout10.addView(textViewTv5, layoutParams7);
        FrameLayout.LayoutParams layoutParams8 = new FrameLayout.LayoutParams(-2, c1u.dp(42.0f));
        layoutParams8.gravity = 49;
        layoutParams8.setMargins(0, c1u.dp(142.0f), 0, 0);
        frameLayout.addView(linearLayout10, layoutParams8);
        final FrameLayout frameLayout3 = new FrameLayout(this);
        frameLayout3.setClickable(true);
        frameLayout3.setBackground(c1u.stroke(-267315161, 28.0f, -855695827, 1.4f));
        if (Build.VERSION.SDK_INT >= 21) {
            frameLayout3.setElevation(c1u.dp(7.0f));
        }
        frameLayout3.addView(new View(this) { // from class: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity.1RefreshView
            Paint p = new Paint(1);

            @Override // android.view.View
            protected void onDraw(Canvas canvas) {
                super.onDraw(canvas);
                float width = getWidth();
                float height = getHeight();
                this.p.setColor(-1);
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(c1u.dp(2.2f));
                this.p.setStrokeCap(Paint.Cap.ROUND);
                this.p.setColor(872371040);
                this.p.setStrokeWidth(c1u.dp(1.0f));
                canvas.drawCircle(width * 0.5f, height * 0.5f, 0.34f * width, this.p);
                this.p.setColor(-1);
                this.p.setStrokeWidth(c1u.dp(2.2f));
                canvas.drawArc(new RectF(width * 0.25f, height * 0.25f, width * 0.75f, height * 0.75f), -48.0f, 282.0f, false, this.p);
                this.p.setStyle(Paint.Style.FILL);
                Path path = new Path();
                path.moveTo(0.72f * width, 0.15f * height);
                path.lineTo(0.84f * width, 0.31f * height);
                path.lineTo(0.63f * width, 0.32f * height);
                path.close();
                canvas.drawPath(path, this.p);
            }
        }, new FrameLayout.LayoutParams(-1, -1));
        FrameLayout.LayoutParams layoutParams9 = new FrameLayout.LayoutParams(c1u.dp(56.0f), c1u.dp(56.0f));
        layoutParams9.gravity = 85;
        layoutParams9.setMargins(0, 0, c1u.dp(18.0f), c1u.dp(86.0f));
        frameLayout.addView(frameLayout3, layoutParams9);
        setContentView(frameLayout);
        final String[] strArr3 = {"Carregando aplicativos..."};
        final Runnable[] runnableArr = {new AnonymousClass15(new Runnable[]{new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity.14
            @Override // java.lang.Runnable
            public void run() {
                linearLayout7.removeAllViews();
                LinearLayout linearLayout11 = new LinearLayout(this);
                linearLayout11.setOrientation(1);
                linearLayout11.setGravity(17);
                linearLayout11.setPadding(c1u.dp(18.0f), c1u.dp(38.0f), c1u.dp(18.0f), c1u.dp(38.0f));
                linearLayout11.setBackground(c1u.stroke(-653191129, 18.0f, 860246888, 1.0f));
                ProgressBar progressBar2 = new ProgressBar(this);
                if (Build.VERSION.SDK_INT >= 21) {
                    progressBar2.getIndeterminateDrawable().setTint(-57811);
                }
                linearLayout11.addView(progressBar2, new LinearLayout.LayoutParams(c1u.dp(42.0f), c1u.dp(42.0f)));
                TextView textViewTv6 = c1u.tv(strArr3[0], 14, -1, 1);
                textViewTv6.setGravity(17);
                LinearLayout.LayoutParams layoutParams10 = new LinearLayout.LayoutParams(-2, -2);
                layoutParams10.setMargins(0, c1u.dp(10.0f), 0, 0);
                linearLayout11.addView(textViewTv6, layoutParams10);
                TextView textViewTv7 = c1u.tv("Sincronizando dados com o painel online.", 10, -6641731, 0);
                textViewTv7.setGravity(17);
                linearLayout11.addView(textViewTv7);
                linearLayout7.addView(linearLayout11, new LinearLayout.LayoutParams(-1, -2));
            }
        }}, this, textViewTv, c1u, textViewTv2, textViewTv3, imageView, strArr, imageViewArr, linearLayoutArr, linearLayout7)};
        final float[] fArr = {0.0f};
        final boolean[] zArr = new boolean[1];
        final boolean[] zArr2 = new boolean[1];
        scrollView.setOnTouchListener(new View.OnTouchListener() { // from class: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity.16
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view2, MotionEvent motionEvent) {
                int actionMasked = motionEvent.getActionMasked();
                if (actionMasked == 0) {
                    if (scrollView.getScrollY() == 0 && !zArr2[0]) {
                        fArr[0] = motionEvent.getY();
                        zArr[0] = true;
                    }
                } else if (actionMasked == 2) {
                    if (zArr[0] && scrollView.getScrollY() == 0 && !zArr2[0]) {
                        float y = motionEvent.getY() - fArr[0];
                        if (y > c1u.dp(6.0f)) {
                            linearLayout10.setVisibility(0);
                            linearLayout10.setAlpha(Math.min(1.0f, y / c1u.dp(65.0f)));
                            linearLayout10.setTranslationY(Math.min(c1u.dp(13.0f), y / 7.0f));
                            if (y >= c1u.dp(78.0f)) {
                                textViewTv5.setText("Solte para atualizar");
                            } else {
                                textViewTv5.setText("Puxe para atualizar");
                            }
                        }
                    }
                } else if (actionMasked == 1 || actionMasked == 3) {
                    if (zArr[0]) {
                        if (motionEvent.getY() - fArr[0] >= c1u.dp(78.0f) && !zArr2[0]) {
                            zArr2[0] = true;
                            textViewTv5.setText("Atualizando servidor...");
                            strArr3[0] = "Recarregando servidor...";
                            runnableArr[0].run();
                            Handler handler2 = new Handler(Looper.getMainLooper());
                            final boolean[] zArr3 = zArr2;
                            final String[] strArr4 = strArr3;
                            final LinearLayout linearLayout11 = linearLayout10;
                            final C1U c1u2 = c1u;
                            final TextView textView = textViewTv5;
                            handler2.postDelayed(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity.16.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    zArr3[0] = false;
                                    strArr4[0] = "Carregando aplicativos...";
                                    ViewPropertyAnimator duration = linearLayout11.animate().alpha(0.0f).translationY(-c1u2.dp(6.0f)).setDuration(220L);
                                    final LinearLayout linearLayout12 = linearLayout11;
                                    final TextView textView2 = textView;
                                    duration.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity.16.1.1
                                        @Override // java.lang.Runnable
                                        public void run() {
                                            linearLayout12.setVisibility(8);
                                            linearLayout12.setTranslationY(0.0f);
                                            textView2.setText("Puxe para atualizar");
                                        }
                                    }).start();
                                }
                            }, 900L);
                        } else {
                            ViewPropertyAnimator duration = linearLayout10.animate().alpha(0.0f).translationY(-c1u.dp(6.0f)).setDuration(180L);
                            final LinearLayout linearLayout12 = linearLayout10;
                            final TextView textView2 = textViewTv5;
                            duration.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity.16.2
                                @Override // java.lang.Runnable
                                public void run() {
                                    linearLayout12.setVisibility(8);
                                    linearLayout12.setTranslationY(0.0f);
                                    textView2.setText("Puxe para atualizar");
                                }
                            }).start();
                        }
                    }
                    zArr[0] = false;
                }
                return false;
            }
        });
        frameLayout3.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity.17
            @Override // android.view.View.OnClickListener
            public void onClick(View view2) {
                if (frameLayout3.isEnabled()) {
                    frameLayout3.setEnabled(false);
                    strArr3[0] = "Recarregando servidor...";
                    ViewPropertyAnimator duration = frameLayout3.animate().scaleX(0.88f).scaleY(0.88f).rotationBy(180.0f).setDuration(180L);
                    final FrameLayout frameLayout4 = frameLayout3;
                    duration.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity.17.1
                        @Override // java.lang.Runnable
                        public void run() {
                            ViewPropertyAnimator duration2 = frameLayout4.animate().scaleX(1.0f).scaleY(1.0f).rotationBy(180.0f).setDuration(260L);
                            final FrameLayout frameLayout5 = frameLayout4;
                            duration2.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity.17.1.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    frameLayout5.setRotation(0.0f);
                                    frameLayout5.setEnabled(true);
                                }
                            }).start();
                        }
                    }).start();
                    runnableArr[0].run();
                    Handler handler2 = new Handler(Looper.getMainLooper());
                    final String[] strArr4 = strArr3;
                    handler2.postDelayed(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity.17.2
                        @Override // java.lang.Runnable
                        public void run() {
                            strArr4[0] = "Carregando aplicativos...";
                        }
                    }, 700L);
                }
            }
        });
        strArr3[0] = "Carregando aplicativos...";
        runnableArr[0].run();
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity$1U, reason: invalid class name */
    class C1U {
        private final /* synthetic */ Activity val$act;
        private final /* synthetic */ float val$den;

        C1U(float f, Activity activity) {
            this.val$den = f;
            this.val$act = activity;
        }

        int dp(float f) {
            return (int) ((this.val$den * f) + 0.5f);
        }

        GradientDrawable stroke(int i, float f, int i2, float f2) {
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setColor(i);
            gradientDrawable.setCornerRadius(dp(f));
            gradientDrawable.setStroke(dp(f2), i2);
            return gradientDrawable;
        }

        GradientDrawable gradient(int[] iArr) {
            return new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, iArr);
        }

        TextView tv(String str, int i, int i2, int i3) {
            TextView textView = new TextView(this.val$act);
            textView.setText(str);
            textView.setTextSize(i);
            textView.setTextColor(i2);
            textView.setTypeface(Typeface.create("sans", i3));
            textView.setIncludeFontPadding(true);
            return textView;
        }

        /* JADX WARN: Code duplicated, block: B:9:0x002c A[Catch: Exception -> 0x0031, TRY_LEAVE, TryCatch #0 {Exception -> 0x0031, blocks: (B:3:0x0002, B:5:0x000e, B:7:0x0016, B:9:0x002c), top: B:14:0x0002 }] */
        void img(String str, ImageView imageView) {
            if (str == null) {
                imageView.setImageDrawable(null);
            } else {
                try {
                    if (!str.trim().equals("") && !str.equals("null")) {
                        Glide.with(InicioDownloadsActivity.this.getApplicationContext()).load(Uri.parse(str)).into(imageView);
                    } else {
                        imageView.setImageDrawable(null);
                    }
                } catch (Exception e) {
                }
            }
        }

        String clean(String str, String str2) {
            return (str == null || str.trim().equals("") || str.equals("null")) ? str2 : str;
        }
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity$1IconView, reason: invalid class name */
    class C1IconView extends View {
        int color;
        Paint p;
        Path path;
        int type;
        private final /* synthetic */ C1U val$u;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C1IconView(Context context, int i, int i2, C1U c1u) {
            super(context);
            this.val$u = c1u;
            this.p = new Paint(1);
            this.path = new Path();
            this.type = i;
            this.color = i2;
            this.p.setStrokeCap(Paint.Cap.ROUND);
            this.p.setStrokeJoin(Paint.Join.ROUND);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            float width = getWidth();
            float height = getHeight();
            this.p.setColor(this.color);
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(Math.max(2.0f, this.val$u.dp(1.8f)));
            this.path.reset();
            if (this.type == 1) {
                canvas.drawRoundRect(new RectF(width * 0.16f, 0.17f * height, 0.84f * width, 0.83f * height), this.val$u.dp(4.0f), this.val$u.dp(4.0f), this.p);
                canvas.drawLine(width * 0.34f, height * 0.37f, width * 0.7f, height * 0.37f, this.p);
                canvas.drawLine(width * 0.34f, height * 0.51f, width * 0.7f, height * 0.51f, this.p);
                canvas.drawLine(width * 0.34f, height * 0.65f, width * 0.62f, height * 0.65f, this.p);
                canvas.drawCircle(width * 0.25f, 0.37f * height, this.val$u.dp(1.2f), this.p);
                canvas.drawCircle(width * 0.25f, 0.51f * height, this.val$u.dp(1.2f), this.p);
                canvas.drawCircle(width * 0.25f, 0.65f * height, this.val$u.dp(1.2f), this.p);
                return;
            }
            if (this.type == 2) {
                canvas.drawLine(width * 0.5f, height * 0.13f, width * 0.5f, height * 0.61f, this.p);
                canvas.drawLine(width * 0.29f, height * 0.44f, width * 0.5f, height * 0.66f, this.p);
                canvas.drawLine(width * 0.71f, height * 0.44f, width * 0.5f, height * 0.66f, this.p);
                this.path.moveTo(0.18f * width, 0.72f * height);
                this.path.lineTo(0.18f * width, 0.85f * height);
                this.path.lineTo(0.82f * width, 0.85f * height);
                this.path.lineTo(0.82f * width, 0.72f * height);
                canvas.drawPath(this.path, this.p);
                return;
            }
            if (this.type == 3) {
                canvas.drawRoundRect(new RectF(width * 0.16f, 0.24f * height, 0.84f * width, 0.82f * height), this.val$u.dp(3.0f), this.val$u.dp(3.0f), this.p);
                canvas.drawLine(width * 0.16f, height * 0.4f, width * 0.84f, height * 0.4f, this.p);
                canvas.drawLine(width * 0.33f, height * 0.15f, width * 0.33f, height * 0.31f, this.p);
                canvas.drawLine(width * 0.67f, height * 0.15f, width * 0.67f, height * 0.31f, this.p);
                return;
            }
            if (this.type == 4) {
                canvas.drawCircle(width * 0.5f, height * 0.34f, 0.17f * width, this.p);
                canvas.drawArc(new RectF(0.22f * width, 0.53f * height, 0.78f * width, 0.89f * height), 200.0f, 140.0f, false, this.p);
            } else if (this.type == 5) {
                canvas.drawCircle(width * 0.5f, height * 0.5f, width * 0.34f, this.p);
                canvas.drawLine(width * 0.5f, height * 0.45f, width * 0.5f, height * 0.7f, this.p);
                this.p.setStyle(Paint.Style.FILL);
                canvas.drawCircle(width * 0.5f, height * 0.31f, this.val$u.dp(1.5f), this.p);
            }
        }
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity$15, reason: invalid class name */
    class AnonymousClass15 implements Runnable {
        private final /* synthetic */ Activity val$act;
        private final /* synthetic */ LinearLayout val$listHolder;
        private final /* synthetic */ ImageView val$logo;
        private final /* synthetic */ Runnable[] val$showLoading;
        private final /* synthetic */ LinearLayout[] val$socialButtons;
        private final /* synthetic */ ImageView[] val$socialImages;
        private final /* synthetic */ String[] val$socialLinks;
        private final /* synthetic */ TextView val$statusText;
        private final /* synthetic */ TextView val$subtitle;
        private final /* synthetic */ TextView val$title;
        private final /* synthetic */ C1U val$u;

        AnonymousClass15(Runnable[] runnableArr, Activity activity, TextView textView, C1U c1u, TextView textView2, TextView textView3, ImageView imageView, String[] strArr, ImageView[] imageViewArr, LinearLayout[] linearLayoutArr, LinearLayout linearLayout) {
            this.val$showLoading = runnableArr;
            this.val$act = activity;
            this.val$title = textView;
            this.val$u = c1u;
            this.val$subtitle = textView2;
            this.val$statusText = textView3;
            this.val$logo = imageView;
            this.val$socialLinks = strArr;
            this.val$socialImages = imageViewArr;
            this.val$socialButtons = linearLayoutArr;
            this.val$listHolder = linearLayout;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.val$showLoading[0].run();
            new Thread(new AnonymousClass1(this.val$act, this.val$title, this.val$u, this.val$subtitle, this.val$statusText, this.val$logo, this.val$socialLinks, this.val$socialImages, this.val$socialButtons, this.val$listHolder)).start();
        }

        /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity$15$1, reason: invalid class name */
        class AnonymousClass1 implements Runnable {
            private final /* synthetic */ Activity val$act;
            private final /* synthetic */ LinearLayout val$listHolder;
            private final /* synthetic */ ImageView val$logo;
            private final /* synthetic */ LinearLayout[] val$socialButtons;
            private final /* synthetic */ ImageView[] val$socialImages;
            private final /* synthetic */ String[] val$socialLinks;
            private final /* synthetic */ TextView val$statusText;
            private final /* synthetic */ TextView val$subtitle;
            private final /* synthetic */ TextView val$title;
            private final /* synthetic */ C1U val$u;

            AnonymousClass1(Activity activity, TextView textView, C1U c1u, TextView textView2, TextView textView3, ImageView imageView, String[] strArr, ImageView[] imageViewArr, LinearLayout[] linearLayoutArr, LinearLayout linearLayout) {
                this.val$act = activity;
                this.val$title = textView;
                this.val$u = c1u;
                this.val$subtitle = textView2;
                this.val$statusText = textView3;
                this.val$logo = imageView;
                this.val$socialLinks = strArr;
                this.val$socialImages = imageViewArr;
                this.val$socialButtons = linearLayoutArr;
                this.val$listHolder = linearLayout;
            }

            @Override // java.lang.Runnable
            public void run() {
                HttpURLConnection httpURLConnection = null;
                try {
                    try {
                        HttpURLConnection httpURLConnection2 = (HttpURLConnection) new URL("https://jatodosmods.com/wp-json/jato-downloads/v1/apps?refresh=" + System.currentTimeMillis()).openConnection();
                        httpURLConnection2.setRequestMethod("GET");
                        httpURLConnection2.setConnectTimeout(15000);
                        httpURLConnection2.setReadTimeout(15000);
                        httpURLConnection2.setUseCaches(false);
                        httpURLConnection2.setDefaultUseCaches(false);
                        httpURLConnection2.setRequestProperty("Accept", "application/json");
                        httpURLConnection2.setRequestProperty("Cache-Control", "no-cache, no-store, must-revalidate");
                        httpURLConnection2.setRequestProperty("Pragma", "no-cache");
                        int responseCode = httpURLConnection2.getResponseCode();
                        if (responseCode < 200 || responseCode >= 300) {
                            throw new Exception("HTTP " + responseCode);
                        }
                        BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(httpURLConnection2.getInputStream(), "UTF-8"));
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
                        JSONObject jSONObject = new JSONObject(sb.toString());
                        this.val$act.runOnUiThread(new RunnableC01731(jSONObject.optJSONObject("settings"), this.val$title, this.val$u, this.val$subtitle, this.val$statusText, this.val$logo, this.val$socialLinks, this.val$socialImages, this.val$socialButtons, this.val$listHolder, jSONObject.optJSONArray("items"), this.val$act));
                        if (httpURLConnection2 != null) {
                            httpURLConnection2.disconnect();
                        }
                    } catch (Exception e) {
                        Activity activity = this.val$act;
                        final LinearLayout linearLayout = this.val$listHolder;
                        final Activity activity2 = this.val$act;
                        final C1U c1u = this.val$u;
                        activity.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity.15.1.2
                            @Override // java.lang.Runnable
                            public void run() {
                                linearLayout.removeAllViews();
                                LinearLayout linearLayout2 = new LinearLayout(activity2);
                                linearLayout2.setOrientation(1);
                                linearLayout2.setGravity(17);
                                linearLayout2.setPadding(c1u.dp(18.0f), c1u.dp(42.0f), c1u.dp(18.0f), c1u.dp(42.0f));
                                linearLayout2.setBackground(c1u.stroke(-871294937, 18.0f, 1727995437, 1.0f));
                                TextView textViewTv = c1u.tv("Não foi possível carregar os aplicativos", 15, -1, 1);
                                textViewTv.setGravity(17);
                                linearLayout2.addView(textViewTv);
                                TextView textViewTv2 = c1u.tv("Toque no botão atualizar para consultar o servidor novamente.", 10, -6641731, 0);
                                textViewTv2.setGravity(17);
                                linearLayout2.addView(textViewTv2);
                                linearLayout.addView(linearLayout2);
                            }
                        });
                        if (0 != 0) {
                            httpURLConnection.disconnect();
                        }
                    }
                } catch (Throwable th) {
                    if (0 != 0) {
                        httpURLConnection.disconnect();
                    }
                    throw th;
                }
            }

            /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity$15$1$1, reason: invalid class name and collision with other inner class name */
            class RunnableC01731 implements Runnable {
                private final /* synthetic */ Activity val$act;
                private final /* synthetic */ JSONArray val$items;
                private final /* synthetic */ LinearLayout val$listHolder;
                private final /* synthetic */ ImageView val$logo;
                private final /* synthetic */ JSONObject val$settings;
                private final /* synthetic */ LinearLayout[] val$socialButtons;
                private final /* synthetic */ ImageView[] val$socialImages;
                private final /* synthetic */ String[] val$socialLinks;
                private final /* synthetic */ TextView val$statusText;
                private final /* synthetic */ TextView val$subtitle;
                private final /* synthetic */ TextView val$title;
                private final /* synthetic */ C1U val$u;

                RunnableC01731(JSONObject jSONObject, TextView textView, C1U c1u, TextView textView2, TextView textView3, ImageView imageView, String[] strArr, ImageView[] imageViewArr, LinearLayout[] linearLayoutArr, LinearLayout linearLayout, JSONArray jSONArray, Activity activity) {
                    this.val$settings = jSONObject;
                    this.val$title = textView;
                    this.val$u = c1u;
                    this.val$subtitle = textView2;
                    this.val$statusText = textView3;
                    this.val$logo = imageView;
                    this.val$socialLinks = strArr;
                    this.val$socialImages = imageViewArr;
                    this.val$socialButtons = linearLayoutArr;
                    this.val$listHolder = linearLayout;
                    this.val$items = jSONArray;
                    this.val$act = activity;
                }

                /* JADX WARN: Multi-variable type inference failed */
                /* JADX WARN: Type inference failed for: r9v0, types: [android.view.View, com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity$1MovingCard] */
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        if (this.val$settings != null) {
                            this.val$title.setText(this.val$u.clean(this.val$settings.optString("app_title"), "Jato Downloads"));
                            this.val$subtitle.setText(this.val$u.clean(this.val$settings.optString("app_subtitle"), "Downloads atualizados em um só lugar."));
                            this.val$statusText.setText(this.val$u.clean(this.val$settings.optString(NotificationCompat.CATEGORY_STATUS), "Online"));
                            this.val$u.img(this.val$settings.optString("logo"), this.val$logo);
                            this.val$socialLinks[0] = this.val$settings.optString("telegram");
                            this.val$socialLinks[1] = this.val$settings.optString("instagram");
                            this.val$socialLinks[2] = this.val$settings.optString("whatsapp");
                            this.val$u.img(this.val$settings.optString("telegram_icon"), this.val$socialImages[0]);
                            this.val$u.img(this.val$settings.optString("instagram_icon"), this.val$socialImages[1]);
                            this.val$u.img(this.val$settings.optString("whatsapp_icon"), this.val$socialImages[2]);
                            for (int i = 0; i < 3; i++) {
                                if (this.val$socialLinks[i] == null || this.val$socialLinks[i].trim().equals("")) {
                                    this.val$socialButtons[i].setAlpha(0.45f);
                                } else {
                                    this.val$socialButtons[i].setAlpha(1.0f);
                                }
                            }
                        }
                        this.val$listHolder.removeAllViews();
                        if (this.val$items == null || this.val$items.length() == 0) {
                            LinearLayout linearLayout = new LinearLayout(this.val$act);
                            linearLayout.setOrientation(1);
                            linearLayout.setGravity(17);
                            linearLayout.setPadding(this.val$u.dp(16.0f), this.val$u.dp(46.0f), this.val$u.dp(16.0f), this.val$u.dp(46.0f));
                            linearLayout.setBackground(this.val$u.stroke(-871294937, 18.0f, 860246888, 1.0f));
                            linearLayout.addView(InicioDownloadsActivity.this.new C1IconView(this.val$act, 1, -9470831, this.val$u), new LinearLayout.LayoutParams(this.val$u.dp(46.0f), this.val$u.dp(46.0f)));
                            TextView textViewTv = this.val$u.tv("Nenhum aplicativo disponível", 16, -1, 1);
                            textViewTv.setGravity(17);
                            linearLayout.addView(textViewTv);
                            TextView textViewTv2 = this.val$u.tv("Publique um download no WordPress para ele aparecer aqui.", 10, -6641731, 0);
                            textViewTv2.setGravity(17);
                            linearLayout.addView(textViewTv2);
                            this.val$listHolder.addView(linearLayout);
                            return;
                        }
                        for (int i2 = 0; i2 < this.val$items.length(); i2++) {
                            final JSONObject jSONObjectOptJSONObject = this.val$items.optJSONObject(i2);
                            if (jSONObjectOptJSONObject != null) {
                                final ?? r9 = new LinearLayout(this.val$act, this.val$u) { // from class: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity.1MovingCard
                                    private final /* synthetic */ C1U val$u;
                                    Paint base = new Paint(1);
                                    Paint moving = new Paint(1);
                                    RectF rect = new RectF();
                                    Path full = new Path();
                                    Path part = new Path();
                                    float distance = 0.0f;

                                    {
                                        this.val$u = c1u;
                                        setWillNotDraw(false);
                                        setClickable(true);
                                        setFocusable(true);
                                        setBackground(c1u.stroke(-300869593, 18.0f, 1157570093, 1.0f));
                                        this.base.setStyle(Paint.Style.STROKE);
                                        this.base.setStrokeWidth(c1u.dp(1.0f));
                                        this.base.setColor(1157570093);
                                        this.moving.setStyle(Paint.Style.STROKE);
                                        this.moving.setStrokeWidth(c1u.dp(2.1f));
                                        this.moving.setStrokeCap(Paint.Cap.ROUND);
                                        this.moving.setColor(-57811);
                                    }

                                    @Override // android.view.ViewGroup, android.view.View
                                    protected void dispatchDraw(Canvas canvas) {
                                        super.dispatchDraw(canvas);
                                        float fDp = this.val$u.dp(2.0f);
                                        float fDp2 = this.val$u.dp(18.0f);
                                        this.rect.set(fDp, fDp, getWidth() - fDp, getHeight() - fDp);
                                        canvas.drawRoundRect(this.rect, fDp2, fDp2, this.base);
                                        this.full.reset();
                                        this.part.reset();
                                        this.full.addRoundRect(this.rect, fDp2, fDp2, Path.Direction.CW);
                                        PathMeasure pathMeasure = new PathMeasure(this.full, true);
                                        float length = pathMeasure.getLength();
                                        if (length > 0.0f) {
                                            float f = this.distance % length;
                                            float f2 = (0.12f * length) + f;
                                            if (f2 <= length) {
                                                pathMeasure.getSegment(f, f2, this.part, true);
                                            } else {
                                                pathMeasure.getSegment(f, length, this.part, true);
                                                pathMeasure.getSegment(0.0f, f2 - length, this.part, true);
                                            }
                                            this.part.rLineTo(0.0f, 0.0f);
                                            canvas.drawPath(this.part, this.moving);
                                        }
                                        this.distance += this.val$u.dp(1.05f);
                                        postInvalidateDelayed(32L);
                                    }
                                };
                                r9.setOrientation(1);
                                r9.setPadding(this.val$u.dp(10.0f), this.val$u.dp(10.0f), this.val$u.dp(10.0f), this.val$u.dp(9.0f));
                                LinearLayout linearLayout2 = new LinearLayout(this.val$act);
                                linearLayout2.setOrientation(0);
                                linearLayout2.setGravity(16);
                                r9.addView(linearLayout2, new LinearLayout.LayoutParams(-1, -2));
                                ImageView imageView = new ImageView(this.val$act);
                                imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
                                imageView.setBackground(this.val$u.stroke(-14088435, 14.0f, 1442782765, 1.0f));
                                linearLayout2.addView(imageView, new LinearLayout.LayoutParams(this.val$u.dp(66.0f), this.val$u.dp(66.0f)));
                                this.val$u.img(jSONObjectOptJSONObject.optString("icon"), imageView);
                                LinearLayout linearLayout3 = new LinearLayout(this.val$act);
                                linearLayout3.setOrientation(1);
                                linearLayout3.setGravity(16);
                                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
                                layoutParams.setMargins(this.val$u.dp(10.0f), 0, this.val$u.dp(7.0f), 0);
                                linearLayout2.addView(linearLayout3, layoutParams);
                                String strClean = this.val$u.clean(jSONObjectOptJSONObject.optString("tag"), "APLICATIVO");
                                if (jSONObjectOptJSONObject.optBoolean("featured", false)) {
                                    strClean = "DESTAQUE  ·  " + strClean;
                                }
                                TextView textViewTv3 = this.val$u.tv(strClean, 9, -1, 1);
                                textViewTv3.setSingleLine(true);
                                textViewTv3.setEllipsize(TextUtils.TruncateAt.END);
                                textViewTv3.setPadding(this.val$u.dp(7.0f), this.val$u.dp(3.0f), this.val$u.dp(7.0f), this.val$u.dp(3.0f));
                                textViewTv3.setBackground(this.val$u.stroke(1157570093, 8.0f, -1426121171, 1.0f));
                                linearLayout3.addView(textViewTv3, new LinearLayout.LayoutParams(-2, -2));
                                TextView textViewTv4 = this.val$u.tv(this.val$u.clean(jSONObjectOptJSONObject.optString("name"), "Sem nome"), 16, -1, 1);
                                textViewTv4.setSingleLine(true);
                                textViewTv4.setEllipsize(TextUtils.TruncateAt.END);
                                LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
                                layoutParams2.setMargins(0, this.val$u.dp(5.0f), 0, 0);
                                linearLayout3.addView(textViewTv4, layoutParams2);
                                TextView textViewTv5 = this.val$u.tv("Enviado por: " + this.val$u.clean(jSONObjectOptJSONObject.optString("sender"), "Equipe Jato"), 10, -6641731, 0);
                                textViewTv5.setSingleLine(true);
                                textViewTv5.setEllipsize(TextUtils.TruncateAt.END);
                                linearLayout3.addView(textViewTv5);
                                LinearLayout linearLayout4 = new LinearLayout(this.val$act);
                                linearLayout4.setOrientation(1);
                                linearLayout4.setGravity(17);
                                linearLayout4.setBackground(this.val$u.stroke(857868818, 13.0f, -855695827, 1.0f));
                                linearLayout4.addView(InicioDownloadsActivity.this.new C1IconView(this.val$act, 2, -1, this.val$u), new LinearLayout.LayoutParams(this.val$u.dp(24.0f), this.val$u.dp(24.0f)));
                                TextView textViewTv6 = this.val$u.tv("BAIXAR", 8, -1, 1);
                                textViewTv6.setGravity(17);
                                linearLayout4.addView(textViewTv6);
                                linearLayout2.addView(linearLayout4, new LinearLayout.LayoutParams(this.val$u.dp(56.0f), this.val$u.dp(58.0f)));
                                View view = new View(this.val$act);
                                view.setBackgroundColor(574243670);
                                LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, this.val$u.dp(1.0f));
                                layoutParams3.setMargins(0, this.val$u.dp(9.0f), 0, this.val$u.dp(7.0f));
                                r9.addView(view, layoutParams3);
                                LinearLayout linearLayout5 = new LinearLayout(this.val$act);
                                linearLayout5.setOrientation(0);
                                linearLayout5.setGravity(17);
                                r9.addView(linearLayout5, new LinearLayout.LayoutParams(-1, this.val$u.dp(34.0f)));
                                String[] strArr = {this.val$u.clean(jSONObjectOptJSONObject.optString("update_date"), "Sem data"), this.val$u.clean(jSONObjectOptJSONObject.optString("sender"), "Equipe Jato"), this.val$u.clean(jSONObjectOptJSONObject.optString(ClientCookie.VERSION_ATTR), "—")};
                                int[] iArr = {3, 4, 5};
                                int i3 = 0;
                                while (true) {
                                    int i4 = i3;
                                    if (i4 >= 3) {
                                        break;
                                    }
                                    LinearLayout linearLayout6 = new LinearLayout(this.val$act);
                                    linearLayout6.setOrientation(0);
                                    linearLayout6.setGravity(17);
                                    linearLayout5.addView(linearLayout6, new LinearLayout.LayoutParams(0, -1, 1.0f));
                                    linearLayout6.addView(InicioDownloadsActivity.this.new C1IconView(this.val$act, iArr[i4], -6641731, this.val$u), new LinearLayout.LayoutParams(this.val$u.dp(17.0f), this.val$u.dp(17.0f)));
                                    TextView textViewTv7 = this.val$u.tv(strArr[i4], 8, -4669226, 1);
                                    textViewTv7.setSingleLine(true);
                                    textViewTv7.setEllipsize(TextUtils.TruncateAt.END);
                                    LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-2, -2);
                                    layoutParams4.setMargins(this.val$u.dp(3.0f), 0, 0, 0);
                                    linearLayout6.addView(textViewTv7, layoutParams4);
                                    i3 = i4 + 1;
                                }
                                LinearLayout linearLayout7 = new LinearLayout(this.val$act);
                                linearLayout7.setOrientation(0);
                                linearLayout7.setGravity(17);
                                linearLayout7.setPadding(this.val$u.dp(8.0f), this.val$u.dp(5.0f), this.val$u.dp(8.0f), this.val$u.dp(5.0f));
                                linearLayout7.setBackground(this.val$u.stroke(572072756, 12.0f, 1157570093, 1.0f));
                                LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, this.val$u.dp(34.0f));
                                layoutParams5.setMargins(0, this.val$u.dp(5.0f), 0, 0);
                                r9.addView(linearLayout7, layoutParams5);
                                linearLayout7.addView(InicioDownloadsActivity.this.new C1IconView(this.val$act, 5, -38797, this.val$u), new LinearLayout.LayoutParams(this.val$u.dp(18.0f), this.val$u.dp(18.0f)));
                                TextView textViewTv8 = this.val$u.tv("Ver informações do aplicativo", 9, -2630426, 1);
                                LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(-2, -2);
                                layoutParams6.setMargins(this.val$u.dp(5.0f), 0, 0, 0);
                                linearLayout7.addView(textViewTv8, layoutParams6);
                                View.OnClickListener onClickListener = new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity.15.1.1.1
                                    @Override // android.view.View.OnClickListener
                                    public void onClick(View view2) {
                                        ViewPropertyAnimator duration = animate().scaleX(0.985f).scaleY(0.985f).alpha(0.88f).setDuration(80L);
                                        final C1MovingCard c1MovingCard = r9;
                                        final JSONObject jSONObject = jSONObjectOptJSONObject;
                                        duration.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity.15.1.1.1.1
                                            @Override // java.lang.Runnable
                                            public void run() {
                                                animate().scaleX(1.0f).scaleY(1.0f).alpha(1.0f).setDuration(110L).start();
                                                Intent intent = new Intent();
                                                intent.setClass(InicioDownloadsActivity.this.getApplicationContext(), AppsActivity.class);
                                                intent.putExtra("produto_json", jSONObject.toString());
                                                InicioDownloadsActivity.this.startActivity(intent);
                                            }
                                        }).start();
                                    }
                                };
                                r9.setOnClickListener(onClickListener);
                                linearLayout4.setOnClickListener(onClickListener);
                                LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(-1, -2);
                                layoutParams7.setMargins(0, 0, 0, this.val$u.dp(11.0f));
                                this.val$listHolder.addView((View) r9, layoutParams7);
                                r9.setAlpha(0.0f);
                                r9.setTranslationY(this.val$u.dp(12.0f));
                                r9.animate().alpha(1.0f).translationY(0.0f).setStartDelay(Math.min(220, i2 * 35)).setDuration(240L).start();
                            }
                        }
                    } catch (Exception e) {
                        this.val$listHolder.removeAllViews();
                        Toast.makeText(InicioDownloadsActivity.this.getApplicationContext(), "Erro ao montar a lista.", 1).show();
                    }
                }
            }
        }
    }

    public void _TitanicLib() {
    }

    public class Titanic {
        private Animator.AnimatorListener animatorListener;
        private AnimatorSet animatorSet;

        public Titanic() {
        }

        public Animator.AnimatorListener getAnimatorListener() {
            return this.animatorListener;
        }

        public void setAnimatorListener(Animator.AnimatorListener animatorListener) {
            this.animatorListener = animatorListener;
        }

        public void start(final TitanicTextView titanicTextView) {
            final Runnable runnable = new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity.Titanic.1
                @Override // java.lang.Runnable
                public void run() {
                    titanicTextView.setSinking(true);
                    ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(titanicTextView, "maskX", 0.0f, 200.0f);
                    objectAnimatorOfFloat.setRepeatCount(-1);
                    objectAnimatorOfFloat.setDuration(1000L);
                    objectAnimatorOfFloat.setStartDelay(0L);
                    int height = titanicTextView.getHeight();
                    ObjectAnimator objectAnimatorOfFloat2 = ObjectAnimator.ofFloat(titanicTextView, "maskY", height / 2, (-height) / 2);
                    objectAnimatorOfFloat2.setRepeatCount(-1);
                    objectAnimatorOfFloat2.setRepeatMode(2);
                    objectAnimatorOfFloat2.setDuration(10000L);
                    objectAnimatorOfFloat2.setStartDelay(0L);
                    Titanic.this.animatorSet = new AnimatorSet();
                    Titanic.this.animatorSet.playTogether(objectAnimatorOfFloat, objectAnimatorOfFloat2);
                    Titanic.this.animatorSet.setInterpolator(new LinearInterpolator());
                    AnimatorSet animatorSet = Titanic.this.animatorSet;
                    final TitanicTextView titanicTextView2 = titanicTextView;
                    animatorSet.addListener(new Animator.AnimatorListener() { // from class: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity.Titanic.1.1
                        @Override // android.animation.Animator.AnimatorListener
                        public void onAnimationStart(Animator animator) {
                        }

                        @Override // android.animation.Animator.AnimatorListener
                        public void onAnimationEnd(Animator animator) {
                            titanicTextView2.setSinking(false);
                            if (Build.VERSION.SDK_INT < 16) {
                                titanicTextView2.postInvalidate();
                            } else {
                                titanicTextView2.postInvalidateOnAnimation();
                            }
                            Titanic.this.animatorSet = null;
                        }

                        @Override // android.animation.Animator.AnimatorListener
                        public void onAnimationCancel(Animator animator) {
                        }

                        @Override // android.animation.Animator.AnimatorListener
                        public void onAnimationRepeat(Animator animator) {
                        }
                    });
                    if (Titanic.this.animatorListener != null) {
                        Titanic.this.animatorSet.addListener(Titanic.this.animatorListener);
                    }
                    Titanic.this.animatorSet.start();
                }
            };
            if (!titanicTextView.isSetUp()) {
                titanicTextView.setAnimationSetupCallback(new AnimationSetupCallback() { // from class: com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity.Titanic.2
                    @Override // com.jatodoshackers.returnsffh4v151.InicioDownloadsActivity.AnimationSetupCallback
                    public void onSetupAnimation(TitanicTextView titanicTextView2) {
                        runnable.run();
                    }
                });
            } else {
                runnable.run();
            }
        }

        public void cancel() {
            if (this.animatorSet != null) {
                this.animatorSet.cancel();
            }
        }
    }

    public class TitanicTextView extends TextView {
        private AnimationSetupCallback animationSetupCallback;
        private float maskX;
        private float maskY;
        private float offsetY;
        private boolean setUp;
        private BitmapShader shader;
        private Matrix shaderMatrix;
        private boolean sinking;
        private Drawable wave;

        public TitanicTextView(Context context) {
            super(context);
            init();
        }

        public TitanicTextView(Context context, AttributeSet attributeSet) {
            super(context, attributeSet);
            init();
        }

        public TitanicTextView(Context context, AttributeSet attributeSet, int i) {
            super(context, attributeSet, i);
            init();
        }

        private void init() {
            this.shaderMatrix = new Matrix();
        }

        public AnimationSetupCallback getAnimationSetupCallback() {
            return this.animationSetupCallback;
        }

        public void setAnimationSetupCallback(AnimationSetupCallback animationSetupCallback) {
            this.animationSetupCallback = animationSetupCallback;
        }

        public float getMaskX() {
            return this.maskX;
        }

        public void setMaskX(float f) {
            this.maskX = f;
            invalidate();
        }

        public float getMaskY() {
            return this.maskY;
        }

        public void setMaskY(float f) {
            this.maskY = f;
            invalidate();
        }

        public boolean isSinking() {
            return this.sinking;
        }

        public void setSinking(boolean z) {
            this.sinking = z;
        }

        public boolean isSetUp() {
            return this.setUp;
        }

        @Override // android.widget.TextView
        public void setTextColor(int i) {
            super.setTextColor(i);
            createShader();
        }

        @Override // android.widget.TextView
        public void setTextColor(ColorStateList colorStateList) {
            super.setTextColor(colorStateList);
            createShader();
        }

        @Override // android.view.View
        protected void onSizeChanged(int i, int i2, int i3, int i4) {
            super.onSizeChanged(i, i2, i3, i4);
            createShader();
            if (!this.setUp) {
                this.setUp = true;
                if (this.animationSetupCallback != null) {
                    this.animationSetupCallback.onSetupAnimation(this);
                }
            }
        }

        private void createShader() {
            if (this.wave == null) {
                this.wave = getResources().getDrawable(R.drawable.wave);
            }
            int intrinsicWidth = this.wave.getIntrinsicWidth();
            int intrinsicHeight = this.wave.getIntrinsicHeight();
            Bitmap bitmapCreateBitmap = Bitmap.createBitmap(intrinsicWidth, intrinsicHeight, Bitmap.Config.ARGB_8888);
            Canvas canvas = new Canvas(bitmapCreateBitmap);
            canvas.drawColor(getCurrentTextColor());
            this.wave.setBounds(0, 0, intrinsicWidth, intrinsicHeight);
            this.wave.draw(canvas);
            this.shader = new BitmapShader(bitmapCreateBitmap, Shader.TileMode.REPEAT, Shader.TileMode.CLAMP);
            getPaint().setShader(this.shader);
            this.offsetY = (getHeight() - intrinsicHeight) / 2;
        }

        @Override // android.widget.TextView, android.view.View
        protected void onDraw(Canvas canvas) {
            if (this.sinking && this.shader != null) {
                if (getPaint().getShader() == null) {
                    getPaint().setShader(this.shader);
                }
                this.shaderMatrix.setTranslate(this.maskX, this.maskY + this.offsetY);
                this.shader.setLocalMatrix(this.shaderMatrix);
            } else {
                getPaint().setShader(null);
            }
            super.onDraw(canvas);
        }
    }

    public void nothing() {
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
