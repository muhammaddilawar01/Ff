package com.jatodoshackers.returnsffh4v151;

import android.animation.TimeInterpolator;
import android.app.Activity;
import android.app.ActivityOptions;
import android.app.AlertDialog;
import android.app.Dialog;
import android.app.DownloadManager;
import android.app.ProgressDialog;
import android.content.ActivityNotFoundException;
import android.content.ContentUris;
import android.content.ContentValues;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.content.res.ColorStateList;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.net.Uri;
import android.net.http.Headers;
import android.os.AsyncTask;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.os.Process;
import android.provider.MediaStore;
import android.text.Html;
import android.text.format.Formatter;
import android.text.method.LinkMovementMethod;
import android.text.util.Linkify;
import android.transition.AutoTransition;
import android.transition.TransitionManager;
import android.util.SparseBooleanArray;
import android.util.TypedValue;
import android.view.Menu;
import android.view.MenuItem;
import android.view.MotionEvent;
import android.view.ScaleGestureDetector;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewPropertyAnimator;
import android.view.animation.AlphaAnimation;
import android.view.animation.AnimationSet;
import android.view.animation.DecelerateInterpolator;
import android.webkit.URLUtil;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.PopupMenu;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.Switch;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;
import androidx.appcompat.widget.AppCompatImageView;
import androidx.cardview.widget.CardView;
import androidx.core.app.ActivityCompat;
import androidx.core.app.NotificationCompat;
import androidx.core.content.ContextCompat;
import androidx.core.content.FileProvider;
import androidx.exifinterface.media.ExifInterface;
import com.bumptech.glide.Glide;
import com.bumptech.glide.request.target.CustomTarget;
import com.bumptech.glide.request.transition.Transition;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.firebase.FirebaseApp;
import java.io.BufferedOutputStream;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileDescriptor;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.RandomAccessFile;
import java.io.Serializable;
import java.io.UnsupportedEncodingException;
import java.net.HttpURLConnection;
import java.net.MalformedURLException;
import java.net.URL;
import java.net.URLConnection;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.text.DecimalFormat;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Random;
import java.util.Timer;
import java.util.TimerTask;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.Executor;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.FutureTask;
import java.util.concurrent.PriorityBlockingQueue;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;
import kotlin.UByte;
import org.apache.http.cookie.ClientCookie;
import org.apache.http.protocol.HTTP;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes88.dex */
public class AppsActivity extends AppCompatActivity {
    private TextView TextoNovidad;
    private RequestNetwork.RequestListener _net_request_listener;
    private TextView appname;
    private AlertDialog.Builder bk;
    private Button button1;
    private Button button2;
    private CardView cardview1;
    private CardView cardview2;
    private CardView cardview3;
    private CardView cardview4;
    private AlertDialog.Builder dele;
    private AlertDialog.Builder delete;
    private AlertDialog.Builder dgbaixad;
    private AlertDialog.Builder dginstall;
    int downloadID;
    private AlertDialog.Builder dt;
    private HorizontalScrollView hscroll3;
    private HorizontalScrollView hscroll4;
    private ImageView im1;
    private ImageView im2;
    private ImageView im3;
    private ImageView im4;
    private ImageView imageview10;
    private ImageView imageview11;
    private ImageView imageview13;
    private ImageView imageview14;
    private ImageView imageview15;
    private ImageView imageview3;
    private ImageView imageview4;
    private ImageView imageview5;
    private ImageView imageview6;
    private ImageView imageview9;
    private AlertDialog.Builder inf;
    private TimerTask l;
    private LinearLayout linear1;
    private LinearLayout linear11;
    private LinearLayout linear12;
    private LinearLayout linear13;
    private LinearLayout linear2;
    private LinearLayout linear26;
    private LinearLayout linear28;
    private LinearLayout linear29;
    private LinearLayout linear3;
    private LinearLayout linear39;
    private LinearLayout linear4;
    private LinearLayout linear40;
    private LinearLayout linear41;
    private LinearLayout linear42;
    private LinearLayout linear43;
    private LinearLayout linear44;
    private LinearLayout linear45;
    private LinearLayout linear5;
    private LinearLayout linear6;
    private LinearLayout linear7;
    private LinearLayout linear8;
    private LinearLayout linear9;
    private LinearLayout linear_baixado;
    private LinearLayout linear_datavideo;
    private LinearLayout linearapp_view;
    private LinearLayout lineardata_view;
    private TimerTask lq;
    private RequestNetwork net;
    private SharedPreferences pp;
    private ProgressBar progressbar1;
    private ProgressBar progressbar2;
    private TimerTask r;
    private Switch switch1;
    private TextView textDownload;
    private TextView textViewFf;
    private TextView textview10;
    private TextView textview12;
    private TextView textview20;
    private TextView textview23;
    private TextView textview26;
    private TextView textview27;
    private TextView textview29;
    private TextView textview3;
    private TextView textview8;
    private TextView textviewAtualizado;
    private TextView textviewData;
    private TextView textviewSeguro;
    private TextView textviewVersions;
    private TimerTask tin;
    private LinearLayout toolbar;
    private TimerTask tts;
    private ScrollView vscroll1;
    private TimerTask x;
    private AlertDialog.Builder zx;
    private Timer _timer = new Timer();
    private String vUrl = "";
    private String vFilename = "";
    private boolean vResumePause = false;
    private double download_progress = 0.0d;
    private String Current_Size = "";
    private String Total_Size = "";
    private String debug_string = "";
    private String downloadDirectory = "";
    private String uri = "";
    private ArrayList<HashMap<String, Object>> listMap = new ArrayList<>();
    private ArrayList<String> string = new ArrayList<>();
    private Intent jatointent = new Intent();
    private Intent sobre = new Intent();
    private Intent intent = new Intent();
    private Intent tb = new Intent();
    private Intent in = new Intent();
    private Intent iniciar = new Intent();
    private Intent delet = new Intent();
    private Intent vd = new Intent();

    public interface DbHelper {
        void clear();

        DownloadModel find(int i);

        List<DownloadModel> getUnwantedModels(int i);

        void insert(DownloadModel downloadModel);

        void remove(int i);

        void update(DownloadModel downloadModel);

        void updateProgress(int i, long j, long j2);
    }

    public interface ExecutorSupplier {
        Executor forBackgroundTasks();

        DownloadExecutor forDownloadTasks();

        Executor forMainThreadTasks();
    }

    public interface FileDownloadOutputStream {
        void close() throws IOException;

        void flushAndSync() throws IOException;

        void seek(long j) throws IllegalAccessException, IOException;

        void setLength(long j) throws IllegalAccessException, IOException;

        void write(byte[] bArr, int i, int i2) throws IOException;
    }

    public interface HttpClient extends Cloneable {
        /* JADX INFO: renamed from: clone */
        HttpClient m287clone();

        void close();

        void connect(DownloadRequest downloadRequest) throws IOException;

        long getContentLength();

        InputStream getErrorStream() throws IOException;

        Map<String, List<String>> getHeaderFields();

        InputStream getInputStream() throws IOException;

        int getResponseCode() throws IOException;

        String getResponseHeader(String str);
    }

    public interface OnCancelListener {
        void onCancel();
    }

    public interface OnDownloadListener {
        void onDownloadComplete();

        void onError(Error error);
    }

    public interface OnPauseListener {
        void onPause();
    }

    public interface OnProgressListener {
        void onProgress(Progress progress);
    }

    public interface OnStartOrResumeListener {
        void onStartOrResume();
    }

    public enum Priority {
        LOW,
        MEDIUM,
        HIGH,
        IMMEDIATE;

        /* JADX INFO: renamed from: values, reason: to resolve conflict with enum method */
        public static Priority[] valuesCustom() {
            Priority[] priorityArrValuesCustom = values();
            int length = priorityArrValuesCustom.length;
            Priority[] priorityArr = new Priority[length];
            System.arraycopy(priorityArrValuesCustom, 0, priorityArr, 0, length);
            return priorityArr;
        }
    }

    public interface RequestBuilder {
        RequestBuilder setConnectTimeout(int i);

        RequestBuilder setHeader(String str, String str2);

        RequestBuilder setPriority(Priority priority);

        RequestBuilder setReadTimeout(int i);

        RequestBuilder setTag(Object obj);

        RequestBuilder setUserAgent(String str);
    }

    public enum Status {
        QUEUED,
        RUNNING,
        PAUSED,
        COMPLETED,
        CANCELLED,
        FAILED,
        UNKNOWN;

        /* JADX INFO: renamed from: values, reason: to resolve conflict with enum method */
        public static Status[] valuesCustom() {
            Status[] statusArrValuesCustom = values();
            int length = statusArrValuesCustom.length;
            Status[] statusArr = new Status[length];
            System.arraycopy(statusArrValuesCustom, 0, statusArr, 0, length);
            return statusArr;
        }
    }

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.apps);
        initialize(bundle);
        FirebaseApp.initializeApp(this);
        if (ContextCompat.checkSelfPermission(this, "android.permission.READ_EXTERNAL_STORAGE") == -1 || ContextCompat.checkSelfPermission(this, "android.permission.WRITE_EXTERNAL_STORAGE") == -1) {
            ActivityCompat.requestPermissions(this, new String[]{"android.permission.READ_EXTERNAL_STORAGE", "android.permission.WRITE_EXTERNAL_STORAGE"}, 1000);
        } else {
            initializeLogic();
        }
    }

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, android.app.Activity
    public void onRequestPermissionsResult(int i, String[] strArr, int[] iArr) {
        super.onRequestPermissionsResult(i, strArr, iArr);
        if (i == 1000) {
            initializeLogic();
        }
    }

    private void initialize(Bundle bundle) {
        this.toolbar = (LinearLayout) findViewById(R.id.toolbar);
        this.linear1 = (LinearLayout) findViewById(R.id.linear1);
        this.imageview4 = (ImageView) findViewById(R.id.imageview4);
        this.linear11 = (LinearLayout) findViewById(R.id.linear11);
        this.switch1 = (Switch) findViewById(R.id.switch1);
        this.imageview10 = (ImageView) findViewById(R.id.imageview10);
        this.imageview5 = (ImageView) findViewById(R.id.imageview5);
        this.vscroll1 = (ScrollView) findViewById(R.id.vscroll1);
        this.linear2 = (LinearLayout) findViewById(R.id.linear2);
        this.linear3 = (LinearLayout) findViewById(R.id.linear3);
        this.linear7 = (LinearLayout) findViewById(R.id.linear7);
        this.linear9 = (LinearLayout) findViewById(R.id.linear9);
        this.linear26 = (LinearLayout) findViewById(R.id.linear26);
        this.linear4 = (LinearLayout) findViewById(R.id.linear4);
        this.linear41 = (LinearLayout) findViewById(R.id.linear41);
        this.cardview1 = (CardView) findViewById(R.id.cardview1);
        this.im4 = (ImageView) findViewById(R.id.im4);
        this.linear5 = (LinearLayout) findViewById(R.id.linear5);
        this.linear6 = (LinearLayout) findViewById(R.id.linear6);
        this.textview3 = (TextView) findViewById(R.id.textview3);
        this.linear44 = (LinearLayout) findViewById(R.id.linear44);
        this.appname = (TextView) findViewById(R.id.appname);
        this.textview20 = (TextView) findViewById(R.id.textview20);
        this.imageview11 = (ImageView) findViewById(R.id.imageview11);
        this.textview29 = (TextView) findViewById(R.id.textview29);
        this.textViewFf = (TextView) findViewById(R.id.textViewFf);
        this.hscroll4 = (HorizontalScrollView) findViewById(R.id.hscroll4);
        this.linear45 = (LinearLayout) findViewById(R.id.linear45);
        this.linear8 = (LinearLayout) findViewById(R.id.linear8);
        this.textview12 = (TextView) findViewById(R.id.textview12);
        this.linear39 = (LinearLayout) findViewById(R.id.linear39);
        this.textview26 = (TextView) findViewById(R.id.textview26);
        this.linearapp_view = (LinearLayout) findViewById(R.id.linearapp_view);
        this.lineardata_view = (LinearLayout) findViewById(R.id.lineardata_view);
        this.imageview3 = (ImageView) findViewById(R.id.imageview3);
        this.textviewAtualizado = (TextView) findViewById(R.id.textviewAtualizado);
        this.imageview9 = (ImageView) findViewById(R.id.imageview9);
        this.textviewSeguro = (TextView) findViewById(R.id.textviewSeguro);
        this.imageview13 = (ImageView) findViewById(R.id.imageview13);
        this.textviewVersions = (TextView) findViewById(R.id.textviewVersions);
        this.imageview14 = (ImageView) findViewById(R.id.imageview14);
        this.textviewData = (TextView) findViewById(R.id.textviewData);
        this.linear42 = (LinearLayout) findViewById(R.id.linear42);
        this.linear_datavideo = (LinearLayout) findViewById(R.id.linear_datavideo);
        this.linear43 = (LinearLayout) findViewById(R.id.linear43);
        this.linear40 = (LinearLayout) findViewById(R.id.linear40);
        this.linear_baixado = (LinearLayout) findViewById(R.id.linear_baixado);
        this.textDownload = (TextView) findViewById(R.id.textDownload);
        this.progressbar1 = (ProgressBar) findViewById(R.id.progressbar1);
        this.button1 = (Button) findViewById(R.id.button1);
        this.textview23 = (TextView) findViewById(R.id.textview23);
        this.button2 = (Button) findViewById(R.id.button2);
        this.imageview15 = (ImageView) findViewById(R.id.imageview15);
        this.textview27 = (TextView) findViewById(R.id.textview27);
        this.progressbar2 = (ProgressBar) findViewById(R.id.progressbar2);
        this.linear28 = (LinearLayout) findViewById(R.id.linear28);
        this.linear12 = (LinearLayout) findViewById(R.id.linear12);
        this.hscroll3 = (HorizontalScrollView) findViewById(R.id.hscroll3);
        this.textview8 = (TextView) findViewById(R.id.textview8);
        this.TextoNovidad = (TextView) findViewById(R.id.TextoNovidad);
        this.textview10 = (TextView) findViewById(R.id.textview10);
        this.linear13 = (LinearLayout) findViewById(R.id.linear13);
        this.imageview6 = (ImageView) findViewById(R.id.imageview6);
        this.linear29 = (LinearLayout) findViewById(R.id.linear29);
        this.cardview2 = (CardView) findViewById(R.id.cardview2);
        this.cardview3 = (CardView) findViewById(R.id.cardview3);
        this.cardview4 = (CardView) findViewById(R.id.cardview4);
        this.im1 = (ImageView) findViewById(R.id.im1);
        this.im2 = (ImageView) findViewById(R.id.im2);
        this.im3 = (ImageView) findViewById(R.id.im3);
        this.net = new RequestNetwork(this);
        this.zx = new AlertDialog.Builder(this);
        this.dginstall = new AlertDialog.Builder(this);
        this.dele = new AlertDialog.Builder(this);
        this.bk = new AlertDialog.Builder(this);
        this.delete = new AlertDialog.Builder(this);
        this.pp = getSharedPreferences("pp", 0);
        this.dt = new AlertDialog.Builder(this);
        this.inf = new AlertDialog.Builder(this);
        this.dgbaixad = new AlertDialog.Builder(this);
        this.imageview4.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                AppsActivity.this.finish();
            }
        });
        this.imageview10.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (FileUtil.isExistFile(AppsActivity.this.downloadDirectory.concat(AppsActivity.this.getIntent().getStringExtra("nomepath")))) {
                    AppsActivity.this.dele.setTitle("Atenção");
                    AppsActivity.this.dele.setMessage("Deseja realmente deletar o ".concat(AppsActivity.this.getIntent().getStringExtra("nomeapp").concat("?")));
                    AppsActivity.this.dele.setPositiveButton("SIM", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.2.1
                        @Override // android.content.DialogInterface.OnClickListener
                        public void onClick(DialogInterface dialogInterface, int i) {
                            FileUtil.deleteFile(AppsActivity.this.downloadDirectory.concat(AppsActivity.this.getIntent().getStringExtra("nomepath")));
                            SketchwareUtil.showMessage(AppsActivity.this.getApplicationContext(), AppsActivity.this.getIntent().getStringExtra("nomeapp").concat(" foi deletado com sucesso!"));
                        }
                    });
                    AppsActivity.this.dele.setNegativeButton("NAO", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.2.2
                        @Override // android.content.DialogInterface.OnClickListener
                        public void onClick(DialogInterface dialogInterface, int i) {
                        }
                    });
                    AppsActivity.this.dele.create().show();
                    return;
                }
                SketchwareUtil.showMessage(AppsActivity.this.getApplicationContext(), "Parece que você ainda não baixou este aplicativo :/");
            }
        });
        this.imageview5.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PopupMenu popupMenu = new PopupMenu(AppsActivity.this, AppsActivity.this.imageview5);
                Menu menu = popupMenu.getMenu();
                menu.add("YouTube");
                menu.add("Instagram");
                menu.add("Detalhes");
                menu.add("Sair");
                popupMenu.setOnMenuItemClickListener(new PopupMenu.OnMenuItemClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.3.1
                    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
                    @Override // android.widget.PopupMenu.OnMenuItemClickListener
                    public boolean onMenuItemClick(MenuItem menuItem) {
                        String string = menuItem.getTitle().toString();
                        switch (string) {
                            case "Sair":
                                if (!string.equals("Sair")) {
                                }
                                return false;
                            case "YouTube":
                                AppsActivity.this.tb.setAction("android.intent.action.VIEW");
                                AppsActivity.this.tb.setData(Uri.parse("https://youtube.com/@jatomods"));
                                AppsActivity.this.startActivity(AppsActivity.this.tb);
                                return true;
                            case "Detalhes":
                                final AlertDialog alertDialogCreate = new AlertDialog.Builder(AppsActivity.this).create();
                                View viewInflate = AppsActivity.this.getLayoutInflater().inflate(R.layout.info, (ViewGroup) null);
                                alertDialogCreate.setView(viewInflate);
                                alertDialogCreate.getWindow().setBackgroundDrawableResource(android.R.color.transparent);
                                TextView textView = (TextView) viewInflate.findViewById(R.id.textview9);
                                TextView textView2 = (TextView) viewInflate.findViewById(R.id.textview15);
                                TextView textView3 = (TextView) viewInflate.findViewById(R.id.textview4);
                                textView.setText(AppsActivity.this.getIntent().getStringExtra("dataatualizada"));
                                textView2.setText(AppsActivity.this.getIntent().getStringExtra("datadelancamento"));
                                AppsActivity.this._ripple_on_linear(textView3, "#9E9E9E", "#FF202635");
                                textView3.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.3.1.1
                                    @Override // android.view.View.OnClickListener
                                    public void onClick(View view2) {
                                        alertDialogCreate.dismiss();
                                    }
                                });
                                alertDialogCreate.show();
                                return true;
                            case "Instagram":
                                AppsActivity.this.in.setAction("android.intent.action.VIEW");
                                AppsActivity.this.in.setData(Uri.parse("https://instagram.com/jatomods"));
                                AppsActivity.this.startActivity(AppsActivity.this.in);
                                return true;
                            default:
                                if (!string.equals("Sair")) {
                                }
                                return false;
                        }
                    }
                });
                popupMenu.show();
            }
        });
        this.im4.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                AppsActivity.this.intent.setClass(AppsActivity.this.getApplicationContext(), IconAppActivity.class);
                AppsActivity.this.intent.putExtra("icon", AppsActivity.this.getIntent().getStringExtra("imagemurl"));
                AppsActivity.this._StartTransitionActivity(AppsActivity.this.intent, AppsActivity.this.im4, "im");
            }
        });
        this.linear_datavideo.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.5
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                AppsActivity.this.vd.setAction("android.intent.action.VIEW");
                AppsActivity.this.vd.setData(Uri.parse(AppsActivity.this.getIntent().getStringExtra("linkvideo")));
                AppsActivity.this.startActivity(AppsActivity.this.vd);
            }
        });
        this.linear40.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.6
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
            }
        });
        this.button1.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.7
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Uri uri = Uri.parse("package:".concat(AppsActivity.this.getIntent().getStringExtra("game")));
                AppsActivity.this.delet = new Intent("android.intent.action.DELETE", uri);
                AppsActivity.this.startActivity(AppsActivity.this.delet);
            }
        });
        this.button2.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.8
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
            }
        });
        this.linear12.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.9
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                AppsActivity.this.sobre.setClass(AppsActivity.this.getApplicationContext(), InfoAppActivity.class);
                AppsActivity.this.sobre.putExtra("appnome", AppsActivity.this.getIntent().getStringExtra("nomeapp"));
                AppsActivity.this.sobre.putExtra("lancamento", AppsActivity.this.getIntent().getStringExtra("datadelancamento"));
                AppsActivity.this.sobre.putExtra("atualizado", AppsActivity.this.getIntent().getStringExtra("dataatualizada"));
                AppsActivity.this.sobre.putExtra("novidades", AppsActivity.this.getIntent().getStringExtra("textonovidades"));
                AppsActivity.this.startActivity(AppsActivity.this.sobre);
            }
        });
        this.im1.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.10
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                AppsActivity.this.intent.setClass(AppsActivity.this.getApplicationContext(), IconViewActivity.class);
                AppsActivity.this.intent.putExtra("icon", AppsActivity.this.getIntent().getStringExtra("imgdestaque1"));
                AppsActivity.this.intent.putExtra("icon2", AppsActivity.this.getIntent().getStringExtra("imgdestaque2"));
                AppsActivity.this.intent.putExtra("icon3", AppsActivity.this.getIntent().getStringExtra("imgdestaque3"));
                AppsActivity.this.intent.putExtra("tela", "0");
                AppsActivity.this._StartTransitionActivity(AppsActivity.this.intent, AppsActivity.this.im1, "im");
            }
        });
        this.im2.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.11
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                AppsActivity.this.intent.setClass(AppsActivity.this.getApplicationContext(), IconViewActivity.class);
                AppsActivity.this.intent.putExtra("icon", AppsActivity.this.getIntent().getStringExtra("imgdestaque1"));
                AppsActivity.this.intent.putExtra("icon2", AppsActivity.this.getIntent().getStringExtra("imgdestaque2"));
                AppsActivity.this.intent.putExtra("icon3", AppsActivity.this.getIntent().getStringExtra("imgdestaque3"));
                AppsActivity.this.intent.putExtra("tela", "1");
                AppsActivity.this._StartTransitionActivity(AppsActivity.this.intent, AppsActivity.this.im2, "im");
            }
        });
        this.im3.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.12
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                AppsActivity.this.intent.setClass(AppsActivity.this.getApplicationContext(), IconViewActivity.class);
                AppsActivity.this.intent.putExtra("icon", AppsActivity.this.getIntent().getStringExtra("imgdestaque1"));
                AppsActivity.this.intent.putExtra("icon2", AppsActivity.this.getIntent().getStringExtra("imgdestaque2"));
                AppsActivity.this.intent.putExtra("icon3", AppsActivity.this.getIntent().getStringExtra("imgdestaque3"));
                AppsActivity.this.intent.putExtra("tela", ExifInterface.GPS_MEASUREMENT_2D);
                AppsActivity.this._StartTransitionActivity(AppsActivity.this.intent, AppsActivity.this.im3, "im");
            }
        });
        this._net_request_listener = new RequestNetwork.RequestListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.13
            @Override // com.jatodoshackers.returnsffh4v151.RequestNetwork.RequestListener
            public void onResponse(String str, String str2, HashMap<String, Object> map) {
            }

            @Override // com.jatodoshackers.returnsffh4v151.RequestNetwork.RequestListener
            public void onErrorResponse(String str, String str2) {
                SketchwareUtil.showMessage(AppsActivity.this.getApplicationContext(), "Sem conexão");
                AppsActivity.this.finish();
            }
        };
    }

    private void initializeLogic() {
        float f = getResources().getDisplayMetrics().density;
        if (Build.VERSION.SDK_INT >= 21) {
            getWindow().setStatusBarColor(-16446956);
            getWindow().setNavigationBarColor(-16446956);
        }
        if (Build.VERSION.SDK_INT <= 28 && ContextCompat.checkSelfPermission(this, "android.permission.WRITE_EXTERNAL_STORAGE") != 0) {
            ActivityCompat.requestPermissions(this, new String[]{"android.permission.WRITE_EXTERNAL_STORAGE"}, 7001);
        }
        final C1U c1u = new C1U(f, this);
        try {
            JSONObject jSONObject = new JSONObject(getIntent().getStringExtra("produto_json"));
            final String strClean = c1u.clean(jSONObject.optString("name"), "Download");
            String strClean2 = c1u.clean(jSONObject.optString("description"), "Sem descrição.");
            final String strClean3 = c1u.clean(jSONObject.optString("tag"), "APLICATIVO");
            final String strClean4 = c1u.clean(jSONObject.optString(ClientCookie.VERSION_ATTR), "—");
            final String strClean5 = c1u.clean(jSONObject.optString("launch_date"), "Não informado");
            final String strClean6 = c1u.clean(jSONObject.optString("update_date"), "Não informado");
            final String strClean7 = c1u.clean(jSONObject.optString("sender"), "Equipe Jato");
            String strOptString = jSONObject.optString("icon");
            final String strOptString2 = jSONObject.optString("download_url");
            final String strClean8 = c1u.clean(jSONObject.optString("video_url"), "");
            final String strSafeFile = c1u.safeFile(jSONObject.optString("filename"));
            final String strClean9 = c1u.clean(jSONObject.optString("package_name"), "");
            final ArrayList arrayList = new ArrayList();
            JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("gallery");
            if (jSONArrayOptJSONArray != null) {
                for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                    String strOptString3 = jSONArrayOptJSONArray.optString(i);
                    if (strOptString3 != null && !strOptString3.trim().equals("")) {
                        arrayList.add(strOptString3);
                    }
                }
            }
            if (arrayList.size() == 0 && strOptString != null && !strOptString.trim().equals("")) {
                arrayList.add(strOptString);
            }
            final DownloadManager downloadManager = (DownloadManager) getSystemService("download");
            final SharedPreferences sharedPreferences = getSharedPreferences("jato_downloads", 0);
            File file = new File(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS), "Jato Downloads");
            if (!file.exists()) {
                file.mkdirs();
            }
            File file2 = new File(file, strSafeFile);
            final String str = "download_id_" + strSafeFile;
            FrameLayout frameLayout = new FrameLayout(this);
            frameLayout.setBackground(c1u.gradient(new int[]{-16446956, -16249318, -15656921}));
            frameLayout.addView(new View(this) { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.1JatoParticles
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
                protected void onSizeChanged(int i2, int i3, int i4, int i5) {
                    super.onSizeChanged(i2, i3, i4, i5);
                    this.px = new float[this.total];
                    this.py = new float[this.total];
                    this.pr = new float[this.total];
                    this.speed = new float[this.total];
                    this.drift = new float[this.total];
                    for (int i6 = 0; i6 < this.total; i6++) {
                        this.px[i6] = this.rnd.nextInt(Math.max(1, i2));
                        this.py[i6] = this.rnd.nextInt(Math.max(1, i3));
                        this.pr[i6] = c1u.dp(0.7f + (this.rnd.nextFloat() * 1.5f));
                        this.speed[i6] = 0.22f + (this.rnd.nextFloat() * 0.48f);
                        this.drift[i6] = 0.12f + (this.rnd.nextFloat() * 0.28f);
                    }
                }

                @Override // android.view.View
                protected void onDraw(Canvas canvas) {
                    super.onDraw(canvas);
                    if (this.px != null) {
                        for (int i2 = 0; i2 < this.total; i2++) {
                            if (i2 % 5 == 0) {
                                this.p.setColor(1174349368);
                            } else if (i2 % 3 == 0) {
                                this.p.setColor(587202559);
                            } else {
                                this.p.setColor(406737774);
                            }
                            this.p.setStyle(Paint.Style.FILL);
                            canvas.drawCircle(this.px[i2], this.py[i2], this.pr[i2], this.p);
                            float[] fArr = this.py;
                            fArr[i2] = fArr[i2] - this.speed[i2];
                            float[] fArr2 = this.px;
                            fArr2[i2] = fArr2[i2] + (((float) Math.sin((this.py[i2] + (i2 * 17.0f)) / 50.0f)) * this.drift[i2]);
                            if (this.py[i2] < (-c1u.dp(8.0f))) {
                                this.py[i2] = getHeight() + c1u.dp(8.0f);
                                this.px[i2] = this.rnd.nextInt(Math.max(1, getWidth()));
                            }
                        }
                        postInvalidateDelayed(34L);
                    }
                }
            }, new FrameLayout.LayoutParams(-1, -1));
            LinearLayout linearLayout = new LinearLayout(this);
            linearLayout.setOrientation(1);
            linearLayout.setBackgroundColor(0);
            frameLayout.addView(linearLayout, new FrameLayout.LayoutParams(-1, -1));
            LinearLayout linearLayout2 = new LinearLayout(this);
            linearLayout2.setOrientation(0);
            linearLayout2.setGravity(16);
            linearLayout2.setPadding(c1u.dp(10.0f), c1u.dp(9.0f), c1u.dp(13.0f), c1u.dp(9.0f));
            linearLayout2.setBackgroundColor(-234550764);
            linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(-1, c1u.dp(62.0f)));
            FrameLayout frameLayout2 = new FrameLayout(this);
            frameLayout2.setClickable(true);
            frameLayout2.setBackground(c1u.stroke(571545639, 15.0f, 587202559, 1.0f));
            frameLayout2.addView(new C1BackView(this, c1u), new FrameLayout.LayoutParams(-1, -1));
            linearLayout2.addView(frameLayout2, new LinearLayout.LayoutParams(c1u.dp(44.0f), c1u.dp(44.0f)));
            TextView textViewTv = c1u.tv("Jato Downloads", 17, -1, 1);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
            layoutParams.setMargins(c1u.dp(10.0f), 0, 0, 0);
            linearLayout2.addView(textViewTv, layoutParams);
            FrameLayout frameLayout3 = new FrameLayout(this);
            frameLayout3.setClickable(true);
            frameLayout3.setBackground(c1u.stroke(571545639, 15.0f, 587202559, 1.0f));
            frameLayout3.addView(new View(this) { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.1MoreView
                Paint p = new Paint(1);

                @Override // android.view.View
                protected void onDraw(Canvas canvas) {
                    super.onDraw(canvas);
                    this.p.setColor(-1);
                    this.p.setStyle(Paint.Style.FILL);
                    float width = getWidth() / 2.0f;
                    canvas.drawCircle(width, getHeight() * 0.31f, c1u.dp(1.8f), this.p);
                    canvas.drawCircle(width, getHeight() * 0.5f, c1u.dp(1.8f), this.p);
                    canvas.drawCircle(width, getHeight() * 0.69f, c1u.dp(1.8f), this.p);
                }
            }, new FrameLayout.LayoutParams(-1, -1));
            linearLayout2.addView(frameLayout3, new LinearLayout.LayoutParams(c1u.dp(44.0f), c1u.dp(44.0f)));
            frameLayout2.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.14
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    AppsActivity.this.finish();
                }
            });
            frameLayout3.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.15
                @Override // android.view.View.OnClickListener
                public void onClick(final View view) {
                    view.animate().scaleX(0.94f).scaleY(0.94f).alpha(0.82f).setDuration(80L).withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.15.1
                        @Override // java.lang.Runnable
                        public void run() {
                            view.animate().scaleX(1.0f).scaleY(1.0f).alpha(1.0f).setDuration(110L).start();
                        }
                    }).start();
                    final Dialog dialog = new Dialog(this);
                    dialog.requestWindowFeature(1);
                    LinearLayout linearLayout3 = new LinearLayout(this);
                    linearLayout3.setOrientation(1);
                    linearLayout3.setPadding(c1u.dp(18.0f), c1u.dp(18.0f), c1u.dp(18.0f), c1u.dp(16.0f));
                    linearLayout3.setBackground(c1u.stroke(-15656921, 20.0f, -1996546515, 1.2f));
                    linearLayout3.addView(c1u.tv("Informações do aplicativo", 17, -1, 1));
                    String[][] strArr = new String[6][];
                    strArr[0] = new String[]{"Enviado por", strClean7};
                    String[] strArr2 = new String[2];
                    strArr2[0] = "Package";
                    strArr2[1] = strClean9.equals("") ? "Não informado" : strClean9;
                    strArr[1] = strArr2;
                    strArr[2] = new String[]{"Versão", strClean4};
                    strArr[3] = new String[]{"Atualização", strClean6};
                    strArr[4] = new String[]{"Lançamento", strClean5};
                    strArr[5] = new String[]{"Categoria", strClean3};
                    for (int i2 = 0; i2 < strArr.length; i2++) {
                        LinearLayout linearLayout4 = new LinearLayout(this);
                        linearLayout4.setOrientation(0);
                        linearLayout4.setGravity(16);
                        linearLayout4.setPadding(0, c1u.dp(11.0f), 0, c1u.dp(11.0f));
                        if (i2 > 0) {
                            View view2 = new View(this);
                            view2.setBackgroundColor(574243670);
                            linearLayout3.addView(view2, new LinearLayout.LayoutParams(-1, c1u.dp(1.0f)));
                        }
                        linearLayout4.addView(c1u.tv(strArr[i2][0], 11, -7497041, 1), new LinearLayout.LayoutParams(0, -2, 1.0f));
                        TextView textViewTv2 = c1u.tv(strArr[i2][1], 11, -1, 1);
                        textViewTv2.setGravity(5);
                        textViewTv2.setMaxLines(2);
                        linearLayout4.addView(textViewTv2, new LinearLayout.LayoutParams(0, -2, 1.0f));
                        linearLayout3.addView(linearLayout4);
                    }
                    TextView textViewTv3 = c1u.tv("FECHAR", 12, -1, 1);
                    textViewTv3.setGravity(17);
                    textViewTv3.setBackground(c1u.stroke(-57811, 14.0f, -38283, 1.0f));
                    LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, c1u.dp(48.0f));
                    layoutParams2.setMargins(0, c1u.dp(14.0f), 0, 0);
                    linearLayout3.addView(textViewTv3, layoutParams2);
                    textViewTv3.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.15.2
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view3) {
                            dialog.dismiss();
                        }
                    });
                    dialog.setContentView(linearLayout3);
                    dialog.show();
                    if (dialog.getWindow() != null) {
                        dialog.getWindow().setBackgroundDrawable(new ColorDrawable(0));
                        dialog.getWindow().setLayout((int) (AppsActivity.this.getResources().getDisplayMetrics().widthPixels * 0.9f), -2);
                    }
                }
            });
            ScrollView scrollView = new ScrollView(this);
            scrollView.setFillViewport(true);
            scrollView.setOverScrollMode(2);
            linearLayout.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
            LinearLayout linearLayout3 = new LinearLayout(this);
            linearLayout3.setOrientation(1);
            linearLayout3.setPadding(c1u.dp(15.0f), c1u.dp(18.0f), c1u.dp(15.0f), c1u.dp(30.0f));
            scrollView.addView(linearLayout3);
            LinearLayout linearLayout4 = new LinearLayout(this);
            linearLayout4.setOrientation(0);
            linearLayout4.setGravity(48);
            linearLayout4.setPadding(c1u.dp(12.0f), c1u.dp(12.0f), c1u.dp(12.0f), c1u.dp(12.0f));
            linearLayout4.setBackground(c1u.stroke(-1207036636, 20.0f, 1727995437, 1.2f));
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams2.setMargins(0, 0, 0, c1u.dp(16.0f));
            linearLayout3.addView(linearLayout4, layoutParams2);
            ImageView imageView = new ImageView(this);
            imageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
            imageView.setPadding(c1u.dp(7.0f), c1u.dp(7.0f), c1u.dp(7.0f), c1u.dp(7.0f));
            imageView.setBackground(c1u.stroke(-14481394, 22.0f, 1727995437, 1.0f));
            linearLayout4.addView(imageView, new LinearLayout.LayoutParams(c1u.dp(96.0f), c1u.dp(96.0f)));
            c1u.img(strOptString, imageView);
            LinearLayout linearLayout5 = new LinearLayout(this);
            linearLayout5.setOrientation(1);
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(0, -2, 1.0f);
            layoutParams3.setMargins(c1u.dp(14.0f), c1u.dp(2.0f), 0, 0);
            linearLayout4.addView(linearLayout5, layoutParams3);
            TextView textViewTv2 = c1u.tv(strClean, 23, -1, 1);
            textViewTv2.setMaxLines(2);
            linearLayout5.addView(textViewTv2);
            if (strClean9 != null && !strClean9.trim().equals("")) {
                TextView textViewTv3 = c1u.tv(strClean9, 9, -8418141, 0);
                textViewTv3.setSingleLine(false);
                textViewTv3.setMaxLines(3);
                textViewTv3.setEllipsize(null);
                textViewTv3.setTextIsSelectable(true);
                textViewTv3.setLineSpacing(0.0f, 1.05f);
                LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams4.setMargins(0, c1u.dp(3.0f), 0, c1u.dp(7.0f));
                linearLayout5.addView(textViewTv3, layoutParams4);
            }
            TextView textViewTv4 = c1u.tv(strClean3, 9, -10020, 1);
            textViewTv4.setSingleLine(true);
            textViewTv4.setGravity(17);
            textViewTv4.setPadding(c1u.dp(9.0f), c1u.dp(4.0f), c1u.dp(9.0f), c1u.dp(4.0f));
            textViewTv4.setBackground(c1u.stroke(857541137, 12.0f, -855695827, 1.0f));
            linearLayout5.addView(textViewTv4, new LinearLayout.LayoutParams(-2, -2));
            final LinearLayout linearLayout6 = new LinearLayout(this);
            linearLayout6.setOrientation(0);
            linearLayout6.setGravity(17);
            linearLayout3.addView(linearLayout6, new LinearLayout.LayoutParams(-1, c1u.dp(56.0f)));
            final FrameLayout frameLayout4 = new FrameLayout(this);
            frameLayout4.setClickable(true);
            frameLayout4.setBackground(c1u.stroke(-57811, 18.0f, -38283, 1.0f));
            linearLayout6.addView(frameLayout4, new LinearLayout.LayoutParams(0, -1, 1.0f));
            final TextView textViewTv5 = c1u.tv("DOWNLOAD", 14, -1, 1);
            textViewTv5.setGravity(17);
            frameLayout4.addView(textViewTv5, new FrameLayout.LayoutParams(-1, -1));
            final ProgressBar progressBar = new ProgressBar(this, null, android.R.attr.progressBarStyleHorizontal);
            progressBar.setMax(100);
            progressBar.setProgress(0);
            progressBar.setVisibility(8);
            if (Build.VERSION.SDK_INT >= 21) {
                progressBar.setProgressTintList(ColorStateList.valueOf(-1));
                progressBar.setProgressBackgroundTintList(ColorStateList.valueOf(1442840575));
            }
            FrameLayout.LayoutParams layoutParams5 = new FrameLayout.LayoutParams(-1, c1u.dp(4.0f));
            layoutParams5.gravity = 80;
            layoutParams5.setMargins(c1u.dp(14.0f), 0, c1u.dp(14.0f), c1u.dp(6.0f));
            frameLayout4.addView(progressBar, layoutParams5);
            final FrameLayout frameLayout5 = new FrameLayout(this);
            frameLayout5.setClickable(true);
            frameLayout5.setVisibility(8);
            frameLayout5.setBackground(c1u.stroke(-14669254, 18.0f, 1146513535, 1.0f));
            frameLayout5.addView(new View(this) { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.1TrashView
                Paint p = new Paint(1);

                @Override // android.view.View
                protected void onDraw(Canvas canvas) {
                    super.onDraw(canvas);
                    float width = getWidth();
                    float height = getHeight();
                    this.p.setColor(-1);
                    this.p.setStyle(Paint.Style.STROKE);
                    this.p.setStrokeWidth(c1u.dp(1.8f));
                    this.p.setStrokeCap(Paint.Cap.ROUND);
                    this.p.setStrokeJoin(Paint.Join.ROUND);
                    canvas.drawRoundRect(new RectF(0.31f * width, 0.34f * height, 0.69f * width, 0.78f * height), c1u.dp(2.0f), c1u.dp(2.0f), this.p);
                    canvas.drawLine(width * 0.26f, height * 0.28f, width * 0.74f, height * 0.28f, this.p);
                    canvas.drawLine(width * 0.42f, height * 0.21f, width * 0.58f, height * 0.21f, this.p);
                    canvas.drawLine(width * 0.43f, height * 0.42f, width * 0.43f, height * 0.68f, this.p);
                    canvas.drawLine(width * 0.57f, height * 0.42f, width * 0.57f, height * 0.68f, this.p);
                }
            }, new FrameLayout.LayoutParams(-1, -1));
            LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(c1u.dp(56.0f), -1);
            layoutParams6.setMargins(c1u.dp(8.0f), 0, 0, 0);
            linearLayout6.addView(frameLayout5, layoutParams6);
            final LinearLayout linearLayout7 = new LinearLayout(this);
            linearLayout7.setOrientation(0);
            linearLayout7.setGravity(17);
            linearLayout7.setVisibility(8);
            LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(-1, c1u.dp(56.0f));
            layoutParams7.setMargins(0, 0, 0, 0);
            linearLayout3.addView(linearLayout7, layoutParams7);
            TextView textViewTv6 = c1u.tv("DESINSTALAR", 12, -1, 1);
            textViewTv6.setGravity(17);
            textViewTv6.setBackground(c1u.stroke(-14669254, 18.0f, 1146513535, 1.0f));
            linearLayout7.addView(textViewTv6, new LinearLayout.LayoutParams(0, -1, 1.0f));
            TextView textViewTv7 = c1u.tv("ABRIR", 12, -1, 1);
            textViewTv7.setGravity(17);
            textViewTv7.setBackground(c1u.stroke(-57811, 18.0f, -38283, 1.0f));
            LinearLayout.LayoutParams layoutParams8 = new LinearLayout.LayoutParams(0, -1, 1.0f);
            layoutParams8.setMargins(c1u.dp(8.0f), 0, 0, 0);
            linearLayout7.addView(textViewTv7, layoutParams8);
            final TextView textViewTv8 = c1u.tv("", 10, -7760214, 0);
            textViewTv8.setGravity(17);
            LinearLayout.LayoutParams layoutParams9 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams9.setMargins(c1u.dp(6.0f), c1u.dp(7.0f), c1u.dp(6.0f), 0);
            linearLayout3.addView(textViewTv8, layoutParams9);
            if (strClean8 != null && !strClean8.trim().equals("")) {
                LinearLayout linearLayout8 = new LinearLayout(this);
                linearLayout8.setOrientation(0);
                linearLayout8.setGravity(16);
                linearLayout8.setPadding(c1u.dp(13.0f), c1u.dp(11.0f), c1u.dp(13.0f), c1u.dp(11.0f));
                linearLayout8.setClickable(true);
                linearLayout8.setBackground(c1u.stroke(-653191129, 18.0f, 2013208109, 1.0f));
                LinearLayout.LayoutParams layoutParams10 = new LinearLayout.LayoutParams(-1, c1u.dp(72.0f));
                layoutParams10.setMargins(0, c1u.dp(18.0f), 0, 0);
                linearLayout3.addView(linearLayout8, layoutParams10);
                FrameLayout frameLayout6 = new FrameLayout(this);
                frameLayout6.setBackground(c1u.stroke(858197011, 18.0f, 1727995437, 1.0f));
                frameLayout6.addView(new View(this) { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.1PlayView
                    Paint p = new Paint(1);

                    @Override // android.view.View
                    protected void onDraw(Canvas canvas) {
                        super.onDraw(canvas);
                        float width = getWidth();
                        float height = getHeight();
                        this.p.setStyle(Paint.Style.STROKE);
                        this.p.setStrokeWidth(c1u.dp(1.9f));
                        this.p.setColor(-44192);
                        canvas.drawCircle(width * 0.5f, height * 0.5f, width * 0.34f, this.p);
                        this.p.setStyle(Paint.Style.FILL);
                        this.p.setColor(-1);
                        Path path = new Path();
                        path.moveTo(width * 0.43f, height * 0.34f);
                        path.lineTo(0.7f * width, height * 0.5f);
                        path.lineTo(width * 0.43f, height * 0.66f);
                        path.close();
                        canvas.drawPath(path, this.p);
                    }
                }, new FrameLayout.LayoutParams(-1, -1));
                linearLayout8.addView(frameLayout6, new LinearLayout.LayoutParams(c1u.dp(48.0f), c1u.dp(48.0f)));
                LinearLayout linearLayout9 = new LinearLayout(this);
                linearLayout9.setOrientation(1);
                linearLayout9.setGravity(16);
                LinearLayout.LayoutParams layoutParams11 = new LinearLayout.LayoutParams(0, -1, 1.0f);
                layoutParams11.setMargins(c1u.dp(11.0f), 0, c1u.dp(6.0f), 0);
                linearLayout8.addView(linearLayout9, layoutParams11);
                linearLayout9.addView(c1u.tv("Assistir vídeo", 14, -1, 1));
                linearLayout9.addView(c1u.tv("Veja o aplicativo em funcionamento", 10, -6641731, 0));
                TextView textViewTv9 = c1u.tv("›", 27, -44192, 0);
                textViewTv9.setGravity(17);
                linearLayout8.addView(textViewTv9, new LinearLayout.LayoutParams(c1u.dp(32.0f), -1));
                linearLayout8.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.16
                    @Override // android.view.View.OnClickListener
                    public void onClick(final View view) {
                        ViewPropertyAnimator duration = view.animate().scaleX(0.985f).scaleY(0.985f).alpha(0.86f).setDuration(80L);
                        final String str2 = strClean8;
                        duration.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.16.1
                            @Override // java.lang.Runnable
                            public void run() {
                                view.animate().scaleX(1.0f).scaleY(1.0f).alpha(1.0f).setDuration(110L).start();
                                try {
                                    AppsActivity.this.startActivity(new Intent("android.intent.action.VIEW", Uri.parse(str2)));
                                } catch (Exception e) {
                                    Toast.makeText(AppsActivity.this.getApplicationContext(), "Não foi possível abrir o vídeo.", 1).show();
                                }
                            }
                        }).start();
                    }
                });
            }
            View viewTv = c1u.tv("Imagens do aplicativo", 16, -1, 1);
            LinearLayout.LayoutParams layoutParams12 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams12.setMargins(0, c1u.dp(24.0f), 0, c1u.dp(10.0f));
            linearLayout3.addView(viewTv, layoutParams12);
            if (arrayList.size() > 0) {
                int iDp = c1u.dp(190.0f);
                int iDp2 = c1u.dp(235.0f);
                HorizontalScrollView horizontalScrollView = new HorizontalScrollView(this);
                horizontalScrollView.setHorizontalScrollBarEnabled(false);
                horizontalScrollView.setOverScrollMode(2);
                horizontalScrollView.setClipToPadding(false);
                horizontalScrollView.setPadding(0, 0, c1u.dp(14.0f), 0);
                linearLayout3.addView(horizontalScrollView, new LinearLayout.LayoutParams(-1, iDp));
                LinearLayout linearLayout10 = new LinearLayout(this);
                linearLayout10.setOrientation(0);
                linearLayout10.setGravity(16);
                horizontalScrollView.addView(linearLayout10, new FrameLayout.LayoutParams(-2, -1));
                for (final int i2 = 0; i2 < arrayList.size(); i2++) {
                    FrameLayout frameLayout7 = new FrameLayout(this);
                    frameLayout7.setBackground(c1u.stroke(-15985888, 16.0f, 1442782765, 1.0f));
                    LinearLayout.LayoutParams layoutParams13 = new LinearLayout.LayoutParams(iDp2, iDp);
                    layoutParams13.setMargins(0, 0, c1u.dp(8.0f), 0);
                    linearLayout10.addView(frameLayout7, layoutParams13);
                    ImageView imageView2 = new ImageView(this);
                    imageView2.setScaleType(ImageView.ScaleType.FIT_CENTER);
                    imageView2.setAdjustViewBounds(true);
                    imageView2.setPadding(c1u.dp(5.0f), c1u.dp(5.0f), c1u.dp(5.0f), c1u.dp(5.0f));
                    frameLayout7.addView(imageView2, new FrameLayout.LayoutParams(-1, -1));
                    c1u.img((String) arrayList.get(i2), imageView2);
                    frameLayout7.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.17
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            final Dialog dialog = new Dialog(this, android.R.style.Theme.Black.NoTitleBar);
                            FrameLayout frameLayout8 = new FrameLayout(this);
                            frameLayout8.setBackgroundColor(-16447732);
                            final HorizontalScrollView horizontalScrollView2 = new HorizontalScrollView(this);
                            horizontalScrollView2.setHorizontalScrollBarEnabled(false);
                            horizontalScrollView2.setOverScrollMode(2);
                            horizontalScrollView2.setFillViewport(true);
                            horizontalScrollView2.setClipToPadding(false);
                            frameLayout8.addView(horizontalScrollView2, new FrameLayout.LayoutParams(-1, -1));
                            LinearLayout linearLayout11 = new LinearLayout(this);
                            linearLayout11.setOrientation(0);
                            linearLayout11.setGravity(16);
                            horizontalScrollView2.addView(linearLayout11, new FrameLayout.LayoutParams(-2, -1));
                            int iMax = Math.max(c1u.dp(260.0f), AppsActivity.this.getResources().getDisplayMetrics().widthPixels - c1u.dp(42.0f));
                            final ArrayList arrayList2 = new ArrayList();
                            int i3 = 0;
                            while (true) {
                                int i4 = i3;
                                if (i4 >= arrayList.size()) {
                                    break;
                                }
                                FrameLayout frameLayout9 = new FrameLayout(this);
                                frameLayout9.setBackground(c1u.stroke(-16117992, 18.0f, 574243670, 1.0f));
                                LinearLayout.LayoutParams layoutParams14 = new LinearLayout.LayoutParams(iMax, -1);
                                layoutParams14.setMargins(c1u.dp(8.0f), c1u.dp(60.0f), 0, c1u.dp(36.0f));
                                if (i4 == arrayList.size() - 1) {
                                    layoutParams14.setMargins(c1u.dp(8.0f), c1u.dp(60.0f), c1u.dp(16.0f), c1u.dp(36.0f));
                                }
                                linearLayout11.addView(frameLayout9, layoutParams14);
                                final C1ZoomImageView c1ZoomImageView = AppsActivity.this.new C1ZoomImageView(this);
                                c1ZoomImageView.setPadding(c1u.dp(8.0f), c1u.dp(8.0f), c1u.dp(8.0f), c1u.dp(8.0f));
                                arrayList2.add(c1ZoomImageView);
                                frameLayout9.addView(c1ZoomImageView, new FrameLayout.LayoutParams(-1, -1));
                                try {
                                    Glide.with(AppsActivity.this.getApplicationContext()).load(Uri.parse((String) arrayList.get(i4))).into(new CustomTarget<Drawable>() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.17.1
                                        @Override // com.bumptech.glide.request.target.Target
                                        public /* bridge */ /* synthetic */ void onResourceReady(Object obj, Transition transition) {
                                            onResourceReady((Drawable) obj, (Transition<? super Drawable>) transition);
                                        }

                                        public void onResourceReady(Drawable drawable, Transition<? super Drawable> transition) {
                                            c1ZoomImageView.setImageDrawable(drawable);
                                            C1ZoomImageView c1ZoomImageView2 = c1ZoomImageView;
                                            final C1ZoomImageView c1ZoomImageView3 = c1ZoomImageView;
                                            c1ZoomImageView2.post(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.17.1.1
                                                @Override // java.lang.Runnable
                                                public void run() {
                                                    c1ZoomImageView3.fitCenter();
                                                }
                                            });
                                        }

                                        @Override // com.bumptech.glide.request.target.Target
                                        public void onLoadCleared(Drawable drawable) {
                                        }
                                    });
                                } catch (Exception e) {
                                }
                                i3 = i4 + 1;
                            }
                            final TextView textViewTv10 = c1u.tv("", 12, -1, 1);
                            textViewTv10.setGravity(17);
                            textViewTv10.setPadding(c1u.dp(12.0f), c1u.dp(6.0f), c1u.dp(12.0f), c1u.dp(6.0f));
                            textViewTv10.setBackground(c1u.stroke(-871294937, 18.0f, 1157627903, 1.0f));
                            FrameLayout.LayoutParams layoutParams15 = new FrameLayout.LayoutParams(c1u.dp(86.0f), c1u.dp(38.0f));
                            layoutParams15.gravity = 49;
                            layoutParams15.setMargins(0, c1u.dp(16.0f), 0, 0);
                            frameLayout8.addView(textViewTv10, layoutParams15);
                            FrameLayout frameLayout10 = new FrameLayout(this);
                            frameLayout10.setClickable(true);
                            frameLayout10.setBackground(c1u.stroke(-871294937, 22.0f, 1157627903, 1.0f));
                            frameLayout10.addView(AppsActivity.this.new C1BackView(this, c1u), new FrameLayout.LayoutParams(-1, -1));
                            FrameLayout.LayoutParams layoutParams16 = new FrameLayout.LayoutParams(c1u.dp(44.0f), c1u.dp(44.0f));
                            layoutParams16.gravity = 51;
                            layoutParams16.setMargins(c1u.dp(16.0f), c1u.dp(13.0f), 0, 0);
                            frameLayout8.addView(frameLayout10, layoutParams16);
                            final int iDp3 = iMax + c1u.dp(8.0f);
                            final int[] iArr = {i2};
                            final float[] fArr = {0.0f};
                            final int[] iArr2 = new int[1];
                            final boolean[] zArr = new boolean[1];
                            final C1U c1u2 = c1u;
                            final ArrayList arrayList3 = arrayList;
                            horizontalScrollView2.setOnTouchListener(new View.OnTouchListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.17.2
                                /* JADX WARN: Code duplicated, block: B:39:0x00ff  */
                                @Override // android.view.View.OnTouchListener
                                public boolean onTouch(View view2, MotionEvent motionEvent) {
                                    int i5;
                                    if (iArr[0] >= 0 && iArr[0] < arrayList2.size() && ((C1ZoomImageView) arrayList2.get(iArr[0])).isZoomed()) {
                                        return false;
                                    }
                                    if (motionEvent.getAction() == 0) {
                                        fArr[0] = motionEvent.getX();
                                        iArr2[0] = horizontalScrollView2.getScrollX();
                                        zArr[0] = true;
                                    }
                                    if ((motionEvent.getAction() != 1 && motionEvent.getAction() != 3) || !zArr[0]) {
                                        return false;
                                    }
                                    zArr[0] = false;
                                    float x = motionEvent.getX() - fArr[0];
                                    int iDp4 = c1u2.dp(85.0f);
                                    int i6 = iArr[0];
                                    if (Math.abs(x) < iDp4) {
                                        i5 = i6;
                                    } else if (x < 0.0f && iArr[0] < arrayList3.size() - 1) {
                                        i5 = iArr[0] + 1;
                                    } else if (x <= 0.0f || iArr[0] <= 0) {
                                        i5 = i6;
                                    } else {
                                        i5 = iArr[0] - 1;
                                    }
                                    iArr[0] = i5;
                                    horizontalScrollView2.smoothScrollTo(iDp3 * i5, 0);
                                    textViewTv10.setText(String.valueOf(i5 + 1) + " / " + arrayList3.size());
                                    for (int i7 = 0; i7 < arrayList2.size(); i7++) {
                                        if (i7 != i5 && ((C1ZoomImageView) arrayList2.get(i7)).isZoomed()) {
                                            ((C1ZoomImageView) arrayList2.get(i7)).resetZoom();
                                        }
                                    }
                                    return true;
                                }
                            });
                            frameLayout10.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.17.3
                                @Override // android.view.View.OnClickListener
                                public void onClick(View view2) {
                                    dialog.dismiss();
                                }
                            });
                            dialog.setContentView(frameLayout8);
                            dialog.show();
                            if (dialog.getWindow() != null) {
                                dialog.getWindow().clearFlags(1024);
                                dialog.getWindow().addFlags(Integer.MIN_VALUE);
                                if (Build.VERSION.SDK_INT >= 21) {
                                    dialog.getWindow().setStatusBarColor(-16447732);
                                    dialog.getWindow().setNavigationBarColor(-16447732);
                                }
                            }
                            final int i5 = i2;
                            final ArrayList arrayList4 = arrayList;
                            horizontalScrollView2.post(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.17.4
                                @Override // java.lang.Runnable
                                public void run() {
                                    horizontalScrollView2.scrollTo(i5 * iDp3, 0);
                                    iArr[0] = i5;
                                    textViewTv10.setText(String.valueOf(i5 + 1) + " / " + arrayList4.size());
                                }
                            });
                        }
                    });
                }
            }
            View viewTv2 = c1u.tv("Descrição", 16, -1, 1);
            LinearLayout.LayoutParams layoutParams14 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams14.setMargins(0, c1u.dp(24.0f), 0, c1u.dp(10.0f));
            linearLayout3.addView(viewTv2, layoutParams14);
            TextView textViewTv10 = c1u.tv("", 12, -2959133, 0);
            if (Build.VERSION.SDK_INT >= 24) {
                textViewTv10.setText(Html.fromHtml(strClean2, 0));
            } else {
                textViewTv10.setText(Html.fromHtml(strClean2));
            }
            Linkify.addLinks(textViewTv10, 3);
            textViewTv10.setMovementMethod(LinkMovementMethod.getInstance());
            textViewTv10.setLinkTextColor(-42650);
            textViewTv10.setHighlightColor(872357421);
            textViewTv10.setLineSpacing(0.0f, 1.12f);
            textViewTv10.setPadding(c1u.dp(14.0f), c1u.dp(14.0f), c1u.dp(14.0f), c1u.dp(14.0f));
            textViewTv10.setBackground(c1u.stroke(-1207036636, 18.0f, 2013208109, 1.2f));
            linearLayout3.addView(textViewTv10);
            final C1AppState c1AppState = new C1AppState(strClean9);
            final C1FileState c1FileState = new C1FileState(file2, strSafeFile, sharedPreferences, str, downloadManager, this);
            final boolean[] zArr = new boolean[1];
            final long[] jArr = {-1};
            final Handler handler = new Handler(Looper.getMainLooper());
            final Runnable[] runnableArr = new Runnable[1];
            final Runnable[] runnableArr2 = {new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.18
                @Override // java.lang.Runnable
                public void run() {
                    boolean zInstalled = c1AppState.installed();
                    boolean zExists = c1FileState.exists();
                    if (zInstalled) {
                        linearLayout6.setVisibility(8);
                        linearLayout7.setVisibility(0);
                        textViewTv8.setText("Aplicativo instalado neste aparelho");
                        textViewTv8.setTextColor(-10229883);
                        return;
                    }
                    linearLayout7.setVisibility(8);
                    linearLayout6.setVisibility(0);
                    if (!zArr[0]) {
                        frameLayout4.setEnabled(true);
                        frameLayout4.setAlpha(1.0f);
                        frameLayout4.setBackground(c1u.stroke(-57811, 18.0f, -38283, 1.0f));
                        progressBar.setVisibility(8);
                        if (zExists) {
                            textViewTv5.setText("INSTALAR");
                            frameLayout5.setVisibility(0);
                            textViewTv8.setText("APK já baixado. Não será baixado novamente.");
                            textViewTv8.setTextColor(-6641731);
                            return;
                        }
                        textViewTv5.setText("DOWNLOAD");
                        frameLayout5.setVisibility(8);
                        textViewTv8.setText("Pronto para baixar");
                        textViewTv8.setTextColor(-7760214);
                    }
                }
            }};
            runnableArr[0] = new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.19
                /* JADX WARN: Code duplicated, block: B:51:0x0221  */
                @Override // java.lang.Runnable
                public void run() throws Throwable {
                    Cursor cursorQuery;
                    if (!zArr[0] || jArr[0] <= 0) {
                        return;
                    }
                    DownloadManager.Query query = new DownloadManager.Query();
                    query.setFilterById(jArr[0]);
                    Cursor cursor = null;
                    try {
                        cursorQuery = downloadManager.query(query);
                        if (cursorQuery != null) {
                            try {
                                if (cursorQuery.moveToFirst()) {
                                    int columnIndex = cursorQuery.getColumnIndex(NotificationCompat.CATEGORY_STATUS);
                                    int columnIndex2 = cursorQuery.getColumnIndex("bytes_so_far");
                                    int columnIndex3 = cursorQuery.getColumnIndex("total_size");
                                    int i3 = columnIndex >= 0 ? cursorQuery.getInt(columnIndex) : 0;
                                    long j = columnIndex2 >= 0 ? cursorQuery.getLong(columnIndex2) : 0L;
                                    long j2 = columnIndex3 >= 0 ? cursorQuery.getLong(columnIndex3) : -1L;
                                    if (j2 > 0) {
                                        int iMax = (int) Math.max(0L, Math.min(100L, (100 * j) / j2));
                                        progressBar.setVisibility(0);
                                        progressBar.setIndeterminate(false);
                                        progressBar.setProgress(iMax);
                                        textViewTv5.setText("BAIXANDO  " + iMax + "%");
                                        if (iMax == 25 || iMax == 50 || iMax == 75) {
                                            ViewPropertyAnimator duration = frameLayout4.animate().scaleX(0.985f).scaleY(0.985f).setDuration(80L);
                                            final FrameLayout frameLayout8 = frameLayout4;
                                            duration.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.19.1
                                                @Override // java.lang.Runnable
                                                public void run() {
                                                    frameLayout8.animate().scaleX(1.0f).scaleY(1.0f).setDuration(100L).start();
                                                }
                                            }).start();
                                        }
                                        textViewTv8.setText(String.valueOf(Formatter.formatFileSize(this, j)) + " de " + Formatter.formatFileSize(this, j2));
                                    } else {
                                        progressBar.setVisibility(0);
                                        progressBar.setIndeterminate(true);
                                        textViewTv5.setText("BAIXANDO...");
                                        textViewTv8.setText("Recebendo arquivo...");
                                    }
                                    if (i3 == 8) {
                                        zArr[0] = false;
                                        progressBar.setIndeterminate(false);
                                        progressBar.setProgress(100);
                                        textViewTv5.setText("CONCLUÍDO");
                                        textViewTv8.setText("Download concluído");
                                        textViewTv8.setTextColor(-10229883);
                                        sharedPreferences.edit().putLong(str, jArr[0]).apply();
                                        ViewPropertyAnimator duration2 = frameLayout4.animate().scaleX(0.95f).scaleY(0.95f).alpha(0.82f).setDuration(110L);
                                        final FrameLayout frameLayout9 = frameLayout4;
                                        final C1U c1u2 = c1u;
                                        final ProgressBar progressBar2 = progressBar;
                                        final Runnable[] runnableArr3 = runnableArr2;
                                        final C1AppState c1AppState2 = c1AppState;
                                        final C1FileState c1FileState2 = c1FileState;
                                        duration2.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.19.2
                                            @Override // java.lang.Runnable
                                            public void run() {
                                                frameLayout9.setBackground(c1u2.stroke(-57811, 18.0f, -38283, 1.0f));
                                                ViewPropertyAnimator duration3 = frameLayout9.animate().scaleX(1.035f).scaleY(1.035f).alpha(1.0f).setDuration(135L);
                                                final FrameLayout frameLayout10 = frameLayout9;
                                                final ProgressBar progressBar3 = progressBar2;
                                                final Runnable[] runnableArr4 = runnableArr3;
                                                final C1AppState c1AppState3 = c1AppState2;
                                                final C1FileState c1FileState3 = c1FileState2;
                                                duration3.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.19.2.1
                                                    @Override // java.lang.Runnable
                                                    public void run() {
                                                        ViewPropertyAnimator duration4 = frameLayout10.animate().scaleX(1.0f).scaleY(1.0f).setDuration(120L);
                                                        final ProgressBar progressBar4 = progressBar3;
                                                        final Runnable[] runnableArr5 = runnableArr4;
                                                        final C1AppState c1AppState4 = c1AppState3;
                                                        final C1FileState c1FileState4 = c1FileState3;
                                                        duration4.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.19.2.1.1
                                                            @Override // java.lang.Runnable
                                                            public void run() {
                                                                progressBar4.setVisibility(8);
                                                                runnableArr5[0].run();
                                                                Handler handler2 = new Handler(Looper.getMainLooper());
                                                                final C1AppState c1AppState5 = c1AppState4;
                                                                final C1FileState c1FileState5 = c1FileState4;
                                                                handler2.postDelayed(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.19.2.1.1.1
                                                                    @Override // java.lang.Runnable
                                                                    public void run() {
                                                                        if (!c1AppState5.installed() && c1FileState5.exists()) {
                                                                            c1FileState5.openInstaller();
                                                                        }
                                                                    }
                                                                }, 250L);
                                                            }
                                                        }).start();
                                                    }
                                                }).start();
                                            }
                                        }).start();
                                        if (cursorQuery != null) {
                                            cursorQuery.close();
                                            return;
                                        }
                                        return;
                                    }
                                    if (i3 == 16) {
                                        zArr[0] = false;
                                        progressBar.setVisibility(8);
                                        frameLayout4.setEnabled(true);
                                        frameLayout4.setAlpha(1.0f);
                                        frameLayout4.setBackground(c1u.stroke(-57811, 18.0f, -38283, 1.0f));
                                        textViewTv5.setText("TENTAR NOVAMENTE");
                                        textViewTv8.setText("Falha no download. Verifique o link.");
                                        textViewTv8.setTextColor(-34172);
                                        if (cursorQuery != null) {
                                            cursorQuery.close();
                                            return;
                                        }
                                        return;
                                    }
                                }
                            } catch (Exception e) {
                                cursor = cursorQuery;
                                try {
                                    zArr[0] = false;
                                    progressBar.setVisibility(8);
                                    frameLayout4.setEnabled(true);
                                    frameLayout4.setAlpha(1.0f);
                                    textViewTv5.setText("TENTAR NOVAMENTE");
                                    textViewTv8.setText("Erro ao acompanhar o download.");
                                    if (cursor != null) {
                                        cursor.close();
                                        return;
                                    }
                                    return;
                                } catch (Throwable th) {
                                    th = th;
                                    cursorQuery = cursor;
                                    if (cursorQuery != null) {
                                        cursorQuery.close();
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
                        if (cursorQuery != null) {
                            cursorQuery.close();
                        }
                        handler.postDelayed(runnableArr[0], 400L);
                    } catch (Exception e2) {
                    } catch (Throwable th3) {
                        th = th3;
                        cursorQuery = null;
                    }
                }
            };
            frameLayout4.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.20
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    if (!zArr[0]) {
                        if (c1FileState.exists()) {
                            c1FileState.openInstaller();
                            return;
                        }
                        if (strOptString2 == null || strOptString2.trim().equals("")) {
                            Toast.makeText(AppsActivity.this.getApplicationContext(), "Arquivo indisponível para download.", 1).show();
                            return;
                        }
                        if (Build.VERSION.SDK_INT <= 28 && ContextCompat.checkSelfPermission(this, "android.permission.WRITE_EXTERNAL_STORAGE") != 0) {
                            ActivityCompat.requestPermissions(this, new String[]{"android.permission.WRITE_EXTERNAL_STORAGE"}, 7001);
                            return;
                        }
                        try {
                            DownloadManager.Request request = new DownloadManager.Request(Uri.parse(strOptString2));
                            request.setTitle(strClean);
                            request.setDescription("Baixando " + strSafeFile);
                            request.setAllowedOverMetered(true);
                            request.setAllowedOverRoaming(true);
                            request.setNotificationVisibility(1);
                            request.setMimeType("application/vnd.android.package-archive");
                            request.setDestinationInExternalPublicDir(Environment.DIRECTORY_DOWNLOADS, "Jato Downloads/" + strSafeFile);
                            jArr[0] = downloadManager.enqueue(request);
                            zArr[0] = true;
                            frameLayout4.setEnabled(false);
                            frameLayout4.setAlpha(1.0f);
                            frameLayout4.setBackground(c1u.stroke(-15327700, 18.0f, -44192, 1.4f));
                            frameLayout5.setVisibility(8);
                            progressBar.setVisibility(0);
                            progressBar.setIndeterminate(true);
                            textViewTv5.setText("PREPARANDO...");
                            textViewTv8.setText("Iniciando download");
                            textViewTv8.setTextColor(-6641731);
                            ViewPropertyAnimator duration = frameLayout4.animate().scaleX(0.985f).scaleY(0.985f).setDuration(100L);
                            final FrameLayout frameLayout8 = frameLayout4;
                            duration.withEndAction(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.20.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    frameLayout8.animate().scaleX(1.0f).scaleY(1.0f).setDuration(120L).start();
                                }
                            }).start();
                            handler.post(runnableArr[0]);
                        } catch (Exception e) {
                            zArr[0] = false;
                            frameLayout4.setEnabled(true);
                            frameLayout4.setAlpha(1.0f);
                            frameLayout4.setBackground(c1u.stroke(-57811, 18.0f, -38283, 1.0f));
                            progressBar.setVisibility(8);
                            textViewTv5.setText("TENTAR NOVAMENTE");
                            textViewTv8.setText("Não foi possível iniciar o download.");
                        }
                    }
                }
            });
            frameLayout5.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.21
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    if (!c1FileState.exists()) {
                        runnableArr2[0].run();
                        return;
                    }
                    final Dialog dialog = new Dialog(this);
                    dialog.requestWindowFeature(1);
                    LinearLayout linearLayout11 = new LinearLayout(this);
                    linearLayout11.setOrientation(1);
                    linearLayout11.setPadding(c1u.dp(18.0f), c1u.dp(18.0f), c1u.dp(18.0f), c1u.dp(16.0f));
                    linearLayout11.setBackground(c1u.stroke(-15656921, 20.0f, 2013208109, 1.0f));
                    linearLayout11.addView(c1u.tv("Excluir arquivo baixado?", 17, -1, 1));
                    View viewTv3 = c1u.tv("O arquivo " + strSafeFile + " será removido da pasta Jato Downloads. O aplicativo instalado não será desinstalado.", 11, -4800303, 0);
                    LinearLayout.LayoutParams layoutParams15 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams15.setMargins(0, c1u.dp(8.0f), 0, c1u.dp(16.0f));
                    linearLayout11.addView(viewTv3, layoutParams15);
                    LinearLayout linearLayout12 = new LinearLayout(this);
                    linearLayout12.setOrientation(0);
                    linearLayout11.addView(linearLayout12);
                    TextView textViewTv11 = c1u.tv("CANCELAR", 12, -1, 1);
                    textViewTv11.setGravity(17);
                    textViewTv11.setBackground(c1u.stroke(-14669254, 14.0f, 860246888, 1.0f));
                    linearLayout12.addView(textViewTv11, new LinearLayout.LayoutParams(0, c1u.dp(48.0f), 1.0f));
                    TextView textViewTv12 = c1u.tv("EXCLUIR", 12, -1, 1);
                    textViewTv12.setGravity(17);
                    textViewTv12.setBackground(c1u.stroke(-57811, 14.0f, -38283, 1.0f));
                    LinearLayout.LayoutParams layoutParams16 = new LinearLayout.LayoutParams(0, c1u.dp(48.0f), 1.0f);
                    layoutParams16.setMargins(c1u.dp(8.0f), 0, 0, 0);
                    linearLayout12.addView(textViewTv12, layoutParams16);
                    textViewTv11.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.21.1
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view2) {
                            dialog.dismiss();
                        }
                    });
                    final C1FileState c1FileState2 = c1FileState;
                    final Runnable[] runnableArr3 = runnableArr2;
                    textViewTv12.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.21.2
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view2) throws Throwable {
                            boolean zDelete = c1FileState2.delete();
                            dialog.dismiss();
                            if (zDelete) {
                                Toast.makeText(AppsActivity.this.getApplicationContext(), "Arquivo excluído.", 0).show();
                                runnableArr3[0].run();
                            } else {
                                Toast.makeText(AppsActivity.this.getApplicationContext(), "Não foi possível excluir o arquivo.", 1).show();
                            }
                        }
                    });
                    dialog.setContentView(linearLayout11);
                    dialog.show();
                    if (dialog.getWindow() != null) {
                        dialog.getWindow().setBackgroundDrawable(new ColorDrawable(0));
                        dialog.getWindow().setLayout((int) (AppsActivity.this.getResources().getDisplayMetrics().widthPixels * 0.9f), -2);
                    }
                }
            });
            textViewTv7.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.22
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    c1AppState.openApp();
                }
            });
            textViewTv6.setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.23
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    c1AppState.uninstallApp();
                }
            });
            final Handler handler2 = new Handler(Looper.getMainLooper());
            final Runnable[] runnableArr3 = new Runnable[1];
            runnableArr3[0] = new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.24
                @Override // java.lang.Runnable
                public void run() {
                    if (!this.isFinishing()) {
                        if (Build.VERSION.SDK_INT < 17 || !this.isDestroyed()) {
                            runnableArr2[0].run();
                            handler2.postDelayed(runnableArr3[0], 500L);
                        }
                    }
                }
            };
            setContentView(frameLayout);
            runnableArr2[0].run();
            handler2.post(runnableArr3[0]);
        } catch (Exception e) {
            Toast.makeText(this, "Produto inválido.", 1).show();
            finish();
        }
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AppsActivity$1U, reason: invalid class name */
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

        void img(String str, ImageView imageView) {
            if (str != null) {
                try {
                    if (!str.trim().equals("") && !str.equals("null")) {
                        Glide.with(AppsActivity.this.getApplicationContext()).load(Uri.parse(str)).into(imageView);
                    }
                } catch (Exception e) {
                }
            }
        }

        String clean(String str, String str2) {
            return (str == null || str.trim().equals("") || str.equals("null")) ? str2 : str;
        }

        String safeFile(String str) {
            String strTrim = clean(str, "arquivo.apk").replaceAll("[\\\\/:*?\"<>|]", "_").trim();
            if (strTrim.equals("")) {
                return "arquivo.apk";
            }
            return strTrim;
        }
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AppsActivity$1BackView, reason: invalid class name */
    class C1BackView extends View {
        Paint p;
        private final /* synthetic */ C1U val$u;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C1BackView(Context context, C1U c1u) {
            super(context);
            this.val$u = c1u;
            this.p = new Paint(1);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            this.p.setColor(-1);
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(this.val$u.dp(2.2f));
            this.p.setStrokeCap(Paint.Cap.ROUND);
            this.p.setStrokeJoin(Paint.Join.ROUND);
            Path path = new Path();
            path.moveTo(getWidth() * 0.62f, getHeight() * 0.24f);
            path.lineTo(getWidth() * 0.36f, getHeight() * 0.5f);
            path.lineTo(getWidth() * 0.62f, getHeight() * 0.76f);
            canvas.drawPath(path, this.p);
        }
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AppsActivity$1InfoView, reason: invalid class name */
    class C1InfoView extends View {
        Paint p;
        int type;
        private final /* synthetic */ C1U val$u;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C1InfoView(Context context, int i, C1U c1u) {
            super(context);
            this.val$u = c1u;
            this.p = new Paint(1);
            this.type = i;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            float width = getWidth();
            float height = getHeight();
            this.p.setColor(-44448);
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(this.val$u.dp(1.7f));
            this.p.setStrokeCap(Paint.Cap.ROUND);
            this.p.setStrokeJoin(Paint.Join.ROUND);
            if (this.type == 1) {
                canvas.drawRoundRect(new RectF(width * 0.18f, 0.23f * height, 0.82f * width, 0.8f * height), this.val$u.dp(3.0f), this.val$u.dp(3.0f), this.p);
                canvas.drawLine(width * 0.18f, height * 0.4f, width * 0.82f, height * 0.4f, this.p);
                canvas.drawLine(width * 0.34f, height * 0.16f, width * 0.34f, height * 0.3f, this.p);
                canvas.drawLine(width * 0.66f, height * 0.16f, width * 0.66f, height * 0.3f, this.p);
                return;
            }
            if (this.type == 2) {
                canvas.drawCircle(width * 0.5f, height * 0.5f, width * 0.3f, this.p);
                canvas.drawLine(width * 0.5f, height * 0.45f, width * 0.5f, height * 0.66f, this.p);
                this.p.setStyle(Paint.Style.FILL);
                canvas.drawCircle(width * 0.5f, 0.32f * height, this.val$u.dp(1.5f), this.p);
                return;
            }
            canvas.drawCircle(width * 0.5f, 0.35f * height, 0.15f * width, this.p);
            canvas.drawArc(new RectF(0.25f * width, 0.53f * height, 0.75f * width, 0.86f * height), 200.0f, 140.0f, false, this.p);
        }
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AppsActivity$1ZoomImageView, reason: invalid class name */
    class C1ZoomImageView extends AppCompatImageView {
        boolean draggingImage;
        float lastX;
        float lastY;
        Matrix matrix;
        float maxScale;
        float minScale;
        Matrix savedMatrix;
        float scale;
        ScaleGestureDetector scaleDetector;

        C1ZoomImageView(Context context) {
            super(context);
            this.matrix = new Matrix();
            this.savedMatrix = new Matrix();
            this.scale = 1.0f;
            this.minScale = 1.0f;
            this.maxScale = 4.0f;
            this.lastX = 0.0f;
            this.lastY = 0.0f;
            this.draggingImage = false;
            setScaleType(ImageView.ScaleType.MATRIX);
            this.scaleDetector = new ScaleGestureDetector(context, new ScaleGestureDetector.SimpleOnScaleGestureListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.1ZoomImageView.1
                @Override // android.view.ScaleGestureDetector.SimpleOnScaleGestureListener, android.view.ScaleGestureDetector.OnScaleGestureListener
                public boolean onScale(ScaleGestureDetector scaleGestureDetector) {
                    float scaleFactor = scaleGestureDetector.getScaleFactor();
                    float f = C1ZoomImageView.this.scale * scaleFactor;
                    if (f < C1ZoomImageView.this.minScale) {
                        scaleFactor = C1ZoomImageView.this.minScale / C1ZoomImageView.this.scale;
                    }
                    if (f > C1ZoomImageView.this.maxScale) {
                        scaleFactor = C1ZoomImageView.this.maxScale / C1ZoomImageView.this.scale;
                    }
                    C1ZoomImageView.this.scale *= scaleFactor;
                    C1ZoomImageView.this.matrix.postScale(scaleFactor, scaleFactor, scaleGestureDetector.getFocusX(), scaleGestureDetector.getFocusY());
                    C1ZoomImageView.this.setImageMatrix(C1ZoomImageView.this.matrix);
                    return true;
                }

                @Override // android.view.ScaleGestureDetector.SimpleOnScaleGestureListener, android.view.ScaleGestureDetector.OnScaleGestureListener
                public boolean onScaleBegin(ScaleGestureDetector scaleGestureDetector) {
                    C1ZoomImageView.this.draggingImage = true;
                    return true;
                }

                @Override // android.view.ScaleGestureDetector.SimpleOnScaleGestureListener, android.view.ScaleGestureDetector.OnScaleGestureListener
                public void onScaleEnd(ScaleGestureDetector scaleGestureDetector) {
                    if (C1ZoomImageView.this.scale < 1.03f) {
                        C1ZoomImageView.this.resetZoom();
                    }
                }
            });
            setOnTouchListener(new View.OnTouchListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.1ZoomImageView.2
                @Override // android.view.View.OnTouchListener
                public boolean onTouch(View view, MotionEvent motionEvent) {
                    C1ZoomImageView.this.scaleDetector.onTouchEvent(motionEvent);
                    if (motionEvent.getPointerCount() > 1) {
                        C1ZoomImageView.this.getParent().requestDisallowInterceptTouchEvent(true);
                        C1ZoomImageView.this.draggingImage = true;
                        return true;
                    }
                    if (C1ZoomImageView.this.scale > 1.01f) {
                        C1ZoomImageView.this.getParent().requestDisallowInterceptTouchEvent(true);
                        if (motionEvent.getAction() == 0) {
                            C1ZoomImageView.this.lastX = motionEvent.getX();
                            C1ZoomImageView.this.lastY = motionEvent.getY();
                            C1ZoomImageView.this.draggingImage = true;
                            return true;
                        }
                        if (motionEvent.getAction() == 2) {
                            C1ZoomImageView.this.matrix.postTranslate(motionEvent.getX() - C1ZoomImageView.this.lastX, motionEvent.getY() - C1ZoomImageView.this.lastY);
                            C1ZoomImageView.this.setImageMatrix(C1ZoomImageView.this.matrix);
                            C1ZoomImageView.this.lastX = motionEvent.getX();
                            C1ZoomImageView.this.lastY = motionEvent.getY();
                            return true;
                        }
                        if (motionEvent.getAction() == 1 || motionEvent.getAction() == 3) {
                            C1ZoomImageView.this.draggingImage = false;
                            return true;
                        }
                    } else {
                        C1ZoomImageView.this.getParent().requestDisallowInterceptTouchEvent(false);
                    }
                    return false;
                }
            });
        }

        @Override // android.view.View
        protected void onSizeChanged(int i, int i2, int i3, int i4) {
            super.onSizeChanged(i, i2, i3, i4);
            post(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.1ZoomImageView.3
                @Override // java.lang.Runnable
                public void run() {
                    C1ZoomImageView.this.fitCenter();
                }
            });
        }

        void fitCenter() {
            Drawable drawable = getDrawable();
            if (drawable != null && getWidth() > 0 && getHeight() > 0) {
                float intrinsicWidth = drawable.getIntrinsicWidth();
                float intrinsicHeight = drawable.getIntrinsicHeight();
                if (intrinsicWidth > 0.0f && intrinsicHeight > 0.0f) {
                    float fMin = Math.min(getWidth() / intrinsicWidth, getHeight() / intrinsicHeight);
                    float width = (getWidth() - (intrinsicWidth * fMin)) / 2.0f;
                    float height = (getHeight() - (intrinsicHeight * fMin)) / 2.0f;
                    this.matrix.reset();
                    this.matrix.postScale(fMin, fMin);
                    this.matrix.postTranslate(width, height);
                    setImageMatrix(this.matrix);
                    this.scale = 1.0f;
                }
            }
        }

        void resetZoom() {
            this.scale = 1.0f;
            this.draggingImage = false;
            fitCenter();
        }

        boolean isZoomed() {
            return this.scale > 1.01f;
        }
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AppsActivity$1AppState, reason: invalid class name */
    class C1AppState {
        private final /* synthetic */ String val$packageName;

        C1AppState(String str) {
            this.val$packageName = str;
        }

        boolean installed() {
            if (this.val$packageName == null || this.val$packageName.trim().equals("")) {
                return false;
            }
            try {
                return AppsActivity.this.getPackageManager().getApplicationInfo(this.val$packageName, 0) != null;
            } catch (PackageManager.NameNotFoundException e) {
                return false;
            } catch (Exception e2) {
                return false;
            }
        }

        void openApp() {
            try {
                Intent launchIntentForPackage = AppsActivity.this.getPackageManager().getLaunchIntentForPackage(this.val$packageName);
                if (launchIntentForPackage == null) {
                    Toast.makeText(AppsActivity.this.getApplicationContext(), "Não foi possível abrir este aplicativo.", 1).show();
                } else {
                    launchIntentForPackage.addFlags(268435456);
                    AppsActivity.this.startActivity(launchIntentForPackage);
                }
            } catch (Exception e) {
                Toast.makeText(AppsActivity.this.getApplicationContext(), "Não foi possível abrir este aplicativo.", 1).show();
            }
        }

        void uninstallApp() {
            if (this.val$packageName != null && !this.val$packageName.trim().equals("")) {
                try {
                    AppsActivity.this.startActivity(new Intent("android.intent.action.DELETE", Uri.parse("package:" + this.val$packageName)));
                } catch (Exception e) {
                    Toast.makeText(AppsActivity.this.getApplicationContext(), "Não foi possível abrir a desinstalação.", 1).show();
                }
            }
        }
    }

    /* JADX INFO: renamed from: com.jatodoshackers.returnsffh4v151.AppsActivity$1FileState, reason: invalid class name */
    class C1FileState {
        private final /* synthetic */ Activity val$act;
        private final /* synthetic */ File val$apkFile;
        private final /* synthetic */ DownloadManager val$dm;
        private final /* synthetic */ String val$downloadIdKey;
        private final /* synthetic */ String val$fileName;
        private final /* synthetic */ SharedPreferences val$prefs;

        C1FileState(File file, String str, SharedPreferences sharedPreferences, String str2, DownloadManager downloadManager, Activity activity) {
            this.val$apkFile = file;
            this.val$fileName = str;
            this.val$prefs = sharedPreferences;
            this.val$downloadIdKey = str2;
            this.val$dm = downloadManager;
            this.val$act = activity;
        }

        boolean exists() {
            try {
                return this.val$apkFile.exists() && this.val$apkFile.isFile() && this.val$apkFile.length() > 0;
            } catch (Exception e) {
                return false;
            }
        }

        /* JADX WARN: Code duplicated, block: B:38:0x0096  */
        /* JADX WARN: Code duplicated, block: B:39:0x0098  */
        boolean delete() throws Throwable {
            boolean zDelete;
            boolean z;
            Cursor cursor;
            int columnIndex;
            Cursor cursor2 = null;
            try {
                zDelete = this.val$apkFile.exists() ? this.val$apkFile.delete() : false;
            } catch (Exception e) {
            }
            if (zDelete || Build.VERSION.SDK_INT < 29) {
                z = zDelete;
            } else {
                try {
                    Uri uri = MediaStore.Downloads.EXTERNAL_CONTENT_URI;
                    Cursor cursorQuery = AppsActivity.this.getContentResolver().query(uri, new String[]{"_id"}, "_display_name=? AND relative_path=?", new String[]{this.val$fileName, "Download/Jato Downloads/"}, null);
                    if (cursorQuery != null) {
                        try {
                            if (!cursorQuery.moveToFirst() || (columnIndex = cursorQuery.getColumnIndex("_id")) < 0) {
                                z = zDelete;
                            } else {
                                z = AppsActivity.this.getContentResolver().delete(ContentUris.withAppendedId(uri, cursorQuery.getLong(columnIndex)), null, null) > 0;
                            }
                        } catch (Exception e2) {
                            cursor = cursorQuery;
                            if (cursor != null) {
                                cursor.close();
                                z = zDelete;
                            } else {
                                z = zDelete;
                            }
                        } catch (Throwable th) {
                            th = th;
                            cursor2 = cursorQuery;
                            if (cursor2 != null) {
                                cursor2.close();
                            }
                            throw th;
                        }
                    } else {
                        z = zDelete;
                    }
                    if (cursorQuery != null) {
                        cursorQuery.close();
                    }
                } catch (Exception e3) {
                    cursor = null;
                } catch (Throwable th2) {
                    th = th2;
                }
            }
            if (z) {
                this.val$prefs.edit().remove(this.val$downloadIdKey).apply();
            }
            return z;
        }

        void openInstaller() {
            Uri uriFromFile;
            if (exists()) {
                long j = this.val$prefs.getLong(this.val$downloadIdKey, -1L);
                if (j > 0) {
                    try {
                        Uri uriForDownloadedFile = this.val$dm.getUriForDownloadedFile(j);
                        if (uriForDownloadedFile != null) {
                            Intent intent = new Intent("android.intent.action.VIEW");
                            intent.setDataAndType(uriForDownloadedFile, "application/vnd.android.package-archive");
                            intent.addFlags(1);
                            intent.addFlags(268435456);
                            AppsActivity.this.startActivity(intent);
                            return;
                        }
                    } catch (Exception e) {
                    }
                }
                try {
                    if (Build.VERSION.SDK_INT >= 24) {
                        uriFromFile = FileProvider.getUriForFile(this.val$act, String.valueOf(AppsActivity.this.getPackageName()) + ".provider", this.val$apkFile);
                    } else {
                        uriFromFile = Uri.fromFile(this.val$apkFile);
                    }
                    Intent intent2 = new Intent("android.intent.action.VIEW");
                    intent2.setDataAndType(uriFromFile, "application/vnd.android.package-archive");
                    intent2.addFlags(1);
                    intent2.addFlags(268435456);
                    AppsActivity.this.startActivity(intent2);
                } catch (Exception e2) {
                    Toast.makeText(AppsActivity.this.getApplicationContext(), "O APK já está baixado, mas não foi possível abrir o instalador. Verifique o FileProvider.", 1).show();
                }
            }
        }
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onResume() {
        super.onResume();
    }

    public void _removeScollBar(View view) {
        view.setVerticalScrollBarEnabled(false);
        view.setHorizontalScrollBarEnabled(false);
    }

    /* JADX INFO: renamed from: _, reason: not valid java name */
    public void m286_() {
    }

    public String _SizeFormat(double d) {
        if (d < 1000.0d) {
            return String.valueOf((long) d) + " B  (" + ((long) d) + ")";
        }
        if (d < 1000000.0d) {
            return String.valueOf(new DecimalFormat("0.00").format(d / 1000.0d)) + " KB  (" + ((long) d) + " B)";
        }
        if (d < 1.0E9d) {
            return String.valueOf(new DecimalFormat("0.00").format(d / 1000000.0d)) + " MB  (" + ((long) d) + " B)";
        }
        return String.valueOf(new DecimalFormat("0.00").format(d / 1.0E9d)) + " GB  (" + ((long) d) + " B)";
    }

    public void _Library() {
    }

    public static class Core {
        private static Core instance = null;
        private final ExecutorSupplier executorSupplier = new DefaultExecutorSupplier();

        private Core() {
        }

        public static Core getInstance() {
            if (instance == null) {
                synchronized (Core.class) {
                    if (instance == null) {
                        instance = new Core();
                    }
                }
            }
            return instance;
        }

        public ExecutorSupplier getExecutorSupplier() {
            return this.executorSupplier;
        }

        public static void shutDown() {
            if (instance != null) {
                instance = null;
            }
        }
    }

    public static class DefaultExecutorSupplier implements ExecutorSupplier {
        private static final int DEFAULT_MAX_NUM_THREADS = (Runtime.getRuntime().availableProcessors() * 2) + 1;
        private final DownloadExecutor networkExecutor = new DownloadExecutor(DEFAULT_MAX_NUM_THREADS, new PriorityThreadFactory(10));
        private final Executor backgroundExecutor = Executors.newSingleThreadExecutor();
        private final Executor mainThreadExecutor = new MainThreadExecutor();

        DefaultExecutorSupplier() {
        }

        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.ExecutorSupplier
        public DownloadExecutor forDownloadTasks() {
            return this.networkExecutor;
        }

        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.ExecutorSupplier
        public Executor forBackgroundTasks() {
            return this.backgroundExecutor;
        }

        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.ExecutorSupplier
        public Executor forMainThreadTasks() {
            return this.mainThreadExecutor;
        }
    }

    public static class DownloadExecutor extends ThreadPoolExecutor {
        DownloadExecutor(int i, ThreadFactory threadFactory) {
            super(i, i, 0L, TimeUnit.MILLISECONDS, new PriorityBlockingQueue(), threadFactory);
        }

        @Override // java.util.concurrent.AbstractExecutorService, java.util.concurrent.ExecutorService
        public Future<?> submit(Runnable runnable) {
            DownloadFutureTask downloadFutureTask = new DownloadFutureTask((DownloadRunnable) runnable);
            execute(downloadFutureTask);
            return downloadFutureTask;
        }
    }

    public static class DownloadFutureTask extends FutureTask<DownloadRunnable> implements Comparable<DownloadFutureTask> {
        private final DownloadRunnable runnable;

        DownloadFutureTask(DownloadRunnable downloadRunnable) {
            super(downloadRunnable, null);
            this.runnable = downloadRunnable;
        }

        @Override // java.lang.Comparable
        public int compareTo(DownloadFutureTask downloadFutureTask) {
            Priority priority = this.runnable.priority;
            Priority priority2 = downloadFutureTask.runnable.priority;
            return priority == priority2 ? this.runnable.sequence - downloadFutureTask.runnable.sequence : priority2.ordinal() - priority.ordinal();
        }
    }

    public static class MainThreadExecutor implements Executor {
        private final Handler handler = new Handler(Looper.getMainLooper());

        @Override // java.util.concurrent.Executor
        public void execute(Runnable runnable) {
            this.handler.post(runnable);
        }
    }

    public static class PriorityThreadFactory implements ThreadFactory {
        private final int mThreadPriority;

        PriorityThreadFactory(int i) {
            this.mThreadPriority = i;
        }

        @Override // java.util.concurrent.ThreadFactory
        public Thread newThread(final Runnable runnable) {
            return new Thread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.PriorityThreadFactory.1
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        Process.setThreadPriority(PriorityThreadFactory.this.mThreadPriority);
                    } catch (Throwable th) {
                    }
                    runnable.run();
                }
            });
        }
    }

    public static class AppDbHelper implements DbHelper {
        public static final String TABLE_NAME = "prdownloader";
        private final SQLiteDatabase db;

        public AppDbHelper(Context context) {
            this.db = new DatabaseOpenHelper(context).getWritableDatabase();
        }

        /* JADX WARN: Code duplicated, block: B:28:0x00a3  */
        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.DbHelper
        public DownloadModel find(int i) throws Throwable {
            Cursor cursorRawQuery;
            DownloadModel downloadModel;
            try {
                cursorRawQuery = this.db.rawQuery("SELECT * FROM prdownloader WHERE id = " + i, null);
                if (cursorRawQuery != null) {
                    try {
                        try {
                            if (cursorRawQuery.moveToFirst()) {
                                downloadModel = new DownloadModel();
                                try {
                                    downloadModel.setId(i);
                                    downloadModel.setUrl(cursorRawQuery.getString(cursorRawQuery.getColumnIndex(ImagesContract.URL)));
                                    downloadModel.setETag(cursorRawQuery.getString(cursorRawQuery.getColumnIndex(Headers.ETAG)));
                                    downloadModel.setDirPath(cursorRawQuery.getString(cursorRawQuery.getColumnIndex("dir_path")));
                                    downloadModel.setFileName(cursorRawQuery.getString(cursorRawQuery.getColumnIndex("file_name")));
                                    downloadModel.setTotalBytes(cursorRawQuery.getLong(cursorRawQuery.getColumnIndex("total_bytes")));
                                    downloadModel.setDownloadedBytes(cursorRawQuery.getLong(cursorRawQuery.getColumnIndex("downloaded_bytes")));
                                    downloadModel.setLastModifiedAt(cursorRawQuery.getLong(cursorRawQuery.getColumnIndex("last_modified_at")));
                                } catch (Exception e) {
                                    e = e;
                                    e.printStackTrace();
                                    if (cursorRawQuery != null) {
                                        cursorRawQuery.close();
                                    }
                                }
                            } else {
                                downloadModel = null;
                            }
                        } catch (Exception e2) {
                            e = e2;
                            downloadModel = null;
                        }
                    } catch (Throwable th) {
                        th = th;
                        if (cursorRawQuery != null) {
                            cursorRawQuery.close();
                        }
                        throw th;
                    }
                } else {
                    downloadModel = null;
                }
                if (cursorRawQuery != null) {
                    cursorRawQuery.close();
                }
            } catch (Exception e3) {
                e = e3;
                downloadModel = null;
                cursorRawQuery = null;
            } catch (Throwable th2) {
                th = th2;
                cursorRawQuery = null;
            }
            return downloadModel;
        }

        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.DbHelper
        public void insert(DownloadModel downloadModel) {
            try {
                ContentValues contentValues = new ContentValues();
                contentValues.put("id", Integer.valueOf(downloadModel.getId()));
                contentValues.put(ImagesContract.URL, downloadModel.getUrl());
                contentValues.put(Headers.ETAG, downloadModel.getETag());
                contentValues.put("dir_path", downloadModel.getDirPath());
                contentValues.put("file_name", downloadModel.getFileName());
                contentValues.put("total_bytes", Long.valueOf(downloadModel.getTotalBytes()));
                contentValues.put("downloaded_bytes", Long.valueOf(downloadModel.getDownloadedBytes()));
                contentValues.put("last_modified_at", Long.valueOf(downloadModel.getLastModifiedAt()));
                this.db.insert(TABLE_NAME, null, contentValues);
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.DbHelper
        public void update(DownloadModel downloadModel) {
            try {
                ContentValues contentValues = new ContentValues();
                contentValues.put(ImagesContract.URL, downloadModel.getUrl());
                contentValues.put(Headers.ETAG, downloadModel.getETag());
                contentValues.put("dir_path", downloadModel.getDirPath());
                contentValues.put("file_name", downloadModel.getFileName());
                contentValues.put("total_bytes", Long.valueOf(downloadModel.getTotalBytes()));
                contentValues.put("downloaded_bytes", Long.valueOf(downloadModel.getDownloadedBytes()));
                contentValues.put("last_modified_at", Long.valueOf(downloadModel.getLastModifiedAt()));
                this.db.update(TABLE_NAME, contentValues, "id = ? ", new String[]{String.valueOf(downloadModel.getId())});
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.DbHelper
        public void updateProgress(int i, long j, long j2) {
            try {
                ContentValues contentValues = new ContentValues();
                contentValues.put("downloaded_bytes", Long.valueOf(j));
                contentValues.put("last_modified_at", Long.valueOf(j2));
                this.db.update(TABLE_NAME, contentValues, "id = ? ", new String[]{String.valueOf(i)});
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.DbHelper
        public void remove(int i) {
            try {
                this.db.execSQL("DELETE FROM prdownloader WHERE id = " + i);
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.DbHelper
        public List<DownloadModel> getUnwantedModels(int i) {
            Cursor cursorRawQuery = null;
            ArrayList arrayList = new ArrayList();
            try {
                try {
                    cursorRawQuery = this.db.rawQuery("SELECT * FROM prdownloader WHERE last_modified_at <= " + (System.currentTimeMillis() - (((long) (((i * 24) * 60) * 60)) * 1000)), null);
                    if (cursorRawQuery != null && cursorRawQuery.moveToFirst()) {
                        do {
                            DownloadModel downloadModel = new DownloadModel();
                            downloadModel.setId(cursorRawQuery.getInt(cursorRawQuery.getColumnIndex("id")));
                            downloadModel.setUrl(cursorRawQuery.getString(cursorRawQuery.getColumnIndex(ImagesContract.URL)));
                            downloadModel.setETag(cursorRawQuery.getString(cursorRawQuery.getColumnIndex(Headers.ETAG)));
                            downloadModel.setDirPath(cursorRawQuery.getString(cursorRawQuery.getColumnIndex("dir_path")));
                            downloadModel.setFileName(cursorRawQuery.getString(cursorRawQuery.getColumnIndex("file_name")));
                            downloadModel.setTotalBytes(cursorRawQuery.getLong(cursorRawQuery.getColumnIndex("total_bytes")));
                            downloadModel.setDownloadedBytes(cursorRawQuery.getLong(cursorRawQuery.getColumnIndex("downloaded_bytes")));
                            downloadModel.setLastModifiedAt(cursorRawQuery.getLong(cursorRawQuery.getColumnIndex("last_modified_at")));
                            arrayList.add(downloadModel);
                        } while (cursorRawQuery.moveToNext());
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
                return arrayList;
            } finally {
                if (cursorRawQuery != null) {
                    cursorRawQuery.close();
                }
            }
        }

        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.DbHelper
        public void clear() {
            try {
                this.db.delete(TABLE_NAME, null, null);
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    public static class DatabaseOpenHelper extends SQLiteOpenHelper {
        private static final String DATABASE_NAME = "prdownloader.db";
        private static final int DATABASE_VERSION = 1;

        DatabaseOpenHelper(Context context) {
            super(context, DATABASE_NAME, (SQLiteDatabase.CursorFactory) null, 1);
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onCreate(SQLiteDatabase sQLiteDatabase) {
            sQLiteDatabase.execSQL("CREATE TABLE IF NOT EXISTS prdownloader( id INTEGER PRIMARY KEY, url VARCHAR, etag VARCHAR, dir_path VARCHAR, file_name VARCHAR, total_bytes INTEGER, downloaded_bytes INTEGER, last_modified_at INTEGER )");
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onUpgrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
        }
    }

    public static class DownloadModel {
        static final String DIR_PATH = "dir_path";
        static final String DOWNLOADED_BYTES = "downloaded_bytes";
        static final String ETAG = "etag";
        static final String FILE_NAME = "file_name";
        static final String ID = "id";
        static final String LAST_MODIFIED_AT = "last_modified_at";
        static final String TOTAL_BYTES = "total_bytes";
        static final String URL = "url";
        private String dirPath;
        private long downloadedBytes;
        private String eTag;
        private String fileName;
        private int id;
        private long lastModifiedAt;
        private long totalBytes;
        private String url;

        public int getId() {
            return this.id;
        }

        public void setId(int i) {
            this.id = i;
        }

        public String getUrl() {
            return this.url;
        }

        public void setUrl(String str) {
            this.url = str;
        }

        public String getETag() {
            return this.eTag;
        }

        public void setETag(String str) {
            this.eTag = str;
        }

        public String getDirPath() {
            return this.dirPath;
        }

        public void setDirPath(String str) {
            this.dirPath = str;
        }

        public String getFileName() {
            return this.fileName;
        }

        public void setFileName(String str) {
            this.fileName = str;
        }

        public long getTotalBytes() {
            return this.totalBytes;
        }

        public void setTotalBytes(long j) {
            this.totalBytes = j;
        }

        public long getDownloadedBytes() {
            return this.downloadedBytes;
        }

        public void setDownloadedBytes(long j) {
            this.downloadedBytes = j;
        }

        public long getLastModifiedAt() {
            return this.lastModifiedAt;
        }

        public void setLastModifiedAt(long j) {
            this.lastModifiedAt = j;
        }
    }

    public static class NoOpsDbHelper implements DbHelper {
        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.DbHelper
        public DownloadModel find(int i) {
            return null;
        }

        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.DbHelper
        public void insert(DownloadModel downloadModel) {
        }

        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.DbHelper
        public void update(DownloadModel downloadModel) {
        }

        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.DbHelper
        public void updateProgress(int i, long j, long j2) {
        }

        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.DbHelper
        public void remove(int i) {
        }

        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.DbHelper
        public List<DownloadModel> getUnwantedModels(int i) {
            return null;
        }

        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.DbHelper
        public void clear() {
        }
    }

    public static class ProgressHandler extends Handler {
        private final OnProgressListener listener;

        public ProgressHandler(OnProgressListener onProgressListener) {
            super(Looper.getMainLooper());
            this.listener = onProgressListener;
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            switch (message.what) {
                case 1:
                    if (this.listener != null) {
                        this.listener.onProgress((Progress) message.obj);
                    }
                    break;
                default:
                    super.handleMessage(message);
                    break;
            }
        }
    }

    public static class DefaultHttpClient implements HttpClient {
        private URLConnection connection;

        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.HttpClient
        /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
        public HttpClient m287clone() {
            return new DefaultHttpClient();
        }

        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.HttpClient
        public void connect(DownloadRequest downloadRequest) throws IOException {
            this.connection = new URL(downloadRequest.getUrl()).openConnection();
            this.connection.setReadTimeout(downloadRequest.getReadTimeout());
            this.connection.setConnectTimeout(downloadRequest.getConnectTimeout());
            this.connection.addRequestProperty(Constants.RANGE, String.format(Locale.ENGLISH, "bytes=%d-", Long.valueOf(downloadRequest.getDownloadedBytes())));
            this.connection.addRequestProperty("User-Agent", downloadRequest.getUserAgent());
            addHeaders(downloadRequest);
            this.connection.connect();
        }

        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.HttpClient
        public int getResponseCode() throws IOException {
            if (!(this.connection instanceof HttpURLConnection)) {
                return 0;
            }
            return ((HttpURLConnection) this.connection).getResponseCode();
        }

        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.HttpClient
        public InputStream getInputStream() throws IOException {
            return this.connection.getInputStream();
        }

        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.HttpClient
        public long getContentLength() {
            try {
                return Long.parseLong(this.connection.getHeaderField(HTTP.CONTENT_LEN));
            } catch (NumberFormatException e) {
                return -1L;
            }
        }

        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.HttpClient
        public String getResponseHeader(String str) {
            return this.connection.getHeaderField(str);
        }

        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.HttpClient
        public void close() {
        }

        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.HttpClient
        public Map<String, List<String>> getHeaderFields() {
            return this.connection.getHeaderFields();
        }

        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.HttpClient
        public InputStream getErrorStream() {
            if (this.connection instanceof HttpURLConnection) {
                return ((HttpURLConnection) this.connection).getErrorStream();
            }
            return null;
        }

        private void addHeaders(DownloadRequest downloadRequest) {
            HashMap<String, List<String>> headers = downloadRequest.getHeaders();
            if (headers != null) {
                for (Map.Entry<String, List<String>> entry : headers.entrySet()) {
                    String key = entry.getKey();
                    List<String> value = entry.getValue();
                    if (value != null) {
                        Iterator<String> it = value.iterator();
                        while (it.hasNext()) {
                            this.connection.addRequestProperty(key, it.next());
                        }
                    }
                }
            }
        }
    }

    public static class FileDownloadRandomAccessFile implements FileDownloadOutputStream {
        private final FileDescriptor fd;
        private final BufferedOutputStream out;
        private final RandomAccessFile randomAccess;

        private FileDownloadRandomAccessFile(File file) throws IOException {
            this.randomAccess = new RandomAccessFile(file, "rw");
            this.fd = this.randomAccess.getFD();
            this.out = new BufferedOutputStream(new FileOutputStream(this.randomAccess.getFD()));
        }

        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.FileDownloadOutputStream
        public void write(byte[] bArr, int i, int i2) throws IOException {
            this.out.write(bArr, i, i2);
        }

        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.FileDownloadOutputStream
        public void flushAndSync() throws IOException {
            this.out.flush();
            this.fd.sync();
        }

        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.FileDownloadOutputStream
        public void close() throws IOException {
            this.out.close();
            this.randomAccess.close();
        }

        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.FileDownloadOutputStream
        public void seek(long j) throws IOException {
            this.randomAccess.seek(j);
        }

        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.FileDownloadOutputStream
        public void setLength(long j) throws IOException {
            this.randomAccess.setLength(j);
        }

        public static FileDownloadOutputStream create(File file) throws IOException {
            return new FileDownloadRandomAccessFile(file);
        }
    }

    public static class ComponentHolder {
        private static final ComponentHolder INSTANCE = new ComponentHolder();
        private int connectTimeout;
        private DbHelper dbHelper;
        private HttpClient httpClient;
        private int readTimeout;
        private String userAgent;

        public static ComponentHolder getInstance() {
            return INSTANCE;
        }

        public void init(Context context, PRDownloaderConfig pRDownloaderConfig) {
            this.readTimeout = pRDownloaderConfig.getReadTimeout();
            this.connectTimeout = pRDownloaderConfig.getConnectTimeout();
            this.userAgent = pRDownloaderConfig.getUserAgent();
            this.httpClient = pRDownloaderConfig.getHttpClient();
            this.dbHelper = pRDownloaderConfig.isDatabaseEnabled() ? new AppDbHelper(context) : new NoOpsDbHelper();
            if (pRDownloaderConfig.isDatabaseEnabled()) {
                PRDownloader.cleanUp(30);
            }
        }

        public int getReadTimeout() {
            if (this.readTimeout == 0) {
                synchronized (ComponentHolder.class) {
                    if (this.readTimeout == 0) {
                        this.readTimeout = 20000;
                    }
                }
            }
            return this.readTimeout;
        }

        public int getConnectTimeout() {
            if (this.connectTimeout == 0) {
                synchronized (ComponentHolder.class) {
                    if (this.connectTimeout == 0) {
                        this.connectTimeout = 20000;
                    }
                }
            }
            return this.connectTimeout;
        }

        public String getUserAgent() {
            if (this.userAgent == null) {
                synchronized (ComponentHolder.class) {
                    if (this.userAgent == null) {
                        this.userAgent = Constants.DEFAULT_USER_AGENT;
                    }
                }
            }
            return this.userAgent;
        }

        public DbHelper getDbHelper() {
            if (this.dbHelper == null) {
                synchronized (ComponentHolder.class) {
                    if (this.dbHelper == null) {
                        this.dbHelper = new NoOpsDbHelper();
                    }
                }
            }
            return this.dbHelper;
        }

        public HttpClient getHttpClient() {
            if (this.httpClient == null) {
                synchronized (ComponentHolder.class) {
                    if (this.httpClient == null) {
                        this.httpClient = new DefaultHttpClient();
                    }
                }
            }
            return this.httpClient.m287clone();
        }
    }

    public static class DownloadRequestQueue {
        private static DownloadRequestQueue instance;
        private final Map<Integer, DownloadRequest> currentRequestMap = new ConcurrentHashMap();
        private final AtomicInteger sequenceGenerator = new AtomicInteger();

        private DownloadRequestQueue() {
        }

        public static void initialize() {
            getInstance();
        }

        public static DownloadRequestQueue getInstance() {
            if (instance == null) {
                synchronized (DownloadRequestQueue.class) {
                    if (instance == null) {
                        instance = new DownloadRequestQueue();
                    }
                }
            }
            return instance;
        }

        private int getSequenceNumber() {
            return this.sequenceGenerator.incrementAndGet();
        }

        public void pause(int i) {
            DownloadRequest downloadRequest = this.currentRequestMap.get(Integer.valueOf(i));
            if (downloadRequest != null) {
                downloadRequest.setStatus(Status.PAUSED);
            }
        }

        public void resume(int i) {
            DownloadRequest downloadRequest = this.currentRequestMap.get(Integer.valueOf(i));
            if (downloadRequest != null) {
                downloadRequest.setStatus(Status.QUEUED);
                downloadRequest.setFuture(Core.getInstance().getExecutorSupplier().forDownloadTasks().submit(new DownloadRunnable(downloadRequest)));
            }
        }

        private void cancelAndRemoveFromMap(DownloadRequest downloadRequest) {
            if (downloadRequest != null) {
                downloadRequest.cancel();
                this.currentRequestMap.remove(Integer.valueOf(downloadRequest.getDownloadId()));
            }
        }

        public void cancel(int i) {
            cancelAndRemoveFromMap(this.currentRequestMap.get(Integer.valueOf(i)));
        }

        public void cancel(Object obj) {
            Iterator<Map.Entry<Integer, DownloadRequest>> it = this.currentRequestMap.entrySet().iterator();
            while (it.hasNext()) {
                DownloadRequest value = it.next().getValue();
                if ((value.getTag() instanceof String) && (obj instanceof String)) {
                    if (((String) value.getTag()).equals((String) obj)) {
                        cancelAndRemoveFromMap(value);
                    }
                } else if (value.getTag().equals(obj)) {
                    cancelAndRemoveFromMap(value);
                }
            }
        }

        public void cancelAll() {
            Iterator<Map.Entry<Integer, DownloadRequest>> it = this.currentRequestMap.entrySet().iterator();
            while (it.hasNext()) {
                cancelAndRemoveFromMap(it.next().getValue());
            }
        }

        public Status getStatus(int i) {
            DownloadRequest downloadRequest = this.currentRequestMap.get(Integer.valueOf(i));
            return downloadRequest != null ? downloadRequest.getStatus() : Status.UNKNOWN;
        }

        public void addRequest(DownloadRequest downloadRequest) {
            this.currentRequestMap.put(Integer.valueOf(downloadRequest.getDownloadId()), downloadRequest);
            downloadRequest.setStatus(Status.QUEUED);
            downloadRequest.setSequenceNumber(getSequenceNumber());
            downloadRequest.setFuture(Core.getInstance().getExecutorSupplier().forDownloadTasks().submit(new DownloadRunnable(downloadRequest)));
        }

        public void finish(DownloadRequest downloadRequest) {
            this.currentRequestMap.remove(Integer.valueOf(downloadRequest.getDownloadId()));
        }
    }

    public static class DownloadRunnable implements Runnable {
        public final Priority priority;
        public final DownloadRequest request;
        public final int sequence;

        DownloadRunnable(DownloadRequest downloadRequest) {
            this.request = downloadRequest;
            this.priority = downloadRequest.getPriority();
            this.sequence = downloadRequest.getSequenceNumber();
        }

        @Override // java.lang.Runnable
        public void run() {
            this.request.setStatus(Status.RUNNING);
            Response responseRun = DownloadTask.create(this.request).run();
            if (responseRun.isSuccessful()) {
                this.request.deliverSuccess();
                return;
            }
            if (responseRun.isPaused()) {
                this.request.deliverPauseEvent();
            } else if (responseRun.getError() != null) {
                this.request.deliverError(responseRun.getError());
            } else if (!responseRun.isCancelled()) {
                this.request.deliverError(new Error());
            }
        }
    }

    public static class SynchronousCall {
        public final DownloadRequest request;

        public SynchronousCall(DownloadRequest downloadRequest) {
            this.request = downloadRequest;
        }

        public Response execute() {
            return DownloadTask.create(this.request).run();
        }
    }

    public static class DownloadTask {
        private static final int BUFFER_SIZE = 4096;
        private static final long MIN_BYTES_FOR_SYNC = 65536;
        private static final long TIME_GAP_FOR_SYNC = 2000;
        private String eTag;
        private HttpClient httpClient;
        private InputStream inputStream;
        private boolean isResumeSupported;
        private long lastSyncBytes;
        private long lastSyncTime;
        private FileDownloadOutputStream outputStream;
        private ProgressHandler progressHandler;
        private final DownloadRequest request;
        private int responseCode;
        private String tempPath;
        private long totalBytes;

        private DownloadTask(DownloadRequest downloadRequest) {
            this.request = downloadRequest;
        }

        static DownloadTask create(DownloadRequest downloadRequest) {
            return new DownloadTask(downloadRequest);
        }

        Response run() {
            Response response = new Response();
            if (this.request.getStatus() == Status.CANCELLED) {
                response.setCancelled(true);
            } else {
                try {
                    if (this.request.getStatus() == Status.PAUSED) {
                        response.setPaused(true);
                    } else {
                        try {
                            if (this.request.getOnProgressListener() != null) {
                                this.progressHandler = new ProgressHandler(this.request.getOnProgressListener());
                            }
                            this.tempPath = Utils.getTempPath(this.request.getDirPath(), this.request.getFileName());
                            File file = new File(this.tempPath);
                            DownloadModel downloadModelIfAlreadyPresentInDatabase = getDownloadModelIfAlreadyPresentInDatabase();
                            if (downloadModelIfAlreadyPresentInDatabase != null) {
                                if (file.exists()) {
                                    this.request.setTotalBytes(downloadModelIfAlreadyPresentInDatabase.getTotalBytes());
                                    this.request.setDownloadedBytes(downloadModelIfAlreadyPresentInDatabase.getDownloadedBytes());
                                } else {
                                    removeNoMoreNeededModelFromDatabase();
                                    this.request.setDownloadedBytes(0L);
                                    this.request.setTotalBytes(0L);
                                    downloadModelIfAlreadyPresentInDatabase = null;
                                }
                            }
                            this.httpClient = ComponentHolder.getInstance().getHttpClient();
                            this.httpClient.connect(this.request);
                            if (this.request.getStatus() == Status.CANCELLED) {
                                response.setCancelled(true);
                                closeAllSafely(this.outputStream);
                            } else if (this.request.getStatus() == Status.PAUSED) {
                                response.setPaused(true);
                                closeAllSafely(this.outputStream);
                            } else {
                                this.httpClient = Utils.getRedirectedConnectionIfAny(this.httpClient, this.request);
                                this.responseCode = this.httpClient.getResponseCode();
                                this.eTag = this.httpClient.getResponseHeader(Constants.ETAG);
                                DownloadModel downloadModel = checkIfFreshStartRequiredAndStart(downloadModelIfAlreadyPresentInDatabase) ? null : downloadModelIfAlreadyPresentInDatabase;
                                if (isSuccessful()) {
                                    setResumeSupportedOrNot();
                                    this.totalBytes = this.request.getTotalBytes();
                                    if (!this.isResumeSupported) {
                                        deleteTempFile();
                                    }
                                    if (this.totalBytes == 0) {
                                        this.totalBytes = this.httpClient.getContentLength();
                                        this.request.setTotalBytes(this.totalBytes);
                                    }
                                    if (this.isResumeSupported && downloadModel == null) {
                                        createAndInsertNewModel();
                                    }
                                    if (this.request.getStatus() == Status.CANCELLED) {
                                        response.setCancelled(true);
                                        closeAllSafely(this.outputStream);
                                    } else if (this.request.getStatus() == Status.PAUSED) {
                                        response.setPaused(true);
                                        closeAllSafely(this.outputStream);
                                    } else {
                                        this.request.deliverStartEvent();
                                        this.inputStream = this.httpClient.getInputStream();
                                        byte[] bArr = new byte[4096];
                                        if (!file.exists() && (file.getParentFile() == null || file.getParentFile().exists() || file.getParentFile().mkdirs())) {
                                            file.createNewFile();
                                        }
                                        this.outputStream = FileDownloadRandomAccessFile.create(file);
                                        if (this.isResumeSupported && this.request.getDownloadedBytes() != 0) {
                                            this.outputStream.seek(this.request.getDownloadedBytes());
                                        }
                                        if (this.request.getStatus() == Status.CANCELLED) {
                                            response.setCancelled(true);
                                            closeAllSafely(this.outputStream);
                                        } else if (this.request.getStatus() == Status.PAUSED) {
                                            response.setPaused(true);
                                            closeAllSafely(this.outputStream);
                                        } else {
                                            while (true) {
                                                int i = this.inputStream.read(bArr, 0, 4096);
                                                if (i == -1) {
                                                    Utils.renameFileName(this.tempPath, Utils.getPath(this.request.getDirPath(), this.request.getFileName()));
                                                    response.setSuccessful(true);
                                                    if (this.isResumeSupported) {
                                                        removeNoMoreNeededModelFromDatabase();
                                                    }
                                                    closeAllSafely(this.outputStream);
                                                    break;
                                                }
                                                this.outputStream.write(bArr, 0, i);
                                                this.request.setDownloadedBytes(this.request.getDownloadedBytes() + ((long) i));
                                                sendProgress();
                                                syncIfRequired(this.outputStream);
                                                if (this.request.getStatus() == Status.CANCELLED) {
                                                    response.setCancelled(true);
                                                    closeAllSafely(this.outputStream);
                                                    break;
                                                }
                                                if (this.request.getStatus() == Status.PAUSED) {
                                                    sync(this.outputStream);
                                                    response.setPaused(true);
                                                    closeAllSafely(this.outputStream);
                                                    break;
                                                }
                                            }
                                        }
                                    }
                                } else {
                                    Error error = new Error();
                                    error.setServerError(true);
                                    error.setServerErrorMessage(convertStreamToString(this.httpClient.getErrorStream()));
                                    error.setHeaderFields(this.httpClient.getHeaderFields());
                                    error.setResponseCode(this.responseCode);
                                    response.setError(error);
                                    closeAllSafely(this.outputStream);
                                }
                            }
                        } catch (IOException | IllegalAccessException e) {
                            if (!this.isResumeSupported) {
                                deleteTempFile();
                            }
                            Error error2 = new Error();
                            error2.setConnectionError(true);
                            error2.setConnectionException(e);
                            response.setError(error2);
                            closeAllSafely(this.outputStream);
                        }
                    }
                } catch (Throwable th) {
                    closeAllSafely(this.outputStream);
                    throw th;
                }
            }
            return response;
        }

        private void deleteTempFile() {
            File file = new File(this.tempPath);
            if (file.exists()) {
                file.delete();
            }
        }

        private boolean isSuccessful() {
            return this.responseCode >= 200 && this.responseCode < 300;
        }

        private void setResumeSupportedOrNot() {
            this.isResumeSupported = this.responseCode == 206;
        }

        private boolean checkIfFreshStartRequiredAndStart(DownloadModel downloadModel) throws IllegalAccessException, IOException {
            if (this.responseCode != 416 && !isETagChanged(downloadModel)) {
                return false;
            }
            if (downloadModel != null) {
                removeNoMoreNeededModelFromDatabase();
            }
            deleteTempFile();
            this.request.setDownloadedBytes(0L);
            this.request.setTotalBytes(0L);
            this.httpClient = ComponentHolder.getInstance().getHttpClient();
            this.httpClient.connect(this.request);
            this.httpClient = Utils.getRedirectedConnectionIfAny(this.httpClient, this.request);
            this.responseCode = this.httpClient.getResponseCode();
            return true;
        }

        private boolean isETagChanged(DownloadModel downloadModel) {
            return (this.eTag == null || downloadModel == null || downloadModel.getETag() == null || downloadModel.getETag().equals(this.eTag)) ? false : true;
        }

        private DownloadModel getDownloadModelIfAlreadyPresentInDatabase() {
            return ComponentHolder.getInstance().getDbHelper().find(this.request.getDownloadId());
        }

        private void createAndInsertNewModel() {
            DownloadModel downloadModel = new DownloadModel();
            downloadModel.setId(this.request.getDownloadId());
            downloadModel.setUrl(this.request.getUrl());
            downloadModel.setETag(this.eTag);
            downloadModel.setDirPath(this.request.getDirPath());
            downloadModel.setFileName(this.request.getFileName());
            downloadModel.setDownloadedBytes(this.request.getDownloadedBytes());
            downloadModel.setTotalBytes(this.totalBytes);
            downloadModel.setLastModifiedAt(System.currentTimeMillis());
            ComponentHolder.getInstance().getDbHelper().insert(downloadModel);
        }

        private void removeNoMoreNeededModelFromDatabase() {
            ComponentHolder.getInstance().getDbHelper().remove(this.request.getDownloadId());
        }

        private void sendProgress() {
            if (this.request.getStatus() != Status.CANCELLED && this.progressHandler != null) {
                this.progressHandler.obtainMessage(1, new Progress(this.request.getDownloadedBytes(), this.totalBytes)).sendToTarget();
            }
        }

        private void syncIfRequired(FileDownloadOutputStream fileDownloadOutputStream) {
            long downloadedBytes = this.request.getDownloadedBytes();
            long jCurrentTimeMillis = System.currentTimeMillis();
            long j = downloadedBytes - this.lastSyncBytes;
            long j2 = jCurrentTimeMillis - this.lastSyncTime;
            if (j > MIN_BYTES_FOR_SYNC && j2 > TIME_GAP_FOR_SYNC) {
                sync(fileDownloadOutputStream);
                this.lastSyncBytes = downloadedBytes;
                this.lastSyncTime = jCurrentTimeMillis;
            }
        }

        private void sync(FileDownloadOutputStream fileDownloadOutputStream) {
            boolean z;
            try {
                fileDownloadOutputStream.flushAndSync();
                z = true;
            } catch (IOException e) {
                z = false;
                e.printStackTrace();
            }
            if (z && this.isResumeSupported) {
                ComponentHolder.getInstance().getDbHelper().updateProgress(this.request.getDownloadId(), this.request.getDownloadedBytes(), System.currentTimeMillis());
            }
        }

        private void closeAllSafely(FileDownloadOutputStream fileDownloadOutputStream) {
            if (this.httpClient != null) {
                try {
                    this.httpClient.close();
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
            if (this.inputStream != null) {
                try {
                    this.inputStream.close();
                } catch (IOException e2) {
                    e2.printStackTrace();
                }
            }
            if (fileDownloadOutputStream != null) {
                try {
                    try {
                        sync(fileDownloadOutputStream);
                    } catch (Exception e3) {
                        e3.printStackTrace();
                    }
                } finally {
                    if (fileDownloadOutputStream != null) {
                        try {
                            fileDownloadOutputStream.close();
                        } catch (IOException e4) {
                            e4.printStackTrace();
                        }
                    }
                }
            }
        }

        private String convertStreamToString(InputStream inputStream) throws Throwable {
            Throwable th;
            BufferedReader bufferedReader;
            BufferedReader bufferedReader2;
            StringBuilder sb = new StringBuilder();
            if (inputStream != null) {
                try {
                    bufferedReader2 = new BufferedReader(new InputStreamReader(inputStream));
                    while (true) {
                        try {
                            String line = bufferedReader2.readLine();
                            if (line == null) {
                                break;
                            }
                            sb.append(line);
                        } catch (IOException e) {
                            if (bufferedReader2 != null) {
                                try {
                                    bufferedReader2.close();
                                } catch (IOException e2) {
                                } catch (NullPointerException e3) {
                                }
                            }
                        } catch (Throwable th2) {
                            th = th2;
                            bufferedReader = bufferedReader2;
                            if (bufferedReader != null) {
                                try {
                                    bufferedReader.close();
                                    throw th;
                                } catch (IOException e4) {
                                    throw th;
                                } catch (NullPointerException e5) {
                                    throw th;
                                }
                            }
                            throw th;
                        }
                    }
                    if (bufferedReader2 != null) {
                        try {
                            bufferedReader2.close();
                        } catch (IOException e6) {
                        } catch (NullPointerException e7) {
                        }
                    }
                } catch (IOException e8) {
                    bufferedReader2 = null;
                } catch (Throwable th3) {
                    th = th3;
                    bufferedReader = null;
                }
            }
            return sb.toString();
        }
    }

    public static class DownloadRequest {
        private int connectTimeout;
        private String dirPath;
        private int downloadId;
        private long downloadedBytes;
        private String fileName;
        private Future future;
        private HashMap<String, List<String>> headerMap;
        private OnCancelListener onCancelListener;
        private OnDownloadListener onDownloadListener;
        private OnPauseListener onPauseListener;
        private OnProgressListener onProgressListener;
        private OnStartOrResumeListener onStartOrResumeListener;
        private Priority priority;
        private int readTimeout;
        private int sequenceNumber;
        private Status status;
        private Object tag;
        private long totalBytes;
        private String url;
        private String userAgent;

        DownloadRequest(DownloadRequestBuilder downloadRequestBuilder) {
            int readTimeoutFromConfig;
            int connectTimeoutFromConfig;
            this.url = downloadRequestBuilder.url;
            this.dirPath = downloadRequestBuilder.dirPath;
            this.fileName = downloadRequestBuilder.fileName;
            this.headerMap = downloadRequestBuilder.headerMap;
            this.priority = downloadRequestBuilder.priority;
            this.tag = downloadRequestBuilder.tag;
            if (downloadRequestBuilder.readTimeout != 0) {
                readTimeoutFromConfig = downloadRequestBuilder.readTimeout;
            } else {
                readTimeoutFromConfig = getReadTimeoutFromConfig();
            }
            this.readTimeout = readTimeoutFromConfig;
            if (downloadRequestBuilder.connectTimeout != 0) {
                connectTimeoutFromConfig = downloadRequestBuilder.connectTimeout;
            } else {
                connectTimeoutFromConfig = getConnectTimeoutFromConfig();
            }
            this.connectTimeout = connectTimeoutFromConfig;
            this.userAgent = downloadRequestBuilder.userAgent;
        }

        public Priority getPriority() {
            return this.priority;
        }

        public void setPriority(Priority priority) {
            this.priority = priority;
        }

        public Object getTag() {
            return this.tag;
        }

        public void setTag(Object obj) {
            this.tag = obj;
        }

        public String getUrl() {
            return this.url;
        }

        public void setUrl(String str) {
            this.url = str;
        }

        public String getDirPath() {
            return this.dirPath;
        }

        public void setDirPath(String str) {
            this.dirPath = str;
        }

        public String getFileName() {
            return this.fileName;
        }

        public void setFileName(String str) {
            this.fileName = str;
        }

        public int getSequenceNumber() {
            return this.sequenceNumber;
        }

        public void setSequenceNumber(int i) {
            this.sequenceNumber = i;
        }

        public HashMap<String, List<String>> getHeaders() {
            return this.headerMap;
        }

        public Future getFuture() {
            return this.future;
        }

        public void setFuture(Future future) {
            this.future = future;
        }

        public long getDownloadedBytes() {
            return this.downloadedBytes;
        }

        public void setDownloadedBytes(long j) {
            this.downloadedBytes = j;
        }

        public long getTotalBytes() {
            return this.totalBytes;
        }

        public void setTotalBytes(long j) {
            this.totalBytes = j;
        }

        public int getReadTimeout() {
            return this.readTimeout;
        }

        public void setReadTimeout(int i) {
            this.readTimeout = i;
        }

        public int getConnectTimeout() {
            return this.connectTimeout;
        }

        public void setConnectTimeout(int i) {
            this.connectTimeout = i;
        }

        public String getUserAgent() {
            if (this.userAgent == null) {
                this.userAgent = ComponentHolder.getInstance().getUserAgent();
            }
            return this.userAgent;
        }

        public void setUserAgent(String str) {
            this.userAgent = str;
        }

        public int getDownloadId() {
            return this.downloadId;
        }

        public void setDownloadId(int i) {
            this.downloadId = i;
        }

        public Status getStatus() {
            return this.status;
        }

        public void setStatus(Status status) {
            this.status = status;
        }

        public OnProgressListener getOnProgressListener() {
            return this.onProgressListener;
        }

        public DownloadRequest setOnStartOrResumeListener(OnStartOrResumeListener onStartOrResumeListener) {
            this.onStartOrResumeListener = onStartOrResumeListener;
            return this;
        }

        public DownloadRequest setOnProgressListener(OnProgressListener onProgressListener) {
            this.onProgressListener = onProgressListener;
            return this;
        }

        public DownloadRequest setOnPauseListener(OnPauseListener onPauseListener) {
            this.onPauseListener = onPauseListener;
            return this;
        }

        public DownloadRequest setOnCancelListener(OnCancelListener onCancelListener) {
            this.onCancelListener = onCancelListener;
            return this;
        }

        public int start(OnDownloadListener onDownloadListener) {
            this.onDownloadListener = onDownloadListener;
            this.downloadId = Utils.getUniqueId(this.url, this.dirPath, this.fileName);
            DownloadRequestQueue.getInstance().addRequest(this);
            return this.downloadId;
        }

        public Response executeSync() {
            this.downloadId = Utils.getUniqueId(this.url, this.dirPath, this.fileName);
            return new SynchronousCall(this).execute();
        }

        public void deliverError(final Error error) {
            if (this.status != Status.CANCELLED) {
                setStatus(Status.FAILED);
                Core.getInstance().getExecutorSupplier().forMainThreadTasks().execute(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.DownloadRequest.1
                    @Override // java.lang.Runnable
                    public void run() {
                        if (DownloadRequest.this.onDownloadListener != null) {
                            DownloadRequest.this.onDownloadListener.onError(error);
                        }
                        DownloadRequest.this.finish();
                    }
                });
            }
        }

        public void deliverSuccess() {
            if (this.status != Status.CANCELLED) {
                setStatus(Status.COMPLETED);
                Core.getInstance().getExecutorSupplier().forMainThreadTasks().execute(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.DownloadRequest.2
                    @Override // java.lang.Runnable
                    public void run() {
                        if (DownloadRequest.this.onDownloadListener != null) {
                            DownloadRequest.this.onDownloadListener.onDownloadComplete();
                        }
                        DownloadRequest.this.finish();
                    }
                });
            }
        }

        public void deliverStartEvent() {
            if (this.status != Status.CANCELLED) {
                Core.getInstance().getExecutorSupplier().forMainThreadTasks().execute(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.DownloadRequest.3
                    @Override // java.lang.Runnable
                    public void run() {
                        if (DownloadRequest.this.onStartOrResumeListener != null) {
                            DownloadRequest.this.onStartOrResumeListener.onStartOrResume();
                        }
                    }
                });
            }
        }

        public void deliverPauseEvent() {
            if (this.status != Status.CANCELLED) {
                Core.getInstance().getExecutorSupplier().forMainThreadTasks().execute(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.DownloadRequest.4
                    @Override // java.lang.Runnable
                    public void run() {
                        if (DownloadRequest.this.onPauseListener != null) {
                            DownloadRequest.this.onPauseListener.onPause();
                        }
                    }
                });
            }
        }

        private void deliverCancelEvent() {
            Core.getInstance().getExecutorSupplier().forMainThreadTasks().execute(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.DownloadRequest.5
                @Override // java.lang.Runnable
                public void run() {
                    if (DownloadRequest.this.onCancelListener != null) {
                        DownloadRequest.this.onCancelListener.onCancel();
                    }
                }
            });
        }

        public void cancel() {
            this.status = Status.CANCELLED;
            if (this.future != null) {
                this.future.cancel(true);
            }
            deliverCancelEvent();
            Utils.deleteTempFileAndDatabaseEntryInBackground(Utils.getTempPath(this.dirPath, this.fileName), this.downloadId);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void finish() {
            destroy();
            DownloadRequestQueue.getInstance().finish(this);
        }

        private void destroy() {
            this.onProgressListener = null;
            this.onDownloadListener = null;
            this.onStartOrResumeListener = null;
            this.onPauseListener = null;
            this.onCancelListener = null;
        }

        private int getReadTimeoutFromConfig() {
            return ComponentHolder.getInstance().getReadTimeout();
        }

        private int getConnectTimeoutFromConfig() {
            return ComponentHolder.getInstance().getConnectTimeout();
        }
    }

    public static class DownloadRequestBuilder implements RequestBuilder {
        int connectTimeout;
        String dirPath;
        String fileName;
        HashMap<String, List<String>> headerMap;
        Priority priority = Priority.MEDIUM;
        int readTimeout;
        Object tag;
        String url;
        String userAgent;

        public DownloadRequestBuilder(String str, String str2, String str3) {
            this.url = str;
            this.dirPath = str2;
            this.fileName = str3;
        }

        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.RequestBuilder
        public DownloadRequestBuilder setHeader(String str, String str2) {
            if (this.headerMap == null) {
                this.headerMap = new HashMap<>();
            }
            List<String> arrayList = this.headerMap.get(str);
            if (arrayList == null) {
                arrayList = new ArrayList<>();
                this.headerMap.put(str, arrayList);
            }
            if (!arrayList.contains(str2)) {
                arrayList.add(str2);
            }
            return this;
        }

        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.RequestBuilder
        public DownloadRequestBuilder setPriority(Priority priority) {
            this.priority = priority;
            return this;
        }

        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.RequestBuilder
        public DownloadRequestBuilder setTag(Object obj) {
            this.tag = obj;
            return this;
        }

        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.RequestBuilder
        public DownloadRequestBuilder setReadTimeout(int i) {
            this.readTimeout = i;
            return this;
        }

        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.RequestBuilder
        public DownloadRequestBuilder setConnectTimeout(int i) {
            this.connectTimeout = i;
            return this;
        }

        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.RequestBuilder
        public DownloadRequestBuilder setUserAgent(String str) {
            this.userAgent = str;
            return this;
        }

        public DownloadRequest build() {
            return new DownloadRequest(this);
        }
    }

    public static final class Utils {
        private static final int MAX_REDIRECTION = 10;

        private Utils() {
        }

        public static String getPath(String str, String str2) {
            return String.valueOf(str) + File.separator + str2;
        }

        public static String getTempPath(String str, String str2) {
            return String.valueOf(getPath(str, str2)) + ".temp";
        }

        public static void renameFileName(String str, String str2) throws IOException {
            File file = new File(str);
            try {
                File file2 = new File(str2);
                if (file2.exists() && !file2.delete()) {
                    throw new IOException("Deletion Failed");
                }
                if (!file.renameTo(file2)) {
                    throw new IOException("Rename Failed");
                }
                if (file.exists()) {
                    file.delete();
                }
            } catch (Throwable th) {
                if (file.exists()) {
                    file.delete();
                }
                throw th;
            }
        }

        public static void deleteTempFileAndDatabaseEntryInBackground(final String str, final int i) {
            Core.getInstance().getExecutorSupplier().forBackgroundTasks().execute(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.Utils.1
                @Override // java.lang.Runnable
                public void run() {
                    ComponentHolder.getInstance().getDbHelper().remove(i);
                    File file = new File(str);
                    if (file.exists()) {
                        file.delete();
                    }
                }
            });
        }

        public static void deleteUnwantedModelsAndTempFiles(final int i) {
            Core.getInstance().getExecutorSupplier().forBackgroundTasks().execute(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.Utils.2
                @Override // java.lang.Runnable
                public void run() {
                    List<DownloadModel> unwantedModels = ComponentHolder.getInstance().getDbHelper().getUnwantedModels(i);
                    if (unwantedModels != null) {
                        for (DownloadModel downloadModel : unwantedModels) {
                            String tempPath = Utils.getTempPath(downloadModel.getDirPath(), downloadModel.getFileName());
                            ComponentHolder.getInstance().getDbHelper().remove(downloadModel.getId());
                            File file = new File(tempPath);
                            if (file.exists()) {
                                file.delete();
                            }
                        }
                    }
                }
            });
        }

        public static int getUniqueId(String str, String str2, String str3) {
            try {
                byte[] bArrDigest = MessageDigest.getInstance("MD5").digest((String.valueOf(str) + File.separator + str2 + File.separator + str3).getBytes("UTF-8"));
                StringBuilder sb = new StringBuilder(bArrDigest.length * 2);
                for (byte b : bArrDigest) {
                    if ((b & UByte.MAX_VALUE) < 16) {
                        sb.append("0");
                    }
                    sb.append(Integer.toHexString(b & UByte.MAX_VALUE));
                }
                return sb.toString().hashCode();
            } catch (UnsupportedEncodingException e) {
                throw new RuntimeException("UnsupportedEncodingException", e);
            } catch (NoSuchAlgorithmException e2) {
                throw new RuntimeException("NoSuchAlgorithmException", e2);
            }
        }

        public static HttpClient getRedirectedConnectionIfAny(HttpClient httpClient, DownloadRequest downloadRequest) throws IllegalAccessException, IOException {
            int i = 0;
            int responseCode = httpClient.getResponseCode();
            String responseHeader = httpClient.getResponseHeader("Location");
            while (isRedirection(responseCode)) {
                if (responseHeader == null) {
                    throw new IllegalAccessException("Location is null");
                }
                httpClient.close();
                downloadRequest.setUrl(responseHeader);
                httpClient = ComponentHolder.getInstance().getHttpClient();
                httpClient.connect(downloadRequest);
                responseCode = httpClient.getResponseCode();
                responseHeader = httpClient.getResponseHeader("Location");
                i++;
                if (i >= 10) {
                    throw new IllegalAccessException("Max redirection done");
                }
            }
            return httpClient;
        }

        private static boolean isRedirection(int i) {
            return i == 301 || i == 302 || i == 303 || i == 300 || i == 307 || i == 308;
        }
    }

    public static final class Constants {
        public static final int DEFAULT_CONNECT_TIMEOUT_IN_MILLS = 20000;
        public static final int DEFAULT_READ_TIMEOUT_IN_MILLS = 20000;
        public static final String DEFAULT_USER_AGENT = "PRDownloader";
        public static final String ETAG = "ETag";
        public static final int HTTP_PERMANENT_REDIRECT = 308;
        public static final int HTTP_RANGE_NOT_SATISFIABLE = 416;
        public static final int HTTP_TEMPORARY_REDIRECT = 307;
        public static final String RANGE = "Range";
        public static final int UPDATE = 1;
        public static final String USER_AGENT = "User-Agent";

        private Constants() {
        }
    }

    public static class Error {
        private Throwable connectionException;
        private Map<String, List<String>> headerFields;
        private boolean isConnectionError;
        private boolean isServerError;
        private int responseCode;
        private String serverErrorMessage;

        public boolean isServerError() {
            return this.isServerError;
        }

        public void setServerError(boolean z) {
            this.isServerError = z;
        }

        public boolean isConnectionError() {
            return this.isConnectionError;
        }

        public void setConnectionError(boolean z) {
            this.isConnectionError = z;
        }

        public void setServerErrorMessage(String str) {
            this.serverErrorMessage = str;
        }

        public String getServerErrorMessage() {
            return this.serverErrorMessage;
        }

        public void setHeaderFields(Map<String, List<String>> map) {
            this.headerFields = map;
        }

        public Map<String, List<String>> getHeaderFields() {
            return this.headerFields;
        }

        public void setConnectionException(Throwable th) {
            this.connectionException = th;
        }

        public Throwable getConnectionException() {
            return this.connectionException;
        }

        public void setResponseCode(int i) {
            this.responseCode = i;
        }

        public int getResponseCode() {
            return this.responseCode;
        }
    }

    public static class PRDownloader {
        private PRDownloader() {
        }

        public static void initialize(Context context) {
            initialize(context, PRDownloaderConfig.newBuilder().build());
        }

        public static void initialize(Context context, PRDownloaderConfig pRDownloaderConfig) {
            ComponentHolder.getInstance().init(context, pRDownloaderConfig);
            DownloadRequestQueue.initialize();
        }

        public static DownloadRequestBuilder download(String str, String str2, String str3) {
            return new DownloadRequestBuilder(str, str2, str3);
        }

        public static void pause(int i) {
            DownloadRequestQueue.getInstance().pause(i);
        }

        public static void resume(int i) {
            DownloadRequestQueue.getInstance().resume(i);
        }

        public static void cancel(int i) {
            DownloadRequestQueue.getInstance().cancel(i);
        }

        public static void cancel(Object obj) {
            DownloadRequestQueue.getInstance().cancel(obj);
        }

        public static void cancelAll() {
            DownloadRequestQueue.getInstance().cancelAll();
        }

        public static Status getStatus(int i) {
            return DownloadRequestQueue.getInstance().getStatus(i);
        }

        public static void cleanUp(int i) {
            Utils.deleteUnwantedModelsAndTempFiles(i);
        }

        public static void shutDown() {
            Core.shutDown();
        }
    }

    public static class PRDownloaderConfig {
        private int connectTimeout;
        private boolean databaseEnabled;
        private HttpClient httpClient;
        private int readTimeout;
        private String userAgent;

        private PRDownloaderConfig(Builder builder) {
            this.readTimeout = builder.readTimeout;
            this.connectTimeout = builder.connectTimeout;
            this.userAgent = builder.userAgent;
            this.httpClient = builder.httpClient;
            this.databaseEnabled = builder.databaseEnabled;
        }

        /* synthetic */ PRDownloaderConfig(Builder builder, PRDownloaderConfig pRDownloaderConfig) {
            this(builder);
        }

        public int getReadTimeout() {
            return this.readTimeout;
        }

        public void setReadTimeout(int i) {
            this.readTimeout = i;
        }

        public int getConnectTimeout() {
            return this.connectTimeout;
        }

        public void setConnectTimeout(int i) {
            this.connectTimeout = i;
        }

        public String getUserAgent() {
            return this.userAgent;
        }

        public void setUserAgent(String str) {
            this.userAgent = str;
        }

        public HttpClient getHttpClient() {
            return this.httpClient;
        }

        public void setHttpClient(HttpClient httpClient) {
            this.httpClient = httpClient;
        }

        public boolean isDatabaseEnabled() {
            return this.databaseEnabled;
        }

        public void setDatabaseEnabled(boolean z) {
            this.databaseEnabled = z;
        }

        public static Builder newBuilder() {
            return new Builder();
        }

        public static class Builder {
            int readTimeout = 20000;
            int connectTimeout = 20000;
            String userAgent = Constants.DEFAULT_USER_AGENT;
            HttpClient httpClient = new DefaultHttpClient();
            boolean databaseEnabled = false;

            public Builder setReadTimeout(int i) {
                this.readTimeout = i;
                return this;
            }

            public Builder setConnectTimeout(int i) {
                this.connectTimeout = i;
                return this;
            }

            public Builder setUserAgent(String str) {
                this.userAgent = str;
                return this;
            }

            public Builder setHttpClient(HttpClient httpClient) {
                this.httpClient = httpClient;
                return this;
            }

            public Builder setDatabaseEnabled(boolean z) {
                this.databaseEnabled = z;
                return this;
            }

            public PRDownloaderConfig build() {
                return new PRDownloaderConfig(this, null);
            }
        }
    }

    public static class Progress implements Serializable {
        public long currentBytes;
        public long totalBytes;

        public Progress(long j, long j2) {
            this.currentBytes = j;
            this.totalBytes = j2;
        }

        public String toString() {
            return "Progress{currentBytes=" + this.currentBytes + ", totalBytes=" + this.totalBytes + '}';
        }
    }

    public static class Response {
        private Error error;
        private boolean isCancelled;
        private boolean isPaused;
        private boolean isSuccessful;

        public Error getError() {
            return this.error;
        }

        public void setError(Error error) {
            this.error = error;
        }

        public boolean isSuccessful() {
            return this.isSuccessful;
        }

        public void setSuccessful(boolean z) {
            this.isSuccessful = z;
        }

        public boolean isPaused() {
            return this.isPaused;
        }

        public void setPaused(boolean z) {
            this.isPaused = z;
        }

        public boolean isCancelled() {
            return this.isCancelled;
        }

        public void setCancelled(boolean z) {
            this.isCancelled = z;
        }
    }

    public void _Task(String str) {
        if (!str.equals("start") && !str.equals("end")) {
            str.equals("reset");
        }
    }

    public void _Pre_Downloader(String str, String str2) {
        String strTrim;
        String strTrim2;
        boolean zEquals = "app".equals(getIntent().getStringExtra("appoudata"));
        if (Status.RUNNING != PRDownloader.getStatus(this.downloadID) && Status.PAUSED != PRDownloader.getStatus(this.downloadID)) {
            if (str == null) {
                strTrim = "";
            } else {
                strTrim = str.trim();
            }
            this.vUrl = strTrim;
            if (str2 == null) {
                strTrim2 = "";
            } else {
                strTrim2 = str2.trim();
            }
            this.vFilename = strTrim2;
            if (this.vUrl.equals("")) {
                SketchwareUtil.showMessage(getApplicationContext(), "URL de download inválida.");
                return;
            }
            if (this.vFilename.equals("")) {
                SketchwareUtil.showMessage(getApplicationContext(), "Nome do arquivo inválido.");
                return;
            }
            final boolean z = zEquals || this.vFilename.toLowerCase(Locale.US).endsWith(".apk");
            try {
                new URL(this.vUrl);
                if (Build.VERSION.SDK_INT >= 30) {
                    if (!Environment.isExternalStorageManager()) {
                        try {
                            Intent intent = new Intent("android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION");
                            intent.setData(Uri.parse("package:" + getPackageName()));
                            startActivity(intent);
                        } catch (Exception e) {
                            try {
                                startActivity(new Intent("android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"));
                            } catch (Exception e2) {
                                SketchwareUtil.showMessage(getApplicationContext(), "Não foi possível abrir a permissão de arquivos.");
                            }
                        }
                        SketchwareUtil.showMessage(getApplicationContext(), "Ative a permissão para gerenciar arquivos e toque novamente.");
                        return;
                    }
                } else if (Build.VERSION.SDK_INT >= 23 && checkSelfPermission("android.permission.WRITE_EXTERNAL_STORAGE") != 0) {
                    requestPermissions(new String[]{"android.permission.WRITE_EXTERNAL_STORAGE"}, 778);
                    return;
                }
                if (this.downloadDirectory == null || this.downloadDirectory.trim().equals("")) {
                    this.downloadDirectory = FileUtil.getExternalStorageDir().concat("/Jato Downloads/");
                }
                this.downloadDirectory = this.downloadDirectory.trim();
                if (!this.downloadDirectory.endsWith("/")) {
                    this.downloadDirectory = String.valueOf(this.downloadDirectory) + "/";
                }
                try {
                    FileUtil.makeDir(this.downloadDirectory);
                } catch (Exception e3) {
                }
                File file = new File(this.downloadDirectory);
                if (!file.exists()) {
                    try {
                        file.mkdirs();
                    } catch (Exception e4) {
                    }
                    if (!file.exists()) {
                        SketchwareUtil.showMessage(getApplicationContext(), "Não foi possível acessar a pasta:\n" + this.downloadDirectory);
                        return;
                    }
                }
                if (!file.isDirectory()) {
                    SketchwareUtil.showMessage(getApplicationContext(), "O caminho configurado não é uma pasta:\n" + file.getAbsolutePath());
                    return;
                }
                final File file2 = new File(file, this.vFilename);
                try {
                    if (file2.exists() && file2.isFile()) {
                        if (file2.length() > 0) {
                            _Task("end");
                            if (this.progressbar1 != null) {
                                this.progressbar1.setVisibility(8);
                            }
                            if (this.progressbar2 != null) {
                                this.progressbar2.setVisibility(8);
                                this.progressbar2.setProgress(0);
                            }
                            if (this.textDownload != null) {
                                this.textDownload.setVisibility(0);
                            }
                            if (z) {
                                SketchwareUtil.showMessage(getApplicationContext(), "Arquivo já baixado. Abrindo instalador...");
                                _Install(file2.getAbsolutePath());
                                return;
                            } else {
                                _DialogDataBaixado();
                                return;
                            }
                        }
                        try {
                            file2.delete();
                        } catch (Exception e5) {
                        }
                    }
                } catch (Exception e6) {
                }
                try {
                    _Task("reset");
                    _Task("start");
                    this.downloadID = PRDownloader.download(this.vUrl, this.downloadDirectory, this.vFilename).build().setOnStartOrResumeListener(new OnStartOrResumeListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.25
                        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.OnStartOrResumeListener
                        public void onStartOrResume() {
                            AppsActivity.this.vResumePause = false;
                        }
                    }).setOnPauseListener(new OnPauseListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.26
                        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.OnPauseListener
                        public void onPause() {
                            AppsActivity.this.vResumePause = false;
                        }
                    }).setOnCancelListener(new OnCancelListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.27
                        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.OnCancelListener
                        public void onCancel() {
                            AppsActivity.this._Task("end");
                            if (AppsActivity.this.progressbar1 != null) {
                                AppsActivity.this.progressbar1.setVisibility(8);
                            }
                            if (AppsActivity.this.progressbar2 != null) {
                                AppsActivity.this.progressbar2.setVisibility(8);
                                AppsActivity.this.progressbar2.setProgress(0);
                            }
                            if (AppsActivity.this.textDownload != null) {
                                AppsActivity.this.textDownload.setVisibility(0);
                            }
                        }
                    }).setOnProgressListener(new OnProgressListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.28
                        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.OnProgressListener
                        public void onProgress(Progress progress) {
                            long j = progress.currentBytes;
                            long j2 = progress.totalBytes;
                            if (j2 > 0) {
                                long j3 = (j * 100) / j2;
                                long j4 = j3 <= 100 ? j3 : 100L;
                                if (j4 < 0) {
                                    j4 = 0;
                                }
                                AppsActivity.this.download_progress = (int) j4;
                                if (AppsActivity.this.textDownload != null) {
                                    AppsActivity.this.textDownload.setVisibility(8);
                                }
                                if (AppsActivity.this.progressbar1 != null) {
                                    AppsActivity.this.progressbar1.setVisibility(0);
                                }
                                if (AppsActivity.this.progressbar2 != null) {
                                    AppsActivity.this.progressbar2.setVisibility(0);
                                    AppsActivity.this.progressbar2.setMax(100);
                                    AppsActivity.this.progressbar2.setProgress((int) j4);
                                }
                            }
                            AppsActivity.this.Current_Size = AppsActivity.this._SizeFormat(j);
                            if (j2 > 0) {
                                AppsActivity.this.Total_Size = AppsActivity.this._SizeFormat(j2);
                            } else {
                                AppsActivity.this.Total_Size = "Desconhecido";
                            }
                        }
                    }).start(new OnDownloadListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.29
                        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.OnDownloadListener
                        public void onDownloadComplete() {
                            AppsActivity.this._Task("end");
                            if (AppsActivity.this.progressbar1 != null) {
                                AppsActivity.this.progressbar1.setVisibility(8);
                            }
                            if (AppsActivity.this.progressbar2 != null) {
                                AppsActivity.this.progressbar2.setVisibility(8);
                                AppsActivity.this.progressbar2.setProgress(0);
                            }
                            if (AppsActivity.this.textDownload != null) {
                                AppsActivity.this.textDownload.setVisibility(0);
                                AppsActivity.this._ViewFadeIn(AppsActivity.this.textDownload, 500.0d);
                            }
                            if (!file2.exists()) {
                                SketchwareUtil.showMessage(AppsActivity.this.getApplicationContext(), "O download terminou, mas o arquivo não foi encontrado.\n\n" + file2.getAbsolutePath());
                                return;
                            }
                            if (!file2.isFile()) {
                                SketchwareUtil.showMessage(AppsActivity.this.getApplicationContext(), "O arquivo baixado é inválido.");
                                return;
                            }
                            if (file2.length() <= 0) {
                                SketchwareUtil.showMessage(AppsActivity.this.getApplicationContext(), "O arquivo baixado está vazio ou corrompido.");
                                try {
                                    file2.delete();
                                } catch (Exception e7) {
                                }
                            } else if (z) {
                                AppsActivity.this._Install(file2.getAbsolutePath());
                            } else {
                                AppsActivity.this._DialogDataBaixado();
                            }
                        }

                        @Override // com.jatodoshackers.returnsffh4v151.AppsActivity.OnDownloadListener
                        public void onError(Error error) {
                            AppsActivity.this._Task("end");
                            if (AppsActivity.this.progressbar1 != null) {
                                AppsActivity.this.progressbar1.setVisibility(8);
                            }
                            if (AppsActivity.this.progressbar2 != null) {
                                AppsActivity.this.progressbar2.setVisibility(8);
                                AppsActivity.this.progressbar2.setProgress(0);
                            }
                            if (AppsActivity.this.textDownload != null) {
                                AppsActivity.this.textDownload.setVisibility(0);
                            }
                            String str3 = "Unknown error";
                            if (error != null && error.isServerError()) {
                                str3 = "Server Error: " + error.getServerErrorMessage();
                                SketchwareUtil.showMessage(AppsActivity.this.getApplicationContext(), "Ocorreu um erro no servidor.");
                            } else if (error != null && error.isConnectionError()) {
                                Throwable connectionException = error.getConnectionException();
                                if (connectionException != null) {
                                    str3 = "Connection Error: " + connectionException.getMessage();
                                } else {
                                    str3 = "Connection Error";
                                }
                                SketchwareUtil.showMessage(AppsActivity.this.getApplicationContext(), "Sem internet");
                                try {
                                    AppsActivity.this.zx.setTitle("465");
                                    AppsActivity.this.zx.setMessage("Ocorreu um erro em nosso sistema. Talvez seja uma falha na sua conexão. Se não for o caso, o problema pode estar em nossa rede :(");
                                    AppsActivity.this.zx.setPositiveButton("Ok", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.29.1
                                        @Override // android.content.DialogInterface.OnClickListener
                                        public void onClick(DialogInterface dialogInterface, int i) {
                                            dialogInterface.dismiss();
                                        }
                                    });
                                    AppsActivity.this.zx.create().show();
                                } catch (Exception e7) {
                                }
                            } else {
                                SketchwareUtil.showMessage(AppsActivity.this.getApplicationContext(), "Não foi possível realizar o download.");
                            }
                            AppsActivity.this.debug_string = str3;
                        }
                    });
                } catch (Exception e7) {
                    _Task("end");
                    SketchwareUtil.showMessage(getApplicationContext(), "Erro ao realizar download:\n" + e7.toString());
                } catch (OutOfMemoryError e8) {
                    _Task("end");
                    SketchwareUtil.showMessage(getApplicationContext(), "Memória insuficiente.");
                }
            } catch (MalformedURLException e9) {
                SketchwareUtil.showMessage(getApplicationContext(), "URL inválida.");
            }
        }
    }

    public void _TransitionManager(View view, double d) {
        AutoTransition autoTransition = new AutoTransition();
        autoTransition.setDuration((long) d);
        autoTransition.setInterpolator((TimeInterpolator) new DecelerateInterpolator());
        TransitionManager.beginDelayedTransition((LinearLayout) view, autoTransition);
    }

    public void _Ripple_Drawable(View view, String str) {
        view.setBackground(new RippleDrawable(new ColorStateList(new int[][]{new int[0]}, new int[]{Color.parseColor(str)}), null, null));
    }

    public void _Install(String str) {
        File file;
        Uri uriFromFile;
        if (str != null) {
            try {
                try {
                    if (!str.trim().equals("")) {
                        String strTrim = str.trim();
                        if (this.downloadDirectory == null || this.downloadDirectory.trim().equals("")) {
                            this.downloadDirectory = FileUtil.getExternalStorageDir().concat("/Jato Downloads/");
                        }
                        if (!this.downloadDirectory.endsWith("/")) {
                            this.downloadDirectory = String.valueOf(this.downloadDirectory) + "/";
                        }
                        if (strTrim.startsWith("/")) {
                            file = new File(strTrim);
                        } else {
                            file = new File(this.downloadDirectory, strTrim);
                        }
                        if (!file.exists()) {
                            SketchwareUtil.showMessage(getApplicationContext(), "APK não encontrado.\n\nCaminho procurado:\n" + file.getAbsolutePath() + "\n\nPasta configurada:\n" + this.downloadDirectory);
                            return;
                        }
                        if (!file.isFile()) {
                            SketchwareUtil.showMessage(getApplicationContext(), "O caminho encontrado não é um arquivo:\n" + file.getAbsolutePath());
                            return;
                        }
                        if (file.length() <= 0) {
                            SketchwareUtil.showMessage(getApplicationContext(), "O APK está vazio ou corrompido.");
                            return;
                        }
                        if (!file.getName().toLowerCase(Locale.US).endsWith(".apk")) {
                            SketchwareUtil.showMessage(getApplicationContext(), "O arquivo não possui extensão .apk.");
                            return;
                        }
                        if (Build.VERSION.SDK_INT >= 26 && !getPackageManager().canRequestPackageInstalls()) {
                            try {
                                Intent intent = new Intent("android.settings.MANAGE_UNKNOWN_APP_SOURCES");
                                intent.setData(Uri.parse("package:" + getPackageName()));
                                startActivity(intent);
                                SketchwareUtil.showMessage(getApplicationContext(), "Ative 'Permitir desta fonte' e depois toque novamente.");
                                return;
                            } catch (Exception e) {
                                SketchwareUtil.showMessage(getApplicationContext(), "Não foi possível abrir a permissão de instalação.");
                                return;
                            }
                        }
                        if (Build.VERSION.SDK_INT >= 24) {
                            uriFromFile = FileProvider.getUriForFile(getApplicationContext(), String.valueOf(getPackageName()) + ".provider", file);
                        } else {
                            uriFromFile = Uri.fromFile(file);
                        }
                        Intent intent2 = new Intent("android.intent.action.VIEW");
                        intent2.setDataAndType(uriFromFile, "application/vnd.android.package-archive");
                        intent2.addFlags(268435456);
                        intent2.addFlags(1);
                        startActivity(intent2);
                        return;
                    }
                } catch (Exception e2) {
                    SketchwareUtil.showMessage(getApplicationContext(), "Erro ao abrir o APK:\n" + e2.toString());
                    return;
                }
            } catch (ActivityNotFoundException e3) {
                SketchwareUtil.showMessage(getApplicationContext(), "Não foi encontrado um instalador de APK neste aparelho.");
                return;
            } catch (IllegalArgumentException e4) {
                SketchwareUtil.showMessage(getApplicationContext(), "Erro no FileProvider:\n" + e4.toString());
                return;
            } catch (SecurityException e5) {
                SketchwareUtil.showMessage(getApplicationContext(), "Sem permissão para abrir o APK:\n" + e5.toString());
                return;
            }
        }
        SketchwareUtil.showMessage(getApplicationContext(), "Caminho do APK vazio.");
    }

    public void _StartTransitionActivity(Intent intent, View view, String str) {
        view.setTransitionName(str);
        startActivity(intent, ActivityOptions.makeSceneTransitionAnimation(this, view, str).toBundle());
    }

    public void _BtnDownloaf() {
    }

    public void _ViewFadeIn(View view, double d) {
        AlphaAnimation alphaAnimation = new AlphaAnimation(0.0f, 1.0f);
        alphaAnimation.setDuration((long) d);
        AnimationSet animationSet = new AnimationSet(true);
        animationSet.addAnimation(alphaAnimation);
        view.startAnimation(animationSet);
    }

    public void _Linkify(TextView textView, String str) {
        textView.setClickable(true);
        Linkify.addLinks(textView, 1);
        textView.setLinkTextColor(Color.parseColor("#" + str.replace("#", "")));
        textView.setLinksClickable(true);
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
            this.prog = new ProgressDialog(AppsActivity.this);
            this.prog.setProgressStyle(1);
            this.prog.setMax(100);
            this.prog.setIndeterminate(false);
            this.prog.setCancelable(false);
            this.prog.setCanceledOnTouchOutside(false);
            this.prog.setTitle(AppsActivity.this.getIntent().getStringExtra("nomeapp"));
            this.prog.setMessage("Baixando arquivo");
            this.prog.show();
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        public String doInBackground(String... strArr) {
            InputStream inputStream;
            try {
                this.filename = URLUtil.guessFileName(strArr[0], null, null);
                this.prog.setMessage("\nAtualizando aplicativo: ".concat(this.filename));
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
                    InputStream inputStream2 = httpURLConnection.getInputStream();
                    this.size = httpURLConnection.getContentLength();
                    inputStream = inputStream2;
                } else {
                    this.result = "There was an error";
                    inputStream = null;
                }
                FileOutputStream fileOutputStream = new FileOutputStream(new File(FileUtil.getExternalStorageDir().concat("/Jato Downloads/").concat(AppsActivity.this.getIntent().getStringExtra("nomepath"))));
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
            AppsActivity.this._Install("/Jato Downloads/".concat(AppsActivity.this.getIntent().getStringExtra("nomepath")));
            this.prog.dismiss();
        }
    }

    public void _DownUpdate() {
    }

    public void _refresh() {
        for (int i = 0; i < this.string.size() + 1; i++) {
            this.string.clear();
            _ViewFadeIn(this.linear2, 500.0d);
        }
    }

    public void _ripple_on_linear(View view, String str, String str2) {
        view.setBackground(new RippleDrawable(new ColorStateList(new int[][]{new int[0]}, new int[]{Color.parseColor(str)}), new ColorDrawable(Color.parseColor(str2)), null));
    }

    public void _TextDatas() {
        this.textviewAtualizado.setText(getIntent().getStringExtra("textatualizado"));
        Glide.with(getApplicationContext()).load(Uri.parse(getIntent().getStringExtra("imagemsegura"))).into(this.imageview9);
        Glide.with(getApplicationContext()).load(Uri.parse(getIntent().getStringExtra("imagemfolders"))).into(this.imageview14);
        this.textviewSeguro.setText(getIntent().getStringExtra("textseguro"));
        this.textviewData.setText(getIntent().getStringExtra("textdata"));
        Glide.with(getApplicationContext()).load(Uri.parse(getIntent().getStringExtra("imagemsegura"))).into(this.imageview9);
        Glide.with(getApplicationContext()).load(Uri.parse(getIntent().getStringExtra("imagemversoes"))).into(this.imageview13);
    }

    public void _DialogDataBaixado() {
        _ViewFadeIn(this.linear_datavideo, 700.0d);
        this.dgbaixad.setTitle("Informações");
        this.dgbaixad.setMessage(getIntent().getStringExtra("dgdownsucess"));
        this.dgbaixad.setPositiveButton("Ok", new DialogInterface.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.30
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
            }
        });
        this.dgbaixad.create().show();
    }

    public void _checkdows() {
        if (getIntent().getStringExtra("mostrartutorial").equals("sim")) {
            this.x = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.31
                @Override // java.util.TimerTask, java.lang.Runnable
                public void run() {
                    AppsActivity.this.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.AppsActivity.31.1
                        @Override // java.lang.Runnable
                        public void run() {
                            if (FileUtil.isExistFile(AppsActivity.this.downloadDirectory.concat(AppsActivity.this.getIntent().getStringExtra("nomepath")))) {
                                AppsActivity.this.linear_datavideo.setVisibility(0);
                            } else {
                                AppsActivity.this.linear_datavideo.setVisibility(8);
                                FileUtil.makeDir(AppsActivity.this.downloadDirectory);
                            }
                        }
                    });
                }
            };
            this._timer.scheduleAtFixedRate(this.x, 0L, 100L);
        } else {
            this.linear_datavideo.setVisibility(8);
        }
    }

    public void _CriarJatoDownloads() {
        if (Build.VERSION.SDK_INT >= 30 && !Environment.isExternalStorageManager()) {
            try {
                Intent intent = new Intent("android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION");
                intent.setData(Uri.parse("package:" + getPackageName()));
                startActivity(intent);
            } catch (Exception e) {
                try {
                    startActivity(new Intent("android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"));
                } catch (Exception e2) {
                    SketchwareUtil.showMessage(getApplicationContext(), "Não foi possível abrir a permissão de arquivos.");
                }
            }
            SketchwareUtil.showMessage(getApplicationContext(), "Permita o acesso aos arquivos e tente novamente.");
            return;
        }
        File file = new File(Environment.getExternalStorageDirectory(), "Jato Downloads");
        try {
            if (!file.exists()) {
                if (file.mkdirs()) {
                    SketchwareUtil.showMessage(getApplicationContext(), "Pasta Jato Downloads criada.");
                } else {
                    SketchwareUtil.showMessage(getApplicationContext(), "Não foi possível criar a pasta.");
                }
            } else {
                SketchwareUtil.showMessage(getApplicationContext(), "Pasta Jato Downloads pronta.");
            }
        } catch (Exception e3) {
            SketchwareUtil.showMessage(getApplicationContext(), "Erro: " + e3.getMessage());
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
