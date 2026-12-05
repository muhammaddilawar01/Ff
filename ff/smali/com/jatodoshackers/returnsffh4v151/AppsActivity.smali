###### Class com.jatodoshackers.returnsffh4v151.AppsActivity (com.jatodoshackers.returnsffh4v151.AppsActivity)
.class public Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$AppDbHelper;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Constants;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DatabaseOpenHelper;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DbHelper;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DefaultExecutorSupplier;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DefaultHttpClient;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadExecutor;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadFutureTask;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRunnable;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ExecutorSupplier;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadRandomAccessFile;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$MainThreadExecutor;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$NoOpsDbHelper;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnCancelListener;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnDownloadListener;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnPauseListener;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnProgressListener;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnStartOrResumeListener;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloader;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PriorityThreadFactory;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Progress;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgressHandler;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$RequestBuilder;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Response;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$SynchronousCall;,
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Utils;
    }
.end annotation


# instance fields
.field private Current_Size:Ljava/lang/String;

.field private TextoNovidad:Landroid/widget/TextView;

.field private Total_Size:Ljava/lang/String;

.field private _net_request_listener:Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;

.field private _timer:Ljava/util/Timer;

.field private appname:Landroid/widget/TextView;

.field private bk:Landroid/app/AlertDialog$Builder;

.field private button1:Landroid/widget/Button;

.field private button2:Landroid/widget/Button;

.field private cardview1:Landroidx/cardview/widget/CardView;

.field private cardview2:Landroidx/cardview/widget/CardView;

.field private cardview3:Landroidx/cardview/widget/CardView;

.field private cardview4:Landroidx/cardview/widget/CardView;

.field private debug_string:Ljava/lang/String;

.field private dele:Landroid/app/AlertDialog$Builder;

.field private delet:Landroid/content/Intent;

.field private delete:Landroid/app/AlertDialog$Builder;

.field private dgbaixad:Landroid/app/AlertDialog$Builder;

.field private dginstall:Landroid/app/AlertDialog$Builder;

.field private downloadDirectory:Ljava/lang/String;

.field downloadID:I

.field private download_progress:D

.field private dt:Landroid/app/AlertDialog$Builder;

.field private hscroll3:Landroid/widget/HorizontalScrollView;

.field private hscroll4:Landroid/widget/HorizontalScrollView;

.field private im1:Landroid/widget/ImageView;

.field private im2:Landroid/widget/ImageView;

.field private im3:Landroid/widget/ImageView;

.field private im4:Landroid/widget/ImageView;

.field private imageview10:Landroid/widget/ImageView;

.field private imageview11:Landroid/widget/ImageView;

.field private imageview13:Landroid/widget/ImageView;

.field private imageview14:Landroid/widget/ImageView;

.field private imageview15:Landroid/widget/ImageView;

.field private imageview3:Landroid/widget/ImageView;

.field private imageview4:Landroid/widget/ImageView;

.field private imageview5:Landroid/widget/ImageView;

.field private imageview6:Landroid/widget/ImageView;

.field private imageview9:Landroid/widget/ImageView;

.field private in:Landroid/content/Intent;

.field private inf:Landroid/app/AlertDialog$Builder;

.field private iniciar:Landroid/content/Intent;

.field private intent:Landroid/content/Intent;

.field private jatointent:Landroid/content/Intent;

.field private l:Ljava/util/TimerTask;

.field private linear1:Landroid/widget/LinearLayout;

.field private linear11:Landroid/widget/LinearLayout;

.field private linear12:Landroid/widget/LinearLayout;

.field private linear13:Landroid/widget/LinearLayout;

.field private linear2:Landroid/widget/LinearLayout;

.field private linear26:Landroid/widget/LinearLayout;

.field private linear28:Landroid/widget/LinearLayout;

.field private linear29:Landroid/widget/LinearLayout;

.field private linear3:Landroid/widget/LinearLayout;

.field private linear39:Landroid/widget/LinearLayout;

.field private linear4:Landroid/widget/LinearLayout;

.field private linear40:Landroid/widget/LinearLayout;

.field private linear41:Landroid/widget/LinearLayout;

.field private linear42:Landroid/widget/LinearLayout;

.field private linear43:Landroid/widget/LinearLayout;

.field private linear44:Landroid/widget/LinearLayout;

.field private linear45:Landroid/widget/LinearLayout;

.field private linear5:Landroid/widget/LinearLayout;

.field private linear6:Landroid/widget/LinearLayout;

.field private linear7:Landroid/widget/LinearLayout;

.field private linear8:Landroid/widget/LinearLayout;

.field private linear9:Landroid/widget/LinearLayout;

.field private linear_baixado:Landroid/widget/LinearLayout;

.field private linear_datavideo:Landroid/widget/LinearLayout;

.field private linearapp_view:Landroid/widget/LinearLayout;

.field private lineardata_view:Landroid/widget/LinearLayout;

.field private listMap:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field private lq:Ljava/util/TimerTask;

.field private net:Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;

.field private pp:Landroid/content/SharedPreferences;

.field private progressbar1:Landroid/widget/ProgressBar;

.field private progressbar2:Landroid/widget/ProgressBar;

.field private r:Ljava/util/TimerTask;

.field private sobre:Landroid/content/Intent;

.field private string:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private switch1:Landroid/widget/Switch;

.field private tb:Landroid/content/Intent;

.field private textDownload:Landroid/widget/TextView;

.field private textViewFf:Landroid/widget/TextView;

.field private textview10:Landroid/widget/TextView;

.field private textview12:Landroid/widget/TextView;

.field private textview20:Landroid/widget/TextView;

.field private textview23:Landroid/widget/TextView;

.field private textview26:Landroid/widget/TextView;

.field private textview27:Landroid/widget/TextView;

.field private textview29:Landroid/widget/TextView;

.field private textview3:Landroid/widget/TextView;

.field private textview8:Landroid/widget/TextView;

.field private textviewAtualizado:Landroid/widget/TextView;

.field private textviewData:Landroid/widget/TextView;

.field private textviewSeguro:Landroid/widget/TextView;

.field private textviewVersions:Landroid/widget/TextView;

.field private tin:Ljava/util/TimerTask;

.field private toolbar:Landroid/widget/LinearLayout;

.field private tts:Ljava/util/TimerTask;

.field private uri:Ljava/lang/String;

.field private vFilename:Ljava/lang/String;

.field private vResumePause:Z

.field private vUrl:Ljava/lang/String;

.field private vd:Landroid/content/Intent;

.field private vscroll1:Landroid/widget/ScrollView;

.field private x:Ljava/util/TimerTask;

.field private zx:Landroid/app/AlertDialog$Builder;


# direct methods
.method public constructor <init>()V
    .registers 3

    .prologue
    .line 62
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 64
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->_timer:Ljava/util/Timer;

    .line 66
    const-string v0, ""

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->vUrl:Ljava/lang/String;

    .line 67
    const-string v0, ""

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->vFilename:Ljava/lang/String;

    .line 68
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->vResumePause:Z

    .line 69
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->download_progress:D

    .line 70
    const-string v0, ""

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->Current_Size:Ljava/lang/String;

    .line 71
    const-string v0, ""

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->Total_Size:Ljava/lang/String;

    .line 72
    const-string v0, ""

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->debug_string:Ljava/lang/String;

    .line 73
    const-string v0, ""

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->downloadDirectory:Ljava/lang/String;

    .line 74
    const-string v0, ""

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->uri:Ljava/lang/String;

    .line 76
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->listMap:Ljava/util/ArrayList;

    .line 77
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->string:Ljava/util/ArrayList;

    .line 150
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->jatointent:Landroid/content/Intent;

    .line 152
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->sobre:Landroid/content/Intent;

    .line 153
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->intent:Landroid/content/Intent;

    .line 161
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->tb:Landroid/content/Intent;

    .line 162
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->in:Landroid/content/Intent;

    .line 164
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->iniciar:Landroid/content/Intent;

    .line 166
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->delet:Landroid/content/Intent;

    .line 173
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->vd:Landroid/content/Intent;

    .line 62
    return-void
.end method

.method static synthetic access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 73
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->downloadDirectory:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/app/AlertDialog$Builder;
    .registers 2

    .prologue
    .line 159
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->dele:Landroid/app/AlertDialog$Builder;

    return-object v0
.end method

.method static synthetic access$10(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;
    .registers 2

    .prologue
    .line 152
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->sobre:Landroid/content/Intent;

    return-object v0
.end method

.method static synthetic access$11(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/ImageView;
    .registers 2

    .prologue
    .line 146
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->im1:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic access$12(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/ImageView;
    .registers 2

    .prologue
    .line 147
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->im2:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic access$13(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/ImageView;
    .registers 2

    .prologue
    .line 148
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->im3:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic access$14(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Z)V
    .registers 2

    .prologue
    .line 68
    iput-boolean p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->vResumePause:Z

    return-void
.end method

.method static synthetic access$15(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/ProgressBar;
    .registers 2

    .prologue
    .line 127
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->progressbar1:Landroid/widget/ProgressBar;

    return-object v0
.end method

.method static synthetic access$16(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/ProgressBar;
    .registers 2

    .prologue
    .line 133
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->progressbar2:Landroid/widget/ProgressBar;

    return-object v0
.end method

.method static synthetic access$17(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/TextView;
    .registers 2

    .prologue
    .line 126
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->textDownload:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$18(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;D)V
    .registers 4

    .prologue
    .line 69
    iput-wide p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->download_progress:D

    return-void
.end method

.method static synthetic access$19(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 70
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->Current_Size:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$2(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/ImageView;
    .registers 2

    .prologue
    .line 85
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->imageview5:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic access$20(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 71
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->Total_Size:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$21(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/app/AlertDialog$Builder;
    .registers 2

    .prologue
    .line 156
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->zx:Landroid/app/AlertDialog$Builder;

    return-object v0
.end method

.method static synthetic access$22(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 72
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->debug_string:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$23(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/LinearLayout;
    .registers 2

    .prologue
    .line 122
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->linear_datavideo:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method static synthetic access$3(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;
    .registers 2

    .prologue
    .line 161
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->tb:Landroid/content/Intent;

    return-object v0
.end method

.method static synthetic access$4(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;
    .registers 2

    .prologue
    .line 162
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->in:Landroid/content/Intent;

    return-object v0
.end method

.method static synthetic access$5(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;
    .registers 2

    .prologue
    .line 153
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->intent:Landroid/content/Intent;

    return-object v0
.end method

.method static synthetic access$6(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/ImageView;
    .registers 2

    .prologue
    .line 95
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->im4:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic access$7(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;
    .registers 2

    .prologue
    .line 173
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->vd:Landroid/content/Intent;

    return-object v0
.end method

.method static synthetic access$8(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Landroid/content/Intent;)V
    .registers 2

    .prologue
    .line 166
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->delet:Landroid/content/Intent;

    return-void
.end method

.method static synthetic access$9(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;
    .registers 2

    .prologue
    .line 166
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->delet:Landroid/content/Intent;

    return-object v0
.end method

.method private initialize(Landroid/os/Bundle;)V
    .registers 4

    .prologue
    .line 200
    const v0, 0x7f0803d4

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->toolbar:Landroid/widget/LinearLayout;

    .line 201
    const v0, 0x7f0801c3

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->linear1:Landroid/widget/LinearLayout;

    .line 202
    const v0, 0x7f080179

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->imageview4:Landroid/widget/ImageView;

    .line 203
    const v0, 0x7f0801c6

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->linear11:Landroid/widget/LinearLayout;

    .line 204
    const v0, 0x7f08031f

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->switch1:Landroid/widget/Switch;

    .line 205
    const v0, 0x7f08016b

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->imageview10:Landroid/widget/ImageView;

    .line 206
    const v0, 0x7f08017a

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->imageview5:Landroid/widget/ImageView;

    .line 207
    const v0, 0x7f08040b

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->vscroll1:Landroid/widget/ScrollView;

    .line 208
    const v0, 0x7f0801cf

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->linear2:Landroid/widget/LinearLayout;

    .line 209
    const v0, 0x7f0801dc

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->linear3:Landroid/widget/LinearLayout;

    .line 210
    const v0, 0x7f080201

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->linear7:Landroid/widget/LinearLayout;

    .line 211
    const v0, 0x7f080213

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->linear9:Landroid/widget/LinearLayout;

    .line 212
    const v0, 0x7f0801d7

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->linear26:Landroid/widget/LinearLayout;

    .line 213
    const v0, 0x7f0801e7

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->linear4:Landroid/widget/LinearLayout;

    .line 214
    const v0, 0x7f0801e9

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->linear41:Landroid/widget/LinearLayout;

    .line 215
    const v0, 0x7f0800bd

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/cardview/widget/CardView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->cardview1:Landroidx/cardview/widget/CardView;

    .line 216
    const v0, 0x7f080167

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->im4:Landroid/widget/ImageView;

    .line 217
    const v0, 0x7f0801f2

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->linear5:Landroid/widget/LinearLayout;

    .line 218
    const v0, 0x7f0801f9

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->linear6:Landroid/widget/LinearLayout;

    .line 219
    const v0, 0x7f0803a2

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->textview3:Landroid/widget/TextView;

    .line 220
    const v0, 0x7f0801ec

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->linear44:Landroid/widget/LinearLayout;

    .line 221
    const v0, 0x7f080072

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->appname:Landroid/widget/TextView;

    .line 222
    const v0, 0x7f080399

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->textview20:Landroid/widget/TextView;

    .line 223
    const v0, 0x7f08016c

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->imageview11:Landroid/widget/ImageView;

    .line 224
    const v0, 0x7f0803a1

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->textview29:Landroid/widget/TextView;

    .line 225
    const v0, 0x7f080381

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->textViewFf:Landroid/widget/TextView;

    .line 226
    const v0, 0x7f08015b

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/HorizontalScrollView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->hscroll4:Landroid/widget/HorizontalScrollView;

    .line 227
    const v0, 0x7f0801ed

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->linear45:Landroid/widget/LinearLayout;

    .line 228
    const v0, 0x7f080208

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->linear8:Landroid/widget/LinearLayout;

    .line 229
    const v0, 0x7f080390

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->textview12:Landroid/widget/TextView;

    .line 230
    const v0, 0x7f0801e6

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->linear39:Landroid/widget/LinearLayout;

    .line 231
    const v0, 0x7f08039f

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->textview26:Landroid/widget/TextView;

    .line 232
    const v0, 0x7f080221

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->linearapp_view:Landroid/widget/LinearLayout;

    .line 233
    const v0, 0x7f080222

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->lineardata_view:Landroid/widget/LinearLayout;

    .line 234
    const v0, 0x7f080178

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->imageview3:Landroid/widget/ImageView;

    .line 235
    const v0, 0x7f0803c4

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->textviewAtualizado:Landroid/widget/TextView;

    .line 236
    const v0, 0x7f08017e

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->imageview9:Landroid/widget/ImageView;

    .line 237
    const v0, 0x7f0803c6

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->textviewSeguro:Landroid/widget/TextView;

    .line 238
    const v0, 0x7f08016e

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->imageview13:Landroid/widget/ImageView;

    .line 239
    const v0, 0x7f0803c7

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->textviewVersions:Landroid/widget/TextView;

    .line 240
    const v0, 0x7f08016f

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->imageview14:Landroid/widget/ImageView;

    .line 241
    const v0, 0x7f0803c5

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->textviewData:Landroid/widget/TextView;

    .line 242
    const v0, 0x7f0801ea

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->linear42:Landroid/widget/LinearLayout;

    .line 243
    const v0, 0x7f08021b

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->linear_datavideo:Landroid/widget/LinearLayout;

    .line 244
    const v0, 0x7f0801eb

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->linear43:Landroid/widget/LinearLayout;

    .line 245
    const v0, 0x7f0801e8

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->linear40:Landroid/widget/LinearLayout;

    .line 246
    const v0, 0x7f08021a

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->linear_baixado:Landroid/widget/LinearLayout;

    .line 247
    const v0, 0x7f080376

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->textDownload:Landroid/widget/TextView;

    .line 248
    const v0, 0x7f0802ae

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->progressbar1:Landroid/widget/ProgressBar;

    .line 249
    const v0, 0x7f080099

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->button1:Landroid/widget/Button;

    .line 250
    const v0, 0x7f08039c

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->textview23:Landroid/widget/TextView;

    .line 251
    const v0, 0x7f0800a6

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->button2:Landroid/widget/Button;

    .line 252
    const v0, 0x7f080170

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->imageview15:Landroid/widget/ImageView;

    .line 253
    const v0, 0x7f0803a0

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->textview27:Landroid/widget/TextView;

    .line 254
    const v0, 0x7f0802af

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->progressbar2:Landroid/widget/ProgressBar;

    .line 255
    const v0, 0x7f0801da

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->linear28:Landroid/widget/LinearLayout;

    .line 256
    const v0, 0x7f0801c7

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->linear12:Landroid/widget/LinearLayout;

    .line 257
    const v0, 0x7f08015a

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/HorizontalScrollView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->hscroll3:Landroid/widget/HorizontalScrollView;

    .line 258
    const v0, 0x7f0803c2

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->textview8:Landroid/widget/TextView;

    .line 259
    const v0, 0x7f08001d

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->TextoNovidad:Landroid/widget/TextView;

    .line 260
    const v0, 0x7f08038e

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->textview10:Landroid/widget/TextView;

    .line 261
    const v0, 0x7f0801c8

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->linear13:Landroid/widget/LinearLayout;

    .line 262
    const v0, 0x7f08017b

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->imageview6:Landroid/widget/ImageView;

    .line 263
    const v0, 0x7f0801db

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->linear29:Landroid/widget/LinearLayout;

    .line 264
    const v0, 0x7f0800be

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/cardview/widget/CardView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->cardview2:Landroidx/cardview/widget/CardView;

    .line 265
    const v0, 0x7f0800bf

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/cardview/widget/CardView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->cardview3:Landroidx/cardview/widget/CardView;

    .line 266
    const v0, 0x7f0800c0

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/cardview/widget/CardView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->cardview4:Landroidx/cardview/widget/CardView;

    .line 267
    const v0, 0x7f080164

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->im1:Landroid/widget/ImageView;

    .line 268
    const v0, 0x7f080165

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->im2:Landroid/widget/ImageView;

    .line 269
    const v0, 0x7f080166

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->im3:Landroid/widget/ImageView;

    .line 270
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;

    invoke-direct {v0, p0}, Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->net:Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;

    .line 271
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->zx:Landroid/app/AlertDialog$Builder;

    .line 272
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->dginstall:Landroid/app/AlertDialog$Builder;

    .line 273
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->dele:Landroid/app/AlertDialog$Builder;

    .line 274
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->bk:Landroid/app/AlertDialog$Builder;

    .line 275
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->delete:Landroid/app/AlertDialog$Builder;

    .line 276
    const-string v0, "pp"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->pp:Landroid/content/SharedPreferences;

    .line 277
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->dt:Landroid/app/AlertDialog$Builder;

    .line 278
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->inf:Landroid/app/AlertDialog$Builder;

    .line 279
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->dgbaixad:Landroid/app/AlertDialog$Builder;

    .line 281
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->imageview4:Landroid/widget/ImageView;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 288
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->imageview10:Landroid/widget/ImageView;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 314
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->imageview5:Landroid/widget/ImageView;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 370
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->im4:Landroid/widget/ImageView;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$4;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$4;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 379
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->linear_datavideo:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$5;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$5;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 388
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->linear40:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$6;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$6;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 395
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->button1:Landroid/widget/Button;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$7;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$7;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 406
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->button2:Landroid/widget/Button;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$8;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$8;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 413
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->linear12:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$9;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$9;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 425
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->im1:Landroid/widget/ImageView;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$10;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$10;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 437
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->im2:Landroid/widget/ImageView;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$11;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$11;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 449
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->im3:Landroid/widget/ImageView;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$12;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$12;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 461
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$13;

    invoke-direct {v0, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$13;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->_net_request_listener:Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;

    .line 478
    return-void
.end method

.method private initializeLogic()V
    .registers 63

    .prologue
    .line 492
    .line 493
    invoke-virtual/range {p0 .. p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->density:F

    .line 495
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x15

    if-lt v7, v8, :cond_24

    .line 496
    invoke-virtual/range {p0 .. p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getWindow()Landroid/view/Window;

    move-result-object v7

    const v8, -0xfaf5ec

    invoke-virtual {v7, v8}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 497
    invoke-virtual/range {p0 .. p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getWindow()Landroid/view/Window;

    move-result-object v7

    const v8, -0xfaf5ec

    invoke-virtual {v7, v8}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 500
    :cond_24
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x1c

    if-gt v7, v8, :cond_43

    .line 503
    const-string v7, "android.permission.WRITE_EXTERNAL_STORAGE"

    .line 501
    move-object/from16 v0, p0

    invoke-static {v0, v7}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v7

    if-eqz v7, :cond_43

    .line 508
    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/String;

    const/4 v8, 0x0

    const-string v9, "android.permission.WRITE_EXTERNAL_STORAGE"

    aput-object v9, v7, v8

    .line 509
    const/16 v8, 0x1b59

    .line 506
    move-object/from16 v0, p0

    invoke-static {v0, v7, v8}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    .line 616
    :cond_43
    new-instance v9, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    move-object/from16 v0, p0

    move-object/from16 v1, p0

    invoke-direct {v9, v0, v6, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;FLandroid/app/Activity;)V

    .line 1326
    :try_start_4c
    new-instance v6, Lorg/json/JSONObject;

    .line 1327
    invoke-virtual/range {p0 .. p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v7

    .line 1328
    const-string v8, "produto_json"

    invoke-virtual {v7, v8}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1326
    invoke-direct {v6, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_5b
    .catch Ljava/lang/Exception; {:try_start_4c .. :try_end_5b} :catch_a02

    .line 1345
    const-string v7, "name"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1346
    const-string v8, "Download"

    .line 1344
    invoke-virtual {v9, v7, v8}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->clean(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v47

    .line 1351
    const-string v7, "description"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1352
    const-string v8, "Sem descri\u00e7\u00e3o."

    .line 1350
    invoke-virtual {v9, v7, v8}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->clean(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    .line 1357
    const-string v7, "tag"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1358
    const-string v8, "APLICATIVO"

    .line 1356
    invoke-virtual {v9, v7, v8}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->clean(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 1363
    const-string v7, "version"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1364
    const-string v8, "\u2014"

    .line 1362
    invoke-virtual {v9, v7, v8}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->clean(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 1369
    const-string v7, "launch_date"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1370
    const-string v8, "N\u00e3o informado"

    .line 1368
    invoke-virtual {v9, v7, v8}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->clean(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 1375
    const-string v7, "update_date"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1376
    const-string v8, "N\u00e3o informado"

    .line 1374
    invoke-virtual {v9, v7, v8}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->clean(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 1381
    const-string v7, "sender"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1382
    const-string v8, "Equipe Jato"

    .line 1380
    invoke-virtual {v9, v7, v8}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->clean(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 1386
    const-string v7, "icon"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    .line 1389
    const-string v7, "download_url"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v45

    .line 1393
    const-string v7, "video_url"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1394
    const-string v8, ""

    .line 1392
    invoke-virtual {v9, v7, v8}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->clean(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    .line 1399
    const-string v7, "filename"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1398
    invoke-virtual {v9, v7}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->safeFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v48

    .line 1406
    const-string v7, "package_name"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1407
    const-string v8, ""

    .line 1405
    invoke-virtual {v9, v7, v8}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->clean(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 1411
    new-instance v16, Ljava/util/ArrayList;

    invoke-direct/range {v16 .. v16}, Ljava/util/ArrayList;-><init>()V

    .line 1414
    const-string v7, "gallery"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    .line 1416
    if-eqz v7, :cond_f1

    .line 1418
    const/4 v6, 0x0

    .line 1419
    :goto_eb
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v8

    .line 1417
    if-lt v6, v8, :cond_a13

    .line 1434
    :cond_f1
    invoke-virtual/range {v16 .. v16}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-nez v6, :cond_108

    .line 1435
    if-eqz v17, :cond_108

    .line 1436
    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    const-string v7, ""

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_108

    .line 1438
    invoke-virtual/range {v16 .. v17}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1448
    :cond_108
    const-string v6, "download"

    .line 1447
    move-object/from16 v0, p0

    invoke-virtual {v0, v6}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v28

    .line 1446
    check-cast v28, Landroid/app/DownloadManager;

    .line 1453
    const-string v6, "jato_downloads"

    .line 1454
    const/4 v7, 0x0

    .line 1452
    move-object/from16 v0, p0

    invoke-virtual {v0, v6, v7}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v34

    .line 1458
    new-instance v6, Ljava/io/File;

    .line 1461
    sget-object v7, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    .line 1460
    invoke-static {v7}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v7

    .line 1463
    const-string v8, "Jato Downloads"

    .line 1458
    invoke-direct {v6, v7, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1466
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v7

    if-nez v7, :cond_131

    .line 1467
    invoke-virtual {v6}, Ljava/io/File;->mkdirs()Z

    .line 1471
    :cond_131
    new-instance v24, Ljava/io/File;

    move-object/from16 v0, v24

    move-object/from16 v1, v48

    invoke-direct {v0, v6, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1477
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "download_id_"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1478
    move-object/from16 v0, v48

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 1477
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v35

    .line 1485
    new-instance v59, Landroid/widget/FrameLayout;

    move-object/from16 v0, v59

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1489
    const/4 v6, 0x3

    new-array v6, v6, [I

    fill-array-data v6, :array_ac4

    .line 1488
    invoke-virtual {v9, v6}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->gradient([I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    .line 1487
    move-object/from16 v0, v59

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1499
    new-instance v6, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;

    move-object/from16 v0, p0

    move-object/from16 v1, p0

    invoke-direct {v6, v0, v1, v9}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Landroid/content/Context;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;)V

    .line 1500
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    .line 1501
    const/4 v8, -0x1

    .line 1502
    const/16 v19, -0x1

    .line 1500
    move/from16 v0, v19

    invoke-direct {v7, v8, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 1498
    move-object/from16 v0, v59

    invoke-virtual {v0, v6, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1507
    new-instance v19, Landroid/widget/LinearLayout;

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1510
    const/4 v6, 0x1

    .line 1509
    move-object/from16 v0, v19

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1514
    const/4 v6, 0x0

    .line 1513
    move-object/from16 v0, v19

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 1519
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    .line 1520
    const/4 v7, -0x1

    .line 1521
    const/4 v8, -0x1

    .line 1519
    invoke-direct {v6, v7, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 1517
    move-object/from16 v0, v59

    move-object/from16 v1, v19

    invoke-virtual {v0, v1, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1527
    new-instance v6, Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1530
    const/4 v7, 0x0

    .line 1529
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1534
    const/16 v7, 0x10

    .line 1533
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1538
    const/high16 v7, 0x41200000    # 10.0f

    invoke-virtual {v9, v7}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v7

    .line 1539
    const/high16 v8, 0x41100000    # 9.0f

    invoke-virtual {v9, v8}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v8

    .line 1540
    const/high16 v21, 0x41500000    # 13.0f

    move/from16 v0, v21

    invoke-virtual {v9, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v21

    .line 1541
    const/high16 v22, 0x41100000    # 9.0f

    move/from16 v0, v22

    invoke-virtual {v9, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v22

    .line 1537
    move/from16 v0, v21

    move/from16 v1, v22

    invoke-virtual {v6, v7, v8, v0, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1545
    const v7, -0xdfaf5ec

    .line 1544
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 1550
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    .line 1551
    const/4 v8, -0x1

    .line 1552
    const/high16 v21, 0x42780000    # 62.0f

    move/from16 v0, v21

    invoke-virtual {v9, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v21

    .line 1550
    move/from16 v0, v21

    invoke-direct {v7, v8, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1548
    move-object/from16 v0, v19

    invoke-virtual {v0, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1557
    new-instance v7, Landroid/widget/FrameLayout;

    move-object/from16 v0, p0

    invoke-direct {v7, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1559
    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 1562
    const v8, 0x22111827

    .line 1563
    const/high16 v21, 0x41700000    # 15.0f

    .line 1564
    const v22, 0x22ffffff

    .line 1565
    const/high16 v23, 0x3f800000    # 1.0f

    .line 1561
    move/from16 v0, v21

    move/from16 v1, v22

    move/from16 v2, v23

    invoke-virtual {v9, v8, v0, v1, v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->stroke(IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    .line 1560
    invoke-virtual {v7, v8}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1570
    new-instance v8, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1BackView;

    move-object/from16 v0, p0

    move-object/from16 v1, p0

    invoke-direct {v8, v0, v1, v9}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1BackView;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Landroid/content/Context;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;)V

    .line 1571
    new-instance v21, Landroid/widget/FrameLayout$LayoutParams;

    .line 1572
    const/16 v22, -0x1

    .line 1573
    const/16 v23, -0x1

    .line 1571
    invoke-direct/range {v21 .. v23}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 1569
    move-object/from16 v0, v21

    invoke-virtual {v7, v8, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1579
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    .line 1580
    const/high16 v21, 0x42300000    # 44.0f

    move/from16 v0, v21

    invoke-virtual {v9, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v21

    .line 1581
    const/high16 v22, 0x42300000    # 44.0f

    move/from16 v0, v22

    invoke-virtual {v9, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v22

    .line 1579
    move/from16 v0, v21

    move/from16 v1, v22

    invoke-direct {v8, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1577
    invoke-virtual {v6, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1587
    const-string v8, "Jato Downloads"

    .line 1588
    const/16 v21, 0x11

    .line 1589
    const/16 v22, -0x1

    .line 1590
    const/16 v23, 0x1

    .line 1586
    move/from16 v0, v21

    move/from16 v1, v22

    move/from16 v2, v23

    invoke-virtual {v9, v8, v0, v1, v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v8

    .line 1594
    new-instance v21, Landroid/widget/LinearLayout$LayoutParams;

    .line 1595
    const/16 v22, 0x0

    .line 1596
    const/16 v23, -0x2

    .line 1597
    const/high16 v25, 0x3f800000    # 1.0f

    .line 1594
    move-object/from16 v0, v21

    move/from16 v1, v22

    move/from16 v2, v23

    move/from16 v3, v25

    invoke-direct {v0, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1601
    const/high16 v22, 0x41200000    # 10.0f

    move/from16 v0, v22

    invoke-virtual {v9, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v22

    .line 1602
    const/16 v23, 0x0

    .line 1603
    const/16 v25, 0x0

    .line 1604
    const/16 v26, 0x0

    .line 1600
    move-object/from16 v0, v21

    move/from16 v1, v22

    move/from16 v2, v23

    move/from16 v3, v25

    move/from16 v4, v26

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1607
    move-object/from16 v0, v21

    invoke-virtual {v6, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1613
    new-instance v21, Landroid/widget/FrameLayout;

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1615
    const/4 v8, 0x1

    move-object/from16 v0, v21

    invoke-virtual {v0, v8}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 1618
    const v8, 0x22111827

    .line 1619
    const/high16 v22, 0x41700000    # 15.0f

    .line 1620
    const v23, 0x22ffffff

    .line 1621
    const/high16 v25, 0x3f800000    # 1.0f

    .line 1617
    move/from16 v0, v22

    move/from16 v1, v23

    move/from16 v2, v25

    invoke-virtual {v9, v8, v0, v1, v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->stroke(IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    .line 1616
    move-object/from16 v0, v21

    invoke-virtual {v0, v8}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1626
    new-instance v8, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1MoreView;

    move-object/from16 v0, p0

    move-object/from16 v1, p0

    invoke-direct {v8, v0, v1, v9}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1MoreView;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Landroid/content/Context;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;)V

    .line 1627
    new-instance v22, Landroid/widget/FrameLayout$LayoutParams;

    .line 1628
    const/16 v23, -0x1

    .line 1629
    const/16 v25, -0x1

    .line 1627
    move-object/from16 v0, v22

    move/from16 v1, v23

    move/from16 v2, v25

    invoke-direct {v0, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 1625
    move-object/from16 v0, v21

    move-object/from16 v1, v22

    invoke-virtual {v0, v8, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1635
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    .line 1636
    const/high16 v22, 0x42300000    # 44.0f

    move/from16 v0, v22

    invoke-virtual {v9, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v22

    .line 1637
    const/high16 v23, 0x42300000    # 44.0f

    move/from16 v0, v23

    invoke-virtual {v9, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v23

    .line 1635
    move/from16 v0, v22

    move/from16 v1, v23

    invoke-direct {v8, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1633
    move-object/from16 v0, v21

    invoke-virtual {v6, v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1642
    new-instance v6, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$14;

    move-object/from16 v0, p0

    invoke-direct {v6, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$14;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V

    .line 1641
    invoke-virtual {v7, v6}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1653
    new-instance v6, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;

    move-object/from16 v7, p0

    move-object/from16 v8, p0

    invoke-direct/range {v6 .. v15}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Landroid/app/Activity;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1652
    move-object/from16 v0, v21

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1889
    new-instance v6, Landroid/widget/ScrollView;

    move-object/from16 v0, p0

    invoke-direct {v6, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1891
    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 1893
    const/4 v7, 0x2

    .line 1892
    invoke-virtual {v6, v7}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 1898
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    .line 1899
    const/4 v8, -0x1

    .line 1900
    const/4 v10, 0x0

    .line 1901
    const/high16 v12, 0x3f800000    # 1.0f

    .line 1898
    invoke-direct {v7, v8, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1896
    move-object/from16 v0, v19

    invoke-virtual {v0, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1906
    new-instance v7, Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1909
    const/4 v8, 0x1

    .line 1908
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1913
    const/high16 v8, 0x41700000    # 15.0f

    invoke-virtual {v9, v8}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v8

    .line 1914
    const/high16 v10, 0x41900000    # 18.0f

    invoke-virtual {v9, v10}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v10

    .line 1915
    const/high16 v12, 0x41700000    # 15.0f

    invoke-virtual {v9, v12}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v12

    .line 1916
    const/high16 v13, 0x41f00000    # 30.0f

    invoke-virtual {v9, v13}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v13

    .line 1912
    invoke-virtual {v7, v8, v10, v12, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1919
    invoke-virtual {v6, v7}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1926
    new-instance v6, Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1929
    const/4 v8, 0x0

    .line 1928
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1933
    const/16 v8, 0x30

    .line 1932
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1937
    const/high16 v8, 0x41400000    # 12.0f

    invoke-virtual {v9, v8}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v8

    .line 1938
    const/high16 v10, 0x41400000    # 12.0f

    invoke-virtual {v9, v10}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v10

    .line 1939
    const/high16 v12, 0x41400000    # 12.0f

    invoke-virtual {v9, v12}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v12

    .line 1940
    const/high16 v13, 0x41400000    # 12.0f

    invoke-virtual {v9, v13}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v13

    .line 1936
    invoke-virtual {v6, v8, v10, v12, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1945
    const v8, -0x47f1eadc

    .line 1946
    const/high16 v10, 0x41a00000    # 20.0f

    .line 1947
    const v12, 0x66ff1e2d

    .line 1948
    const v13, 0x3f99999a    # 1.2f

    .line 1944
    invoke-virtual {v9, v8, v10, v12, v13}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->stroke(IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    .line 1943
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1953
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    .line 1954
    const/4 v10, -0x1

    .line 1955
    const/4 v12, -0x2

    .line 1953
    invoke-direct {v8, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1958
    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/high16 v14, 0x41800000    # 16.0f

    invoke-virtual {v9, v14}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v14

    invoke-virtual {v8, v10, v12, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1959
    invoke-virtual {v7, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1962
    new-instance v8, Landroid/widget/ImageView;

    move-object/from16 v0, p0

    invoke-direct {v8, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1965
    sget-object v10, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    .line 1964
    invoke-virtual {v8, v10}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1968
    const/high16 v10, 0x40e00000    # 7.0f

    invoke-virtual {v9, v10}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v10

    .line 1969
    const/high16 v12, 0x40e00000    # 7.0f

    invoke-virtual {v9, v12}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v12

    .line 1970
    const/high16 v13, 0x40e00000    # 7.0f

    invoke-virtual {v9, v13}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v13

    .line 1971
    const/high16 v14, 0x40e00000    # 7.0f

    invoke-virtual {v9, v14}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v14

    .line 1967
    invoke-virtual {v8, v10, v12, v13, v14}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 1976
    const v10, -0xdcf7f2

    .line 1977
    const/high16 v12, 0x41b00000    # 22.0f

    .line 1978
    const v13, 0x66ff1e2d

    .line 1979
    const/high16 v14, 0x3f800000    # 1.0f

    .line 1975
    invoke-virtual {v9, v10, v12, v13, v14}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->stroke(IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    .line 1974
    invoke-virtual {v8, v10}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1985
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    .line 1986
    const/high16 v12, 0x42c00000    # 96.0f

    invoke-virtual {v9, v12}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v12

    .line 1987
    const/high16 v13, 0x42c00000    # 96.0f

    invoke-virtual {v9, v13}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v13

    .line 1985
    invoke-direct {v10, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1983
    invoke-virtual {v6, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1991
    move-object/from16 v0, v17

    invoke-virtual {v9, v0, v8}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->img(Ljava/lang/String;Landroid/widget/ImageView;)V

    .line 1997
    new-instance v8, Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2000
    const/4 v10, 0x1

    .line 1999
    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2004
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    .line 2005
    const/4 v12, 0x0

    .line 2006
    const/4 v13, -0x2

    .line 2007
    const/high16 v14, 0x3f800000    # 1.0f

    .line 2004
    invoke-direct {v10, v12, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 2011
    const/high16 v12, 0x41600000    # 14.0f

    invoke-virtual {v9, v12}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v12

    .line 2012
    const/high16 v13, 0x40000000    # 2.0f

    invoke-virtual {v9, v13}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v13

    .line 2013
    const/4 v14, 0x0

    .line 2014
    const/16 v17, 0x0

    .line 2010
    move/from16 v0, v17

    invoke-virtual {v10, v12, v13, v14, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 2017
    invoke-virtual {v6, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2025
    const/16 v6, 0x17

    .line 2026
    const/4 v10, -0x1

    .line 2027
    const/4 v12, 0x1

    .line 2023
    move-object/from16 v0, v47

    invoke-virtual {v9, v0, v6, v10, v12}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v6

    .line 2030
    const/4 v10, 0x2

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 2032
    invoke-virtual {v8, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2036
    if-eqz v11, :cond_477

    .line 2037
    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    const-string v10, ""

    invoke-virtual {v6, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_477

    .line 2042
    const/16 v6, 0x9

    .line 2043
    const v10, -0x80735d

    .line 2044
    const/4 v12, 0x0

    .line 2040
    invoke-virtual {v9, v11, v6, v10, v12}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v6

    .line 2049
    const/4 v10, 0x0

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 2050
    const/4 v10, 0x3

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 2051
    const/4 v10, 0x0

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 2053
    const/4 v10, 0x1

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 2056
    const/4 v10, 0x0

    .line 2057
    const v12, 0x3f866666    # 1.05f

    .line 2055
    invoke-virtual {v6, v10, v12}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 2061
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    .line 2062
    const/4 v12, -0x1

    .line 2063
    const/4 v13, -0x2

    .line 2061
    invoke-direct {v10, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2067
    const/4 v12, 0x0

    .line 2068
    const/high16 v13, 0x40400000    # 3.0f

    invoke-virtual {v9, v13}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v13

    .line 2069
    const/4 v14, 0x0

    .line 2070
    const/high16 v17, 0x40e00000    # 7.0f

    move/from16 v0, v17

    invoke-virtual {v9, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v17

    .line 2066
    move/from16 v0, v17

    invoke-virtual {v10, v12, v13, v14, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 2073
    invoke-virtual {v8, v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2083
    :cond_477
    const/16 v6, 0x9

    .line 2084
    const/16 v10, -0x2724

    .line 2085
    const/4 v12, 0x1

    .line 2081
    invoke-virtual {v9, v15, v6, v10, v12}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v6

    .line 2088
    const/4 v10, 0x1

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 2091
    const/16 v10, 0x11

    .line 2090
    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 2095
    const/high16 v10, 0x41100000    # 9.0f

    invoke-virtual {v9, v10}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v10

    .line 2096
    const/high16 v12, 0x40800000    # 4.0f

    invoke-virtual {v9, v12}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v12

    .line 2097
    const/high16 v13, 0x41100000    # 9.0f

    invoke-virtual {v9, v13}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v13

    .line 2098
    const/high16 v14, 0x40800000    # 4.0f

    invoke-virtual {v9, v14}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v14

    .line 2094
    invoke-virtual {v6, v10, v12, v13, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2103
    const v10, 0x331d0a11

    .line 2104
    const/high16 v12, 0x41400000    # 12.0f

    .line 2105
    const v13, -0x3300e1d3    # -1.3375524E8f

    .line 2106
    const/high16 v14, 0x3f800000    # 1.0f

    .line 2102
    invoke-virtual {v9, v10, v12, v13, v14}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->stroke(IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    .line 2101
    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2112
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    .line 2113
    const/4 v12, -0x2

    .line 2114
    const/4 v13, -0x2

    .line 2112
    invoke-direct {v10, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2110
    invoke-virtual {v8, v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2124
    new-instance v8, Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2127
    const/4 v6, 0x0

    .line 2126
    invoke-virtual {v8, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2131
    const/16 v6, 0x11

    .line 2130
    invoke-virtual {v8, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2136
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    .line 2137
    const/4 v10, -0x1

    .line 2138
    const/high16 v12, 0x42600000    # 56.0f

    invoke-virtual {v9, v12}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v12

    .line 2136
    invoke-direct {v6, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2134
    invoke-virtual {v7, v8, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2144
    new-instance v19, Landroid/widget/FrameLayout;

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 2146
    const/4 v6, 0x1

    move-object/from16 v0, v19

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 2149
    const v6, -0xe1d3

    .line 2150
    const/high16 v10, 0x41900000    # 18.0f

    .line 2151
    const v12, -0x958b

    .line 2152
    const/high16 v13, 0x3f800000    # 1.0f

    .line 2148
    invoke-virtual {v9, v6, v10, v12, v13}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->stroke(IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    .line 2147
    move-object/from16 v0, v19

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2157
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    .line 2158
    const/4 v10, 0x0

    .line 2159
    const/4 v12, -0x1

    .line 2160
    const/high16 v13, 0x3f800000    # 1.0f

    .line 2157
    invoke-direct {v6, v10, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 2163
    move-object/from16 v0, v19

    invoke-virtual {v8, v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2170
    const-string v6, "DOWNLOAD"

    .line 2171
    const/16 v10, 0xe

    .line 2172
    const/4 v12, -0x1

    .line 2173
    const/4 v13, 0x1

    .line 2169
    invoke-virtual {v9, v6, v10, v12, v13}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v22

    .line 2177
    const/16 v6, 0x11

    .line 2176
    move-object/from16 v0, v22

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 2182
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    .line 2183
    const/4 v10, -0x1

    .line 2184
    const/4 v12, -0x1

    .line 2182
    invoke-direct {v6, v10, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 2180
    move-object/from16 v0, v19

    move-object/from16 v1, v22

    invoke-virtual {v0, v1, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2190
    new-instance v21, Landroid/widget/ProgressBar;

    .line 2192
    const/4 v6, 0x0

    .line 2193
    const v10, 0x1010078

    .line 2190
    move-object/from16 v0, v21

    move-object/from16 v1, p0

    invoke-direct {v0, v1, v6, v10}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 2196
    const/16 v6, 0x64

    move-object/from16 v0, v21

    invoke-virtual {v0, v6}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 2197
    const/4 v6, 0x0

    move-object/from16 v0, v21

    invoke-virtual {v0, v6}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 2199
    const/16 v6, 0x8

    .line 2198
    move-object/from16 v0, v21

    invoke-virtual {v0, v6}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 2202
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v10, 0x15

    if-lt v6, v10, :cond_56a

    .line 2205
    const/4 v6, -0x1

    .line 2204
    invoke-static {v6}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v6

    .line 2203
    move-object/from16 v0, v21

    invoke-virtual {v0, v6}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 2211
    const v6, 0x55ffffff    # 3.518437E13f

    .line 2210
    invoke-static {v6}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v6

    .line 2209
    move-object/from16 v0, v21

    invoke-virtual {v0, v6}, Landroid/widget/ProgressBar;->setProgressBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 2217
    :cond_56a
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    .line 2218
    const/4 v10, -0x1

    .line 2219
    const/high16 v12, 0x40800000    # 4.0f

    invoke-virtual {v9, v12}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v12

    .line 2217
    invoke-direct {v6, v10, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 2223
    const/16 v10, 0x50

    .line 2222
    iput v10, v6, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 2226
    const/high16 v10, 0x41600000    # 14.0f

    invoke-virtual {v9, v10}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v10

    .line 2227
    const/4 v12, 0x0

    .line 2228
    const/high16 v13, 0x41600000    # 14.0f

    invoke-virtual {v9, v13}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v13

    .line 2229
    const/high16 v14, 0x40c00000    # 6.0f

    invoke-virtual {v9, v14}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v14

    .line 2225
    invoke-virtual {v6, v10, v12, v13, v14}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 2232
    move-object/from16 v0, v19

    move-object/from16 v1, v21

    invoke-virtual {v0, v1, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2239
    new-instance v23, Landroid/widget/FrameLayout;

    move-object/from16 v0, v23

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 2241
    const/4 v6, 0x1

    move-object/from16 v0, v23

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 2243
    const/16 v6, 0x8

    .line 2242
    move-object/from16 v0, v23

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 2248
    const v6, -0xdfd5c6

    .line 2249
    const/high16 v10, 0x41900000    # 18.0f

    .line 2250
    const v12, 0x4456687f

    .line 2251
    const/high16 v13, 0x3f800000    # 1.0f

    .line 2247
    invoke-virtual {v9, v6, v10, v12, v13}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->stroke(IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    .line 2246
    move-object/from16 v0, v23

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2256
    new-instance v6, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1TrashView;

    move-object/from16 v0, p0

    move-object/from16 v1, p0

    invoke-direct {v6, v0, v1, v9}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1TrashView;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Landroid/content/Context;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;)V

    .line 2257
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    .line 2258
    const/4 v12, -0x1

    .line 2259
    const/4 v13, -0x1

    .line 2257
    invoke-direct {v10, v12, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 2255
    move-object/from16 v0, v23

    invoke-virtual {v0, v6, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2264
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    .line 2265
    const/high16 v10, 0x42600000    # 56.0f

    invoke-virtual {v9, v10}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v10

    .line 2266
    const/4 v12, -0x1

    .line 2264
    invoke-direct {v6, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2270
    const/high16 v10, 0x41000000    # 8.0f

    invoke-virtual {v9, v10}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v10

    .line 2271
    const/4 v12, 0x0

    .line 2272
    const/4 v13, 0x0

    .line 2273
    const/4 v14, 0x0

    .line 2269
    invoke-virtual {v6, v10, v12, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 2276
    move-object/from16 v0, v23

    invoke-virtual {v8, v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2283
    new-instance v25, Landroid/widget/LinearLayout;

    move-object/from16 v0, v25

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2286
    const/4 v6, 0x0

    .line 2285
    move-object/from16 v0, v25

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2290
    const/16 v6, 0x11

    .line 2289
    move-object/from16 v0, v25

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2294
    const/16 v6, 0x8

    .line 2293
    move-object/from16 v0, v25

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2298
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    .line 2299
    const/4 v10, -0x1

    .line 2300
    const/high16 v12, 0x42600000    # 56.0f

    invoke-virtual {v9, v12}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v12

    .line 2298
    invoke-direct {v6, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2304
    const/4 v10, 0x0

    .line 2305
    const/4 v12, 0x0

    .line 2306
    const/4 v13, 0x0

    .line 2307
    const/4 v14, 0x0

    .line 2303
    invoke-virtual {v6, v10, v12, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 2310
    move-object/from16 v0, v25

    invoke-virtual {v7, v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2317
    const-string v6, "DESINSTALAR"

    .line 2318
    const/16 v10, 0xc

    .line 2319
    const/4 v12, -0x1

    .line 2320
    const/4 v13, 0x1

    .line 2316
    invoke-virtual {v9, v6, v10, v12, v13}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v60

    .line 2324
    const/16 v6, 0x11

    .line 2323
    move-object/from16 v0, v60

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 2329
    const v6, -0xdfd5c6

    .line 2330
    const/high16 v10, 0x41900000    # 18.0f

    .line 2331
    const v12, 0x4456687f

    .line 2332
    const/high16 v13, 0x3f800000    # 1.0f

    .line 2328
    invoke-virtual {v9, v6, v10, v12, v13}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->stroke(IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    .line 2327
    move-object/from16 v0, v60

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2338
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    .line 2339
    const/4 v10, 0x0

    .line 2340
    const/4 v12, -0x1

    .line 2341
    const/high16 v13, 0x3f800000    # 1.0f

    .line 2338
    invoke-direct {v6, v10, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 2336
    move-object/from16 v0, v25

    move-object/from16 v1, v60

    invoke-virtual {v0, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2347
    const-string v6, "ABRIR"

    .line 2348
    const/16 v10, 0xc

    .line 2349
    const/4 v12, -0x1

    .line 2350
    const/4 v13, 0x1

    .line 2346
    invoke-virtual {v9, v6, v10, v12, v13}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v61

    .line 2354
    const/16 v6, 0x11

    .line 2353
    move-object/from16 v0, v61

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 2359
    const v6, -0xe1d3

    .line 2360
    const/high16 v10, 0x41900000    # 18.0f

    .line 2361
    const v12, -0x958b

    .line 2362
    const/high16 v13, 0x3f800000    # 1.0f

    .line 2358
    invoke-virtual {v9, v6, v10, v12, v13}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->stroke(IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    .line 2357
    move-object/from16 v0, v61

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2367
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    .line 2368
    const/4 v10, 0x0

    .line 2369
    const/4 v12, -0x1

    .line 2370
    const/high16 v13, 0x3f800000    # 1.0f

    .line 2367
    invoke-direct {v6, v10, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 2374
    const/high16 v10, 0x41000000    # 8.0f

    invoke-virtual {v9, v10}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v10

    .line 2375
    const/4 v12, 0x0

    .line 2376
    const/4 v13, 0x0

    .line 2377
    const/4 v14, 0x0

    .line 2373
    invoke-virtual {v6, v10, v12, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 2380
    move-object/from16 v0, v25

    move-object/from16 v1, v61

    invoke-virtual {v0, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2388
    const-string v6, ""

    .line 2389
    const/16 v10, 0xa

    .line 2390
    const v12, -0x766956

    .line 2391
    const/4 v13, 0x0

    .line 2387
    invoke-virtual {v9, v6, v10, v12, v13}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v32

    .line 2395
    const/16 v6, 0x11

    .line 2394
    move-object/from16 v0, v32

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 2399
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    .line 2400
    const/4 v10, -0x1

    .line 2401
    const/4 v12, -0x2

    .line 2399
    invoke-direct {v6, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2405
    const/high16 v10, 0x40c00000    # 6.0f

    invoke-virtual {v9, v10}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v10

    .line 2406
    const/high16 v12, 0x40e00000    # 7.0f

    invoke-virtual {v9, v12}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v12

    .line 2407
    const/high16 v13, 0x40c00000    # 6.0f

    invoke-virtual {v9, v13}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v13

    .line 2408
    const/4 v14, 0x0

    .line 2404
    invoke-virtual {v6, v10, v12, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 2411
    move-object/from16 v0, v32

    invoke-virtual {v7, v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2420
    if-eqz v20, :cond_7f0

    .line 2421
    invoke-virtual/range {v20 .. v20}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    const-string v10, ""

    invoke-virtual {v6, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_7f0

    .line 2424
    new-instance v6, Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2427
    const/4 v10, 0x0

    .line 2426
    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2431
    const/16 v10, 0x10

    .line 2430
    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2435
    const/high16 v10, 0x41500000    # 13.0f

    invoke-virtual {v9, v10}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v10

    .line 2436
    const/high16 v12, 0x41300000    # 11.0f

    invoke-virtual {v9, v12}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v12

    .line 2437
    const/high16 v13, 0x41500000    # 13.0f

    invoke-virtual {v9, v13}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v13

    .line 2438
    const/high16 v14, 0x41300000    # 11.0f

    invoke-virtual {v9, v14}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v14

    .line 2434
    invoke-virtual {v6, v10, v12, v13, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2441
    const/4 v10, 0x1

    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 2445
    const v10, -0x26eee7d9

    .line 2446
    const/high16 v12, 0x41900000    # 18.0f

    .line 2447
    const v13, 0x77ff1e2d

    .line 2448
    const/high16 v14, 0x3f800000    # 1.0f

    .line 2444
    invoke-virtual {v9, v10, v12, v13, v14}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->stroke(IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    .line 2443
    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2453
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    .line 2454
    const/4 v12, -0x1

    .line 2455
    const/high16 v13, 0x42900000    # 72.0f

    invoke-virtual {v9, v13}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v13

    .line 2453
    invoke-direct {v10, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2459
    const/4 v12, 0x0

    .line 2460
    const/high16 v13, 0x41900000    # 18.0f

    invoke-virtual {v9, v13}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v13

    .line 2461
    const/4 v14, 0x0

    .line 2462
    const/4 v15, 0x0

    .line 2458
    invoke-virtual {v10, v12, v13, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 2465
    invoke-virtual {v7, v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2471
    new-instance v10, Landroid/widget/FrameLayout;

    move-object/from16 v0, p0

    invoke-direct {v10, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 2475
    const v12, 0x33270c13

    .line 2476
    const/high16 v13, 0x41900000    # 18.0f

    .line 2477
    const v14, 0x66ff1e2d

    .line 2478
    const/high16 v15, 0x3f800000    # 1.0f

    .line 2474
    invoke-virtual {v9, v12, v13, v14, v15}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->stroke(IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v12

    .line 2473
    invoke-virtual {v10, v12}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2483
    new-instance v12, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1PlayView;

    move-object/from16 v0, p0

    move-object/from16 v1, p0

    invoke-direct {v12, v0, v1, v9}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1PlayView;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Landroid/content/Context;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;)V

    .line 2484
    new-instance v13, Landroid/widget/FrameLayout$LayoutParams;

    .line 2485
    const/4 v14, -0x1

    .line 2486
    const/4 v15, -0x1

    .line 2484
    invoke-direct {v13, v14, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 2482
    invoke-virtual {v10, v12, v13}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2492
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    .line 2493
    const/high16 v13, 0x42400000    # 48.0f

    invoke-virtual {v9, v13}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v13

    .line 2494
    const/high16 v14, 0x42400000    # 48.0f

    invoke-virtual {v9, v14}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v14

    .line 2492
    invoke-direct {v12, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2490
    invoke-virtual {v6, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2499
    new-instance v10, Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2502
    const/4 v12, 0x1

    .line 2501
    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2506
    const/16 v12, 0x10

    .line 2505
    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2510
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    .line 2511
    const/4 v13, 0x0

    .line 2512
    const/4 v14, -0x1

    .line 2513
    const/high16 v15, 0x3f800000    # 1.0f

    .line 2510
    invoke-direct {v12, v13, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 2517
    const/high16 v13, 0x41300000    # 11.0f

    invoke-virtual {v9, v13}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v13

    .line 2518
    const/4 v14, 0x0

    .line 2519
    const/high16 v15, 0x40c00000    # 6.0f

    invoke-virtual {v9, v15}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v15

    .line 2520
    const/16 v17, 0x0

    .line 2516
    move/from16 v0, v17

    invoke-virtual {v12, v13, v14, v15, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 2523
    invoke-virtual {v6, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2530
    const-string v12, "Assistir v\u00eddeo"

    .line 2531
    const/16 v13, 0xe

    .line 2532
    const/4 v14, -0x1

    .line 2533
    const/4 v15, 0x1

    .line 2529
    invoke-virtual {v9, v12, v13, v14, v15}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v12

    .line 2536
    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2542
    const-string v12, "Veja o aplicativo em funcionamento"

    .line 2543
    const/16 v13, 0xa

    .line 2544
    const v14, -0x655843

    .line 2545
    const/4 v15, 0x0

    .line 2541
    invoke-virtual {v9, v12, v13, v14, v15}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v12

    .line 2548
    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2554
    const-string v10, "\u203a"

    .line 2555
    const/16 v12, 0x1b

    .line 2556
    const v13, -0xaca0

    .line 2557
    const/4 v14, 0x0

    .line 2553
    invoke-virtual {v9, v10, v12, v13, v14}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v10

    .line 2561
    const/16 v12, 0x11

    .line 2560
    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 2566
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    .line 2567
    const/high16 v13, 0x42000000    # 32.0f

    invoke-virtual {v9, v13}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v13

    .line 2568
    const/4 v14, -0x1

    .line 2566
    invoke-direct {v12, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2564
    invoke-virtual {v6, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2573
    new-instance v10, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$16;

    move-object/from16 v0, p0

    move-object/from16 v1, v20

    invoke-direct {v10, v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$16;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Ljava/lang/String;)V

    .line 2572
    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2624
    :cond_7f0
    const-string v6, "Imagens do aplicativo"

    .line 2625
    const/16 v10, 0x10

    .line 2626
    const/4 v12, -0x1

    .line 2627
    const/4 v13, 0x1

    .line 2623
    invoke-virtual {v9, v6, v10, v12, v13}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v6

    .line 2631
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    .line 2632
    const/4 v12, -0x1

    .line 2633
    const/4 v13, -0x2

    .line 2631
    invoke-direct {v10, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2637
    const/4 v12, 0x0

    .line 2638
    const/high16 v13, 0x41c00000    # 24.0f

    invoke-virtual {v9, v13}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v13

    .line 2639
    const/4 v14, 0x0

    .line 2640
    const/high16 v15, 0x41200000    # 10.0f

    invoke-virtual {v9, v15}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v15

    .line 2636
    invoke-virtual {v10, v12, v13, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 2643
    invoke-virtual {v7, v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2648
    invoke-virtual/range {v16 .. v16}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-lez v6, :cond_87b

    .line 2649
    const/high16 v6, 0x433e0000    # 190.0f

    invoke-virtual {v9, v6}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v10

    .line 2650
    const/high16 v6, 0x436b0000    # 235.0f

    invoke-virtual {v9, v6}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v20

    .line 2653
    new-instance v6, Landroid/widget/HorizontalScrollView;

    move-object/from16 v0, p0

    invoke-direct {v6, v0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 2655
    const/4 v12, 0x0

    invoke-virtual {v6, v12}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 2657
    const/4 v12, 0x2

    .line 2656
    invoke-virtual {v6, v12}, Landroid/widget/HorizontalScrollView;->setOverScrollMode(I)V

    .line 2660
    const/4 v12, 0x0

    invoke-virtual {v6, v12}, Landroid/widget/HorizontalScrollView;->setClipToPadding(Z)V

    .line 2662
    const/4 v12, 0x0

    .line 2663
    const/4 v13, 0x0

    .line 2664
    const/high16 v14, 0x41600000    # 14.0f

    invoke-virtual {v9, v14}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v14

    .line 2665
    const/4 v15, 0x0

    .line 2661
    invoke-virtual {v6, v12, v13, v14, v15}, Landroid/widget/HorizontalScrollView;->setPadding(IIII)V

    .line 2670
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    .line 2671
    const/4 v13, -0x1

    .line 2670
    invoke-direct {v12, v13, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2668
    invoke-virtual {v7, v6, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2677
    new-instance v26, Landroid/widget/LinearLayout;

    move-object/from16 v0, v26

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2680
    const/4 v12, 0x0

    .line 2679
    move-object/from16 v0, v26

    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2684
    const/16 v12, 0x10

    .line 2683
    move-object/from16 v0, v26

    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2689
    new-instance v12, Landroid/widget/FrameLayout$LayoutParams;

    .line 2690
    const/4 v13, -0x2

    .line 2691
    const/4 v14, -0x1

    .line 2689
    invoke-direct {v12, v13, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 2687
    move-object/from16 v0, v26

    invoke-virtual {v6, v0, v12}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2696
    const/16 v17, 0x0

    .line 2697
    :goto_873
    invoke-virtual/range {v16 .. v16}, Ljava/util/ArrayList;->size()I

    move-result v6

    .line 2695
    move/from16 v0, v17

    if-lt v0, v6, :cond_a32

    .line 3253
    :cond_87b
    const-string v6, "Descri\u00e7\u00e3o"

    .line 3254
    const/16 v10, 0x10

    .line 3255
    const/4 v12, -0x1

    .line 3256
    const/4 v13, 0x1

    .line 3252
    invoke-virtual {v9, v6, v10, v12, v13}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v6

    .line 3260
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    .line 3261
    const/4 v12, -0x1

    .line 3262
    const/4 v13, -0x2

    .line 3260
    invoke-direct {v10, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3266
    const/4 v12, 0x0

    .line 3267
    const/high16 v13, 0x41c00000    # 24.0f

    invoke-virtual {v9, v13}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v13

    .line 3268
    const/4 v14, 0x0

    .line 3269
    const/high16 v15, 0x41200000    # 10.0f

    invoke-virtual {v9, v15}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v15

    .line 3265
    invoke-virtual {v10, v12, v13, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 3272
    invoke-virtual {v7, v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3279
    const-string v6, ""

    .line 3280
    const/16 v10, 0xc

    .line 3281
    const v12, -0x2d271d

    .line 3282
    const/4 v13, 0x0

    .line 3278
    invoke-virtual {v9, v6, v10, v12, v13}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v6

    .line 3287
    sget v10, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v12, 0x18

    if-lt v10, v12, :cond_abb

    .line 3291
    const/4 v10, 0x0

    .line 3289
    move-object/from16 v0, v18

    invoke-static {v0, v10}, Landroid/text/Html;->fromHtml(Ljava/lang/String;I)Landroid/text/Spanned;

    move-result-object v10

    .line 3288
    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3304
    :goto_8bc
    const/4 v10, 0x3

    .line 3302
    invoke-static {v6, v10}, Landroid/text/util/Linkify;->addLinks(Landroid/widget/TextView;I)Z

    .line 3309
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v10

    .line 3308
    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 3312
    const v10, -0xa69a

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setLinkTextColor(I)V

    .line 3314
    const v10, 0x33ff1e2d

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setHighlightColor(I)V

    .line 3317
    const/4 v10, 0x0

    .line 3318
    const v12, 0x3f8f5c29    # 1.12f

    .line 3316
    invoke-virtual {v6, v10, v12}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 3322
    const/high16 v10, 0x41600000    # 14.0f

    invoke-virtual {v9, v10}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v10

    .line 3323
    const/high16 v12, 0x41600000    # 14.0f

    invoke-virtual {v9, v12}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v12

    .line 3324
    const/high16 v13, 0x41600000    # 14.0f

    invoke-virtual {v9, v13}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v13

    .line 3325
    const/high16 v14, 0x41600000    # 14.0f

    invoke-virtual {v9, v14}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v14

    .line 3321
    invoke-virtual {v6, v10, v12, v13, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 3330
    const v10, -0x47f1eadc

    .line 3331
    const/high16 v12, 0x41900000    # 18.0f

    .line 3332
    const v13, 0x77ff1e2d

    .line 3333
    const v14, 0x3f99999a    # 1.2f

    .line 3329
    invoke-virtual {v9, v10, v12, v13, v14}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->stroke(IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    .line 3328
    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 3337
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3438
    new-instance v40, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;

    move-object/from16 v0, v40

    move-object/from16 v1, p0

    invoke-direct {v0, v1, v11}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Ljava/lang/String;)V

    .line 3653
    new-instance v10, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;

    move-object/from16 v11, p0

    move-object/from16 v12, v24

    move-object/from16 v13, v48

    move-object/from16 v14, v34

    move-object/from16 v15, v35

    move-object/from16 v16, v28

    move-object/from16 v17, p0

    invoke-direct/range {v10 .. v17}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Ljava/io/File;Ljava/lang/String;Landroid/content/SharedPreferences;Ljava/lang/String;Landroid/app/DownloadManager;Landroid/app/Activity;)V

    .line 3660
    const/4 v6, 0x1

    new-array v0, v6, [Z

    move-object/from16 v18, v0

    .line 3663
    const/4 v6, 0x1

    new-array v0, v6, [J

    move-object/from16 v27, v0

    const/4 v6, 0x0

    const-wide/16 v12, -0x1

    aput-wide v12, v27, v6

    .line 3666
    new-instance v37, Landroid/os/Handler;

    .line 3667
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v6

    .line 3666
    move-object/from16 v0, v37

    invoke-direct {v0, v6}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 3671
    const/4 v6, 0x1

    new-array v0, v6, [Ljava/lang/Runnable;

    move-object/from16 v38, v0

    .line 3674
    const/4 v6, 0x1

    new-array v0, v6, [Ljava/lang/Runnable;

    move-object/from16 v39, v0

    .line 3676
    const/4 v6, 0x0

    .line 3677
    new-instance v11, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$18;

    move-object/from16 v12, p0

    move-object/from16 v13, v40

    move-object v14, v10

    move-object v15, v8

    move-object/from16 v16, v25

    move-object/from16 v17, v32

    move-object/from16 v20, v9

    invoke-direct/range {v11 .. v23}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$18;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;[ZLandroid/widget/FrameLayout;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/FrameLayout;)V

    .line 3676
    aput-object v11, v39, v6

    .line 3765
    const/4 v6, 0x0

    .line 3766
    new-instance v24, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;

    move-object/from16 v25, p0

    move-object/from16 v26, v18

    move-object/from16 v29, v21

    move-object/from16 v30, v22

    move-object/from16 v31, v19

    move-object/from16 v33, p0

    move-object/from16 v36, v9

    move-object/from16 v41, v10

    invoke-direct/range {v24 .. v41}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;[Z[JLandroid/app/DownloadManager;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/FrameLayout;Landroid/widget/TextView;Landroid/app/Activity;Landroid/content/SharedPreferences;Ljava/lang/String;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;Landroid/os/Handler;[Ljava/lang/Runnable;[Ljava/lang/Runnable;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;)V

    .line 3765
    aput-object v24, v38, v6

    .line 4095
    new-instance v41, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;

    move-object/from16 v42, p0

    move-object/from16 v43, v18

    move-object/from16 v44, v10

    move-object/from16 v46, p0

    move-object/from16 v49, v27

    move-object/from16 v50, v28

    move-object/from16 v51, v19

    move-object/from16 v52, v9

    move-object/from16 v53, v23

    move-object/from16 v54, v21

    move-object/from16 v55, v22

    move-object/from16 v56, v32

    move-object/from16 v57, v37

    move-object/from16 v58, v38

    invoke-direct/range {v41 .. v58}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;[ZLcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;Ljava/lang/String;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;[JLandroid/app/DownloadManager;Landroid/widget/FrameLayout;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;Landroid/widget/FrameLayout;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/os/Handler;[Ljava/lang/Runnable;)V

    .line 4094
    move-object/from16 v0, v19

    move-object/from16 v1, v41

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4283
    new-instance v42, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;

    move-object/from16 v43, p0

    move-object/from16 v44, v10

    move-object/from16 v45, v39

    move-object/from16 v46, p0

    move-object/from16 v47, v9

    invoke-direct/range {v42 .. v48}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;[Ljava/lang/Runnable;Landroid/app/Activity;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;Ljava/lang/String;)V

    .line 4282
    move-object/from16 v0, v23

    move-object/from16 v1, v42

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4521
    new-instance v6, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$22;

    move-object/from16 v0, p0

    move-object/from16 v1, v40

    invoke-direct {v6, v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$22;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;)V

    .line 4520
    move-object/from16 v0, v61

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4532
    new-instance v6, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$23;

    move-object/from16 v0, p0

    move-object/from16 v1, v40

    invoke-direct {v6, v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$23;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;)V

    .line 4531
    move-object/from16 v0, v60

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4547
    new-instance v40, Landroid/os/Handler;

    .line 4548
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v6

    .line 4547
    move-object/from16 v0, v40

    invoke-direct {v0, v6}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 4552
    const/4 v6, 0x1

    new-array v0, v6, [Ljava/lang/Runnable;

    move-object/from16 v41, v0

    .line 4554
    const/4 v6, 0x0

    .line 4555
    new-instance v36, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$24;

    move-object/from16 v37, p0

    move-object/from16 v38, p0

    invoke-direct/range {v36 .. v41}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$24;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Landroid/app/Activity;[Ljava/lang/Runnable;Landroid/os/Handler;[Ljava/lang/Runnable;)V

    .line 4554
    aput-object v36, v41, v6

    .line 4578
    move-object/from16 v0, p0

    move-object/from16 v1, v59

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->setContentView(Landroid/view/View;)V

    .line 4580
    const/4 v6, 0x0

    aget-object v6, v39, v6

    invoke-interface {v6}, Ljava/lang/Runnable;->run()V

    .line 4581
    const/4 v6, 0x0

    aget-object v6, v41, v6

    move-object/from16 v0, v40

    invoke-virtual {v0, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 4583
    :goto_a01
    return-void

    .line 1333
    :catch_a02
    move-exception v6

    .line 1334
    const-string v6, "Produto inv\u00e1lido."

    .line 1335
    const/4 v7, 0x1

    .line 1332
    move-object/from16 v0, p0

    invoke-static {v0, v6, v7}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v6

    .line 1337
    invoke-virtual {v6}, Landroid/widget/Toast;->show()V

    .line 1339
    invoke-virtual/range {p0 .. p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->finish()V

    goto :goto_a01

    .line 1422
    :cond_a13
    invoke-virtual {v7, v6}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v8

    .line 1425
    if-eqz v8, :cond_a2e

    .line 1426
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v19

    const-string v21, ""

    move-object/from16 v0, v19

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v19

    if-nez v19, :cond_a2e

    .line 1428
    move-object/from16 v0, v16

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1420
    :cond_a2e
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_eb

    .line 2703
    :cond_a32
    new-instance v27, Landroid/widget/FrameLayout;

    move-object/from16 v0, v27

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 2707
    const v6, -0xf3ece0

    .line 2708
    const/high16 v12, 0x41800000    # 16.0f

    .line 2709
    const v13, 0x55ff1e2d

    .line 2710
    const/high16 v14, 0x3f800000    # 1.0f

    .line 2706
    invoke-virtual {v9, v6, v12, v13, v14}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->stroke(IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    .line 2705
    move-object/from16 v0, v27

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2715
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    move/from16 v0, v20

    invoke-direct {v6, v0, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2721
    const/4 v12, 0x0

    .line 2722
    const/4 v13, 0x0

    .line 2723
    const/high16 v14, 0x41000000    # 8.0f

    invoke-virtual {v9, v14}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v14

    .line 2724
    const/4 v15, 0x0

    .line 2720
    invoke-virtual {v6, v12, v13, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 2727
    move-object/from16 v0, v26

    move-object/from16 v1, v27

    invoke-virtual {v0, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2733
    new-instance v12, Landroid/widget/ImageView;

    move-object/from16 v0, p0

    invoke-direct {v12, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 2736
    sget-object v6, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    .line 2735
    invoke-virtual {v12, v6}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 2739
    const/4 v6, 0x1

    invoke-virtual {v12, v6}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    .line 2742
    const/high16 v6, 0x40a00000    # 5.0f

    invoke-virtual {v9, v6}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v6

    .line 2743
    const/high16 v13, 0x40a00000    # 5.0f

    invoke-virtual {v9, v13}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v13

    .line 2744
    const/high16 v14, 0x40a00000    # 5.0f

    invoke-virtual {v9, v14}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v14

    .line 2745
    const/high16 v15, 0x40a00000    # 5.0f

    invoke-virtual {v9, v15}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v15

    .line 2741
    invoke-virtual {v12, v6, v13, v14, v15}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 2750
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    .line 2751
    const/4 v13, -0x1

    .line 2752
    const/4 v14, -0x1

    .line 2750
    invoke-direct {v6, v13, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 2748
    move-object/from16 v0, v27

    invoke-virtual {v0, v12, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2757
    invoke-virtual/range {v16 .. v17}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 2756
    invoke-virtual {v9, v6, v12}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->img(Ljava/lang/String;Landroid/widget/ImageView;)V

    .line 2762
    new-instance v12, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;

    move-object/from16 v13, p0

    move-object/from16 v14, p0

    move-object v15, v9

    invoke-direct/range {v12 .. v17}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Landroid/app/Activity;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;Ljava/util/ArrayList;I)V

    .line 2761
    move-object/from16 v0, v27

    invoke-virtual {v0, v12}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2698
    add-int/lit8 v17, v17, 0x1

    goto/16 :goto_873

    .line 3296
    :cond_abb
    invoke-static/range {v18 .. v18}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v10

    .line 3295
    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_8bc

    .line 1489
    :array_ac4
    .array-data 4
        -0xfaf5ec
        -0xf7f1e6
        -0xeee7d9
    .end array-data
.end method


# virtual methods
.method public _()V
    .registers 1

    .prologue
    .line 4596
    return-void
.end method

.method public _BtnDownloaf()V
    .registers 1

    .prologue
    .line 8117
    return-void
.end method

.method public _CriarJatoDownloads()V
    .registers 5

    .prologue
    .line 8293
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_51

    .line 8295
    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v0

    if-nez v0, :cond_51

    .line 8300
    :try_start_c
    new-instance v0, Landroid/content/Intent;

    .line 8301
    const-string v1, "android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION"

    .line 8300
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 8306
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "package:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 8305
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 8304
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 8310
    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_30} :catch_3a

    .line 8332
    :goto_30
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 8333
    const-string v1, "Permita o acesso aos arquivos e tente novamente."

    .line 8331
    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 8381
    :goto_39
    return-void

    :catch_3a
    move-exception v0

    .line 8317
    :try_start_3b
    new-instance v0, Landroid/content/Intent;

    .line 8318
    const-string v1, "android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"

    .line 8317
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 8316
    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_45
    .catch Ljava/lang/Exception; {:try_start_3b .. :try_end_45} :catch_46

    goto :goto_30

    .line 8325
    :catch_46
    move-exception v0

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 8326
    const-string v1, "N\u00e3o foi poss\u00edvel abrir a permiss\u00e3o de arquivos."

    .line 8324
    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_30

    .line 8341
    :cond_51
    new-instance v0, Ljava/io/File;

    .line 8342
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    .line 8343
    const-string v2, "Jato Downloads"

    .line 8341
    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 8349
    :try_start_5c
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_98

    .line 8351
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_8e

    .line 8354
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 8355
    const-string v1, "Pasta Jato Downloads criada."

    .line 8353
    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_71
    .catch Ljava/lang/Exception; {:try_start_5c .. :try_end_71} :catch_72

    goto :goto_39

    .line 8374
    :catch_72
    move-exception v0

    .line 8377
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 8378
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Erro: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 8376
    invoke-static {v1, v0}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_39

    .line 8361
    :cond_8e
    :try_start_8e
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 8362
    const-string v1, "N\u00e3o foi poss\u00edvel criar a pasta."

    .line 8360
    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_39

    .line 8369
    :cond_98
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 8370
    const-string v1, "Pasta Jato Downloads pronta."

    .line 8368
    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_a1
    .catch Ljava/lang/Exception; {:try_start_8e .. :try_end_a1} :catch_72

    goto :goto_39
.end method

.method public _DialogDataBaixado()V
    .registers 5

    .prologue
    .line 8254
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->linear_datavideo:Landroid/widget/LinearLayout;

    const-wide v2, 0x4085e00000000000L    # 700.0

    invoke-virtual {p0, v0, v2, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->_ViewFadeIn(Landroid/view/View;D)V

    .line 8255
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->dgbaixad:Landroid/app/AlertDialog$Builder;

    const-string v1, "Informa\u00e7\u00f5es"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 8256
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->dgbaixad:Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "dgdownsucess"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 8257
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->dgbaixad:Landroid/app/AlertDialog$Builder;

    const-string v1, "Ok"

    new-instance v2, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$30;

    invoke-direct {v2, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$30;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 8263
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->dgbaixad:Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 8264
    return-void
.end method

.method public _DownUpdate()V
    .registers 1

    .prologue
    .line 8142
    return-void
.end method

.method public _Install(Ljava/lang/String;)V
    .registers 8

    .prologue
    .line 7789
    if-eqz p1, :cond_e

    .line 7790
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 7794
    :cond_e
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 7795
    const-string v1, "Caminho do APK vazio."

    .line 7793
    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 8102
    :goto_17
    return-void

    .line 7803
    :cond_18
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 7811
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->downloadDirectory:Ljava/lang/String;

    if-eqz v0, :cond_2e

    .line 7812
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->downloadDirectory:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v2, ""

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 7817
    :cond_2e
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->getExternalStorageDir()Ljava/lang/String;

    move-result-object v0

    .line 7818
    const-string v2, "/Jato Downloads/"

    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 7815
    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->downloadDirectory:Ljava/lang/String;

    .line 7822
    :cond_3a
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->downloadDirectory:Ljava/lang/String;

    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5b

    .line 7824
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->downloadDirectory:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, "/"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->downloadDirectory:Ljava/lang/String;

    .line 7837
    :cond_5b
    const-string v0, "/"

    invoke-virtual {v1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a8

    .line 7840
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 7865
    :goto_68
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_cd

    .line 7868
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 7869
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "APK n\u00e3o encontrado.\n\nCaminho procurado:\n"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 7871
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 7872
    const-string v2, "\n\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 7873
    const-string v2, "Pasta configurada:\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 7874
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->downloadDirectory:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 7869
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 7867
    invoke-static {v1, v0}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_9a
    .catch Landroid/content/ActivityNotFoundException; {:try_start_2 .. :try_end_9a} :catch_9c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_9a} :catch_b0
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_9a} :catch_ef
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_9a} :catch_121

    goto/16 :goto_17

    .line 8065
    :catch_9c
    move-exception v0

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 8066
    const-string v1, "N\u00e3o foi encontrado um instalador de APK neste aparelho."

    .line 8064
    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto/16 :goto_17

    .line 7854
    :cond_a8
    :try_start_a8
    new-instance v0, Ljava/io/File;

    .line 7855
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->downloadDirectory:Ljava/lang/String;

    .line 7854
    invoke-direct {v0, v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_af
    .catch Landroid/content/ActivityNotFoundException; {:try_start_a8 .. :try_end_af} :catch_9c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a8 .. :try_end_af} :catch_b0
    .catch Ljava/lang/SecurityException; {:try_start_a8 .. :try_end_af} :catch_ef
    .catch Ljava/lang/Exception; {:try_start_a8 .. :try_end_af} :catch_121

    goto :goto_68

    .line 8071
    :catch_b0
    move-exception v0

    .line 8075
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 8076
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Erro no FileProvider:\n"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 8077
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 8076
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 8074
    invoke-static {v1, v0}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto/16 :goto_17

    .line 7885
    :cond_cd
    :try_start_cd
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_10c

    .line 7888
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 7889
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "O caminho encontrado n\u00e3o \u00e9 um arquivo:\n"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 7890
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 7889
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 7887
    invoke-static {v1, v0}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_ed
    .catch Landroid/content/ActivityNotFoundException; {:try_start_cd .. :try_end_ed} :catch_9c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_cd .. :try_end_ed} :catch_b0
    .catch Ljava/lang/SecurityException; {:try_start_cd .. :try_end_ed} :catch_ef
    .catch Ljava/lang/Exception; {:try_start_cd .. :try_end_ed} :catch_121

    goto/16 :goto_17

    .line 8082
    :catch_ef
    move-exception v0

    .line 8086
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 8087
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Sem permiss\u00e3o para abrir o APK:\n"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 8088
    invoke-virtual {v0}, Ljava/lang/SecurityException;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 8087
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 8085
    invoke-static {v1, v0}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto/16 :goto_17

    .line 7901
    :cond_10c
    :try_start_10c
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v1, v2, v4

    if-gtz v1, :cond_13e

    .line 7904
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 7905
    const-string v1, "O APK est\u00e1 vazio ou corrompido."

    .line 7903
    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_11f
    .catch Landroid/content/ActivityNotFoundException; {:try_start_10c .. :try_end_11f} :catch_9c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_10c .. :try_end_11f} :catch_b0
    .catch Ljava/lang/SecurityException; {:try_start_10c .. :try_end_11f} :catch_ef
    .catch Ljava/lang/Exception; {:try_start_10c .. :try_end_11f} :catch_121

    goto/16 :goto_17

    .line 8093
    :catch_121
    move-exception v0

    .line 8097
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 8098
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Erro ao abrir o APK:\n"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 8099
    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 8098
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 8096
    invoke-static {v1, v0}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto/16 :goto_17

    .line 7918
    :cond_13e
    :try_start_13e
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    .line 7919
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 7920
    const-string v2, ".apk"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_15b

    .line 7924
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 7925
    const-string v1, "O arquivo n\u00e3o possui extens\u00e3o .apk."

    .line 7923
    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto/16 :goto_17

    .line 7938
    :cond_15b
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 7939
    const/16 v2, 0x1a

    if-lt v1, v2, :cond_1a6

    .line 7943
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 7944
    invoke-virtual {v1}, Landroid/content/pm/PackageManager;->canRequestPackageInstalls()Z
    :try_end_168
    .catch Landroid/content/ActivityNotFoundException; {:try_start_13e .. :try_end_168} :catch_9c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_13e .. :try_end_168} :catch_b0
    .catch Ljava/lang/SecurityException; {:try_start_13e .. :try_end_168} :catch_ef
    .catch Ljava/lang/Exception; {:try_start_13e .. :try_end_168} :catch_121

    move-result v1

    if-nez v1, :cond_1a6

    .line 7950
    :try_start_16b
    new-instance v0, Landroid/content/Intent;

    .line 7951
    const-string v1, "android.settings.MANAGE_UNKNOWN_APP_SOURCES"

    .line 7950
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 7958
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "package:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 7957
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 7956
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 7963
    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->startActivity(Landroid/content/Intent;)V

    .line 7969
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 7970
    const-string v1, "Ative \'Permitir desta fonte\' e depois toque novamente."

    .line 7968
    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_198
    .catch Ljava/lang/Exception; {:try_start_16b .. :try_end_198} :catch_19a
    .catch Landroid/content/ActivityNotFoundException; {:try_start_16b .. :try_end_198} :catch_9c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_16b .. :try_end_198} :catch_b0
    .catch Ljava/lang/SecurityException; {:try_start_16b .. :try_end_198} :catch_ef

    goto/16 :goto_17

    .line 7976
    :catch_19a
    move-exception v0

    :try_start_19b
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 7977
    const-string v1, "N\u00e3o foi poss\u00edvel abrir a permiss\u00e3o de instala\u00e7\u00e3o."

    .line 7975
    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto/16 :goto_17

    .line 8000
    :cond_1a6
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    if-lt v1, v2, :cond_1e5

    .line 8006
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 8007
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, ".provider"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 8005
    invoke-static {v1, v2, v0}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    .line 8030
    :goto_1cb
    new-instance v1, Landroid/content/Intent;

    .line 8031
    const-string v2, "android.intent.action.VIEW"

    .line 8030
    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 8037
    const-string v2, "application/vnd.android.package-archive"

    .line 8035
    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 8042
    const/high16 v0, 0x10000000

    .line 8041
    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 8047
    const/4 v0, 0x1

    .line 8046
    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 8055
    invoke-virtual {p0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_17

    .line 8019
    :cond_1e5
    invoke-static {v0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;
    :try_end_1e8
    .catch Landroid/content/ActivityNotFoundException; {:try_start_19b .. :try_end_1e8} :catch_9c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_19b .. :try_end_1e8} :catch_b0
    .catch Ljava/lang/SecurityException; {:try_start_19b .. :try_end_1e8} :catch_ef
    .catch Ljava/lang/Exception; {:try_start_19b .. :try_end_1e8} :catch_121

    move-result-object v0

    goto :goto_1cb
.end method

.method public _Library()V
    .registers 1

    .prologue
    .line 4619
    return-void
.end method

.method public _Linkify(Landroid/widget/TextView;Ljava/lang/String;)V
    .registers 7

    .prologue
    const/4 v3, 0x1

    .line 8131
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setClickable(Z)V

    .line 8133
    invoke-static {p1, v3}, Landroid/text/util/Linkify;->addLinks(Landroid/widget/TextView;I)Z

    .line 8135
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "#"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "#"

    const-string v2, ""

    invoke-virtual {p2, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLinkTextColor(I)V

    .line 8137
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setLinksClickable(Z)V

    .line 8138
    return-void
.end method

.method public _Pre_Downloader(Ljava/lang/String;Ljava/lang/String;)V
    .registers 11

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 6862
    const-string v0, "app"

    .line 6863
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    const-string v4, "appoudata"

    invoke-virtual {v3, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 6862
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    .line 6872
    sget-object v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->RUNNING:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    iget v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->downloadID:I

    invoke-static {v4}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloader;->getStatus(I)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    move-result-object v4

    if-eq v0, v4, :cond_26

    .line 6873
    sget-object v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->PAUSED:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    iget v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->downloadID:I

    invoke-static {v4}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloader;->getStatus(I)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    move-result-object v4

    if-ne v0, v4, :cond_27

    .line 7759
    :cond_26
    :goto_26
    return-void

    .line 6885
    :cond_27
    if-nez p1, :cond_47

    .line 6886
    const-string v0, ""

    .line 6884
    :goto_2b
    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->vUrl:Ljava/lang/String;

    .line 6895
    if-nez p2, :cond_4c

    .line 6896
    const-string v0, ""

    .line 6894
    :goto_31
    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->vFilename:Ljava/lang/String;

    .line 6904
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->vUrl:Ljava/lang/String;

    const-string v4, ""

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_51

    .line 6907
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 6908
    const-string v1, "URL de download inv\u00e1lida."

    .line 6906
    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_26

    .line 6887
    :cond_47
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_2b

    .line 6897
    :cond_4c
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_31

    .line 6919
    :cond_51
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->vFilename:Ljava/lang/String;

    const-string v4, ""

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_65

    .line 6922
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 6923
    const-string v1, "Nome do arquivo inv\u00e1lido."

    .line 6921
    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_26

    .line 6935
    :cond_65
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->vFilename:Ljava/lang/String;

    .line 6936
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 6937
    const-string v4, ".apk"

    invoke-virtual {v0, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    .line 6941
    if-nez v3, :cond_ba

    .line 6942
    if-nez v0, :cond_ba

    move v0, v1

    .line 6951
    :goto_78
    :try_start_78
    new-instance v3, Ljava/net/URL;

    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->vUrl:Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    :try_end_7f
    .catch Ljava/net/MalformedURLException; {:try_start_78 .. :try_end_7f} :catch_bc

    .line 6969
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1e

    if-lt v3, v4, :cond_df

    .line 6971
    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v1

    if-nez v1, :cond_fa

    .line 6976
    :try_start_8b
    new-instance v0, Landroid/content/Intent;

    .line 6977
    const-string v1, "android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION"

    .line 6976
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 6983
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "package:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 6982
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 6981
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 6987
    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_af
    .catch Ljava/lang/Exception; {:try_start_8b .. :try_end_af} :catch_c8

    .line 7012
    :goto_af
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 7013
    const-string v1, "Ative a permiss\u00e3o para gerenciar arquivos e toque novamente."

    .line 7011
    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto/16 :goto_26

    :cond_ba
    move v0, v2

    .line 6940
    goto :goto_78

    .line 6956
    :catch_bc
    move-exception v0

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 6957
    const-string v1, "URL inv\u00e1lida."

    .line 6955
    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto/16 :goto_26

    :catch_c8
    move-exception v0

    .line 6994
    :try_start_c9
    new-instance v0, Landroid/content/Intent;

    .line 6995
    const-string v1, "android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"

    .line 6994
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 6999
    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_d3
    .catch Ljava/lang/Exception; {:try_start_c9 .. :try_end_d3} :catch_d4

    goto :goto_af

    .line 7004
    :catch_d4
    move-exception v0

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 7005
    const-string v1, "N\u00e3o foi poss\u00edvel abrir a permiss\u00e3o de arquivos."

    .line 7003
    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_af

    .line 7025
    :cond_df
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x17

    if-lt v3, v4, :cond_fa

    .line 7030
    const-string v3, "android.permission.WRITE_EXTERNAL_STORAGE"

    .line 7029
    invoke-virtual {p0, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_fa

    .line 7037
    new-array v0, v2, [Ljava/lang/String;

    .line 7038
    const-string v2, "android.permission.WRITE_EXTERNAL_STORAGE"

    aput-object v2, v0, v1

    .line 7040
    const/16 v1, 0x30a

    .line 7036
    invoke-virtual {p0, v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->requestPermissions([Ljava/lang/String;I)V

    goto/16 :goto_26

    .line 7053
    :cond_fa
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->downloadDirectory:Ljava/lang/String;

    if-eqz v1, :cond_10c

    .line 7054
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->downloadDirectory:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_118

    .line 7059
    :cond_10c
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->getExternalStorageDir()Ljava/lang/String;

    move-result-object v1

    .line 7060
    const-string v2, "/Jato Downloads/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 7057
    iput-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->downloadDirectory:Ljava/lang/String;

    .line 7069
    :cond_118
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->downloadDirectory:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 7068
    iput-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->downloadDirectory:Ljava/lang/String;

    .line 7073
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->downloadDirectory:Ljava/lang/String;

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_141

    .line 7075
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->downloadDirectory:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "/"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->downloadDirectory:Ljava/lang/String;

    .line 7086
    :cond_141
    :try_start_141
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->downloadDirectory:Ljava/lang/String;

    .line 7085
    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->makeDir(Ljava/lang/String;)V
    :try_end_146
    .catch Ljava/lang/Exception; {:try_start_141 .. :try_end_146} :catch_27f

    .line 7098
    :goto_146
    new-instance v1, Ljava/io/File;

    .line 7099
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->downloadDirectory:Ljava/lang/String;

    .line 7098
    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 7107
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_176

    .line 7112
    :try_start_153
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z
    :try_end_156
    .catch Ljava/lang/Exception; {:try_start_153 .. :try_end_156} :catch_27c

    .line 7118
    :goto_156
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_176

    .line 7121
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 7122
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "N\u00e3o foi poss\u00edvel acessar a pasta:\n"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 7123
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->downloadDirectory:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 7122
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 7120
    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto/16 :goto_26

    .line 7135
    :cond_176
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_198

    .line 7138
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 7139
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "O caminho configurado n\u00e3o \u00e9 uma pasta:\n"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 7140
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 7139
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 7137
    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto/16 :goto_26

    .line 7152
    :cond_198
    new-instance v2, Ljava/io/File;

    .line 7154
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->vFilename:Ljava/lang/String;

    .line 7152
    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 7165
    :try_start_19f
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1f5

    .line 7166
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_1f5

    .line 7173
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v1, v4, v6

    if-lez v1, :cond_254

    .line 7175
    const-string v1, "end"

    invoke-virtual {p0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->_Task(Ljava/lang/String;)V

    .line 7178
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->progressbar1:Landroid/widget/ProgressBar;

    if-eqz v1, :cond_1c5

    .line 7180
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->progressbar1:Landroid/widget/ProgressBar;

    .line 7181
    const/16 v3, 0x8

    .line 7180
    invoke-virtual {v1, v3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 7186
    :cond_1c5
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->progressbar2:Landroid/widget/ProgressBar;

    if-eqz v1, :cond_1d6

    .line 7188
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->progressbar2:Landroid/widget/ProgressBar;

    .line 7189
    const/16 v3, 0x8

    .line 7188
    invoke-virtual {v1, v3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 7192
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->progressbar2:Landroid/widget/ProgressBar;

    .line 7193
    const/4 v3, 0x0

    .line 7192
    invoke-virtual {v1, v3}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 7198
    :cond_1d6
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->textDownload:Landroid/widget/TextView;

    if-eqz v1, :cond_1e0

    .line 7200
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->textDownload:Landroid/widget/TextView;

    .line 7201
    const/4 v3, 0x0

    .line 7200
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 7210
    :cond_1e0
    if-eqz v0, :cond_24f

    .line 7213
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 7214
    const-string v3, "Arquivo j\u00e1 baixado. Abrindo instalador..."

    .line 7212
    invoke-static {v1, v3}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 7219
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    .line 7218
    invoke-virtual {p0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->_Install(Ljava/lang/String;)V
    :try_end_1f2
    .catch Ljava/lang/Exception; {:try_start_19f .. :try_end_1f2} :catch_1f4

    goto/16 :goto_26

    :catch_1f4
    move-exception v1

    .line 7257
    :cond_1f5
    :goto_1f5
    :try_start_1f5
    const-string v1, "reset"

    invoke-virtual {p0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->_Task(Ljava/lang/String;)V

    .line 7258
    const-string v1, "start"

    invoke-virtual {p0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->_Task(Ljava/lang/String;)V

    .line 7264
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->vUrl:Ljava/lang/String;

    .line 7265
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->downloadDirectory:Ljava/lang/String;

    .line 7266
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->vFilename:Ljava/lang/String;

    .line 7263
    invoke-static {v1, v3, v4}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloader;->download(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;

    move-result-object v1

    .line 7268
    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;->build()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    move-result-object v1

    .line 7276
    new-instance v3, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$25;

    invoke-direct {v3, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$25;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V

    .line 7275
    invoke-virtual {v1, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->setOnStartOrResumeListener(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnStartOrResumeListener;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    move-result-object v1

    .line 7292
    new-instance v3, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$26;

    invoke-direct {v3, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$26;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V

    .line 7291
    invoke-virtual {v1, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->setOnPauseListener(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnPauseListener;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    move-result-object v1

    .line 7308
    new-instance v3, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$27;

    invoke-direct {v3, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$27;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V

    .line 7307
    invoke-virtual {v1, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->setOnCancelListener(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnCancelListener;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    move-result-object v1

    .line 7352
    new-instance v3, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$28;

    invoke-direct {v3, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$28;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V

    .line 7351
    invoke-virtual {v1, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->setOnProgressListener(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnProgressListener;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    move-result-object v1

    .line 7467
    new-instance v3, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;

    invoke-direct {v3, p0, v2, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Ljava/io/File;Z)V

    .line 7466
    invoke-virtual {v1, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->start(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnDownloadListener;)I

    move-result v0

    .line 7261
    iput v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->downloadID:I
    :try_end_23c
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1f5 .. :try_end_23c} :catch_23e
    .catch Ljava/lang/Exception; {:try_start_1f5 .. :try_end_23c} :catch_25a

    goto/16 :goto_26

    .line 7739
    :catch_23e
    move-exception v0

    const-string v0, "end"

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->_Task(Ljava/lang/String;)V

    .line 7743
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 7744
    const-string v1, "Mem\u00f3ria insuficiente."

    .line 7742
    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto/16 :goto_26

    .line 7224
    :cond_24f
    :try_start_24f
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->_DialogDataBaixado()V
    :try_end_252
    .catch Ljava/lang/Exception; {:try_start_24f .. :try_end_252} :catch_1f4

    goto/16 :goto_26

    .line 7241
    :cond_254
    :try_start_254
    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_257
    .catch Ljava/lang/Exception; {:try_start_254 .. :try_end_257} :catch_258

    goto :goto_1f5

    :catch_258
    move-exception v1

    goto :goto_1f5

    .line 7748
    :catch_25a
    move-exception v0

    .line 7750
    const-string v1, "end"

    invoke-virtual {p0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->_Task(Ljava/lang/String;)V

    .line 7754
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 7755
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Erro ao realizar download:\n"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 7756
    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 7755
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 7753
    invoke-static {v1, v0}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto/16 :goto_26

    :catch_27c
    move-exception v2

    goto/16 :goto_156

    :catch_27f
    move-exception v1

    goto/16 :goto_146
.end method

.method public _Ripple_Drawable(Landroid/view/View;Ljava/lang/String;)V
    .registers 9

    .prologue
    const/4 v5, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 7771
    new-instance v0, Landroid/content/res/ColorStateList;

    new-array v1, v3, [[I

    new-array v2, v4, [I

    aput-object v2, v1, v4

    new-array v2, v3, [I

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    aput v3, v2, v4

    invoke-direct {v0, v1, v2}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    new-instance v1, Landroid/graphics/drawable/RippleDrawable;

    invoke-direct {v1, v0, v5, v5}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 7772
    return-void
.end method

.method public _SizeFormat(D)Ljava/lang/String;
    .registers 14

    .prologue
    const-wide v8, 0x41cdcd6500000000L    # 1.0E9

    const-wide v6, 0x412e848000000000L    # 1000000.0

    const-wide v4, 0x408f400000000000L    # 1000.0

    .line 4599
    const-string v0, "0 B"

    .line 4600
    cmpg-double v0, p1, v4

    if-gez v0, :cond_3b

    .line 4601
    new-instance v0, Ljava/lang/StringBuilder;

    double-to-long v2, p1

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, " B"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    double-to-long v2, p1

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 4611
    :goto_3a
    return-object v0

    .line 4603
    :cond_3b
    cmpg-double v0, p1, v6

    if-gez v0, :cond_71

    .line 4604
    new-instance v0, Ljava/lang/StringBuilder;

    new-instance v1, Ljava/text/DecimalFormat;

    const-string v2, "0.00"

    invoke-direct {v1, v2}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    div-double v2, p1, v4

    invoke-virtual {v1, v2, v3}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, " KB"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    double-to-long v2, p1

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " B)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3a

    .line 4605
    :cond_71
    cmpg-double v0, p1, v8

    if-gez v0, :cond_a7

    .line 4606
    new-instance v0, Ljava/lang/StringBuilder;

    new-instance v1, Ljava/text/DecimalFormat;

    const-string v2, "0.00"

    invoke-direct {v1, v2}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    div-double v2, p1, v6

    invoke-virtual {v1, v2, v3}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, " MB"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    double-to-long v2, p1

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " B)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3a

    .line 4609
    :cond_a7
    new-instance v0, Ljava/lang/StringBuilder;

    new-instance v1, Ljava/text/DecimalFormat;

    const-string v2, "0.00"

    invoke-direct {v1, v2}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    div-double v2, p1, v8

    invoke-virtual {v1, v2, v3}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, " GB"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    double-to-long v2, p1

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " B)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_3a
.end method

.method public _StartTransitionActivity(Landroid/content/Intent;Landroid/view/View;Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 8107
    invoke-virtual {p2, p3}, Landroid/view/View;->setTransitionName(Ljava/lang/String;)V

    .line 8110
    invoke-static {p0, p2, p3}, Landroid/app/ActivityOptions;->makeSceneTransitionAnimation(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)Landroid/app/ActivityOptions;

    move-result-object v0

    .line 8111
    invoke-virtual {v0}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    .line 8112
    return-void
.end method

.method public _Task(Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 6835
    const-string v0, "start"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    .line 6838
    const-string v0, "end"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    .line 6841
    const-string v0, "reset"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 6846
    :cond_15
    return-void
.end method

.method public _TextDatas()V
    .registers 4

    .prologue
    .line 8243
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->textviewAtualizado:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "textatualizado"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 8244
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "imagemsegura"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestManager;->load(Landroid/net/Uri;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->imageview9:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    .line 8245
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "imagemfolders"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestManager;->load(Landroid/net/Uri;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->imageview14:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    .line 8246
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->textviewSeguro:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "textseguro"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 8247
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->textviewData:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "textdata"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 8248
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "imagemsegura"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestManager;->load(Landroid/net/Uri;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->imageview9:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    .line 8249
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "imagemversoes"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestManager;->load(Landroid/net/Uri;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->imageview13:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    .line 8250
    return-void
.end method

.method public _TransitionManager(Landroid/view/View;D)V
    .registers 8

    .prologue
    .line 7763
    check-cast p1, Landroid/widget/LinearLayout;

    .line 7765
    new-instance v0, Landroid/transition/AutoTransition;

    invoke-direct {v0}, Landroid/transition/AutoTransition;-><init>()V

    double-to-long v2, p2

    invoke-virtual {v0, v2, v3}, Landroid/transition/AutoTransition;->setDuration(J)Landroid/transition/TransitionSet;

    .line 7766
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/transition/AutoTransition;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/transition/TransitionSet;

    invoke-static {p1, v0}, Landroid/transition/TransitionManager;->beginDelayedTransition(Landroid/view/ViewGroup;Landroid/transition/Transition;)V

    .line 7767
    return-void
.end method

.method public _ViewFadeIn(Landroid/view/View;D)V
    .registers 10

    .prologue
    .line 8121
    double-to-long v0, p2

    .line 8123
    new-instance v2, Landroid/view/animation/AlphaAnimation;

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v4}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    .line 8124
    invoke-virtual {v2, v0, v1}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 8125
    new-instance v0, Landroid/view/animation/AnimationSet;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    invoke-virtual {v0, v2}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 8126
    invoke-virtual {p1, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 8127
    return-void
.end method

.method public _checkdows()V
    .registers 7

    .prologue
    .line 8268
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "mostrartutorial"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "sim"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 8269
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$31;

    invoke-direct {v0, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$31;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->x:Ljava/util/TimerTask;

    .line 8285
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->_timer:Ljava/util/Timer;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->x:Ljava/util/TimerTask;

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x64

    invoke-virtual/range {v0 .. v5}, Ljava/util/Timer;->scheduleAtFixedRate(Ljava/util/TimerTask;JJ)V

    .line 8289
    :goto_24
    return-void

    .line 8287
    :cond_25
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->linear_datavideo:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_24
.end method

.method public _refresh()V
    .registers 5

    .prologue
    .line 8228
    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->string:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    if-lt v0, v1, :cond_c

    .line 8232
    return-void

    .line 8229
    :cond_c
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->string:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 8230
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->linear2:Landroid/widget/LinearLayout;

    const-wide v2, 0x407f400000000000L    # 500.0

    invoke-virtual {p0, v1, v2, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->_ViewFadeIn(Landroid/view/View;D)V

    .line 8228
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method public _removeScollBar(Landroid/view/View;)V
    .registers 3

    .prologue
    const/4 v0, 0x0

    .line 4591
    invoke-virtual {p1, v0}, Landroid/view/View;->setVerticalScrollBarEnabled(Z)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setHorizontalScrollBarEnabled(Z)V

    .line 4592
    return-void
.end method

.method public _ripple_on_linear(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V
    .registers 10

    .prologue
    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 8237
    new-instance v0, Landroid/graphics/drawable/RippleDrawable;

    new-instance v1, Landroid/content/res/ColorStateList;

    new-array v2, v4, [[I

    new-array v3, v5, [I

    aput-object v3, v2, v5

    new-array v3, v4, [I

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    aput v4, v3, v5

    invoke-direct {v1, v2, v3}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-direct {v2, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 8238
    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 8239
    return-void
.end method

.method public getCheckedItemPositionsToArray(Landroid/widget/ListView;)Ljava/util/ArrayList;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/ListView;",
            ")",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 8411
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 8412
    invoke-virtual {p1}, Landroid/widget/ListView;->getCheckedItemPositions()Landroid/util/SparseBooleanArray;

    move-result-object v2

    .line 8413
    const/4 v0, 0x0

    :goto_a
    invoke-virtual {v2}, Landroid/util/SparseBooleanArray;->size()I

    move-result v3

    if-lt v0, v3, :cond_11

    .line 8417
    return-object v1

    .line 8414
    :cond_11
    invoke-virtual {v2, v0}, Landroid/util/SparseBooleanArray;->valueAt(I)Z

    move-result v3

    if-eqz v3, :cond_23

    .line 8415
    invoke-virtual {v2, v0}, Landroid/util/SparseBooleanArray;->keyAt(I)I

    move-result v3

    int-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 8413
    :cond_23
    add-int/lit8 v0, v0, 0x1

    goto :goto_a
.end method

.method public getDip(I)F
    .registers 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 8422
    const/4 v0, 0x1

    int-to-float v1, p1

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    invoke-static {v0, v1, v2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    return v0
.end method

.method public getDisplayHeightPixels()I
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 8432
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    return v0
.end method

.method public getDisplayWidthPixels()I
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 8427
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    return v0
.end method

.method public getLocationX(Landroid/view/View;)I
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 8391
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 8392
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 8393
    const/4 v1, 0x0

    aget v0, v0, v1

    return v0
.end method

.method public getLocationY(Landroid/view/View;)I
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 8398
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 8399
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 8400
    const/4 v1, 0x1

    aget v0, v0, v1

    return v0
.end method

.method public getRandom(II)I
    .registers 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 8405
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    .line 8406
    sub-int v1, p2, p1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    add-int/2addr v0, p1

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 5

    .prologue
    const/4 v1, -0x1

    .line 178
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 179
    const v0, 0x7f0b002e

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->setContentView(I)V

    .line 180
    invoke-direct {p0, p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->initialize(Landroid/os/Bundle;)V

    .line 181
    invoke-static {p0}, Lcom/google/firebase/FirebaseApp;->initializeApp(Landroid/content/Context;)Lcom/google/firebase/FirebaseApp;

    .line 183
    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"

    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-eq v0, v1, :cond_20

    .line 184
    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-ne v0, v1, :cond_33

    .line 185
    :cond_20
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "android.permission.READ_EXTERNAL_STORAGE"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "android.permission.WRITE_EXTERNAL_STORAGE"

    aput-object v2, v0, v1

    const/16 v1, 0x3e8

    invoke-static {p0, v0, v1}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    .line 189
    :goto_32
    return-void

    .line 187
    :cond_33
    invoke-direct {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->initializeLogic()V

    goto :goto_32
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .registers 5

    .prologue
    .line 193
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    .line 194
    const/16 v0, 0x3e8

    if-ne p1, v0, :cond_a

    .line 195
    invoke-direct {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->initializeLogic()V

    .line 197
    :cond_a
    return-void
.end method

.method public onResume()V
    .registers 1

    .prologue
    .line 4587
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 4589
    return-void
.end method

.method public showMessage(Ljava/lang/String;)V
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 8386
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 8387
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.AppsActivity$1)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->initialize(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V
    .registers 2

    .prologue
    .line 281
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 284
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->finish()V

    .line 285
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass10 (com.jatodoshackers.returnsffh4v151.AppsActivity$10)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$10;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->initialize(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V
    .registers 2

    .prologue
    .line 425
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .prologue
    .line 428
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$5(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 429
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$5(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "icon"

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "imgdestaque1"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 430
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$5(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "icon2"

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "imgdestaque2"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 431
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$5(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "icon3"

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "imgdestaque3"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 432
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$5(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "tela"

    const-string v2, "0"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 433
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$5(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;

    move-result-object v1

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$11(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/ImageView;

    move-result-object v2

    const-string v3, "im"

    invoke-virtual {v0, v1, v2, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->_StartTransitionActivity(Landroid/content/Intent;Landroid/view/View;Ljava/lang/String;)V

    .line 434
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass11 (com.jatodoshackers.returnsffh4v151.AppsActivity$11)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$11;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->initialize(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V
    .registers 2

    .prologue
    .line 437
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$11;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .prologue
    .line 440
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$11;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$5(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$11;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 441
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$11;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$5(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "icon"

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$11;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "imgdestaque1"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 442
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$11;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$5(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "icon2"

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$11;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "imgdestaque2"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 443
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$11;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$5(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "icon3"

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$11;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "imgdestaque3"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 444
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$11;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$5(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "tela"

    const-string v2, "1"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 445
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$11;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$11;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$5(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;

    move-result-object v1

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$11;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$12(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/ImageView;

    move-result-object v2

    const-string v3, "im"

    invoke-virtual {v0, v1, v2, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->_StartTransitionActivity(Landroid/content/Intent;Landroid/view/View;Ljava/lang/String;)V

    .line 446
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass12 (com.jatodoshackers.returnsffh4v151.AppsActivity$12)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$12;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->initialize(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V
    .registers 2

    .prologue
    .line 449
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$12;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .prologue
    .line 452
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$12;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$5(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$12;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 453
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$12;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$5(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "icon"

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$12;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "imgdestaque1"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 454
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$12;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$5(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "icon2"

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$12;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "imgdestaque2"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 455
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$12;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$5(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "icon3"

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$12;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "imgdestaque3"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 456
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$12;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$5(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "tela"

    const-string v2, "2"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 457
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$12;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$12;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$5(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;

    move-result-object v1

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$12;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$13(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/ImageView;

    move-result-object v2

    const-string v3, "im"

    invoke-virtual {v0, v1, v2, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->_StartTransitionActivity(Landroid/content/Intent;Landroid/view/View;Ljava/lang/String;)V

    .line 458
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass13 (com.jatodoshackers.returnsffh4v151.AppsActivity$13)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$13;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->initialize(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V
    .registers 2

    .prologue
    .line 461
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$13;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onErrorResponse(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 474
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$13;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "Sem conex\u00e3o"

    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 475
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$13;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->finish()V

    .line 476
    return-void
.end method

.method public onResponse(Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 468
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass14 (com.jatodoshackers.returnsffh4v151.AppsActivity$14)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$14;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V
    .registers 2

    .prologue
    .line 1642
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$14;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 1647
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$14;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->finish()V

    .line 1648
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass15 (com.jatodoshackers.returnsffh4v151.AppsActivity$15)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$launchDate:Ljava/lang/String;

.field private final synthetic val$packageName:Ljava/lang/String;

.field private final synthetic val$productTag:Ljava/lang/String;

.field private final synthetic val$productVersion:Ljava/lang/String;

.field private final synthetic val$senderName:Ljava/lang/String;

.field private final synthetic val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

.field private final synthetic val$updateDate:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Landroid/app/Activity;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 10

    .prologue
    .line 1653
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    iput-object p4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->val$senderName:Ljava/lang/String;

    iput-object p5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->val$packageName:Ljava/lang/String;

    iput-object p6, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->val$productVersion:Ljava/lang/String;

    iput-object p7, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->val$updateDate:Ljava/lang/String;

    iput-object p8, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->val$launchDate:Ljava/lang/String;

    iput-object p9, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->val$productTag:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 16

    .prologue
    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v12, -0x1

    const/4 v11, 0x2

    const/4 v10, 0x1

    const/4 v1, 0x0

    .line 1658
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1659
    const v2, 0x3f70a3d7    # 0.94f

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1660
    const v2, 0x3f70a3d7    # 0.94f

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1661
    const v2, 0x3f51eb85    # 0.82f

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1662
    const-wide/16 v2, 0x50

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1664
    new-instance v2, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15$1;

    invoke-direct {v2, p0, p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;Landroid/view/View;)V

    .line 1663
    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1676
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1679
    new-instance v2, Landroid/app/Dialog;

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->val$act:Landroid/app/Activity;

    invoke-direct {v2, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 1681
    invoke-virtual {v2, v10}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 1686
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->val$act:Landroid/app/Activity;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1688
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1693
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v4, 0x41900000    # 18.0f

    invoke-virtual {v0, v4}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v0

    .line 1694
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v5, 0x41900000    # 18.0f

    invoke-virtual {v4, v5}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v4

    .line 1695
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v6, 0x41900000    # 18.0f

    invoke-virtual {v5, v6}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v5

    .line 1696
    iget-object v6, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v7, 0x41800000    # 16.0f

    invoke-virtual {v6, v7}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v6

    .line 1692
    invoke-virtual {v3, v0, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1700
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    .line 1701
    const v4, -0xeee7d9

    .line 1702
    const/high16 v5, 0x41a00000    # 20.0f

    .line 1703
    const v6, -0x7700e1d3

    .line 1704
    const v7, 0x3f99999a    # 1.2f

    .line 1700
    invoke-virtual {v0, v4, v5, v6, v7}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->stroke(IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    .line 1699
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1709
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    .line 1710
    const-string v4, "Informa\u00e7\u00f5es do aplicativo"

    .line 1711
    const/16 v5, 0x11

    .line 1709
    invoke-virtual {v0, v4, v5, v12, v10}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v0

    .line 1716
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1719
    const/4 v0, 0x6

    new-array v4, v0, [[Ljava/lang/String;

    .line 1720
    new-array v0, v11, [Ljava/lang/String;

    const-string v5, "Enviado por"

    aput-object v5, v0, v1

    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->val$senderName:Ljava/lang/String;

    aput-object v5, v0, v10

    aput-object v0, v4, v1

    .line 1721
    new-array v5, v11, [Ljava/lang/String;

    const-string v0, "Package"

    aput-object v0, v5, v1

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->val$packageName:Ljava/lang/String;

    const-string v6, ""

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15b

    const-string v0, "N\u00e3o informado"

    :goto_aa
    aput-object v0, v5, v10

    aput-object v5, v4, v10

    .line 1722
    new-array v0, v11, [Ljava/lang/String;

    const-string v5, "Vers\u00e3o"

    aput-object v5, v0, v1

    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->val$productVersion:Ljava/lang/String;

    aput-object v5, v0, v10

    aput-object v0, v4, v11

    const/4 v0, 0x3

    .line 1723
    new-array v5, v11, [Ljava/lang/String;

    const-string v6, "Atualiza\u00e7\u00e3o"

    aput-object v6, v5, v1

    iget-object v6, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->val$updateDate:Ljava/lang/String;

    aput-object v6, v5, v10

    aput-object v5, v4, v0

    const/4 v0, 0x4

    .line 1724
    new-array v5, v11, [Ljava/lang/String;

    const-string v6, "Lan\u00e7amento"

    aput-object v6, v5, v1

    iget-object v6, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->val$launchDate:Ljava/lang/String;

    aput-object v6, v5, v10

    aput-object v5, v4, v0

    const/4 v0, 0x5

    .line 1725
    new-array v5, v11, [Ljava/lang/String;

    const-string v6, "Categoria"

    aput-object v6, v5, v1

    iget-object v6, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->val$productTag:Ljava/lang/String;

    aput-object v6, v5, v10

    aput-object v5, v4, v0

    move v0, v1

    .line 1730
    :goto_e2
    array-length v5, v4

    .line 1728
    if-lt v0, v5, :cond_15f

    .line 1812
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    .line 1813
    const-string v4, "FECHAR"

    .line 1814
    const/16 v5, 0xc

    .line 1812
    invoke-virtual {v0, v4, v5, v12, v10}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v0

    .line 1820
    const/16 v4, 0x11

    .line 1819
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 1824
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    .line 1825
    const v5, -0xe1d3

    .line 1826
    const/high16 v6, 0x41600000    # 14.0f

    .line 1827
    const v7, -0x958b

    .line 1824
    invoke-virtual {v4, v5, v6, v7, v13}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->stroke(IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    .line 1823
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1833
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    .line 1835
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v6, 0x42400000    # 48.0f

    invoke-virtual {v5, v6}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v5

    .line 1833
    invoke-direct {v4, v12, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1840
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v6, 0x41600000    # 14.0f

    invoke-virtual {v5, v6}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v5

    .line 1838
    invoke-virtual {v4, v1, v5, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1845
    invoke-virtual {v3, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1851
    new-instance v4, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15$2;

    invoke-direct {v4, p0, v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15$2;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;Landroid/app/Dialog;)V

    .line 1850
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1861
    invoke-virtual {v2, v3}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 1862
    invoke-virtual {v2}, Landroid/app/Dialog;->show()V

    .line 1865
    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_15a

    .line 1867
    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 1869
    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v3, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    .line 1868
    invoke-virtual {v0, v3}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1874
    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 1877
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 1878
    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 1879
    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v1, v1

    const v2, 0x3f666666    # 0.9f

    .line 1876
    mul-float/2addr v1, v2

    float-to-int v1, v1

    .line 1881
    const/4 v2, -0x2

    .line 1875
    invoke-virtual {v0, v1, v2}, Landroid/view/Window;->setLayout(II)V

    .line 1884
    :cond_15a
    return-void

    .line 1721
    :cond_15b
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->val$packageName:Ljava/lang/String;

    goto/16 :goto_aa

    .line 1734
    :cond_15f
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->val$act:Landroid/app/Activity;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1736
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1741
    const/16 v6, 0x10

    .line 1740
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1746
    iget-object v6, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v7, 0x41300000    # 11.0f

    invoke-virtual {v6, v7}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v6

    .line 1748
    iget-object v7, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v8, 0x41300000    # 11.0f

    invoke-virtual {v7, v8}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v7

    .line 1744
    invoke-virtual {v5, v1, v6, v1, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1751
    if-lez v0, :cond_19e

    .line 1753
    new-instance v6, Landroid/view/View;

    iget-object v7, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->val$act:Landroid/app/Activity;

    invoke-direct {v6, v7}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1756
    const v7, 0x223a4356

    .line 1755
    invoke-virtual {v6, v7}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1761
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    .line 1763
    iget-object v8, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    invoke-virtual {v8, v13}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v8

    .line 1761
    invoke-direct {v7, v12, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1759
    invoke-virtual {v3, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1769
    :cond_19e
    iget-object v6, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    .line 1770
    aget-object v7, v4, v0

    aget-object v7, v7, v1

    .line 1771
    const/16 v8, 0xb

    .line 1772
    const v9, -0x726551

    .line 1769
    invoke-virtual {v6, v7, v8, v9, v10}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v6

    .line 1778
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    .line 1780
    const/4 v8, -0x2

    .line 1778
    invoke-direct {v7, v1, v8, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1776
    invoke-virtual {v5, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1786
    iget-object v6, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    .line 1787
    aget-object v7, v4, v0

    aget-object v7, v7, v10

    .line 1788
    const/16 v8, 0xb

    .line 1786
    invoke-virtual {v6, v7, v8, v12, v10}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v6

    .line 1794
    const/4 v7, 0x5

    .line 1793
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 1797
    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1801
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    .line 1803
    const/4 v8, -0x2

    .line 1801
    invoke-direct {v7, v1, v8, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1799
    invoke-virtual {v5, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1808
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1731
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_e2
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass15.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.AppsActivity$15$1)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15$1;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;

.field private final synthetic val$v:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;Landroid/view/View;)V
    .registers 3

    .prologue
    .line 1664
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15$1;->val$v:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    const/high16 v1, 0x3f800000    # 1.0f

    .line 1667
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15$1;->val$v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1668
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1669
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1670
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1671
    const-wide/16 v2, 0x6e

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1672
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1673
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass15.AnonymousClass2 (com.jatodoshackers.returnsffh4v151.AppsActivity$15$2)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15$2;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;

.field private final synthetic val$infoDialog:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;Landroid/app/Dialog;)V
    .registers 3

    .prologue
    .line 1851
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15$2;->val$infoDialog:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 1856
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$15$2;->val$infoDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 1857
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass16 (com.jatodoshackers.returnsffh4v151.AppsActivity$16)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$16;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

.field private final synthetic val$videoUrl:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 2573
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$16;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$16;->val$videoUrl:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$16;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
    .registers 2

    .prologue
    .line 2573
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$16;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    return-object v0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .prologue
    const v1, 0x3f7c28f6    # 0.985f

    .line 2578
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2579
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2580
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2581
    const v1, 0x3f5c28f6    # 0.86f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2582
    const-wide/16 v2, 0x50

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2584
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$16$1;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$16;->val$videoUrl:Ljava/lang/String;

    invoke-direct {v1, p0, p1, v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$16$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$16;Landroid/view/View;Ljava/lang/String;)V

    .line 2583
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2612
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 2613
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass16.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.AppsActivity$16$1)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$16$1;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity$16;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$16;

.field private final synthetic val$v:Landroid/view/View;

.field private final synthetic val$videoUrl:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$16;Landroid/view/View;Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 2584
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$16$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$16;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$16$1;->val$v:Landroid/view/View;

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$16$1;->val$videoUrl:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    const/high16 v1, 0x3f800000    # 1.0f

    .line 2587
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$16$1;->val$v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2588
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2589
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2590
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2591
    const-wide/16 v2, 0x6e

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2592
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 2596
    :try_start_1d
    new-instance v0, Landroid/content/Intent;

    .line 2597
    const-string v1, "android.intent.action.VIEW"

    .line 2598
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$16$1;->val$videoUrl:Ljava/lang/String;

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 2596
    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 2601
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$16$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$16;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$16;->access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$16;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_33} :catch_34

    .line 2609
    :goto_33
    return-void

    .line 2604
    :catch_34
    move-exception v0

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$16$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$16;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$16;->access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$16;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 2605
    const-string v1, "N\u00e3o foi poss\u00edvel abrir o v\u00eddeo."

    .line 2606
    const/4 v2, 0x1

    .line 2603
    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 2607
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_33
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass17 (com.jatodoshackers.returnsffh4v151.AppsActivity$17)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$gallery:Ljava/util/ArrayList;

.field private final synthetic val$position:I

.field private final synthetic val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Landroid/app/Activity;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;Ljava/util/ArrayList;I)V
    .registers 6

    .prologue
    .line 2762
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    iput-object p4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$gallery:Ljava/util/ArrayList;

    iput p5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$position:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 23

    .prologue
    .line 2768
    new-instance v13, Landroid/app/Dialog;

    .line 2769
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$act:Landroid/app/Activity;

    .line 2770
    const v2, 0x1030009

    .line 2768
    invoke-direct {v13, v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 2774
    new-instance v14, Landroid/widget/FrameLayout;

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$act:Landroid/app/Activity;

    invoke-direct {v14, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 2777
    const v1, -0xfaf8f4

    .line 2776
    invoke-virtual {v14, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 2781
    new-instance v7, Landroid/widget/HorizontalScrollView;

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$act:Landroid/app/Activity;

    invoke-direct {v7, v1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 2783
    const/4 v1, 0x0

    invoke-virtual {v7, v1}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 2786
    const/4 v1, 0x2

    .line 2785
    invoke-virtual {v7, v1}, Landroid/widget/HorizontalScrollView;->setOverScrollMode(I)V

    .line 2789
    const/4 v1, 0x1

    invoke-virtual {v7, v1}, Landroid/widget/HorizontalScrollView;->setFillViewport(Z)V

    .line 2790
    const/4 v1, 0x0

    invoke-virtual {v7, v1}, Landroid/widget/HorizontalScrollView;->setClipToPadding(Z)V

    .line 2794
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 2795
    const/4 v2, -0x1

    .line 2796
    const/4 v3, -0x1

    .line 2794
    invoke-direct {v1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 2792
    invoke-virtual {v14, v7, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2801
    new-instance v3, Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$act:Landroid/app/Activity;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2804
    const/4 v1, 0x0

    .line 2803
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2808
    const/16 v1, 0x10

    .line 2807
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2813
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 2814
    const/4 v2, -0x2

    .line 2815
    const/4 v4, -0x1

    .line 2813
    invoke-direct {v1, v2, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 2811
    invoke-virtual {v7, v3, v1}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2820
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 2821
    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 2822
    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 2828
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v4, 0x43820000    # 260.0f

    invoke-virtual {v2, v4}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v2

    .line 2829
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v5, 0x42280000    # 42.0f

    invoke-virtual {v4, v5}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v4

    sub-int/2addr v1, v4

    .line 2827
    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 2833
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 2836
    const/4 v1, 0x0

    move v2, v1

    .line 2837
    :goto_88
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$gallery:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 2835
    if-lt v2, v1, :cond_220

    .line 2953
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    .line 2954
    const-string v2, ""

    .line 2955
    const/16 v3, 0xc

    .line 2956
    const/4 v6, -0x1

    .line 2957
    const/4 v8, 0x1

    .line 2953
    invoke-virtual {v1, v2, v3, v6, v8}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v12

    .line 2961
    const/16 v1, 0x11

    .line 2960
    invoke-virtual {v12, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 2965
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {v1, v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v1

    .line 2966
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-virtual {v2, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v2

    .line 2967
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {v3, v6}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v3

    .line 2968
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v8, 0x40c00000    # 6.0f

    invoke-virtual {v6, v8}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v6

    .line 2964
    invoke-virtual {v12, v1, v2, v3, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2972
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    .line 2973
    const v2, -0x33eee7d9    # -3.8035612E7f

    .line 2974
    const/high16 v3, 0x41900000    # 18.0f

    .line 2975
    const v6, 0x44ffffff    # 2047.9999f

    .line 2976
    const/high16 v8, 0x3f800000    # 1.0f

    .line 2972
    invoke-virtual {v1, v2, v3, v6, v8}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->stroke(IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    .line 2971
    invoke-virtual {v12, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2981
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 2982
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v3, 0x42ac0000    # 86.0f

    invoke-virtual {v2, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v2

    .line 2983
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v6, 0x42180000    # 38.0f

    invoke-virtual {v3, v6}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v3

    .line 2981
    invoke-direct {v1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 2987
    const/16 v2, 0x31

    .line 2986
    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 2991
    const/4 v2, 0x0

    .line 2992
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v6, 0x41800000    # 16.0f

    invoke-virtual {v3, v6}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v3

    .line 2993
    const/4 v6, 0x0

    .line 2994
    const/4 v8, 0x0

    .line 2990
    invoke-virtual {v1, v2, v3, v6, v8}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 2997
    invoke-virtual {v14, v12, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3003
    new-instance v15, Landroid/widget/FrameLayout;

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$act:Landroid/app/Activity;

    invoke-direct {v15, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 3005
    const/4 v1, 0x1

    invoke-virtual {v15, v1}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 3008
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    .line 3009
    const v2, -0x33eee7d9    # -3.8035612E7f

    .line 3010
    const/high16 v3, 0x41b00000    # 22.0f

    .line 3011
    const v6, 0x44ffffff    # 2047.9999f

    .line 3012
    const/high16 v8, 0x3f800000    # 1.0f

    .line 3008
    invoke-virtual {v1, v2, v3, v6, v8}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->stroke(IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    .line 3007
    invoke-virtual {v15, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 3017
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1BackView;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$act:Landroid/app/Activity;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    invoke-direct {v1, v2, v3, v6}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1BackView;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Landroid/content/Context;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;)V

    .line 3018
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 3019
    const/4 v3, -0x1

    .line 3020
    const/4 v6, -0x1

    .line 3018
    invoke-direct {v2, v3, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 3016
    invoke-virtual {v15, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3025
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 3026
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v3, 0x42300000    # 44.0f

    invoke-virtual {v2, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v2

    .line 3027
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v6, 0x42300000    # 44.0f

    invoke-virtual {v3, v6}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v3

    .line 3025
    invoke-direct {v1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 3031
    const/16 v2, 0x33

    .line 3030
    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 3035
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v3, 0x41800000    # 16.0f

    invoke-virtual {v2, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v2

    .line 3036
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v6, 0x41500000    # 13.0f

    invoke-virtual {v3, v6}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v3

    .line 3037
    const/4 v6, 0x0

    .line 3038
    const/4 v8, 0x0

    .line 3034
    invoke-virtual {v1, v2, v3, v6, v8}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 3041
    invoke-virtual {v14, v15, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3048
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {v1, v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v1

    .line 3047
    add-int v11, v5, v1

    .line 3051
    const/4 v1, 0x1

    new-array v3, v1, [I

    const/4 v1, 0x0

    move-object/from16 v0, p0

    iget v2, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$position:I

    aput v2, v3, v1

    .line 3054
    const/4 v1, 0x1

    new-array v5, v1, [F

    const/4 v1, 0x0

    const/4 v2, 0x0

    aput v2, v5, v1

    .line 3057
    const/4 v1, 0x1

    new-array v6, v1, [I

    .line 3060
    const/4 v1, 0x1

    new-array v8, v1, [Z

    .line 3066
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$gallery:Ljava/util/ArrayList;

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v12}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;[ILjava/util/ArrayList;[F[ILandroid/widget/HorizontalScrollView;[ZLcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;Ljava/util/ArrayList;ILandroid/widget/TextView;)V

    .line 3065
    invoke-virtual {v7, v1}, Landroid/widget/HorizontalScrollView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 3184
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$3;

    move-object/from16 v0, p0

    invoke-direct {v1, v0, v13}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$3;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;Landroid/app/Dialog;)V

    .line 3183
    invoke-virtual {v15, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3194
    invoke-virtual {v13, v14}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 3198
    invoke-virtual {v13}, Landroid/app/Dialog;->show()V

    .line 3201
    invoke-virtual {v13}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_202

    .line 3202
    invoke-virtual {v13}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 3203
    const/16 v2, 0x400

    .line 3202
    invoke-virtual {v1, v2}, Landroid/view/Window;->clearFlags(I)V

    .line 3206
    invoke-virtual {v13}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 3207
    const/high16 v2, -0x80000000

    .line 3206
    invoke-virtual {v1, v2}, Landroid/view/Window;->addFlags(I)V

    .line 3210
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x15

    if-lt v1, v2, :cond_202

    .line 3211
    invoke-virtual {v13}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 3212
    const v2, -0xfaf8f4

    .line 3211
    invoke-virtual {v1, v2}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 3215
    invoke-virtual {v13}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 3216
    const v2, -0xfaf8f4

    .line 3215
    invoke-virtual {v1, v2}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 3222
    :cond_202
    new-instance v13, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$4;

    move-object/from16 v0, p0

    iget v0, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$position:I

    move/from16 v16, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$gallery:Ljava/util/ArrayList;

    move-object/from16 v20, v0

    move-object/from16 v14, p0

    move-object v15, v7

    move/from16 v17, v11

    move-object/from16 v18, v3

    move-object/from16 v19, v12

    invoke-direct/range {v13 .. v20}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$4;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;Landroid/widget/HorizontalScrollView;II[ILandroid/widget/TextView;Ljava/util/ArrayList;)V

    .line 3221
    invoke-virtual {v7, v13}, Landroid/widget/HorizontalScrollView;->post(Ljava/lang/Runnable;)Z

    .line 3241
    return-void

    .line 2841
    :cond_220
    new-instance v1, Landroid/widget/FrameLayout;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$act:Landroid/app/Activity;

    invoke-direct {v1, v6}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 2844
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    .line 2845
    const v8, -0xf5f0e8

    .line 2846
    const/high16 v9, 0x41900000    # 18.0f

    .line 2847
    const v10, 0x223a4356

    .line 2848
    const/high16 v11, 0x3f800000    # 1.0f

    .line 2844
    invoke-virtual {v6, v8, v9, v10, v11}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->stroke(IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    .line 2843
    invoke-virtual {v1, v6}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2853
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    .line 2855
    const/4 v8, -0x1

    .line 2853
    invoke-direct {v6, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2859
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v9, 0x41000000    # 8.0f

    invoke-virtual {v8, v9}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v8

    .line 2860
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v10, 0x42700000    # 60.0f

    invoke-virtual {v9, v10}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v9

    .line 2861
    const/4 v10, 0x0

    .line 2862
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v12, 0x42100000    # 36.0f

    invoke-virtual {v11, v12}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v11

    .line 2858
    invoke-virtual {v6, v8, v9, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 2867
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$gallery:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8

    add-int/lit8 v8, v8, -0x1

    .line 2866
    if-ne v2, v8, :cond_29d

    .line 2870
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v9, 0x41000000    # 8.0f

    invoke-virtual {v8, v9}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v8

    .line 2871
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v10, 0x42700000    # 60.0f

    invoke-virtual {v9, v10}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v9

    .line 2872
    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v11, 0x41800000    # 16.0f

    invoke-virtual {v10, v11}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v10

    .line 2873
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v12, 0x42100000    # 36.0f

    invoke-virtual {v11, v12}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v11

    .line 2869
    invoke-virtual {v6, v8, v9, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 2877
    :cond_29d
    invoke-virtual {v3, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2883
    new-instance v6, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$act:Landroid/app/Activity;

    invoke-direct {v6, v8, v9}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Landroid/content/Context;)V

    .line 2886
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v9, 0x41000000    # 8.0f

    invoke-virtual {v8, v9}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v8

    .line 2887
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v10, 0x41000000    # 8.0f

    invoke-virtual {v9, v10}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v9

    .line 2888
    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v11, 0x41000000    # 8.0f

    invoke-virtual {v10, v11}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v10

    .line 2889
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v12, 0x41000000    # 8.0f

    invoke-virtual {v11, v12}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v11

    .line 2885
    invoke-virtual {v6, v8, v9, v10, v11}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->setPadding(IIII)V

    .line 2892
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2898
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    .line 2899
    const/4 v9, -0x1

    .line 2900
    const/4 v10, -0x1

    .line 2898
    invoke-direct {v8, v9, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 2896
    invoke-virtual {v1, v6, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2909
    :try_start_2e5
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->val$gallery:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 2913
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v8}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v8

    .line 2912
    invoke-static {v8}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v8

    .line 2916
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 2915
    invoke-virtual {v8, v1}, Lcom/bumptech/glide/RequestManager;->load(Landroid/net/Uri;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v1

    .line 2921
    new-instance v8, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$1;

    move-object/from16 v0, p0

    invoke-direct {v8, v0, v6}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;)V

    .line 2920
    invoke-virtual {v1, v8}, Lcom/bumptech/glide/RequestBuilder;->into(Lcom/bumptech/glide/request/target/Target;)Lcom/bumptech/glide/request/target/Target;
    :try_end_30d
    .catch Ljava/lang/Exception; {:try_start_2e5 .. :try_end_30d} :catch_312

    .line 2838
    :goto_30d
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto/16 :goto_88

    :catch_312
    move-exception v1

    goto :goto_30d
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass17.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.AppsActivity$17$1)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$1;
.super Lcom/bumptech/glide/request/target/CustomTarget;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/bumptech/glide/request/target/CustomTarget",
        "<",
        "Landroid/graphics/drawable/Drawable;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;

.field private final synthetic val$imageRef:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;)V
    .registers 3

    .prologue
    .line 2921
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$1;->val$imageRef:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    invoke-direct {p0}, Lcom/bumptech/glide/request/target/CustomTarget;-><init>()V

    return-void
.end method


# virtual methods
.method public onLoadCleared(Landroid/graphics/drawable/Drawable;)V
    .registers 2

    .prologue
    .line 2945
    return-void
.end method

.method public onResourceReady(Landroid/graphics/drawable/Drawable;Lcom/bumptech/glide/request/transition/Transition;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/drawable/Drawable;",
            "Lcom/bumptech/glide/request/transition/Transition",
            "<-",
            "Landroid/graphics/drawable/Drawable;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 2927
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$1;->val$imageRef:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    invoke-virtual {v0, p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 2931
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$1;->val$imageRef:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    .line 2932
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$1$1;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$1;->val$imageRef:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    invoke-direct {v1, p0, v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$1$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$1;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;)V

    .line 2931
    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->post(Ljava/lang/Runnable;)Z

    .line 2939
    return-void
.end method

.method public bridge synthetic onResourceReady(Ljava/lang/Object;Lcom/bumptech/glide/request/transition/Transition;)V
    .registers 3

    .prologue
    .line 1
    check-cast p1, Landroid/graphics/drawable/Drawable;

    check-cast p2, Lcom/bumptech/glide/request/transition/Transition;

    invoke-virtual {p0, p1, p2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$1;->onResourceReady(Landroid/graphics/drawable/Drawable;Lcom/bumptech/glide/request/transition/Transition;)V

    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass17.AnonymousClass1.RunnableC00101 (com.jatodoshackers.returnsffh4v151.AppsActivity$17$1$1)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$1$1;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$1;->onResourceReady(Landroid/graphics/drawable/Drawable;Lcom/bumptech/glide/request/transition/Transition;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$1;

.field private final synthetic val$imageRef:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$1;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;)V
    .registers 3

    .prologue
    .line 2932
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$1$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$1;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$1$1;->val$imageRef:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 2935
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$1$1;->val$imageRef:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->fitCenter()V

    .line 2936
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass17.AnonymousClass2 (com.jatodoshackers.returnsffh4v151.AppsActivity$17$2)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;

.field private final synthetic val$counter:Landroid/widget/TextView;

.field private final synthetic val$currentIndex:[I

.field private final synthetic val$fullScroll:Landroid/widget/HorizontalScrollView;

.field private final synthetic val$gallery:Ljava/util/ArrayList;

.field private final synthetic val$scrollStartX:[I

.field private final synthetic val$step:I

.field private final synthetic val$touchStartX:[F

.field private final synthetic val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

.field private final synthetic val$userPaging:[Z

.field private final synthetic val$zoomViews:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;[ILjava/util/ArrayList;[F[ILandroid/widget/HorizontalScrollView;[ZLcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;Ljava/util/ArrayList;ILandroid/widget/TextView;)V
    .registers 12

    .prologue
    .line 3066
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->val$currentIndex:[I

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->val$zoomViews:Ljava/util/ArrayList;

    iput-object p4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->val$touchStartX:[F

    iput-object p5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->val$scrollStartX:[I

    iput-object p6, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->val$fullScroll:Landroid/widget/HorizontalScrollView;

    iput-object p7, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->val$userPaging:[Z

    iput-object p8, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    iput-object p9, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->val$gallery:Ljava/util/ArrayList;

    iput p10, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->val$step:I

    iput-object p11, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->val$counter:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 10

    .prologue
    const/4 v6, 0x0

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 3073
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->val$currentIndex:[I

    aget v0, v0, v2

    if-ltz v0, :cond_28

    .line 3074
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->val$currentIndex:[I

    aget v0, v0, v2

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->val$zoomViews:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_28

    .line 3075
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->val$zoomViews:Ljava/util/ArrayList;

    .line 3077
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->val$currentIndex:[I

    aget v1, v1, v2

    .line 3076
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    .line 3079
    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->isZoomed()Z

    move-result v0

    if-eqz v0, :cond_28

    .line 3178
    :cond_27
    :goto_27
    return v2

    .line 3085
    :cond_28
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_44

    .line 3088
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->val$touchStartX:[F

    .line 3089
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    .line 3088
    aput v1, v0, v2

    .line 3091
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->val$scrollStartX:[I

    .line 3092
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->val$fullScroll:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v1}, Landroid/widget/HorizontalScrollView;->getScrollX()I

    move-result v1

    .line 3091
    aput v1, v0, v2

    .line 3094
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->val$userPaging:[Z

    aput-boolean v3, v0, v2

    .line 3098
    :cond_44
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eq v0, v3, :cond_51

    .line 3100
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    .line 3101
    const/4 v1, 0x3

    .line 3100
    if-ne v0, v1, :cond_27

    .line 3104
    :cond_51
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->val$userPaging:[Z

    aget-boolean v0, v0, v2

    if-eqz v0, :cond_27

    .line 3109
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->val$userPaging:[Z

    aput-boolean v2, v0, v2

    .line 3112
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 3113
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->val$touchStartX:[F

    aget v1, v1, v2

    .line 3112
    sub-float v1, v0, v1

    .line 3116
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v4, 0x42aa0000    # 85.0f

    invoke-virtual {v0, v4}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v4

    .line 3119
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->val$currentIndex:[I

    aget v0, v0, v2

    .line 3122
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v5

    .line 3123
    int-to-float v4, v4

    cmpl-float v4, v5, v4

    if-ltz v4, :cond_ff

    .line 3126
    cmpg-float v4, v1, v6

    if-gez v4, :cond_ce

    .line 3127
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->val$currentIndex:[I

    aget v4, v4, v2

    .line 3128
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->val$gallery:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    if-ge v4, v5, :cond_ce

    .line 3131
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->val$currentIndex:[I

    aget v0, v0, v2

    add-int/lit8 v0, v0, 0x1

    move v1, v0

    .line 3143
    :goto_93
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->val$currentIndex:[I

    aput v1, v0, v2

    .line 3146
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->val$fullScroll:Landroid/widget/HorizontalScrollView;

    .line 3147
    iget v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->val$step:I

    mul-int/2addr v4, v1

    .line 3146
    invoke-virtual {v0, v4, v2}, Landroid/widget/HorizontalScrollView;->smoothScrollTo(II)V

    .line 3151
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->val$counter:Landroid/widget/TextView;

    .line 3152
    new-instance v4, Ljava/lang/StringBuilder;

    add-int/lit8 v5, v1, 0x1

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3153
    const-string v5, " / "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 3154
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->val$gallery:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 3152
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 3151
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3160
    :goto_c3
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->val$zoomViews:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 3158
    if-lt v2, v0, :cond_e0

    move v2, v3

    .line 3175
    goto/16 :goto_27

    .line 3133
    :cond_ce
    cmpl-float v1, v1, v6

    if-lez v1, :cond_ff

    .line 3134
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->val$currentIndex:[I

    aget v1, v1, v2

    if-lez v1, :cond_ff

    .line 3137
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->val$currentIndex:[I

    aget v0, v0, v2

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    .line 3136
    goto :goto_93

    .line 3164
    :cond_e0
    if-eq v2, v1, :cond_fb

    .line 3165
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->val$zoomViews:Ljava/util/ArrayList;

    .line 3166
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    .line 3167
    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->isZoomed()Z

    move-result v0

    if-eqz v0, :cond_fb

    .line 3169
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$2;->val$zoomViews:Ljava/util/ArrayList;

    .line 3170
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    .line 3171
    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->resetZoom()V

    .line 3161
    :cond_fb
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_c3

    :cond_ff
    move v1, v0

    goto :goto_93
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass17.AnonymousClass3 (com.jatodoshackers.returnsffh4v151.AppsActivity$17$3)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$3;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;

.field private final synthetic val$dialog:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;Landroid/app/Dialog;)V
    .registers 3

    .prologue
    .line 3184
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$3;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$3;->val$dialog:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 3189
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$3;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 3190
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass17.AnonymousClass4 (com.jatodoshackers.returnsffh4v151.AppsActivity$17$4)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$4;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;

.field private final synthetic val$counter:Landroid/widget/TextView;

.field private final synthetic val$currentIndex:[I

.field private final synthetic val$fullScroll:Landroid/widget/HorizontalScrollView;

.field private final synthetic val$gallery:Ljava/util/ArrayList;

.field private final synthetic val$position:I

.field private final synthetic val$step:I


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;Landroid/widget/HorizontalScrollView;II[ILandroid/widget/TextView;Ljava/util/ArrayList;)V
    .registers 8

    .prologue
    .line 3222
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$4;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$4;->val$fullScroll:Landroid/widget/HorizontalScrollView;

    iput p3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$4;->val$position:I

    iput p4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$4;->val$step:I

    iput-object p5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$4;->val$currentIndex:[I

    iput-object p6, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$4;->val$counter:Landroid/widget/TextView;

    iput-object p7, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$4;->val$gallery:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    const/4 v3, 0x0

    .line 3225
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$4;->val$fullScroll:Landroid/widget/HorizontalScrollView;

    .line 3226
    iget v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$4;->val$position:I

    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$4;->val$step:I

    mul-int/2addr v1, v2

    .line 3225
    invoke-virtual {v0, v1, v3}, Landroid/widget/HorizontalScrollView;->scrollTo(II)V

    .line 3230
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$4;->val$currentIndex:[I

    .line 3231
    iget v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$4;->val$position:I

    .line 3230
    aput v1, v0, v3

    .line 3233
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$4;->val$counter:Landroid/widget/TextView;

    .line 3234
    new-instance v1, Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$4;->val$position:I

    add-int/lit8 v2, v2, 0x1

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3235
    const-string v2, " / "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 3236
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$17$4;->val$gallery:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 3234
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3233
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3238
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass18 (com.jatodoshackers.returnsffh4v151.AppsActivity$18)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$18;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

.field private final synthetic val$actionRow:Landroid/widget/LinearLayout;

.field private final synthetic val$actionStatus:Landroid/widget/TextView;

.field private final synthetic val$appState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;

.field private final synthetic val$buttonProgress:Landroid/widget/ProgressBar;

.field private final synthetic val$deleteFileButton:Landroid/widget/FrameLayout;

.field private final synthetic val$downloading:[Z

.field private final synthetic val$fileState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;

.field private final synthetic val$installedActions:Landroid/widget/LinearLayout;

.field private final synthetic val$primaryButton:Landroid/widget/FrameLayout;

.field private final synthetic val$primaryText:Landroid/widget/TextView;

.field private final synthetic val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;[ZLandroid/widget/FrameLayout;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/FrameLayout;)V
    .registers 13

    .prologue
    .line 3677
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$18;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$18;->val$appState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$18;->val$fileState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;

    iput-object p4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$18;->val$actionRow:Landroid/widget/LinearLayout;

    iput-object p5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$18;->val$installedActions:Landroid/widget/LinearLayout;

    iput-object p6, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$18;->val$actionStatus:Landroid/widget/TextView;

    iput-object p7, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$18;->val$downloading:[Z

    iput-object p8, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$18;->val$primaryButton:Landroid/widget/FrameLayout;

    iput-object p9, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$18;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    iput-object p10, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$18;->val$buttonProgress:Landroid/widget/ProgressBar;

    iput-object p11, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$18;->val$primaryText:Landroid/widget/TextView;

    iput-object p12, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$18;->val$deleteFileButton:Landroid/widget/FrameLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    .prologue
    const/high16 v8, 0x3f800000    # 1.0f

    const/16 v7, 0x8

    const/4 v6, 0x0

    .line 3681
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$18;->val$appState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;->installed()Z

    move-result v0

    .line 3684
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$18;->val$fileState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;->exists()Z

    move-result v1

    .line 3686
    if-eqz v0, :cond_2d

    .line 3687
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$18;->val$actionRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 3691
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$18;->val$installedActions:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 3695
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$18;->val$actionStatus:Landroid/widget/TextView;

    .line 3696
    const-string v1, "Aplicativo instalado neste aparelho"

    .line 3695
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3699
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$18;->val$actionStatus:Landroid/widget/TextView;

    .line 3700
    const v1, -0x9c187b

    .line 3699
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3762
    :cond_2c
    :goto_2c
    return-void

    .line 3703
    :cond_2d
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$18;->val$installedActions:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 3707
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$18;->val$actionRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 3711
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$18;->val$downloading:[Z

    aget-boolean v0, v0, v6

    if-nez v0, :cond_2c

    .line 3712
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$18;->val$primaryButton:Landroid/widget/FrameLayout;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setEnabled(Z)V

    .line 3713
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$18;->val$primaryButton:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v8}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 3714
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$18;->val$primaryButton:Landroid/widget/FrameLayout;

    .line 3715
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$18;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    .line 3716
    const v3, -0xe1d3

    .line 3717
    const/high16 v4, 0x41900000    # 18.0f

    .line 3718
    const v5, -0x958b

    .line 3715
    invoke-virtual {v2, v3, v4, v5, v8}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->stroke(IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    .line 3714
    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 3723
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$18;->val$buttonProgress:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v7}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 3727
    if-eqz v1, :cond_7e

    .line 3728
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$18;->val$primaryText:Landroid/widget/TextView;

    .line 3729
    const-string v1, "INSTALAR"

    .line 3728
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3732
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$18;->val$deleteFileButton:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 3736
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$18;->val$actionStatus:Landroid/widget/TextView;

    .line 3737
    const-string v1, "APK j\u00e1 baixado. N\u00e3o ser\u00e1 baixado novamente."

    .line 3736
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3740
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$18;->val$actionStatus:Landroid/widget/TextView;

    .line 3741
    const v1, -0x655843

    .line 3740
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_2c

    .line 3744
    :cond_7e
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$18;->val$primaryText:Landroid/widget/TextView;

    .line 3745
    const-string v1, "DOWNLOAD"

    .line 3744
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3748
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$18;->val$deleteFileButton:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v7}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 3752
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$18;->val$actionStatus:Landroid/widget/TextView;

    .line 3753
    const-string v1, "Pronto para baixar"

    .line 3752
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3756
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$18;->val$actionStatus:Landroid/widget/TextView;

    .line 3757
    const v1, -0x766956

    .line 3756
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_2c
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass19 (com.jatodoshackers.returnsffh4v151.AppsActivity$19)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$actionStatus:Landroid/widget/TextView;

.field private final synthetic val$appState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;

.field private final synthetic val$buttonProgress:Landroid/widget/ProgressBar;

.field private final synthetic val$currentDownloadId:[J

.field private final synthetic val$dm:Landroid/app/DownloadManager;

.field private final synthetic val$downloadHandler:Landroid/os/Handler;

.field private final synthetic val$downloadIdKey:Ljava/lang/String;

.field private final synthetic val$downloadPoll:[Ljava/lang/Runnable;

.field private final synthetic val$downloading:[Z

.field private final synthetic val$fileState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;

.field private final synthetic val$prefs:Landroid/content/SharedPreferences;

.field private final synthetic val$primaryButton:Landroid/widget/FrameLayout;

.field private final synthetic val$primaryText:Landroid/widget/TextView;

.field private final synthetic val$refreshState:[Ljava/lang/Runnable;

.field private final synthetic val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;[Z[JLandroid/app/DownloadManager;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/FrameLayout;Landroid/widget/TextView;Landroid/app/Activity;Landroid/content/SharedPreferences;Ljava/lang/String;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;Landroid/os/Handler;[Ljava/lang/Runnable;[Ljava/lang/Runnable;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;)V
    .registers 19

    .prologue
    .line 3766
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$downloading:[Z

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$currentDownloadId:[J

    iput-object p4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$dm:Landroid/app/DownloadManager;

    iput-object p5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$buttonProgress:Landroid/widget/ProgressBar;

    iput-object p6, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$primaryText:Landroid/widget/TextView;

    iput-object p7, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$primaryButton:Landroid/widget/FrameLayout;

    iput-object p8, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$actionStatus:Landroid/widget/TextView;

    iput-object p9, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$act:Landroid/app/Activity;

    iput-object p10, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$prefs:Landroid/content/SharedPreferences;

    iput-object p11, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$downloadIdKey:Ljava/lang/String;

    iput-object p12, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    iput-object p13, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$downloadHandler:Landroid/os/Handler;

    iput-object p14, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$downloadPoll:[Ljava/lang/Runnable;

    move-object/from16 v0, p15

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$refreshState:[Ljava/lang/Runnable;

    move-object/from16 v0, p16

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$appState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;

    move-object/from16 v0, p17

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$fileState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 16

    .prologue
    const/16 v14, 0x8

    const-wide/16 v4, 0x0

    const/4 v2, 0x1

    const/4 v7, 0x0

    .line 3770
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$downloading:[Z

    aget-boolean v0, v0, v7

    if-eqz v0, :cond_14

    .line 3771
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$currentDownloadId:[J

    aget-wide v0, v0, v7

    cmp-long v0, v0, v4

    if-gtz v0, :cond_15

    .line 4087
    :cond_14
    :goto_14
    return-void

    .line 3777
    :cond_15
    new-instance v1, Landroid/app/DownloadManager$Query;

    invoke-direct {v1}, Landroid/app/DownloadManager$Query;-><init>()V

    .line 3779
    new-array v0, v2, [J

    .line 3780
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$currentDownloadId:[J

    aget-wide v2, v2, v7

    aput-wide v2, v0, v7

    .line 3779
    invoke-virtual {v1, v0}, Landroid/app/DownloadManager$Query;->setFilterById([J)Landroid/app/DownloadManager$Query;

    .line 3783
    const/4 v0, 0x0

    .line 3786
    :try_start_26
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$dm:Landroid/app/DownloadManager;

    invoke-virtual {v2, v1}, Landroid/app/DownloadManager;->query(Landroid/app/DownloadManager$Query;)Landroid/database/Cursor;
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_2b} :catch_23d
    .catchall {:try_start_26 .. :try_end_2b} :catchall_21d

    move-result-object v8

    .line 3789
    if-eqz v8, :cond_225

    .line 3790
    :try_start_2e
    invoke-interface {v8}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_225

    .line 3794
    const-string v0, "status"

    .line 3793
    invoke-interface {v8, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 3800
    const-string v1, "bytes_so_far"

    .line 3799
    invoke-interface {v8, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    .line 3806
    const-string v2, "total_size"

    .line 3805
    invoke-interface {v8, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    .line 3811
    if-ltz v0, :cond_176

    .line 3812
    invoke-interface {v8, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    move v6, v0

    .line 3816
    :goto_4d
    if-ltz v1, :cond_179

    .line 3817
    invoke-interface {v8, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    move-wide v2, v0

    .line 3821
    :goto_54
    if-ltz v9, :cond_17c

    .line 3822
    invoke-interface {v8, v9}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    .line 3825
    :goto_5a
    cmp-long v4, v0, v4

    if-lez v4, :cond_180

    .line 3828
    const-wide/16 v4, 0x0

    .line 3830
    const-wide/16 v10, 0x64

    .line 3832
    const-wide/16 v12, 0x64

    .line 3831
    mul-long/2addr v12, v2

    div-long/2addr v12, v0

    .line 3829
    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    .line 3827
    invoke-static {v4, v5, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    long-to-int v4, v4

    .line 3837
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$buttonProgress:Landroid/widget/ProgressBar;

    .line 3838
    const/4 v9, 0x0

    .line 3837
    invoke-virtual {v5, v9}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 3841
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$buttonProgress:Landroid/widget/ProgressBar;

    .line 3842
    const/4 v9, 0x0

    .line 3841
    invoke-virtual {v5, v9}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 3845
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$buttonProgress:Landroid/widget/ProgressBar;

    invoke-virtual {v5, v4}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 3849
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$primaryText:Landroid/widget/TextView;

    .line 3850
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "BAIXANDO  "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3851
    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 3852
    const-string v10, "%"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 3850
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 3849
    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3857
    const/16 v5, 0x19

    if-eq v4, v5, :cond_a6

    .line 3858
    const/16 v5, 0x32

    if-eq v4, v5, :cond_a6

    .line 3859
    const/16 v5, 0x4b

    if-ne v4, v5, :cond_ce

    .line 3861
    :cond_a6
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$primaryButton:Landroid/widget/FrameLayout;

    invoke-virtual {v4}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    .line 3862
    const v5, 0x3f7c28f6    # 0.985f

    invoke-virtual {v4, v5}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    .line 3863
    const v5, 0x3f7c28f6    # 0.985f

    invoke-virtual {v4, v5}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    .line 3864
    const-wide/16 v10, 0x50

    invoke-virtual {v4, v10, v11}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    .line 3866
    new-instance v5, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$1;

    iget-object v9, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$primaryButton:Landroid/widget/FrameLayout;

    invoke-direct {v5, p0, v9}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;Landroid/widget/FrameLayout;)V

    .line 3865
    invoke-virtual {v4, v5}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    .line 3877
    invoke-virtual {v4}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 3880
    :cond_ce
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$actionStatus:Landroid/widget/TextView;

    .line 3881
    new-instance v5, Ljava/lang/StringBuilder;

    .line 3883
    iget-object v9, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$act:Landroid/app/Activity;

    .line 3882
    invoke-static {v9, v2, v3}, Landroid/text/format/Formatter;->formatFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3886
    const-string v2, " de "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 3889
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$act:Landroid/app/Activity;

    .line 3888
    invoke-static {v3, v0, v1}, Landroid/text/format/Formatter;->formatFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v0

    .line 3887
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 3881
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3880
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3912
    :goto_f6
    if-ne v6, v14, :cond_1cd

    .line 3916
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$downloading:[Z

    const/4 v1, 0x0

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    .line 3918
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$buttonProgress:Landroid/widget/ProgressBar;

    .line 3919
    const/4 v1, 0x0

    .line 3918
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 3922
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$buttonProgress:Landroid/widget/ProgressBar;

    .line 3923
    const/16 v1, 0x64

    .line 3922
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 3926
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$primaryText:Landroid/widget/TextView;

    .line 3927
    const-string v1, "CONCLU\u00cdDO"

    .line 3926
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3930
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$actionStatus:Landroid/widget/TextView;

    .line 3931
    const-string v1, "Download conclu\u00eddo"

    .line 3930
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3934
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$actionStatus:Landroid/widget/TextView;

    .line 3935
    const v1, -0x9c187b

    .line 3934
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3938
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 3940
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$downloadIdKey:Ljava/lang/String;

    .line 3941
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$currentDownloadId:[J

    const/4 v3, 0x0

    aget-wide v2, v2, v3

    .line 3939
    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 3943
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3946
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$primaryButton:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 3947
    const v1, 0x3f733333    # 0.95f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 3948
    const v1, 0x3f733333    # 0.95f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 3949
    const v1, 0x3f51eb85    # 0.82f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 3950
    const-wide/16 v2, 0x6e

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v9

    .line 3952
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$primaryButton:Landroid/widget/FrameLayout;

    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$buttonProgress:Landroid/widget/ProgressBar;

    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$refreshState:[Ljava/lang/Runnable;

    iget-object v6, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$appState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;

    iget-object v7, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$fileState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;

    move-object v1, p0

    invoke-direct/range {v0 .. v7}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;Landroid/widget/FrameLayout;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;Landroid/widget/ProgressBar;[Ljava/lang/Runnable;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;)V

    .line 3951
    invoke-virtual {v9, v0}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 4016
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_16f
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_16f} :catch_19c
    .catchall {:try_start_2e .. :try_end_16f} :catchall_237

    .line 4078
    if-eqz v8, :cond_14

    .line 4079
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    goto/16 :goto_14

    :cond_176
    move v6, v7

    .line 3813
    goto/16 :goto_4d

    :cond_179
    move-wide v2, v4

    .line 3818
    goto/16 :goto_54

    .line 3823
    :cond_17c
    const-wide/16 v0, -0x1

    goto/16 :goto_5a

    .line 3894
    :cond_180
    :try_start_180
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$buttonProgress:Landroid/widget/ProgressBar;

    .line 3895
    const/4 v1, 0x0

    .line 3894
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 3898
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$buttonProgress:Landroid/widget/ProgressBar;

    .line 3899
    const/4 v1, 0x1

    .line 3898
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 3902
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$primaryText:Landroid/widget/TextView;

    .line 3903
    const-string v1, "BAIXANDO..."

    .line 3902
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3906
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$actionStatus:Landroid/widget/TextView;

    .line 3907
    const-string v1, "Recebendo arquivo..."

    .line 3906
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_19a
    .catch Ljava/lang/Exception; {:try_start_180 .. :try_end_19a} :catch_19c
    .catchall {:try_start_180 .. :try_end_19a} :catchall_237

    goto/16 :goto_f6

    .line 4059
    :catch_19c
    move-exception v0

    move-object v0, v8

    :goto_19e
    :try_start_19e
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$downloading:[Z

    const/4 v2, 0x0

    const/4 v3, 0x0

    aput-boolean v3, v1, v2

    .line 4061
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$buttonProgress:Landroid/widget/ProgressBar;

    .line 4062
    const/16 v2, 0x8

    .line 4061
    invoke-virtual {v1, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 4065
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$primaryButton:Landroid/widget/FrameLayout;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setEnabled(Z)V

    .line 4066
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$primaryButton:Landroid/widget/FrameLayout;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 4068
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$primaryText:Landroid/widget/TextView;

    .line 4069
    const-string v2, "TENTAR NOVAMENTE"

    .line 4068
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4072
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$actionStatus:Landroid/widget/TextView;

    .line 4073
    const-string v2, "Erro ao acompanhar o download."

    .line 4072
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_1c6
    .catchall {:try_start_19e .. :try_end_1c6} :catchall_23a

    .line 4078
    if-eqz v0, :cond_14

    .line 4079
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    goto/16 :goto_14

    .line 4023
    :cond_1cd
    const/16 v0, 0x10

    .line 4022
    if-ne v6, v0, :cond_225

    .line 4026
    :try_start_1d1
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$downloading:[Z

    const/4 v1, 0x0

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    .line 4028
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$buttonProgress:Landroid/widget/ProgressBar;

    .line 4029
    const/16 v1, 0x8

    .line 4028
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 4032
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$primaryButton:Landroid/widget/FrameLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setEnabled(Z)V

    .line 4033
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$primaryButton:Landroid/widget/FrameLayout;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 4034
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$primaryButton:Landroid/widget/FrameLayout;

    .line 4035
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    .line 4036
    const v2, -0xe1d3

    .line 4037
    const/high16 v3, 0x41900000    # 18.0f

    .line 4038
    const v4, -0x958b

    .line 4039
    const/high16 v5, 0x3f800000    # 1.0f

    .line 4035
    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->stroke(IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    .line 4034
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 4043
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$primaryText:Landroid/widget/TextView;

    .line 4044
    const-string v1, "TENTAR NOVAMENTE"

    .line 4043
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4047
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$actionStatus:Landroid/widget/TextView;

    .line 4048
    const-string v1, "Falha no download. Verifique o link."

    .line 4047
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4051
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$actionStatus:Landroid/widget/TextView;

    .line 4052
    const v1, -0x857c

    .line 4051
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V
    :try_end_216
    .catch Ljava/lang/Exception; {:try_start_1d1 .. :try_end_216} :catch_19c
    .catchall {:try_start_1d1 .. :try_end_216} :catchall_237

    .line 4078
    if-eqz v8, :cond_14

    .line 4079
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    goto/16 :goto_14

    .line 4077
    :catchall_21d
    move-exception v1

    move-object v8, v0

    .line 4078
    :goto_21f
    if-eqz v8, :cond_224

    .line 4079
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    .line 4081
    :cond_224
    throw v1

    .line 4078
    :cond_225
    if-eqz v8, :cond_22a

    .line 4079
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    .line 4083
    :cond_22a
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$downloadHandler:Landroid/os/Handler;

    .line 4084
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->val$downloadPoll:[Ljava/lang/Runnable;

    aget-object v1, v1, v7

    .line 4085
    const-wide/16 v2, 0x190

    .line 4083
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_14

    .line 4077
    :catchall_237
    move-exception v0

    move-object v1, v0

    goto :goto_21f

    :catchall_23a
    move-exception v1

    move-object v8, v0

    goto :goto_21f

    .line 4059
    :catch_23d
    move-exception v1

    goto/16 :goto_19e
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass19.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.AppsActivity$19$1)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$1;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;

.field private final synthetic val$primaryButton:Landroid/widget/FrameLayout;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;Landroid/widget/FrameLayout;)V
    .registers 3

    .prologue
    .line 3866
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$1;->val$primaryButton:Landroid/widget/FrameLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    const/high16 v1, 0x3f800000    # 1.0f

    .line 3869
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$1;->val$primaryButton:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 3870
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 3871
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 3872
    const-wide/16 v2, 0x64

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 3873
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 3874
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass19.AnonymousClass2 (com.jatodoshackers.returnsffh4v151.AppsActivity$19$2)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;

.field private final synthetic val$appState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;

.field private final synthetic val$buttonProgress:Landroid/widget/ProgressBar;

.field private final synthetic val$fileState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;

.field private final synthetic val$primaryButton:Landroid/widget/FrameLayout;

.field private final synthetic val$refreshState:[Ljava/lang/Runnable;

.field private final synthetic val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;Landroid/widget/FrameLayout;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;Landroid/widget/ProgressBar;[Ljava/lang/Runnable;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;)V
    .registers 8

    .prologue
    .line 3952
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2;->val$primaryButton:Landroid/widget/FrameLayout;

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    iput-object p4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2;->val$buttonProgress:Landroid/widget/ProgressBar;

    iput-object p5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2;->val$refreshState:[Ljava/lang/Runnable;

    iput-object p6, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2;->val$appState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;

    iput-object p7, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2;->val$fileState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .prologue
    const v6, 0x3f847ae1    # 1.035f

    const/high16 v5, 0x3f800000    # 1.0f

    .line 3955
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2;->val$primaryButton:Landroid/widget/FrameLayout;

    .line 3956
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    .line 3957
    const v2, -0xe1d3

    .line 3958
    const/high16 v3, 0x41900000    # 18.0f

    .line 3959
    const v4, -0x958b

    .line 3956
    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->stroke(IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    .line 3955
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 3964
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2;->val$primaryButton:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 3965
    invoke-virtual {v0, v6}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 3966
    invoke-virtual {v0, v6}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 3967
    invoke-virtual {v0, v5}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 3968
    const-wide/16 v2, 0x87

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v7

    .line 3970
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2;->val$primaryButton:Landroid/widget/FrameLayout;

    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2;->val$buttonProgress:Landroid/widget/ProgressBar;

    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2;->val$refreshState:[Ljava/lang/Runnable;

    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2;->val$appState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;

    iget-object v6, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2;->val$fileState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2;Landroid/widget/FrameLayout;Landroid/widget/ProgressBar;[Ljava/lang/Runnable;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;)V

    .line 3969
    invoke-virtual {v7, v0}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 4012
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 4013
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass19.AnonymousClass2.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.AppsActivity$19$2$1)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2;

.field private final synthetic val$appState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;

.field private final synthetic val$buttonProgress:Landroid/widget/ProgressBar;

.field private final synthetic val$fileState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;

.field private final synthetic val$primaryButton:Landroid/widget/FrameLayout;

.field private final synthetic val$refreshState:[Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2;Landroid/widget/FrameLayout;Landroid/widget/ProgressBar;[Ljava/lang/Runnable;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;)V
    .registers 7

    .prologue
    .line 3970
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1;->val$primaryButton:Landroid/widget/FrameLayout;

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1;->val$buttonProgress:Landroid/widget/ProgressBar;

    iput-object p4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1;->val$refreshState:[Ljava/lang/Runnable;

    iput-object p5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1;->val$appState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;

    iput-object p6, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1;->val$fileState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .prologue
    const/high16 v1, 0x3f800000    # 1.0f

    .line 3973
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1;->val$primaryButton:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 3974
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 3975
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 3976
    const-wide/16 v2, 0x78

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    .line 3978
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1$1;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1;->val$buttonProgress:Landroid/widget/ProgressBar;

    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1;->val$refreshState:[Ljava/lang/Runnable;

    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1;->val$appState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;

    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1;->val$fileState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1;Landroid/widget/ProgressBar;[Ljava/lang/Runnable;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;)V

    .line 3977
    invoke-virtual {v6, v0}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 4008
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 4009
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass19.AnonymousClass2.AnonymousClass1.RunnableC00111 (com.jatodoshackers.returnsffh4v151.AppsActivity$19$2$1$1)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1$1;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$3:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1;

.field private final synthetic val$appState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;

.field private final synthetic val$buttonProgress:Landroid/widget/ProgressBar;

.field private final synthetic val$fileState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;

.field private final synthetic val$refreshState:[Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1;Landroid/widget/ProgressBar;[Ljava/lang/Runnable;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;)V
    .registers 6

    .prologue
    .line 3978
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1$1;->this$3:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1$1;->val$buttonProgress:Landroid/widget/ProgressBar;

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1$1;->val$refreshState:[Ljava/lang/Runnable;

    iput-object p4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1$1;->val$appState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;

    iput-object p5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1$1;->val$fileState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 3981
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1$1;->val$buttonProgress:Landroid/widget/ProgressBar;

    .line 3982
    const/16 v1, 0x8

    .line 3981
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 3985
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1$1;->val$refreshState:[Ljava/lang/Runnable;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 3989
    new-instance v0, Landroid/os/Handler;

    .line 3990
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    .line 3989
    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 3992
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1$1$1;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1$1;->val$appState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;

    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1$1;->val$fileState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;

    invoke-direct {v1, p0, v2, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1$1$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1$1;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;)V

    .line 4003
    const-wide/16 v2, 0xfa

    .line 3991
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 4005
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass19.AnonymousClass2.AnonymousClass1.RunnableC00111.RunnableC00121 (com.jatodoshackers.returnsffh4v151.AppsActivity$19$2$1$1$1)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1$1$1;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$4:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1$1;

.field private final synthetic val$appState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;

.field private final synthetic val$fileState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1$1;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;)V
    .registers 4

    .prologue
    .line 3992
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1$1$1;->this$4:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1$1;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1$1$1;->val$appState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1$1$1;->val$fileState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 3996
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1$1$1;->val$appState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;->installed()Z

    move-result v0

    if-nez v0, :cond_15

    .line 3997
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1$1$1;->val$fileState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;->exists()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 3999
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$19$2$1$1$1;->val$fileState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;->openInstaller()V

    .line 4001
    :cond_15
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.C1AppState (com.jatodoshackers.returnsffh4v151.AppsActivity$1AppState)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;
.super Ljava/lang/Object;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "AppState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

.field private final synthetic val$packageName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 3343
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;->val$packageName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method installed()Z
    .registers 5

    .prologue
    const/4 v0, 0x0

    .line 3346
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;->val$packageName:Ljava/lang/String;

    if-eqz v1, :cond_13

    .line 3347
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;->val$packageName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    .line 3366
    :cond_13
    :goto_13
    return v0

    .line 3354
    :cond_14
    :try_start_14
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 3356
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;->val$packageName:Ljava/lang/String;

    .line 3357
    const/4 v3, 0x0

    .line 3355
    invoke-virtual {v1, v2, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;
    :try_end_20
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_14 .. :try_end_20} :catch_27
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_20} :catch_25

    move-result-object v1

    .line 3360
    if-eqz v1, :cond_13

    const/4 v0, 0x1

    goto :goto_13

    .line 3366
    :catch_25
    move-exception v1

    goto :goto_13

    .line 3364
    :catch_27
    move-exception v1

    goto :goto_13
.end method

.method openApp()V
    .registers 5

    .prologue
    const/4 v3, 0x1

    .line 3373
    :try_start_1
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 3375
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;->val$packageName:Ljava/lang/String;

    .line 3374
    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 3378
    if-nez v0, :cond_20

    .line 3381
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 3382
    const-string v1, "N\u00e3o foi poss\u00edvel abrir este aplicativo."

    .line 3383
    const/4 v2, 0x1

    .line 3380
    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 3385
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 3404
    :goto_1f
    return-void

    .line 3391
    :cond_20
    const/high16 v1, 0x10000000

    .line 3390
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 3394
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v1, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_2a
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_2a} :catch_2b

    goto :goto_1f

    .line 3398
    :catch_2b
    move-exception v0

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 3399
    const-string v1, "N\u00e3o foi poss\u00edvel abrir este aplicativo."

    .line 3397
    invoke-static {v0, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 3402
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_1f
.end method

.method uninstallApp()V
    .registers 5

    .prologue
    .line 3408
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;->val$packageName:Ljava/lang/String;

    if-eqz v0, :cond_12

    .line 3409
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;->val$packageName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 3434
    :cond_12
    :goto_12
    return-void

    .line 3416
    :cond_13
    :try_start_13
    new-instance v0, Landroid/content/Intent;

    .line 3417
    const-string v1, "android.intent.action.DELETE"

    .line 3419
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "package:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3420
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;->val$packageName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 3419
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 3418
    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 3416
    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 3424
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v1, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_34} :catch_35

    goto :goto_12

    .line 3428
    :catch_35
    move-exception v0

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 3429
    const-string v1, "N\u00e3o foi poss\u00edvel abrir a desinstala\u00e7\u00e3o."

    .line 3430
    const/4 v2, 0x1

    .line 3427
    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 3432
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_12
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.C1BackView (com.jatodoshackers.returnsffh4v151.AppsActivity$1BackView)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1BackView;
.super Landroid/view/View;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "BackView"
.end annotation


# instance fields
.field p:Landroid/graphics/Paint;

.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

.field private final synthetic val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Landroid/content/Context;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;)V
    .registers 6

    .prologue
    .line 725
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1BackView;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1BackView;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    .line 726
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 721
    new-instance v0, Landroid/graphics/Paint;

    .line 722
    const/4 v1, 0x1

    .line 721
    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1BackView;->p:Landroid/graphics/Paint;

    .line 727
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 7

    .prologue
    const v4, 0x3f1eb852    # 0.62f

    .line 731
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 733
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1BackView;->p:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 734
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1BackView;->p:Landroid/graphics/Paint;

    .line 735
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    .line 734
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 737
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1BackView;->p:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1BackView;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const v2, 0x400ccccd    # 2.2f

    invoke-virtual {v1, v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 738
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1BackView;->p:Landroid/graphics/Paint;

    .line 739
    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    .line 738
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 741
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1BackView;->p:Landroid/graphics/Paint;

    .line 742
    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    .line 741
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 746
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 749
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1BackView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v4

    .line 750
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1BackView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3e75c28f    # 0.24f

    mul-float/2addr v2, v3

    .line 748
    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 754
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1BackView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3eb851ec    # 0.36f

    mul-float/2addr v1, v2

    .line 755
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1BackView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    .line 753
    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 759
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1BackView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v4

    .line 760
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1BackView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3f428f5c    # 0.76f

    mul-float/2addr v2, v3

    .line 758
    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 763
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1BackView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 764
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.C1FileState (com.jatodoshackers.returnsffh4v151.AppsActivity$1FileState)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;
.super Ljava/lang/Object;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "FileState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$apkFile:Ljava/io/File;

.field private final synthetic val$dm:Landroid/app/DownloadManager;

.field private final synthetic val$downloadIdKey:Ljava/lang/String;

.field private final synthetic val$fileName:Ljava/lang/String;

.field private final synthetic val$prefs:Landroid/content/SharedPreferences;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Ljava/io/File;Ljava/lang/String;Landroid/content/SharedPreferences;Ljava/lang/String;Landroid/app/DownloadManager;Landroid/app/Activity;)V
    .registers 8

    .prologue
    .line 3440
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;->val$apkFile:Ljava/io/File;

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;->val$fileName:Ljava/lang/String;

    iput-object p4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;->val$prefs:Landroid/content/SharedPreferences;

    iput-object p5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;->val$downloadIdKey:Ljava/lang/String;

    iput-object p6, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;->val$dm:Landroid/app/DownloadManager;

    iput-object p7, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method delete()Z
    .registers 12

    .prologue
    const/4 v6, 0x1

    const/4 v8, 0x0

    const/4 v7, 0x0

    .line 3454
    .line 3457
    :try_start_3
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;->val$apkFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_7c

    .line 3458
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;->val$apkFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_10} :catch_7b

    move-result v9

    .line 3465
    :goto_11
    if-nez v9, :cond_96

    .line 3466
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_96

    .line 3474
    :try_start_19
    sget-object v1, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    .line 3477
    const-string v3, "_display_name=? AND relative_path=?"

    .line 3487
    const/4 v0, 0x2

    new-array v4, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    .line 3488
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;->val$fileName:Ljava/lang/String;

    aput-object v2, v4, v0

    const/4 v0, 0x1

    .line 3489
    const-string v2, "Download/Jato Downloads/"

    aput-object v2, v4, v0

    .line 3493
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 3496
    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v5, 0x0

    .line 3497
    const-string v10, "_id"

    aput-object v10, v2, v5

    .line 3503
    const/4 v5, 0x0

    .line 3494
    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_3c} :catch_80
    .catchall {:try_start_19 .. :try_end_3c} :catchall_89

    move-result-object v2

    .line 3507
    if-eqz v2, :cond_98

    .line 3508
    :try_start_3f
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_98

    .line 3512
    const-string v0, "_id"

    .line 3511
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 3517
    if-ltz v0, :cond_98

    .line 3519
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    .line 3523
    invoke-static {v1, v4, v5}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v0

    .line 3529
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 3532
    const/4 v3, 0x0

    .line 3533
    const/4 v4, 0x0

    .line 3530
    invoke-virtual {v1, v0, v3, v4}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_60
    .catch Ljava/lang/Exception; {:try_start_3f .. :try_end_60} :catch_93
    .catchall {:try_start_3f .. :try_end_60} :catchall_90

    move-result v0

    .line 3529
    if-lez v0, :cond_7e

    move v0, v6

    .line 3539
    :goto_64
    if-eqz v2, :cond_69

    .line 3540
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 3545
    :cond_69
    :goto_69
    if-eqz v0, :cond_7a

    .line 3546
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;->val$prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 3547
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;->val$downloadIdKey:Ljava/lang/String;

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 3548
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3551
    :cond_7a
    return v0

    :catch_7b
    move-exception v0

    :cond_7c
    move v9, v7

    goto :goto_11

    :cond_7e
    move v0, v7

    .line 3529
    goto :goto_64

    :catch_80
    move-exception v0

    move-object v0, v8

    .line 3539
    :goto_82
    if-eqz v0, :cond_96

    .line 3540
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    move v0, v9

    goto :goto_69

    .line 3538
    :catchall_89
    move-exception v0

    .line 3539
    :goto_8a
    if-eqz v8, :cond_8f

    .line 3540
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    .line 3542
    :cond_8f
    throw v0

    .line 3538
    :catchall_90
    move-exception v0

    move-object v8, v2

    goto :goto_8a

    :catch_93
    move-exception v0

    move-object v0, v2

    goto :goto_82

    :cond_96
    move v0, v9

    goto :goto_69

    :cond_98
    move v0, v9

    goto :goto_64
.end method

.method exists()Z
    .registers 7

    .prologue
    const/4 v0, 0x0

    .line 3444
    :try_start_1
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;->val$apkFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1e

    .line 3445
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;->val$apkFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_1e

    .line 3446
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;->val$apkFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->length()J
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_16} :catch_1f

    move-result-wide v2

    const-wide/16 v4, 0x0

    .line 3443
    cmp-long v1, v2, v4

    if-lez v1, :cond_1e

    const/4 v0, 0x1

    .line 3449
    :cond_1e
    :goto_1e
    return v0

    :catch_1f
    move-exception v1

    goto :goto_1e
.end method

.method openInstaller()V
    .registers 6

    .prologue
    const/4 v4, 0x1

    .line 3555
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;->exists()Z

    move-result v0

    if-nez v0, :cond_8

    .line 3649
    :goto_7
    return-void

    .line 3561
    :cond_8
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;->val$prefs:Landroid/content/SharedPreferences;

    .line 3562
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;->val$downloadIdKey:Ljava/lang/String;

    .line 3563
    const-wide/16 v2, -0x1

    .line 3561
    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    .line 3566
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_3c

    .line 3569
    :try_start_18
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;->val$dm:Landroid/app/DownloadManager;

    invoke-virtual {v2, v0, v1}, Landroid/app/DownloadManager;->getUriForDownloadedFile(J)Landroid/net/Uri;

    move-result-object v0

    .line 3573
    if-eqz v0, :cond_3c

    .line 3575
    new-instance v1, Landroid/content/Intent;

    .line 3576
    const-string v2, "android.intent.action.VIEW"

    .line 3575
    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 3581
    const-string v2, "application/vnd.android.package-archive"

    .line 3579
    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 3585
    const/4 v0, 0x1

    .line 3584
    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 3589
    const/high16 v0, 0x10000000

    .line 3588
    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 3592
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_3a
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_3a} :catch_3b

    goto :goto_7

    :catch_3b
    move-exception v0

    .line 3604
    :cond_3c
    :try_start_3c
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_90

    .line 3609
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;->val$act:Landroid/app/Activity;

    .line 3610
    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3611
    const-string v2, ".provider"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 3610
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3612
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;->val$apkFile:Ljava/io/File;

    .line 3608
    invoke-static {v0, v1, v2}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    .line 3622
    :goto_63
    new-instance v1, Landroid/content/Intent;

    .line 3623
    const-string v2, "android.intent.action.VIEW"

    .line 3622
    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 3628
    const-string v2, "application/vnd.android.package-archive"

    .line 3626
    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 3632
    const/4 v0, 0x1

    .line 3631
    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 3636
    const/high16 v0, 0x10000000

    .line 3635
    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 3639
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_7d
    .catch Ljava/lang/Exception; {:try_start_3c .. :try_end_7d} :catch_7e

    goto :goto_7

    .line 3643
    :catch_7e
    move-exception v0

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 3644
    const-string v1, "O APK j\u00e1 est\u00e1 baixado, mas n\u00e3o foi poss\u00edvel abrir o instalador. Verifique o FileProvider."

    .line 3642
    invoke-static {v0, v1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 3647
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_7

    .line 3617
    :cond_90
    :try_start_90
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;->val$apkFile:Ljava/io/File;

    .line 3616
    invoke-static {v0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;
    :try_end_95
    .catch Ljava/lang/Exception; {:try_start_90 .. :try_end_95} :catch_7e

    move-result-object v0

    goto :goto_63
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.C1InfoView (com.jatodoshackers.returnsffh4v151.AppsActivity$1InfoView)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1InfoView;
.super Landroid/view/View;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "InfoView"
.end annotation


# instance fields
.field p:Landroid/graphics/Paint;

.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

.field type:I

.field private final synthetic val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Landroid/content/Context;ILcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;)V
    .registers 7

    .prologue
    .line 937
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1InfoView;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    iput-object p4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1InfoView;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    .line 938
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 930
    new-instance v0, Landroid/graphics/Paint;

    .line 931
    const/4 v1, 0x1

    .line 930
    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1InfoView;->p:Landroid/graphics/Paint;

    .line 939
    iput p3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1InfoView;->type:I

    .line 940
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 14

    .prologue
    const v5, 0x3e3851ec    # 0.18f

    const v11, 0x3e23d70a    # 0.16f

    const v10, 0x3f28f5c3    # 0.66f

    const v9, 0x3e99999a    # 0.3f

    const/high16 v8, 0x3f000000    # 0.5f

    .line 944
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 946
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1InfoView;->getWidth()I

    move-result v0

    int-to-float v6, v0

    .line 947
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1InfoView;->getHeight()I

    move-result v0

    int-to-float v7, v0

    .line 949
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1InfoView;->p:Landroid/graphics/Paint;

    const v1, -0xada0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 950
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1InfoView;->p:Landroid/graphics/Paint;

    .line 951
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    .line 950
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 953
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1InfoView;->p:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1InfoView;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const v2, 0x3fd9999a    # 1.7f

    invoke-virtual {v1, v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 954
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1InfoView;->p:Landroid/graphics/Paint;

    .line 955
    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    .line 954
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 957
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1InfoView;->p:Landroid/graphics/Paint;

    .line 958
    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    .line 957
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 961
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1InfoView;->type:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_b0

    .line 963
    new-instance v0, Landroid/graphics/RectF;

    .line 964
    mul-float v1, v6, v5

    .line 965
    const v2, 0x3e6b851f    # 0.23f

    mul-float/2addr v2, v7

    .line 966
    const v3, 0x3f51eb85    # 0.82f

    mul-float/2addr v3, v6

    .line 967
    const v4, 0x3f4ccccd    # 0.8f

    mul-float/2addr v4, v7

    .line 963
    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 972
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1InfoView;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v2, 0x40400000    # 3.0f

    invoke-virtual {v1, v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v1

    int-to-float v1, v1

    .line 973
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1InfoView;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v3, 0x40400000    # 3.0f

    invoke-virtual {v2, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v2

    int-to-float v2, v2

    .line 974
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1InfoView;->p:Landroid/graphics/Paint;

    .line 970
    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 978
    mul-float v1, v6, v5

    .line 979
    const v0, 0x3ecccccd    # 0.4f

    mul-float v2, v7, v0

    .line 980
    const v0, 0x3f51eb85    # 0.82f

    mul-float v3, v6, v0

    .line 981
    const v0, 0x3ecccccd    # 0.4f

    mul-float v4, v7, v0

    .line 982
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1InfoView;->p:Landroid/graphics/Paint;

    move-object v0, p1

    .line 977
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 986
    const v0, 0x3eae147b    # 0.34f

    mul-float v1, v6, v0

    .line 987
    mul-float v2, v7, v11

    .line 988
    const v0, 0x3eae147b    # 0.34f

    mul-float v3, v6, v0

    .line 989
    mul-float v4, v7, v9

    .line 990
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1InfoView;->p:Landroid/graphics/Paint;

    move-object v0, p1

    .line 985
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 994
    mul-float v1, v6, v10

    .line 995
    mul-float v2, v7, v11

    .line 996
    mul-float v3, v6, v10

    .line 997
    mul-float v4, v7, v9

    .line 998
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1InfoView;->p:Landroid/graphics/Paint;

    move-object v0, p1

    .line 993
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1047
    :goto_af
    return-void

    .line 1000
    :cond_b0
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1InfoView;->type:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_ed

    .line 1002
    mul-float v0, v6, v8

    .line 1003
    mul-float v1, v7, v8

    .line 1004
    mul-float v2, v6, v9

    .line 1005
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1InfoView;->p:Landroid/graphics/Paint;

    .line 1001
    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1009
    mul-float v1, v6, v8

    .line 1010
    const v0, 0x3ee66666    # 0.45f

    mul-float v2, v7, v0

    .line 1011
    mul-float v3, v6, v8

    .line 1012
    mul-float v4, v7, v10

    .line 1013
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1InfoView;->p:Landroid/graphics/Paint;

    move-object v0, p1

    .line 1008
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1016
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1InfoView;->p:Landroid/graphics/Paint;

    .line 1017
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    .line 1016
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1021
    mul-float v0, v6, v8

    .line 1022
    const v1, 0x3ea3d70a    # 0.32f

    mul-float/2addr v1, v7

    .line 1023
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1InfoView;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v3, 0x3fc00000    # 1.5f

    invoke-virtual {v2, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v2

    int-to-float v2, v2

    .line 1024
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1InfoView;->p:Landroid/graphics/Paint;

    .line 1020
    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_af

    .line 1028
    :cond_ed
    mul-float v0, v6, v8

    .line 1029
    const v1, 0x3eb33333    # 0.35f

    mul-float/2addr v1, v7

    .line 1030
    const v2, 0x3e19999a    # 0.15f

    mul-float/2addr v2, v6

    .line 1031
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1InfoView;->p:Landroid/graphics/Paint;

    .line 1027
    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1035
    new-instance v1, Landroid/graphics/RectF;

    .line 1036
    const/high16 v0, 0x3e800000    # 0.25f

    mul-float/2addr v0, v6

    .line 1037
    const v2, 0x3f07ae14    # 0.53f

    mul-float/2addr v2, v7

    .line 1038
    const/high16 v3, 0x3f400000    # 0.75f

    mul-float/2addr v3, v6

    .line 1039
    const v4, 0x3f5c28f6    # 0.86f

    mul-float/2addr v4, v7

    .line 1035
    invoke-direct {v1, v0, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1041
    const/high16 v2, 0x43480000    # 200.0f

    .line 1042
    const/high16 v3, 0x430c0000    # 140.0f

    .line 1043
    const/4 v4, 0x0

    .line 1044
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1InfoView;->p:Landroid/graphics/Paint;

    move-object v0, p1

    .line 1034
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    goto :goto_af
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.C1JatoParticles (com.jatodoshackers.returnsffh4v151.AppsActivity$1JatoParticles)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;
.super Landroid/view/View;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "JatoParticles"
.end annotation


# instance fields
.field drift:[F

.field p:Landroid/graphics/Paint;

.field pr:[F

.field px:[F

.field py:[F

.field rnd:Ljava/util/Random;

.field speed:[F

.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

.field total:I

.field private final synthetic val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Landroid/content/Context;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;)V
    .registers 7

    .prologue
    const/4 v2, 0x0

    .line 638
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    .line 639
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 624
    new-instance v0, Landroid/graphics/Paint;

    .line 625
    const/4 v1, 0x1

    .line 624
    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->p:Landroid/graphics/Paint;

    .line 629
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->rnd:Ljava/util/Random;

    .line 636
    const/16 v0, 0x2a

    iput v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->total:I

    .line 640
    invoke-virtual {p0, v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->setClickable(Z)V

    .line 641
    invoke-virtual {p0, v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->setFocusable(Z)V

    .line 642
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 9

    .prologue
    const/high16 v6, 0x41000000    # 8.0f

    .line 670
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 672
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->px:[F

    if-nez v0, :cond_a

    .line 712
    :goto_9
    return-void

    .line 676
    :cond_a
    const/4 v0, 0x0

    :goto_b
    iget v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->total:I

    if-lt v0, v1, :cond_15

    .line 711
    const-wide/16 v0, 0x22

    invoke-virtual {p0, v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->postInvalidateDelayed(J)V

    goto :goto_9

    .line 677
    :cond_15
    rem-int/lit8 v1, v0, 0x5

    if-nez v1, :cond_9a

    .line 678
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->p:Landroid/graphics/Paint;

    const v2, 0x45ff2638

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 685
    :goto_21
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 688
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->px:[F

    aget v1, v1, v0

    .line 689
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->py:[F

    aget v2, v2, v0

    .line 690
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->pr:[F

    aget v3, v3, v0

    .line 691
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->p:Landroid/graphics/Paint;

    .line 687
    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 694
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->py:[F

    aget v2, v1, v0

    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->speed:[F

    aget v3, v3, v0

    sub-float/2addr v2, v3

    aput v2, v1, v0

    .line 695
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->px:[F

    aget v2, v1, v0

    .line 697
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->py:[F

    aget v3, v3, v0

    int-to-float v4, v0

    const/high16 v5, 0x41880000    # 17.0f

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    const/high16 v4, 0x42480000    # 50.0f

    div-float/2addr v3, v4

    float-to-double v4, v3

    .line 696
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v3, v4

    .line 698
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->drift:[F

    aget v4, v4, v0

    .line 696
    mul-float/2addr v3, v4

    .line 695
    add-float/2addr v2, v3

    aput v2, v1, v0

    .line 700
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->py:[F

    aget v1, v1, v0

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    invoke-virtual {v2, v6}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v2

    neg-int v2, v2

    int-to-float v2, v2

    cmpg-float v1, v1, v2

    if-gez v1, :cond_96

    .line 701
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->py:[F

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->getHeight()I

    move-result v2

    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    invoke-virtual {v3, v6}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v3

    add-int/2addr v2, v3

    int-to-float v2, v2

    aput v2, v1, v0

    .line 702
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->px:[F

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->rnd:Ljava/util/Random;

    .line 704
    const/4 v3, 0x1

    .line 705
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->getWidth()I

    move-result v4

    .line 703
    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 702
    invoke-virtual {v2, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    int-to-float v2, v2

    aput v2, v1, v0

    .line 676
    :cond_96
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_b

    .line 679
    :cond_9a
    rem-int/lit8 v1, v0, 0x3

    if-nez v1, :cond_a8

    .line 680
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->p:Landroid/graphics/Paint;

    const v2, 0x22ffffff

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    goto/16 :goto_21

    .line 682
    :cond_a8
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->p:Landroid/graphics/Paint;

    const v2, 0x183e536e

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    goto/16 :goto_21
.end method

.method protected onSizeChanged(IIII)V
    .registers 12

    .prologue
    const/4 v6, 0x1

    .line 651
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 653
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->total:I

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->px:[F

    .line 654
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->total:I

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->py:[F

    .line 655
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->total:I

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->pr:[F

    .line 656
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->total:I

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->speed:[F

    .line 657
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->total:I

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->drift:[F

    .line 659
    const/4 v0, 0x0

    :goto_23
    iget v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->total:I

    if-lt v0, v1, :cond_28

    .line 666
    return-void

    .line 660
    :cond_28
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->px:[F

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->rnd:Ljava/util/Random;

    invoke-static {v6, p1}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    int-to-float v2, v2

    aput v2, v1, v0

    .line 661
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->py:[F

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->rnd:Ljava/util/Random;

    invoke-static {v6, p2}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    int-to-float v2, v2

    aput v2, v1, v0

    .line 662
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->pr:[F

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const v3, 0x3f333333    # 0.7f

    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->rnd:Ljava/util/Random;

    invoke-virtual {v4}, Ljava/util/Random;->nextFloat()F

    move-result v4

    const/high16 v5, 0x3fc00000    # 1.5f

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    invoke-virtual {v2, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v2

    int-to-float v2, v2

    aput v2, v1, v0

    .line 663
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->speed:[F

    const v2, 0x3e6147ae    # 0.22f

    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->rnd:Ljava/util/Random;

    invoke-virtual {v3}, Ljava/util/Random;->nextFloat()F

    move-result v3

    const v4, 0x3ef5c28f    # 0.48f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    aput v2, v1, v0

    .line 664
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->drift:[F

    const v2, 0x3df5c28f    # 0.12f

    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1JatoParticles;->rnd:Ljava/util/Random;

    invoke-virtual {v3}, Ljava/util/Random;->nextFloat()F

    move-result v3

    const v4, 0x3e8f5c29    # 0.28f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    aput v2, v1, v0

    .line 659
    add-int/lit8 v0, v0, 0x1

    goto :goto_23
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.C1MoreView (com.jatodoshackers.returnsffh4v151.AppsActivity$1MoreView)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1MoreView;
.super Landroid/view/View;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "MoreView"
.end annotation


# instance fields
.field p:Landroid/graphics/Paint;

.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

.field private final synthetic val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Landroid/content/Context;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;)V
    .registers 6

    .prologue
    .line 774
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1MoreView;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1MoreView;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    .line 775
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 770
    new-instance v0, Landroid/graphics/Paint;

    .line 771
    const/4 v1, 0x1

    .line 770
    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1MoreView;->p:Landroid/graphics/Paint;

    .line 776
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 7

    .prologue
    const v4, 0x3fe66666    # 1.8f

    .line 780
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 782
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1MoreView;->p:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 783
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1MoreView;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 785
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1MoreView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    .line 787
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1MoreView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3e9eb852    # 0.31f

    mul-float/2addr v1, v2

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1MoreView;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    invoke-virtual {v2, v4}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1MoreView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 788
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1MoreView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v1, v2

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1MoreView;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    invoke-virtual {v2, v4}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1MoreView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 789
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1MoreView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3f30a3d7    # 0.69f

    mul-float/2addr v1, v2

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1MoreView;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    invoke-virtual {v2, v4}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1MoreView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 790
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.C1PlayView (com.jatodoshackers.returnsffh4v151.AppsActivity$1PlayView)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1PlayView;
.super Landroid/view/View;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "PlayView"
.end annotation


# instance fields
.field p:Landroid/graphics/Paint;

.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

.field private final synthetic val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Landroid/content/Context;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;)V
    .registers 6

    .prologue
    .line 800
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1PlayView;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1PlayView;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    .line 801
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 796
    new-instance v0, Landroid/graphics/Paint;

    .line 797
    const/4 v1, 0x1

    .line 796
    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1PlayView;->p:Landroid/graphics/Paint;

    .line 802
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 11

    .prologue
    const v8, 0x3edc28f6    # 0.43f

    const v7, 0x3eae147b    # 0.34f

    const/high16 v6, 0x3f000000    # 0.5f

    .line 806
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 808
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1PlayView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 809
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1PlayView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 811
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1PlayView;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 812
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1PlayView;->p:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1PlayView;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const v4, 0x3ff33333    # 1.9f

    invoke-virtual {v3, v4}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 813
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1PlayView;->p:Landroid/graphics/Paint;

    const v3, -0xaca0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 816
    mul-float v2, v0, v6

    .line 817
    mul-float v3, v1, v6

    .line 818
    mul-float v4, v0, v7

    .line 819
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1PlayView;->p:Landroid/graphics/Paint;

    .line 815
    invoke-virtual {p1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 822
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1PlayView;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 823
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1PlayView;->p:Landroid/graphics/Paint;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 826
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    .line 829
    mul-float v3, v0, v8

    .line 830
    mul-float v4, v1, v7

    .line 828
    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 834
    const v3, 0x3f333333    # 0.7f

    mul-float/2addr v3, v0

    .line 835
    mul-float v4, v1, v6

    .line 833
    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 839
    mul-float/2addr v0, v8

    .line 840
    const v3, 0x3f28f5c3    # 0.66f

    mul-float/2addr v1, v3

    .line 838
    invoke-virtual {v2, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 843
    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 844
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1PlayView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 845
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.C1TrashView (com.jatodoshackers.returnsffh4v151.AppsActivity$1TrashView)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1TrashView;
.super Landroid/view/View;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "TrashView"
.end annotation


# instance fields
.field p:Landroid/graphics/Paint;

.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

.field private final synthetic val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Landroid/content/Context;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;)V
    .registers 6

    .prologue
    .line 854
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1TrashView;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1TrashView;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    .line 855
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 850
    new-instance v0, Landroid/graphics/Paint;

    .line 851
    const/4 v1, 0x1

    .line 850
    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1TrashView;->p:Landroid/graphics/Paint;

    .line 856
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 14

    .prologue
    const v11, 0x3f11eb85    # 0.57f

    const v10, 0x3edc28f6    # 0.43f

    const v5, 0x3e8f5c29    # 0.28f

    const v9, 0x3e570a3d    # 0.21f

    const v8, 0x3ed70a3d    # 0.42f

    .line 860
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 862
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1TrashView;->getWidth()I

    move-result v0

    int-to-float v6, v0

    .line 863
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1TrashView;->getHeight()I

    move-result v0

    int-to-float v7, v0

    .line 865
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1TrashView;->p:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 866
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1TrashView;->p:Landroid/graphics/Paint;

    .line 867
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    .line 866
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 869
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1TrashView;->p:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1TrashView;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const v2, 0x3fe66666    # 1.8f

    invoke-virtual {v1, v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 870
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1TrashView;->p:Landroid/graphics/Paint;

    .line 871
    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    .line 870
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 873
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1TrashView;->p:Landroid/graphics/Paint;

    .line 874
    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    .line 873
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 878
    new-instance v0, Landroid/graphics/RectF;

    .line 879
    const v1, 0x3e9eb852    # 0.31f

    mul-float/2addr v1, v6

    .line 880
    const v2, 0x3eae147b    # 0.34f

    mul-float/2addr v2, v7

    .line 881
    const v3, 0x3f30a3d7    # 0.69f

    mul-float/2addr v3, v6

    .line 882
    const v4, 0x3f47ae14    # 0.78f

    mul-float/2addr v4, v7

    .line 878
    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 887
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1TrashView;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-virtual {v1, v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v1

    int-to-float v1, v1

    .line 888
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1TrashView;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v3, 0x40000000    # 2.0f

    invoke-virtual {v2, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v2

    int-to-float v2, v2

    .line 889
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1TrashView;->p:Landroid/graphics/Paint;

    .line 885
    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 893
    const v0, 0x3e851eb8    # 0.26f

    mul-float v1, v6, v0

    .line 894
    mul-float v2, v7, v5

    .line 895
    const v0, 0x3f3d70a4    # 0.74f

    mul-float v3, v6, v0

    .line 896
    mul-float v4, v7, v5

    .line 897
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1TrashView;->p:Landroid/graphics/Paint;

    move-object v0, p1

    .line 892
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 901
    mul-float v1, v6, v8

    .line 902
    mul-float v2, v7, v9

    .line 903
    const v0, 0x3f147ae1    # 0.58f

    mul-float v3, v6, v0

    .line 904
    mul-float v4, v7, v9

    .line 905
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1TrashView;->p:Landroid/graphics/Paint;

    move-object v0, p1

    .line 900
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 909
    mul-float v1, v6, v10

    .line 910
    mul-float v2, v7, v8

    .line 911
    mul-float v3, v6, v10

    .line 912
    const v0, 0x3f2e147b    # 0.68f

    mul-float v4, v7, v0

    .line 913
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1TrashView;->p:Landroid/graphics/Paint;

    move-object v0, p1

    .line 908
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 917
    mul-float v1, v6, v11

    .line 918
    mul-float v2, v7, v8

    .line 919
    mul-float v3, v6, v11

    .line 920
    const v0, 0x3f2e147b    # 0.68f

    mul-float v4, v7, v0

    .line 921
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1TrashView;->p:Landroid/graphics/Paint;

    move-object v0, p1

    .line 916
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 923
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.C1U (com.jatodoshackers.returnsffh4v151.AppsActivity$1U)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;
.super Ljava/lang/Object;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "U"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$den:F


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;FLandroid/app/Activity;)V
    .registers 4

    .prologue
    .line 513
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    iput p2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->val$den:F

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method clean(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .prologue
    .line 588
    if-eqz p1, :cond_16

    .line 589
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    .line 590
    const-string v0, "null"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    :cond_16
    move-object p1, p2

    .line 595
    :cond_17
    return-object p1
.end method

.method dp(F)I
    .registers 4

    .prologue
    .line 515
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->val$den:F

    mul-float/2addr v0, p1

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method gradient([I)Landroid/graphics/drawable/GradientDrawable;
    .registers 4

    .prologue
    .line 535
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    .line 536
    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    .line 535
    invoke-direct {v0, v1, p1}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    return-object v0
.end method

.method img(Ljava/lang/String;Landroid/widget/ImageView;)V
    .registers 5

    .prologue
    .line 570
    if-eqz p1, :cond_2b

    .line 571
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2b

    .line 572
    const-string v0, "null"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2b

    .line 575
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    .line 576
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestManager;->load(Landroid/net/Uri;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    .line 577
    invoke-virtual {v0, p2}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2b} :catch_2c

    .line 581
    :cond_2b
    :goto_2b
    return-void

    :catch_2c
    move-exception v0

    goto :goto_2b
.end method

.method safeFile(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .prologue
    .line 599
    const-string v0, "arquivo.apk"

    invoke-virtual {p0, p1, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->clean(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 603
    const-string v1, "[\\\\/:*?\"<>|]"

    .line 604
    const-string v2, "_"

    .line 602
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 606
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 608
    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 609
    const-string v0, "arquivo.apk"

    .line 612
    :cond_1c
    return-object v0
.end method

.method stroke(IFIF)Landroid/graphics/drawable/GradientDrawable;
    .registers 7

    .prologue
    .line 525
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 527
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 528
    invoke-virtual {p0, p2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 529
    invoke-virtual {p0, p4}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v1

    invoke-virtual {v0, v1, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 531
    return-object v0
.end method

.method tv(Ljava/lang/String;III)Landroid/widget/TextView;
    .registers 7

    .prologue
    .line 548
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->val$act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 550
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 551
    int-to-float v1, p2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 552
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 555
    const-string v1, "sans"

    .line 554
    invoke-static {v1, p4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    .line 553
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 559
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 561
    return-object v0
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.C1ZoomImageView (com.jatodoshackers.returnsffh4v151.AppsActivity$1ZoomImageView)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;
.super Landroidx/appcompat/widget/AppCompatImageView;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ZoomImageView"
.end annotation


# instance fields
.field draggingImage:Z

.field lastX:F

.field lastY:F

.field matrix:Landroid/graphics/Matrix;

.field maxScale:F

.field minScale:F

.field savedMatrix:Landroid/graphics/Matrix;

.field scale:F

.field scaleDetector:Landroid/view/ScaleGestureDetector;

.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Landroid/content/Context;)V
    .registers 6

    .prologue
    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    .line 1070
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    .line 1071
    invoke-direct {p0, p2}, Landroidx/appcompat/widget/AppCompatImageView;-><init>(Landroid/content/Context;)V

    .line 1056
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->matrix:Landroid/graphics/Matrix;

    .line 1057
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->savedMatrix:Landroid/graphics/Matrix;

    .line 1061
    iput v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->scale:F

    .line 1062
    iput v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->minScale:F

    .line 1063
    const/high16 v0, 0x40800000    # 4.0f

    iput v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->maxScale:F

    .line 1065
    iput v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->lastX:F

    .line 1066
    iput v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->lastY:F

    .line 1068
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->draggingImage:Z

    .line 1074
    sget-object v0, Landroid/widget/ImageView$ScaleType;->MATRIX:Landroid/widget/ImageView$ScaleType;

    .line 1073
    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1078
    new-instance v0, Landroid/view/ScaleGestureDetector;

    .line 1080
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$1;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;)V

    .line 1078
    invoke-direct {v0, p2, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    .line 1077
    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->scaleDetector:Landroid/view/ScaleGestureDetector;

    .line 1135
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$2;

    invoke-direct {v0, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$2;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;)V

    .line 1134
    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1216
    return-void
.end method


# virtual methods
.method fitCenter()V
    .registers 6

    .prologue
    const/high16 v4, 0x40000000    # 2.0f

    const/4 v3, 0x0

    .line 1244
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 1247
    if-eqz v0, :cond_15

    .line 1248
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->getWidth()I

    move-result v1

    if-lez v1, :cond_15

    .line 1249
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->getHeight()I

    move-result v1

    if-gtz v1, :cond_16

    .line 1306
    :cond_15
    :goto_15
    return-void

    .line 1255
    :cond_16
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    int-to-float v1, v1

    .line 1258
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    int-to-float v0, v0

    .line 1261
    cmpg-float v2, v1, v3

    if-lez v2, :cond_15

    .line 1262
    cmpg-float v2, v0, v3

    if-lez v2, :cond_15

    .line 1268
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    .line 1271
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v0

    .line 1274
    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 1281
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    .line 1282
    mul-float/2addr v1, v2

    .line 1280
    sub-float v1, v3, v1

    div-float/2addr v1, v4

    .line 1287
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    .line 1288
    mul-float/2addr v0, v2

    .line 1286
    sub-float v0, v3, v0

    div-float/2addr v0, v4

    .line 1291
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v3}, Landroid/graphics/Matrix;->reset()V

    .line 1293
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v3, v2, v2}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 1298
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v2, v1, v0}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 1303
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->setImageMatrix(Landroid/graphics/Matrix;)V

    .line 1305
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->scale:F

    goto :goto_15
.end method

.method isZoomed()Z
    .registers 3

    .prologue
    .line 1315
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->scale:F

    const v1, 0x3f8147ae    # 1.01f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_b

    const/4 v0, 0x1

    :goto_a
    return v0

    :cond_b
    const/4 v0, 0x0

    goto :goto_a
.end method

.method protected onSizeChanged(IIII)V
    .registers 6

    .prologue
    .line 1225
    invoke-super {p0, p1, p2, p3, p4}, Landroidx/appcompat/widget/AppCompatImageView;->onSizeChanged(IIII)V

    .line 1233
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$3;

    invoke-direct {v0, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$3;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;)V

    .line 1232
    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->post(Ljava/lang/Runnable;)Z

    .line 1240
    return-void
.end method

.method resetZoom()V
    .registers 2

    .prologue
    .line 1309
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->scale:F

    .line 1310
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->draggingImage:Z

    .line 1311
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->fitCenter()V

    .line 1312
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.C1ZoomImageView.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.AppsActivity$1ZoomImageView$1)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$1;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;)V
    .registers 2

    .prologue
    .line 1080
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .registers 6

    .prologue
    .line 1086
    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v0

    .line 1089
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    iget v1, v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->scale:F

    mul-float/2addr v1, v0

    .line 1091
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    iget v2, v2, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->minScale:F

    cmpg-float v2, v1, v2

    if-gez v2, :cond_1a

    .line 1093
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    iget v0, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->minScale:F

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    iget v2, v2, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->scale:F

    div-float/2addr v0, v2

    .line 1096
    :cond_1a
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    iget v2, v2, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->maxScale:F

    cmpl-float v1, v1, v2

    if-lez v1, :cond_2b

    .line 1098
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    iget v0, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->maxScale:F

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    iget v1, v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->scale:F

    div-float/2addr v0, v1

    .line 1101
    :cond_2b
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    iget v2, v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->scale:F

    mul-float/2addr v2, v0

    iput v2, v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->scale:F

    .line 1103
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    iget-object v1, v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->matrix:Landroid/graphics/Matrix;

    .line 1106
    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v2

    .line 1107
    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result v3

    .line 1103
    invoke-virtual {v1, v0, v0, v2, v3}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    .line 1110
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    iget-object v1, v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->setImageMatrix(Landroid/graphics/Matrix;)V

    .line 1112
    const/4 v0, 0x1

    return v0
.end method

.method public onScaleBegin(Landroid/view/ScaleGestureDetector;)Z
    .registers 4

    .prologue
    const/4 v1, 0x1

    .line 1119
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    iput-boolean v1, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->draggingImage:Z

    .line 1120
    return v1
.end method

.method public onScaleEnd(Landroid/view/ScaleGestureDetector;)V
    .registers 4

    .prologue
    .line 1127
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    iget v0, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->scale:F

    const v1, 0x3f83d70a    # 1.03f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_10

    .line 1128
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->resetZoom()V

    .line 1130
    :cond_10
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.C1ZoomImageView.AnonymousClass2 (com.jatodoshackers.returnsffh4v151.AppsActivity$1ZoomImageView$2)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$2;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;)V
    .registers 2

    .prologue
    .line 1135
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 7

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 1141
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    iget-object v2, v2, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->scaleDetector:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v2, p2}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 1144
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v2

    if-le v2, v0, :cond_1d

    .line 1146
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    .line 1147
    invoke-interface {v1, v0}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 1151
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    iput-boolean v0, v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->draggingImage:Z

    .line 1212
    :goto_1c
    return v0

    .line 1156
    :cond_1d
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    iget v2, v2, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->scale:F

    const v3, 0x3f8147ae    # 1.01f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_98

    .line 1158
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    invoke-virtual {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    .line 1159
    invoke-interface {v2, v0}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 1164
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    if-nez v2, :cond_4c

    .line 1167
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iput v2, v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->lastX:F

    .line 1168
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iput v2, v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->lastY:F

    .line 1169
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    iput-boolean v0, v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->draggingImage:Z

    goto :goto_1c

    .line 1174
    :cond_4c
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    .line 1175
    const/4 v3, 0x2

    .line 1174
    if-ne v2, v3, :cond_86

    .line 1178
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    iget v2, v2, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->lastX:F

    sub-float/2addr v1, v2

    .line 1181
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    iget v3, v3, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->lastY:F

    sub-float/2addr v2, v3

    .line 1183
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    iget-object v3, v3, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v3, v1, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 1188
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    iget-object v2, v2, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v1, v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->setImageMatrix(Landroid/graphics/Matrix;)V

    .line 1190
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iput v2, v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->lastX:F

    .line 1191
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iput v2, v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->lastY:F

    goto :goto_1c

    .line 1197
    :cond_86
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    if-eq v2, v0, :cond_93

    .line 1199
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    .line 1200
    const/4 v3, 0x3

    .line 1199
    if-ne v2, v3, :cond_a1

    .line 1202
    :cond_93
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    iput-boolean v1, v2, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->draggingImage:Z

    goto :goto_1c

    .line 1206
    :cond_98
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 1207
    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_a1
    move v0, v1

    .line 1212
    goto/16 :goto_1c
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.C1ZoomImageView.AnonymousClass3 (com.jatodoshackers.returnsffh4v151.AppsActivity$1ZoomImageView$3)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$3;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->onSizeChanged(IIII)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;)V
    .registers 2

    .prologue
    .line 1233
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$3;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 1236
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView$3;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1ZoomImageView;->fitCenter()V

    .line 1237
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass2 (com.jatodoshackers.returnsffh4v151.AppsActivity$2)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->initialize(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V
    .registers 2

    .prologue
    .line 288
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
    .registers 2

    .prologue
    .line 288
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    return-object v0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .prologue
    .line 291
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "nomepath"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->isExistFile(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_76

    .line 292
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$1(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Aten\u00e7\u00e3o"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 293
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$1(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Deseja realmente deletar o "

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "nomeapp"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "?"

    invoke-virtual {v2, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 294
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$1(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "SIM"

    new-instance v2, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2$1;

    invoke-direct {v2, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 301
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$1(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "NAO"

    new-instance v2, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2$2;

    invoke-direct {v2, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2$2;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 307
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$1(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 311
    :goto_75
    return-void

    .line 309
    :cond_76
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "Parece que voc\u00ea ainda n\u00e3o baixou este aplicativo :/"

    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_75
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass2.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.AppsActivity$2$1)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2$1;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2;)V
    .registers 2

    .prologue
    .line 294
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .prologue
    .line 297
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2;->access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2;->access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    move-result-object v1

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "nomepath"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->deleteFile(Ljava/lang/String;)V

    .line 298
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2;->access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2;->access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    move-result-object v1

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "nomeapp"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, " foi deletado com sucesso!"

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 299
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass2.DialogInterfaceOnClickListenerC00132 (com.jatodoshackers.returnsffh4v151.AppsActivity$2$2)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2$2;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2;)V
    .registers 2

    .prologue
    .line 301
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .prologue
    .line 305
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass20 (com.jatodoshackers.returnsffh4v151.AppsActivity$20)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$actionStatus:Landroid/widget/TextView;

.field private final synthetic val$buttonProgress:Landroid/widget/ProgressBar;

.field private final synthetic val$currentDownloadId:[J

.field private final synthetic val$deleteFileButton:Landroid/widget/FrameLayout;

.field private final synthetic val$dm:Landroid/app/DownloadManager;

.field private final synthetic val$downloadHandler:Landroid/os/Handler;

.field private final synthetic val$downloadPoll:[Ljava/lang/Runnable;

.field private final synthetic val$downloadUrl:Ljava/lang/String;

.field private final synthetic val$downloading:[Z

.field private final synthetic val$fileName:Ljava/lang/String;

.field private final synthetic val$fileState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;

.field private final synthetic val$primaryButton:Landroid/widget/FrameLayout;

.field private final synthetic val$primaryText:Landroid/widget/TextView;

.field private final synthetic val$productName:Ljava/lang/String;

.field private final synthetic val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;[ZLcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;Ljava/lang/String;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;[JLandroid/app/DownloadManager;Landroid/widget/FrameLayout;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;Landroid/widget/FrameLayout;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/os/Handler;[Ljava/lang/Runnable;)V
    .registers 19

    .prologue
    .line 4095
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$downloading:[Z

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$fileState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;

    iput-object p4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$downloadUrl:Ljava/lang/String;

    iput-object p5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$act:Landroid/app/Activity;

    iput-object p6, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$productName:Ljava/lang/String;

    iput-object p7, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$fileName:Ljava/lang/String;

    iput-object p8, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$currentDownloadId:[J

    iput-object p9, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$dm:Landroid/app/DownloadManager;

    iput-object p10, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$primaryButton:Landroid/widget/FrameLayout;

    iput-object p11, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    iput-object p12, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$deleteFileButton:Landroid/widget/FrameLayout;

    iput-object p13, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$buttonProgress:Landroid/widget/ProgressBar;

    iput-object p14, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$primaryText:Landroid/widget/TextView;

    move-object/from16 v0, p15

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$actionStatus:Landroid/widget/TextView;

    move-object/from16 v0, p16

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$downloadHandler:Landroid/os/Handler;

    move-object/from16 v0, p17

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$downloadPoll:[Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 12

    .prologue
    const/high16 v9, 0x41900000    # 18.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 4100
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$downloading:[Z

    aget-boolean v0, v0, v6

    if-eqz v0, :cond_d

    .line 4274
    :goto_c
    return-void

    .line 4105
    :cond_d
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$fileState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;->exists()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 4106
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$fileState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;->openInstaller()V

    goto :goto_c

    .line 4111
    :cond_1b
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$downloadUrl:Ljava/lang/String;

    if-eqz v0, :cond_2d

    .line 4112
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$downloadUrl:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3d

    .line 4116
    :cond_2d
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 4117
    const-string v1, "Arquivo indispon\u00edvel para download."

    .line 4115
    invoke-static {v0, v1, v7}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 4120
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_c

    .line 4126
    :cond_3d
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-gt v0, v1, :cond_5b

    .line 4129
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$act:Landroid/app/Activity;

    .line 4130
    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    .line 4128
    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    .line 4127
    if-eqz v0, :cond_5b

    .line 4138
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$act:Landroid/app/Activity;

    .line 4139
    new-array v1, v7, [Ljava/lang/String;

    .line 4140
    const-string v2, "android.permission.WRITE_EXTERNAL_STORAGE"

    aput-object v2, v1, v6

    .line 4143
    const/16 v2, 0x1b59

    .line 4137
    invoke-static {v0, v1, v2}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    goto :goto_c

    .line 4151
    :cond_5b
    :try_start_5b
    new-instance v0, Landroid/app/DownloadManager$Request;

    .line 4153
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$downloadUrl:Ljava/lang/String;

    .line 4152
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 4151
    invoke-direct {v0, v1}, Landroid/app/DownloadManager$Request;-><init>(Landroid/net/Uri;)V

    .line 4157
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$productName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/app/DownloadManager$Request;->setTitle(Ljava/lang/CharSequence;)Landroid/app/DownloadManager$Request;

    .line 4160
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Baixando "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 4161
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$fileName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 4160
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 4159
    invoke-virtual {v0, v1}, Landroid/app/DownloadManager$Request;->setDescription(Ljava/lang/CharSequence;)Landroid/app/DownloadManager$Request;

    .line 4164
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/DownloadManager$Request;->setAllowedOverMetered(Z)Landroid/app/DownloadManager$Request;

    .line 4165
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/DownloadManager$Request;->setAllowedOverRoaming(Z)Landroid/app/DownloadManager$Request;

    .line 4168
    const/4 v1, 0x1

    .line 4167
    invoke-virtual {v0, v1}, Landroid/app/DownloadManager$Request;->setNotificationVisibility(I)Landroid/app/DownloadManager$Request;

    .line 4173
    const-string v1, "application/vnd.android.package-archive"

    .line 4172
    invoke-virtual {v0, v1}, Landroid/app/DownloadManager$Request;->setMimeType(Ljava/lang/String;)Landroid/app/DownloadManager$Request;

    .line 4178
    sget-object v1, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    .line 4179
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Jato Downloads/"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 4180
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$fileName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 4179
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 4176
    invoke-virtual {v0, v1, v2}, Landroid/app/DownloadManager$Request;->setDestinationInExternalPublicDir(Ljava/lang/String;Ljava/lang/String;)Landroid/app/DownloadManager$Request;

    .line 4183
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$currentDownloadId:[J

    const/4 v2, 0x0

    .line 4184
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$dm:Landroid/app/DownloadManager;

    invoke-virtual {v3, v0}, Landroid/app/DownloadManager;->enqueue(Landroid/app/DownloadManager$Request;)J

    move-result-wide v4

    .line 4183
    aput-wide v4, v1, v2

    .line 4186
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$downloading:[Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    aput-boolean v2, v0, v1

    .line 4188
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$primaryButton:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setEnabled(Z)V

    .line 4189
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$primaryButton:Landroid/widget/FrameLayout;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 4193
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$primaryButton:Landroid/widget/FrameLayout;

    .line 4194
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    .line 4195
    const v2, -0xe9e1d4

    .line 4196
    const/high16 v3, 0x41900000    # 18.0f

    .line 4197
    const v4, -0xaca0

    .line 4198
    const v5, 0x3fb33333    # 1.4f

    .line 4194
    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->stroke(IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    .line 4193
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 4202
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$deleteFileButton:Landroid/widget/FrameLayout;

    .line 4203
    const/16 v1, 0x8

    .line 4202
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 4206
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$buttonProgress:Landroid/widget/ProgressBar;

    .line 4207
    const/4 v1, 0x0

    .line 4206
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 4210
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$buttonProgress:Landroid/widget/ProgressBar;

    .line 4211
    const/4 v1, 0x1

    .line 4210
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 4214
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$primaryText:Landroid/widget/TextView;

    .line 4215
    const-string v1, "PREPARANDO..."

    .line 4214
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4218
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$actionStatus:Landroid/widget/TextView;

    .line 4219
    const-string v1, "Iniciando download"

    .line 4218
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4222
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$actionStatus:Landroid/widget/TextView;

    .line 4223
    const v1, -0x655843

    .line 4222
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 4227
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$primaryButton:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 4228
    const v1, 0x3f7c28f6    # 0.985f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 4229
    const v1, 0x3f7c28f6    # 0.985f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 4230
    const-wide/16 v2, 0x64

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 4232
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20$1;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$primaryButton:Landroid/widget/FrameLayout;

    invoke-direct {v1, p0, v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;Landroid/widget/FrameLayout;)V

    .line 4231
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 4243
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 4245
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$downloadHandler:Landroid/os/Handler;

    .line 4246
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$downloadPoll:[Ljava/lang/Runnable;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    .line 4245
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_135
    .catch Ljava/lang/Exception; {:try_start_5b .. :try_end_135} :catch_137

    goto/16 :goto_c

    .line 4249
    :catch_137
    move-exception v0

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$downloading:[Z

    aput-boolean v6, v0, v6

    .line 4251
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$primaryButton:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v7}, Landroid/widget/FrameLayout;->setEnabled(Z)V

    .line 4252
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$primaryButton:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v8}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 4253
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$primaryButton:Landroid/widget/FrameLayout;

    .line 4254
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    .line 4255
    const v2, -0xe1d3

    .line 4257
    const v3, -0x958b

    .line 4254
    invoke-virtual {v1, v2, v9, v3, v8}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->stroke(IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    .line 4253
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 4262
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$buttonProgress:Landroid/widget/ProgressBar;

    .line 4263
    const/16 v1, 0x8

    .line 4262
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 4266
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$primaryText:Landroid/widget/TextView;

    .line 4267
    const-string v1, "TENTAR NOVAMENTE"

    .line 4266
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4270
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->val$actionStatus:Landroid/widget/TextView;

    .line 4271
    const-string v1, "N\u00e3o foi poss\u00edvel iniciar o download."

    .line 4270
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_c
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass20.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.AppsActivity$20$1)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20$1;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;

.field private final synthetic val$primaryButton:Landroid/widget/FrameLayout;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;Landroid/widget/FrameLayout;)V
    .registers 3

    .prologue
    .line 4232
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20$1;->val$primaryButton:Landroid/widget/FrameLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    const/high16 v1, 0x3f800000    # 1.0f

    .line 4235
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$20$1;->val$primaryButton:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 4236
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 4237
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 4238
    const-wide/16 v2, 0x78

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 4239
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 4240
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass21 (com.jatodoshackers.returnsffh4v151.AppsActivity$21)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$fileName:Ljava/lang/String;

.field private final synthetic val$fileState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;

.field private final synthetic val$refreshState:[Ljava/lang/Runnable;

.field private final synthetic val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;[Ljava/lang/Runnable;Landroid/app/Activity;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;Ljava/lang/String;)V
    .registers 7

    .prologue
    .line 4283
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;->val$fileState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;->val$refreshState:[Ljava/lang/Runnable;

    iput-object p4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;->val$act:Landroid/app/Activity;

    iput-object p5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    iput-object p6, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;->val$fileName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
    .registers 2

    .prologue
    .line 4283
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    return-object v0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 14

    .prologue
    const/high16 v5, 0x41900000    # 18.0f

    const/4 v11, -0x1

    const/4 v8, 0x1

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    .line 4288
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;->val$fileState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;->exists()Z

    move-result v0

    if-nez v0, :cond_17

    .line 4289
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;->val$refreshState:[Ljava/lang/Runnable;

    aget-object v0, v0, v9

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 4512
    :cond_16
    :goto_16
    return-void

    .line 4294
    :cond_17
    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;->val$act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 4296
    invoke-virtual {v0, v8}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 4301
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;->val$act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 4303
    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 4308
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    invoke-virtual {v2, v5}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v2

    .line 4309
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    invoke-virtual {v3, v5}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v3

    .line 4310
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    invoke-virtual {v4, v5}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v4

    .line 4311
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v6, 0x41800000    # 16.0f

    invoke-virtual {v5, v6}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v5

    .line 4307
    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 4315
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    .line 4316
    const v3, -0xeee7d9

    .line 4317
    const/high16 v4, 0x41a00000    # 20.0f

    .line 4318
    const v5, 0x77ff1e2d

    .line 4315
    invoke-virtual {v2, v3, v4, v5, v10}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->stroke(IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    .line 4314
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 4324
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    .line 4325
    const-string v3, "Excluir arquivo baixado?"

    .line 4326
    const/16 v4, 0x11

    .line 4324
    invoke-virtual {v2, v3, v4, v11, v8}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v2

    .line 4331
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4334
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    .line 4335
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "O arquivo "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 4336
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;->val$fileName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 4337
    const-string v4, " ser\u00e1 removido da pasta Jato Downloads. O aplicativo instalado n\u00e3o ser\u00e1 desinstalado."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 4335
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 4338
    const/16 v4, 0xb

    .line 4339
    const v5, -0x493f2f

    .line 4334
    invoke-virtual {v2, v3, v4, v5, v9}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v2

    .line 4344
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 4346
    const/4 v4, -0x2

    .line 4344
    invoke-direct {v3, v11, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 4351
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v5, 0x41000000    # 8.0f

    invoke-virtual {v4, v5}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v4

    .line 4353
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v6, 0x41800000    # 16.0f

    invoke-virtual {v5, v6}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v5

    .line 4349
    invoke-virtual {v3, v9, v4, v9, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 4356
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 4362
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;->val$act:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 4364
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 4368
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4371
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    .line 4372
    const-string v4, "CANCELAR"

    .line 4373
    const/16 v5, 0xc

    .line 4371
    invoke-virtual {v3, v4, v5, v11, v8}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v3

    .line 4379
    const/16 v4, 0x11

    .line 4378
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 4383
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    .line 4384
    const v5, -0xdfd5c6

    .line 4385
    const/high16 v6, 0x41600000    # 14.0f

    .line 4386
    const v7, 0x33465368

    .line 4383
    invoke-virtual {v4, v5, v6, v7, v10}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->stroke(IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    .line 4382
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 4393
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    .line 4395
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v6, 0x42400000    # 48.0f

    invoke-virtual {v5, v6}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v5

    .line 4393
    invoke-direct {v4, v9, v5, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 4391
    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 4401
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    .line 4402
    const-string v5, "EXCLUIR"

    .line 4403
    const/16 v6, 0xc

    .line 4401
    invoke-virtual {v4, v5, v6, v11, v8}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v4

    .line 4409
    const/16 v5, 0x11

    .line 4408
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 4413
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    .line 4414
    const v6, -0xe1d3

    .line 4415
    const/high16 v7, 0x41600000    # 14.0f

    .line 4416
    const v8, -0x958b

    .line 4413
    invoke-virtual {v5, v6, v7, v8, v10}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->stroke(IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    .line 4412
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 4422
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    .line 4424
    iget-object v6, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v7, 0x42400000    # 48.0f

    invoke-virtual {v6, v7}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v6

    .line 4422
    invoke-direct {v5, v9, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 4429
    iget-object v6, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;->val$u:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;

    const/high16 v7, 0x41000000    # 8.0f

    invoke-virtual {v6, v7}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1U;->dp(F)I

    move-result v6

    .line 4428
    invoke-virtual {v5, v6, v9, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 4435
    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 4441
    new-instance v2, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21$1;

    invoke-direct {v2, p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;Landroid/app/Dialog;)V

    .line 4440
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4452
    new-instance v2, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21$2;

    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;->val$fileState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;

    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;->val$refreshState:[Ljava/lang/Runnable;

    invoke-direct {v2, p0, v3, v0, v5}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21$2;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;Landroid/app/Dialog;[Ljava/lang/Runnable;)V

    .line 4451
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4485
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 4486
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 4489
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_16

    .line 4491
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 4493
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v2, v9}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    .line 4492
    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 4499
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 4502
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 4503
    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 4504
    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v1, v1

    .line 4505
    const v2, 0x3f666666    # 0.9f

    .line 4501
    mul-float/2addr v1, v2

    float-to-int v1, v1

    .line 4507
    const/4 v2, -0x2

    .line 4500
    invoke-virtual {v0, v1, v2}, Landroid/view/Window;->setLayout(II)V

    goto/16 :goto_16
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass21.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.AppsActivity$21$1)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21$1;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;

.field private final synthetic val$dialog:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;Landroid/app/Dialog;)V
    .registers 3

    .prologue
    .line 4441
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21$1;->val$dialog:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 4446
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21$1;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 4447
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass21.AnonymousClass2 (com.jatodoshackers.returnsffh4v151.AppsActivity$21$2)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21$2;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;

.field private final synthetic val$dialog:Landroid/app/Dialog;

.field private final synthetic val$fileState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;

.field private final synthetic val$refreshState:[Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;Landroid/app/Dialog;[Ljava/lang/Runnable;)V
    .registers 5

    .prologue
    .line 4452
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21$2;->val$fileState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21$2;->val$dialog:Landroid/app/Dialog;

    iput-object p4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21$2;->val$refreshState:[Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .prologue
    const/4 v2, 0x0

    .line 4458
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21$2;->val$fileState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1FileState;->delete()Z

    move-result v0

    .line 4460
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21$2;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V

    .line 4462
    if-eqz v0, :cond_29

    .line 4465
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;->access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 4466
    const-string v1, "Arquivo exclu\u00eddo."

    .line 4464
    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 4469
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 4471
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21$2;->val$refreshState:[Ljava/lang/Runnable;

    aget-object v0, v0, v2

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 4481
    :goto_28
    return-void

    .line 4475
    :cond_29
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;->access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$21;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 4476
    const-string v1, "N\u00e3o foi poss\u00edvel excluir o arquivo."

    .line 4477
    const/4 v2, 0x1

    .line 4474
    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 4479
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_28
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass22 (com.jatodoshackers.returnsffh4v151.AppsActivity$22)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$22;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

.field private final synthetic val$appState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;)V
    .registers 3

    .prologue
    .line 4521
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$22;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$22;->val$appState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 4526
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$22;->val$appState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;->openApp()V

    .line 4527
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass23 (com.jatodoshackers.returnsffh4v151.AppsActivity$23)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$23;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

.field private final synthetic val$appState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;)V
    .registers 3

    .prologue
    .line 4532
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$23;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$23;->val$appState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 4537
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$23;->val$appState:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$1AppState;->uninstallApp()V

    .line 4538
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass24 (com.jatodoshackers.returnsffh4v151.AppsActivity$24)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$24;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$refreshState:[Ljava/lang/Runnable;

.field private final synthetic val$stateHandler:Landroid/os/Handler;

.field private final synthetic val$stateWatcher:[Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Landroid/app/Activity;[Ljava/lang/Runnable;Landroid/os/Handler;[Ljava/lang/Runnable;)V
    .registers 6

    .prologue
    .line 4555
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$24;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$24;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$24;->val$refreshState:[Ljava/lang/Runnable;

    iput-object p4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$24;->val$stateHandler:Landroid/os/Handler;

    iput-object p5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$24;->val$stateWatcher:[Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    const/4 v2, 0x0

    .line 4558
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$24;->val$act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 4575
    :cond_9
    :goto_9
    return-void

    .line 4563
    :cond_a
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x11

    if-lt v0, v1, :cond_18

    .line 4564
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$24;->val$act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_9

    .line 4569
    :cond_18
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$24;->val$refreshState:[Ljava/lang/Runnable;

    aget-object v0, v0, v2

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 4571
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$24;->val$stateHandler:Landroid/os/Handler;

    .line 4572
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$24;->val$stateWatcher:[Ljava/lang/Runnable;

    aget-object v1, v1, v2

    .line 4573
    const-wide/16 v2, 0x1f4

    .line 4571
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_9
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass25 (com.jatodoshackers.returnsffh4v151.AppsActivity$25)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$25;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnStartOrResumeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->_Pre_Downloader(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V
    .registers 2

    .prologue
    .line 7276
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$25;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onStartOrResume()V
    .registers 3

    .prologue
    .line 7281
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$25;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$14(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Z)V

    .line 7282
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass26 (com.jatodoshackers.returnsffh4v151.AppsActivity$26)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$26;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnPauseListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->_Pre_Downloader(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V
    .registers 2

    .prologue
    .line 7292
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$26;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPause()V
    .registers 3

    .prologue
    .line 7297
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$26;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$14(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Z)V

    .line 7298
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass27 (com.jatodoshackers.returnsffh4v151.AppsActivity$27)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$27;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->_Pre_Downloader(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V
    .registers 2

    .prologue
    .line 7308
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$27;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel()V
    .registers 5

    .prologue
    const/16 v3, 0x8

    const/4 v2, 0x0

    .line 7313
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$27;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    const-string v1, "end"

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->_Task(Ljava/lang/String;)V

    .line 7316
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$27;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$15(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    if-eqz v0, :cond_1b

    .line 7318
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$27;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$15(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 7324
    :cond_1b
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$27;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$16(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    if-eqz v0, :cond_35

    .line 7326
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$27;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$16(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 7330
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$27;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$16(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 7336
    :cond_35
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$27;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$17(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_46

    .line 7338
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$27;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$17(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 7342
    :cond_46
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass28 (com.jatodoshackers.returnsffh4v151.AppsActivity$28)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$28;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnProgressListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->_Pre_Downloader(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V
    .registers 2

    .prologue
    .line 7352
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$28;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgress(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Progress;)V
    .registers 15

    .prologue
    const/4 v12, 0x0

    const-wide/16 v0, 0x64

    const-wide/16 v2, 0x0

    .line 7360
    iget-wide v6, p1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Progress;->currentBytes:J

    .line 7364
    iget-wide v8, p1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Progress;->totalBytes:J

    .line 7371
    cmp-long v4, v8, v2

    if-lez v4, :cond_6a

    .line 7374
    mul-long v4, v6, v0

    div-long/2addr v4, v8

    .line 7382
    cmp-long v10, v4, v0

    if-lez v10, :cond_8f

    .line 7388
    :goto_14
    cmp-long v4, v0, v2

    if-gez v4, :cond_19

    move-wide v0, v2

    .line 7394
    :cond_19
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$28;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    .line 7395
    long-to-int v5, v0

    int-to-double v10, v5

    .line 7394
    invoke-static {v4, v10, v11}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$18(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;D)V

    .line 7398
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$28;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v4}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$17(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/TextView;

    move-result-object v4

    if-eqz v4, :cond_33

    .line 7400
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$28;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v4}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$17(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/TextView;

    move-result-object v4

    .line 7401
    const/16 v5, 0x8

    .line 7400
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 7406
    :cond_33
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$28;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v4}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$15(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/ProgressBar;

    move-result-object v4

    if-eqz v4, :cond_44

    .line 7408
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$28;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v4}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$15(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/ProgressBar;

    move-result-object v4

    invoke-virtual {v4, v12}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 7414
    :cond_44
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$28;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v4}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$16(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/ProgressBar;

    move-result-object v4

    if-eqz v4, :cond_6a

    .line 7416
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$28;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v4}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$16(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/ProgressBar;

    move-result-object v4

    invoke-virtual {v4, v12}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 7420
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$28;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v4}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$16(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/ProgressBar;

    move-result-object v4

    .line 7421
    const/16 v5, 0x64

    .line 7420
    invoke-virtual {v4, v5}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 7424
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$28;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v4}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$16(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/ProgressBar;

    move-result-object v4

    .line 7425
    long-to-int v0, v0

    .line 7424
    invoke-virtual {v4, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 7435
    :cond_6a
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$28;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    .line 7436
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$28;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    .line 7437
    long-to-double v4, v6

    .line 7436
    invoke-virtual {v1, v4, v5}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->_SizeFormat(D)Ljava/lang/String;

    move-result-object v1

    .line 7435
    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$19(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Ljava/lang/String;)V

    .line 7445
    cmp-long v0, v8, v2

    if-lez v0, :cond_87

    .line 7447
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$28;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    .line 7448
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$28;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    .line 7449
    long-to-double v2, v8

    .line 7448
    invoke-virtual {v1, v2, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->_SizeFormat(D)Ljava/lang/String;

    move-result-object v1

    .line 7447
    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$20(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Ljava/lang/String;)V

    .line 7457
    :goto_86
    return-void

    .line 7454
    :cond_87
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$28;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    .line 7455
    const-string v1, "Desconhecido"

    .line 7454
    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$20(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Ljava/lang/String;)V

    goto :goto_86

    :cond_8f
    move-wide v0, v4

    goto :goto_14
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass29 (com.jatodoshackers.returnsffh4v151.AppsActivity$29)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnDownloadListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->_Pre_Downloader(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

.field private final synthetic val$arquivoFinal:Ljava/io/File;

.field private final synthetic val$deveInstalar:Z


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Ljava/io/File;Z)V
    .registers 4

    .prologue
    .line 7467
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->val$arquivoFinal:Ljava/io/File;

    iput-boolean p3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->val$deveInstalar:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDownloadComplete()V
    .registers 5

    .prologue
    const/16 v3, 0x8

    const/4 v2, 0x0

    .line 7472
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    const-string v1, "end"

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->_Task(Ljava/lang/String;)V

    .line 7475
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$15(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    if-eqz v0, :cond_1b

    .line 7477
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$15(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 7483
    :cond_1b
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$16(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    if-eqz v0, :cond_35

    .line 7485
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$16(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 7489
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$16(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 7495
    :cond_35
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$17(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_56

    .line 7497
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$17(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 7501
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    .line 7502
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$17(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/TextView;

    move-result-object v1

    .line 7503
    const-wide v2, 0x407f400000000000L    # 500.0

    .line 7501
    invoke-virtual {v0, v1, v2, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->_ViewFadeIn(Landroid/view/View;D)V

    .line 7512
    :cond_56
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->val$arquivoFinal:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_7d

    .line 7515
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 7516
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "O download terminou, mas o arquivo n\u00e3o foi encontrado.\n\n"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 7517
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->val$arquivoFinal:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 7516
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 7514
    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 7577
    :goto_7c
    return-void

    .line 7528
    :cond_7d
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->val$arquivoFinal:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_91

    .line 7531
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 7532
    const-string v1, "O arquivo baixado \u00e9 inv\u00e1lido."

    .line 7530
    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_7c

    .line 7543
    :cond_91
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->val$arquivoFinal:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_b0

    .line 7546
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 7547
    const-string v1, "O arquivo baixado est\u00e1 vazio ou corrompido."

    .line 7545
    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 7553
    :try_start_a8
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->val$arquivoFinal:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_ad
    .catch Ljava/lang/Exception; {:try_start_a8 .. :try_end_ad} :catch_ae

    goto :goto_7c

    :catch_ae
    move-exception v0

    goto :goto_7c

    .line 7567
    :cond_b0
    iget-boolean v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->val$deveInstalar:Z

    if-eqz v0, :cond_c0

    .line 7569
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    .line 7570
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->val$arquivoFinal:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    .line 7569
    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->_Install(Ljava/lang/String;)V

    goto :goto_7c

    .line 7575
    :cond_c0
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->_DialogDataBaixado()V

    goto :goto_7c
.end method

.method public onError(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;)V
    .registers 6

    .prologue
    const/16 v3, 0x8

    const/4 v2, 0x0

    .line 7589
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    const-string v1, "end"

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->_Task(Ljava/lang/String;)V

    .line 7592
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$15(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    if-eqz v0, :cond_1b

    .line 7594
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$15(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 7600
    :cond_1b
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$16(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    if-eqz v0, :cond_35

    .line 7602
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$16(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 7606
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$16(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 7612
    :cond_35
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$17(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_46

    .line 7614
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$17(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 7621
    :cond_46
    const-string v0, "Unknown error"

    .line 7629
    if-eqz p1, :cond_74

    .line 7630
    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;->isServerError()Z

    move-result v1

    if-eqz v1, :cond_74

    .line 7634
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Server Error: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 7635
    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;->getServerErrorMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 7634
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 7639
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 7640
    const-string v2, "Ocorreu um erro no servidor."

    .line 7638
    invoke-static {v1, v2}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 7725
    :goto_6e
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v1, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$22(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Ljava/lang/String;)V

    .line 7727
    return-void

    .line 7649
    :cond_74
    if-eqz p1, :cond_d9

    .line 7650
    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;->isConnectionError()Z

    move-result v1

    if-eqz v1, :cond_d9

    .line 7654
    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;->getConnectionException()Ljava/lang/Throwable;

    move-result-object v0

    .line 7657
    if-eqz v0, :cond_d6

    .line 7660
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Connection Error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 7661
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 7660
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 7671
    :goto_95
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 7672
    const-string v2, "Sem internet"

    .line 7670
    invoke-static {v1, v2}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 7678
    :try_start_a0
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$21(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 7679
    const-string v2, "465"

    .line 7678
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 7683
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$21(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 7684
    const-string v2, "Ocorreu um erro em nosso sistema. Talvez seja uma falha na sua conex\u00e3o. Se n\u00e3o for o caso, o problema pode estar em nossa rede :("

    .line 7683
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 7690
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$21(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 7691
    const-string v2, "Ok"

    .line 7692
    new-instance v3, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29$1;

    invoke-direct {v3, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;)V

    .line 7690
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 7706
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$21(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V
    :try_end_d3
    .catch Ljava/lang/Exception; {:try_start_a0 .. :try_end_d3} :catch_d4

    goto :goto_6e

    .line 7716
    :catch_d4
    move-exception v1

    goto :goto_6e

    .line 7666
    :cond_d6
    const-string v0, "Connection Error"

    goto :goto_95

    .line 7719
    :cond_d9
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 7720
    const-string v2, "N\u00e3o foi poss\u00edvel realizar o download."

    .line 7718
    invoke-static {v1, v2}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_6e
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass29.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.AppsActivity$29$1)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29$1;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;->onError(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;)V
    .registers 2

    .prologue
    .line 7692
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$29;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .prologue
    .line 7700
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 7701
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass3 (com.jatodoshackers.returnsffh4v151.AppsActivity$3)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->initialize(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V
    .registers 2

    .prologue
    .line 314
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
    .registers 2

    .prologue
    .line 314
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    return-object v0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .prologue
    .line 317
    new-instance v0, Landroid/widget/PopupMenu;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$2(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/ImageView;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 319
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v1

    .line 320
    const-string v2, "YouTube"

    invoke-interface {v1, v2}, Landroid/view/Menu;->add(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 321
    const-string v2, "Instagram"

    invoke-interface {v1, v2}, Landroid/view/Menu;->add(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 322
    const-string v2, "Detalhes"

    invoke-interface {v1, v2}, Landroid/view/Menu;->add(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 323
    const-string v2, "Sair"

    invoke-interface {v1, v2}, Landroid/view/Menu;->add(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 325
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3$1;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;)V

    invoke-virtual {v0, v1}, Landroid/widget/PopupMenu;->setOnMenuItemClickListener(Landroid/widget/PopupMenu$OnMenuItemClickListener;)V

    .line 366
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->show()V

    .line 367
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass3.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.AppsActivity$3$1)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3$1;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Landroid/widget/PopupMenu$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;)V
    .registers 2

    .prologue
    .line 325
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .registers 9

    .prologue
    const/4 v3, 0x1

    .line 328
    invoke-interface {p1}, Landroid/view/MenuItem;->getTitle()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_12c

    .line 362
    :cond_10
    :goto_10
    const/4 v0, 0x0

    :goto_11
    return v0

    .line 328
    :sswitch_12
    const-string v1, "Sair"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    goto :goto_10

    :sswitch_1b
    const-string v1, "YouTube"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 330
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;->access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$3(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "android.intent.action.VIEW"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 331
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;->access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$3(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "https://youtube.com/@jatomods"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 332
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;->access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;->access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    move-result-object v1

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$3(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->startActivity(Landroid/content/Intent;)V

    move v0, v3

    .line 333
    goto :goto_11

    .line 328
    :sswitch_5a
    const-string v1, "Detalhes"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 340
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;->access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v4

    .line 341
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;->access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b006d

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 342
    invoke-virtual {v4, v2}, Landroid/app/AlertDialog;->setView(Landroid/view/View;)V

    .line 343
    invoke-virtual {v4}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v1, 0x106000d

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 345
    const v0, 0x7f0803c3

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 347
    const v1, 0x7f080393

    invoke-virtual {v2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 349
    const v5, 0x7f0803ac

    invoke-virtual {v2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 350
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;

    invoke-static {v5}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;->access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    move-result-object v5

    invoke-virtual {v5}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    const-string v6, "dataatualizada"

    invoke-virtual {v5, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 351
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;->access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v5, "datadelancamento"

    invoke-virtual {v0, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 352
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;->access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    move-result-object v0

    const-string v1, "#9E9E9E"

    const-string v5, "#FF202635"

    invoke-virtual {v0, v2, v1, v5}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->_ripple_on_linear(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 353
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3$1$1;

    invoke-direct {v0, p0, v4}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3$1$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3$1;Landroid/app/AlertDialog;)V

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 359
    invoke-virtual {v4}, Landroid/app/AlertDialog;->show()V

    move v0, v3

    .line 360
    goto/16 :goto_11

    .line 328
    :sswitch_ec
    const-string v1, "Instagram"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 335
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;->access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$4(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "android.intent.action.VIEW"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 336
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;->access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$4(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "https://instagram.com/jatomods"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 337
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;->access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;->access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    move-result-object v1

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$4(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->startActivity(Landroid/content/Intent;)V

    move v0, v3

    .line 338
    goto/16 :goto_11

    .line 328
    :sswitch_data_12c
    .sparse-switch
        0x273417 -> :sswitch_12
        0x280d3723 -> :sswitch_1b
        0x422106f8 -> :sswitch_5a
        0x792b2792 -> :sswitch_ec
    .end sparse-switch
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass3.AnonymousClass1.ViewOnClickListenerC00141 (com.jatodoshackers.returnsffh4v151.AppsActivity$3$1$1)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3$1$1;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3$1;->onMenuItemClick(Landroid/view/MenuItem;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3$1;

.field private final synthetic val$inf:Landroid/app/AlertDialog;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3$1;Landroid/app/AlertDialog;)V
    .registers 3

    .prologue
    .line 353
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3$1$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3$1;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3$1$1;->val$inf:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 356
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$3$1$1;->val$inf:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 357
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass30 (com.jatodoshackers.returnsffh4v151.AppsActivity$30)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$30;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->_DialogDataBaixado()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V
    .registers 2

    .prologue
    .line 8257
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$30;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .prologue
    .line 8261
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass31 (com.jatodoshackers.returnsffh4v151.AppsActivity$31)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$31;
.super Ljava/util/TimerTask;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->_checkdows()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V
    .registers 2

    .prologue
    .line 8269
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$31;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$31;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
    .registers 2

    .prologue
    .line 8269
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$31;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    return-object v0
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 8272
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$31;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$31$1;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$31$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$31;)V

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 8283
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass31.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.AppsActivity$31$1)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$31$1;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity$31;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$31;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$31;)V
    .registers 2

    .prologue
    .line 8272
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$31$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$31;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 8275
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$31$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$31;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$31;->access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$31;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$31$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$31;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$31;->access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$31;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    move-result-object v1

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "nomepath"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->isExistFile(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_33

    .line 8276
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$31$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$31;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$31;->access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$31;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$23(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 8281
    :goto_32
    return-void

    .line 8278
    :cond_33
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$31$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$31;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$31;->access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$31;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$23(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 8279
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$31$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$31;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$31;->access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$31;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->makeDir(Ljava/lang/String;)V

    goto :goto_32
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass4 (com.jatodoshackers.returnsffh4v151.AppsActivity$4)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$4;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->initialize(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V
    .registers 2

    .prologue
    .line 370
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$4;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .prologue
    .line 373
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$4;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$5(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$4;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 374
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$4;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$5(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "icon"

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$4;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "imagemurl"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 375
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$4;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$4;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$5(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;

    move-result-object v1

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$4;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$6(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/widget/ImageView;

    move-result-object v2

    const-string v3, "im"

    invoke-virtual {v0, v1, v2, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->_StartTransitionActivity(Landroid/content/Intent;Landroid/view/View;Ljava/lang/String;)V

    .line 376
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass5 (com.jatodoshackers.returnsffh4v151.AppsActivity$5)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$5;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->initialize(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V
    .registers 2

    .prologue
    .line 379
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .prologue
    .line 382
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$7(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "android.intent.action.VIEW"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 383
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$7(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "linkvideo"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 384
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$7(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->startActivity(Landroid/content/Intent;)V

    .line 385
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass6 (com.jatodoshackers.returnsffh4v151.AppsActivity$6)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$6;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->initialize(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V
    .registers 2

    .prologue
    .line 388
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$6;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .prologue
    .line 392
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass7 (com.jatodoshackers.returnsffh4v151.AppsActivity$7)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$7;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->initialize(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V
    .registers 2

    .prologue
    .line 395
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$7;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .prologue
    .line 401
    const-string v0, "package:"

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$7;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "game"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$7;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.DELETE"

    invoke-direct {v2, v3, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-static {v1, v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$8(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;Landroid/content/Intent;)V

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$7;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$7;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$9(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->startActivity(Landroid/content/Intent;)V

    .line 403
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass8 (com.jatodoshackers.returnsffh4v151.AppsActivity$8)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$8;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->initialize(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V
    .registers 2

    .prologue
    .line 406
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$8;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .prologue
    .line 410
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AnonymousClass9 (com.jatodoshackers.returnsffh4v151.AppsActivity$9)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$9;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->initialize(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V
    .registers 2

    .prologue
    .line 413
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .prologue
    .line 416
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$10(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 417
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$10(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "appnome"

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "nomeapp"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 418
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$10(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "lancamento"

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "datadelancamento"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 419
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$10(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "atualizado"

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "dataatualizada"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 420
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$10(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "novidades"

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "textonovidades"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 421
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->access$10(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->startActivity(Landroid/content/Intent;)V

    .line 422
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.AppDbHelper (com.jatodoshackers.returnsffh4v151.AppsActivity$AppDbHelper)
.class public Lcom/jatodoshackers/returnsffh4v151/AppsActivity$AppDbHelper;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DbHelper;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AppDbHelper"
.end annotation


# static fields
.field public static final TABLE_NAME:Ljava/lang/String; = "prdownloader"


# instance fields
.field private final db:Landroid/database/sqlite/SQLiteDatabase;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .prologue
    .line 4763
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4764
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DatabaseOpenHelper;

    invoke-direct {v0, p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DatabaseOpenHelper;-><init>(Landroid/content/Context;)V

    .line 4765
    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DatabaseOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$AppDbHelper;->db:Landroid/database/sqlite/SQLiteDatabase;

    .line 4766
    return-void
.end method


# virtual methods
.method public clear()V
    .registers 5

    .prologue
    .line 4892
    :try_start_0
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$AppDbHelper;->db:Landroid/database/sqlite/SQLiteDatabase;

    const-string v1, "prdownloader"

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_a

    .line 4896
    :goto_9
    return-void

    .line 4893
    :catch_a
    move-exception v0

    .line 4894
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_9
.end method

.method public find(I)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;
    .registers 8

    .prologue
    const/4 v2, 0x0

    .line 4770
    .line 4773
    :try_start_1
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$AppDbHelper;->db:Landroid/database/sqlite/SQLiteDatabase;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "SELECT * FROM prdownloader WHERE id = "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 4774
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    .line 4773
    invoke-virtual {v0, v1, v3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_16} :catch_88
    .catchall {:try_start_1 .. :try_end_16} :catchall_94

    move-result-object v3

    .line 4775
    if-eqz v3, :cond_a3

    :try_start_19
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_a3

    .line 4776
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;

    invoke-direct {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;-><init>()V
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_24} :catch_9e
    .catchall {:try_start_19 .. :try_end_24} :catchall_9c

    .line 4777
    :try_start_24
    invoke-virtual {v0, p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->setId(I)V

    .line 4778
    const-string v1, "url"

    invoke-interface {v3, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v3, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->setUrl(Ljava/lang/String;)V

    .line 4779
    const-string v1, "etag"

    invoke-interface {v3, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v3, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->setETag(Ljava/lang/String;)V

    .line 4780
    const-string v1, "dir_path"

    invoke-interface {v3, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v3, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->setDirPath(Ljava/lang/String;)V

    .line 4781
    const-string v1, "file_name"

    invoke-interface {v3, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v3, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->setFileName(Ljava/lang/String;)V

    .line 4782
    const-string v1, "total_bytes"

    invoke-interface {v3, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v3, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->setTotalBytes(J)V

    .line 4783
    const-string v1, "downloaded_bytes"

    invoke-interface {v3, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v3, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->setDownloadedBytes(J)V

    .line 4784
    const-string v1, "last_modified_at"

    invoke-interface {v3, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v3, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->setLastModifiedAt(J)V
    :try_end_82
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_82} :catch_a1
    .catchall {:try_start_24 .. :try_end_82} :catchall_9c

    .line 4789
    :goto_82
    if-eqz v3, :cond_87

    .line 4790
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 4793
    :cond_87
    :goto_87
    return-object v0

    .line 4786
    :catch_88
    move-exception v1

    move-object v0, v2

    move-object v3, v2

    .line 4787
    :goto_8b
    :try_start_8b
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_8e
    .catchall {:try_start_8b .. :try_end_8e} :catchall_9c

    .line 4789
    if-eqz v3, :cond_87

    .line 4790
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    goto :goto_87

    .line 4788
    :catchall_94
    move-exception v0

    move-object v3, v2

    .line 4789
    :goto_96
    if-eqz v3, :cond_9b

    .line 4790
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 4792
    :cond_9b
    throw v0

    .line 4788
    :catchall_9c
    move-exception v0

    goto :goto_96

    .line 4786
    :catch_9e
    move-exception v1

    move-object v0, v2

    goto :goto_8b

    :catch_a1
    move-exception v1

    goto :goto_8b

    :cond_a3
    move-object v0, v2

    goto :goto_82
.end method

.method public getUnwantedModels(I)Ljava/util/List;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List",
            "<",
            "Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 4857
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 4860
    mul-int/lit8 v0, p1, 0x18

    mul-int/lit8 v0, v0, 0x3c

    mul-int/lit8 v0, v0, 0x3c

    int-to-long v4, v0

    const-wide/16 v6, 0x3e8

    mul-long/2addr v4, v6

    .line 4861
    :try_start_10
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sub-long v4, v6, v4

    .line 4862
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$AppDbHelper;->db:Landroid/database/sqlite/SQLiteDatabase;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "SELECT * FROM prdownloader WHERE last_modified_at <= "

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 4863
    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    .line 4862
    invoke-virtual {v0, v3, v4}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 4864
    if-eqz v1, :cond_aa

    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_aa

    .line 4866
    :cond_34
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;

    invoke-direct {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;-><init>()V

    .line 4867
    const-string v3, "id"

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->setId(I)V

    .line 4868
    const-string v3, "url"

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->setUrl(Ljava/lang/String;)V

    .line 4869
    const-string v3, "etag"

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->setETag(Ljava/lang/String;)V

    .line 4870
    const-string v3, "dir_path"

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->setDirPath(Ljava/lang/String;)V

    .line 4871
    const-string v3, "file_name"

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->setFileName(Ljava/lang/String;)V

    .line 4872
    const-string v3, "total_bytes"

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->setTotalBytes(J)V

    .line 4873
    const-string v3, "downloaded_bytes"

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->setDownloadedBytes(J)V

    .line 4874
    const-string v3, "last_modified_at"

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->setLastModifiedAt(J)V

    .line 4876
    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4877
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z
    :try_end_a7
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_a7} :catch_b0
    .catchall {:try_start_10 .. :try_end_a7} :catchall_ba

    move-result v0

    if-nez v0, :cond_34

    .line 4882
    :cond_aa
    if-eqz v1, :cond_af

    .line 4883
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 4886
    :cond_af
    :goto_af
    return-object v2

    .line 4879
    :catch_b0
    move-exception v0

    .line 4880
    :try_start_b1
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_b4
    .catchall {:try_start_b1 .. :try_end_b4} :catchall_ba

    .line 4882
    if-eqz v1, :cond_af

    .line 4883
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    goto :goto_af

    .line 4881
    :catchall_ba
    move-exception v0

    .line 4882
    if-eqz v1, :cond_c0

    .line 4883
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 4885
    :cond_c0
    throw v0
.end method

.method public insert(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;)V
    .registers 6

    .prologue
    .line 4799
    :try_start_0
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 4800
    const-string v1, "id"

    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 4801
    const-string v1, "url"

    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->getUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 4802
    const-string v1, "etag"

    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->getETag()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 4803
    const-string v1, "dir_path"

    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->getDirPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 4804
    const-string v1, "file_name"

    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->getFileName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 4805
    const-string v1, "total_bytes"

    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->getTotalBytes()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 4806
    const-string v1, "downloaded_bytes"

    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->getDownloadedBytes()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 4807
    const-string v1, "last_modified_at"

    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->getLastModifiedAt()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 4808
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$AppDbHelper;->db:Landroid/database/sqlite/SQLiteDatabase;

    const-string v2, "prdownloader"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3, v0}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J
    :try_end_65
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_65} :catch_66

    .line 4812
    :goto_65
    return-void

    .line 4809
    :catch_66
    move-exception v0

    .line 4810
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_65
.end method

.method public remove(I)V
    .registers 5

    .prologue
    .line 4848
    :try_start_0
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$AppDbHelper;->db:Landroid/database/sqlite/SQLiteDatabase;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "DELETE FROM prdownloader WHERE id = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 4849
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 4848
    invoke-virtual {v0, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_14} :catch_15

    .line 4853
    :goto_14
    return-void

    .line 4850
    :catch_15
    move-exception v0

    .line 4851
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_14
.end method

.method public update(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;)V
    .registers 9

    .prologue
    .line 4817
    :try_start_0
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 4818
    const-string v1, "url"

    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->getUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 4819
    const-string v1, "etag"

    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->getETag()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 4820
    const-string v1, "dir_path"

    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->getDirPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 4821
    const-string v1, "file_name"

    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->getFileName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 4822
    const-string v1, "total_bytes"

    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->getTotalBytes()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 4823
    const-string v1, "downloaded_bytes"

    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->getDownloadedBytes()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 4824
    const-string v1, "last_modified_at"

    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->getLastModifiedAt()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 4825
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$AppDbHelper;->db:Landroid/database/sqlite/SQLiteDatabase;

    const-string v2, "prdownloader"

    const-string v3, "id = ? "

    .line 4826
    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->getId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    .line 4825
    invoke-virtual {v1, v2, v0, v3, v4}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_67
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_67} :catch_68

    .line 4830
    :goto_67
    return-void

    .line 4827
    :catch_68
    move-exception v0

    .line 4828
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_67
.end method

.method public updateProgress(IJJ)V
    .registers 14

    .prologue
    .line 4835
    :try_start_0
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 4836
    const-string v1, "downloaded_bytes"

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 4837
    const-string v1, "last_modified_at"

    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 4838
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$AppDbHelper;->db:Landroid/database/sqlite/SQLiteDatabase;

    const-string v2, "prdownloader"

    const-string v3, "id = ? "

    .line 4839
    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    .line 4838
    invoke-virtual {v1, v2, v0, v3, v4}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_2a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_2a} :catch_2b

    .line 4843
    :goto_2a
    return-void

    .line 4840
    :catch_2b
    move-exception v0

    .line 4841
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_2a
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.ComponentHolder (com.jatodoshackers.returnsffh4v151.AppsActivity$ComponentHolder)
.class public Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;
.super Ljava/lang/Object;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ComponentHolder"
.end annotation


# static fields
.field private static final INSTANCE:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;


# instance fields
.field private connectTimeout:I

.field private dbHelper:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DbHelper;

.field private httpClient:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

.field private readTimeout:I

.field private userAgent:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 5295
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;

    invoke-direct {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;-><init>()V

    sput-object v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->INSTANCE:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 5293
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;
    .registers 1

    .prologue
    .line 5303
    sget-object v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->INSTANCE:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;

    return-object v0
.end method


# virtual methods
.method public getConnectTimeout()I
    .registers 3

    .prologue
    .line 5329
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->connectTimeout:I

    if-nez v0, :cond_10

    .line 5330
    const-class v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;

    monitor-enter v1

    .line 5331
    :try_start_7
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->connectTimeout:I

    if-nez v0, :cond_f

    .line 5332
    const/16 v0, 0x4e20

    iput v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->connectTimeout:I

    .line 5330
    :cond_f
    monitor-exit v1
    :try_end_10
    .catchall {:try_start_7 .. :try_end_10} :catchall_13

    .line 5336
    :cond_10
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->connectTimeout:I

    return v0

    .line 5330
    :catchall_13
    move-exception v0

    :try_start_14
    monitor-exit v1
    :try_end_15
    .catchall {:try_start_14 .. :try_end_15} :catchall_13

    throw v0
.end method

.method public getDbHelper()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DbHelper;
    .registers 3

    .prologue
    .line 5351
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->dbHelper:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DbHelper;

    if-nez v0, :cond_13

    .line 5352
    const-class v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;

    monitor-enter v1

    .line 5353
    :try_start_7
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->dbHelper:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DbHelper;

    if-nez v0, :cond_12

    .line 5354
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$NoOpsDbHelper;

    invoke-direct {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$NoOpsDbHelper;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->dbHelper:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DbHelper;

    .line 5352
    :cond_12
    monitor-exit v1
    :try_end_13
    .catchall {:try_start_7 .. :try_end_13} :catchall_16

    .line 5358
    :cond_13
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->dbHelper:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DbHelper;

    return-object v0

    .line 5352
    :catchall_16
    move-exception v0

    :try_start_17
    monitor-exit v1
    :try_end_18
    .catchall {:try_start_17 .. :try_end_18} :catchall_16

    throw v0
.end method

.method public getHttpClient()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;
    .registers 3

    .prologue
    .line 5362
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->httpClient:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

    if-nez v0, :cond_13

    .line 5363
    const-class v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;

    monitor-enter v1

    .line 5364
    :try_start_7
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->httpClient:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

    if-nez v0, :cond_12

    .line 5365
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DefaultHttpClient;

    invoke-direct {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DefaultHttpClient;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->httpClient:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

    .line 5363
    :cond_12
    monitor-exit v1
    :try_end_13
    .catchall {:try_start_7 .. :try_end_13} :catchall_1a

    .line 5369
    :cond_13
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->httpClient:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

    invoke-interface {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;->clone()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

    move-result-object v0

    return-object v0

    .line 5363
    :catchall_1a
    move-exception v0

    :try_start_1b
    monitor-exit v1
    :try_end_1c
    .catchall {:try_start_1b .. :try_end_1c} :catchall_1a

    throw v0
.end method

.method public getReadTimeout()I
    .registers 3

    .prologue
    .line 5318
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->readTimeout:I

    if-nez v0, :cond_10

    .line 5319
    const-class v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;

    monitor-enter v1

    .line 5320
    :try_start_7
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->readTimeout:I

    if-nez v0, :cond_f

    .line 5321
    const/16 v0, 0x4e20

    iput v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->readTimeout:I

    .line 5319
    :cond_f
    monitor-exit v1
    :try_end_10
    .catchall {:try_start_7 .. :try_end_10} :catchall_13

    .line 5325
    :cond_10
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->readTimeout:I

    return v0

    .line 5319
    :catchall_13
    move-exception v0

    :try_start_14
    monitor-exit v1
    :try_end_15
    .catchall {:try_start_14 .. :try_end_15} :catchall_13

    throw v0
.end method

.method public getUserAgent()Ljava/lang/String;
    .registers 3

    .prologue
    .line 5340
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->userAgent:Ljava/lang/String;

    if-nez v0, :cond_10

    .line 5341
    const-class v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;

    monitor-enter v1

    .line 5342
    :try_start_7
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->userAgent:Ljava/lang/String;

    if-nez v0, :cond_f

    .line 5343
    const-string v0, "PRDownloader"

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->userAgent:Ljava/lang/String;

    .line 5341
    :cond_f
    monitor-exit v1
    :try_end_10
    .catchall {:try_start_7 .. :try_end_10} :catchall_13

    .line 5347
    :cond_10
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->userAgent:Ljava/lang/String;

    return-object v0

    .line 5341
    :catchall_13
    move-exception v0

    :try_start_14
    monitor-exit v1
    :try_end_15
    .catchall {:try_start_14 .. :try_end_15} :catchall_13

    throw v0
.end method

.method public init(Landroid/content/Context;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig;)V
    .registers 4

    .prologue
    .line 5307
    invoke-virtual {p2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig;->getReadTimeout()I

    move-result v0

    iput v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->readTimeout:I

    .line 5308
    invoke-virtual {p2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig;->getConnectTimeout()I

    move-result v0

    iput v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->connectTimeout:I

    .line 5309
    invoke-virtual {p2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig;->getUserAgent()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->userAgent:Ljava/lang/String;

    .line 5310
    invoke-virtual {p2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig;->getHttpClient()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->httpClient:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

    .line 5311
    invoke-virtual {p2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig;->isDatabaseEnabled()Z

    move-result v0

    if-eqz v0, :cond_31

    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$AppDbHelper;

    invoke-direct {v0, p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$AppDbHelper;-><init>(Landroid/content/Context;)V

    :goto_23
    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->dbHelper:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DbHelper;

    .line 5312
    invoke-virtual {p2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig;->isDatabaseEnabled()Z

    move-result v0

    if-eqz v0, :cond_30

    .line 5313
    const/16 v0, 0x1e

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloader;->cleanUp(I)V

    .line 5315
    :cond_30
    return-void

    .line 5311
    :cond_31
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$NoOpsDbHelper;

    invoke-direct {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$NoOpsDbHelper;-><init>()V

    goto :goto_23
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.Constants (com.jatodoshackers.returnsffh4v151.AppsActivity$Constants)
.class public final Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Constants;
.super Ljava/lang/Object;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Constants"
.end annotation


# static fields
.field public static final DEFAULT_CONNECT_TIMEOUT_IN_MILLS:I = 0x4e20

.field public static final DEFAULT_READ_TIMEOUT_IN_MILLS:I = 0x4e20

.field public static final DEFAULT_USER_AGENT:Ljava/lang/String; = "PRDownloader"

.field public static final ETAG:Ljava/lang/String; = "ETag"

.field public static final HTTP_PERMANENT_REDIRECT:I = 0x134

.field public static final HTTP_RANGE_NOT_SATISFIABLE:I = 0x1a0

.field public static final HTTP_TEMPORARY_REDIRECT:I = 0x133

.field public static final RANGE:Ljava/lang/String; = "Range"

.field public static final UPDATE:I = 0x1

.field public static final USER_AGENT:Ljava/lang/String; = "User-Agent"


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 6409
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6411
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.Core (com.jatodoshackers.returnsffh4v151.AppsActivity$Core)
.class public Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;
.super Ljava/lang/Object;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Core"
.end annotation


# static fields
.field private static instance:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;


# instance fields
.field private final executorSupplier:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ExecutorSupplier;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 4622
    const/4 v0, 0x0

    sput-object v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;->instance:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .prologue
    .line 4625
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4626
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DefaultExecutorSupplier;

    invoke-direct {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DefaultExecutorSupplier;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;->executorSupplier:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ExecutorSupplier;

    .line 4627
    return-void
.end method

.method public static getInstance()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;
    .registers 2

    .prologue
    .line 4630
    sget-object v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;->instance:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;

    if-nez v0, :cond_13

    .line 4631
    const-class v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;

    monitor-enter v1

    .line 4632
    :try_start_7
    sget-object v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;->instance:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;

    if-nez v0, :cond_12

    .line 4633
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;

    invoke-direct {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;-><init>()V

    sput-object v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;->instance:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;

    .line 4631
    :cond_12
    monitor-exit v1
    :try_end_13
    .catchall {:try_start_7 .. :try_end_13} :catchall_16

    .line 4637
    :cond_13
    sget-object v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;->instance:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;

    return-object v0

    .line 4631
    :catchall_16
    move-exception v0

    :try_start_17
    monitor-exit v1
    :try_end_18
    .catchall {:try_start_17 .. :try_end_18} :catchall_16

    throw v0
.end method

.method public static shutDown()V
    .registers 1

    .prologue
    .line 4645
    sget-object v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;->instance:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;

    if-eqz v0, :cond_7

    .line 4646
    const/4 v0, 0x0

    sput-object v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;->instance:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;

    .line 4648
    :cond_7
    return-void
.end method


# virtual methods
.method public getExecutorSupplier()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ExecutorSupplier;
    .registers 2

    .prologue
    .line 4641
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;->executorSupplier:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ExecutorSupplier;

    return-object v0
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.DatabaseOpenHelper (com.jatodoshackers.returnsffh4v151.AppsActivity$DatabaseOpenHelper)
.class public Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DatabaseOpenHelper;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DatabaseOpenHelper"
.end annotation


# static fields
.field private static final DATABASE_NAME:Ljava/lang/String; = "prdownloader.db"

.field private static final DATABASE_VERSION:I = 0x1


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 5

    .prologue
    .line 4905
    const-string v0, "prdownloader.db"

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {p0, p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    .line 4906
    return-void
.end method


# virtual methods
.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 3

    .prologue
    .line 4910
    const-string v0, "CREATE TABLE IF NOT EXISTS prdownloader( id INTEGER PRIMARY KEY, url VARCHAR, etag VARCHAR, dir_path VARCHAR, file_name VARCHAR, total_bytes INTEGER, downloaded_bytes INTEGER, last_modified_at INTEGER )"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 4921
    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .registers 4

    .prologue
    .line 4926
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.DbHelper (com.jatodoshackers.returnsffh4v151.AppsActivity$DbHelper)
.class public interface abstract Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DbHelper;
.super Ljava/lang/Object;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "DbHelper"
.end annotation


# virtual methods
.method public abstract clear()V
.end method

.method public abstract find(I)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;
.end method

.method public abstract getUnwantedModels(I)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List",
            "<",
            "Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;",
            ">;"
        }
    .end annotation
.end method

.method public abstract insert(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;)V
.end method

.method public abstract remove(I)V
.end method

.method public abstract update(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;)V
.end method

.method public abstract updateProgress(IJJ)V
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.DefaultExecutorSupplier (com.jatodoshackers.returnsffh4v151.AppsActivity$DefaultExecutorSupplier)
.class public Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DefaultExecutorSupplier;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ExecutorSupplier;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DefaultExecutorSupplier"
.end annotation


# static fields
.field private static final DEFAULT_MAX_NUM_THREADS:I


# instance fields
.field private final backgroundExecutor:Ljava/util/concurrent/Executor;

.field private final mainThreadExecutor:Ljava/util/concurrent/Executor;

.field private final networkExecutor:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadExecutor;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 4653
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DefaultExecutorSupplier;->DEFAULT_MAX_NUM_THREADS:I

    return-void
.end method

.method constructor <init>()V
    .registers 4

    .prologue
    .line 4658
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4659
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PriorityThreadFactory;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PriorityThreadFactory;-><init>(I)V

    .line 4660
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadExecutor;

    sget v2, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DefaultExecutorSupplier;->DEFAULT_MAX_NUM_THREADS:I

    invoke-direct {v1, v2, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadExecutor;-><init>(ILjava/util/concurrent/ThreadFactory;)V

    iput-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DefaultExecutorSupplier;->networkExecutor:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadExecutor;

    .line 4661
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DefaultExecutorSupplier;->backgroundExecutor:Ljava/util/concurrent/Executor;

    .line 4662
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$MainThreadExecutor;

    invoke-direct {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$MainThreadExecutor;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DefaultExecutorSupplier;->mainThreadExecutor:Ljava/util/concurrent/Executor;

    .line 4663
    return-void
.end method


# virtual methods
.method public forBackgroundTasks()Ljava/util/concurrent/Executor;
    .registers 2

    .prologue
    .line 4672
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DefaultExecutorSupplier;->backgroundExecutor:Ljava/util/concurrent/Executor;

    return-object v0
.end method

.method public forDownloadTasks()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadExecutor;
    .registers 2

    .prologue
    .line 4667
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DefaultExecutorSupplier;->networkExecutor:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadExecutor;

    return-object v0
.end method

.method public forMainThreadTasks()Ljava/util/concurrent/Executor;
    .registers 2

    .prologue
    .line 4677
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DefaultExecutorSupplier;->mainThreadExecutor:Ljava/util/concurrent/Executor;

    return-object v0
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.DefaultHttpClient (com.jatodoshackers.returnsffh4v151.AppsActivity$DefaultHttpClient)
.class public Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DefaultHttpClient;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DefaultHttpClient"
.end annotation


# instance fields
.field private connection:Ljava/net/URLConnection;


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 5104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5106
    return-void
.end method

.method private addHeaders(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)V
    .registers 7

    .prologue
    .line 5175
    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getHeaders()Ljava/util/HashMap;

    move-result-object v0

    .line 5176
    if-eqz v0, :cond_14

    .line 5177
    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    .line 5178
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_15

    .line 5188
    :cond_14
    return-void

    .line 5178
    :cond_15
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 5179
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 5180
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 5181
    if-eqz v0, :cond_e

    .line 5182
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 5183
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DefaultHttpClient;->connection:Ljava/net/URLConnection;

    invoke-virtual {v4, v1, v0}, Ljava/net/URLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2d
.end method


# virtual methods
.method public clone()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;
    .registers 2

    .prologue
    .line 5111
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DefaultHttpClient;

    invoke-direct {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DefaultHttpClient;-><init>()V

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .prologue
    .line 1
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DefaultHttpClient;->clone()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

    move-result-object v0

    return-object v0
.end method

.method public close()V
    .registers 1

    .prologue
    .line 5159
    return-void
.end method

.method public connect(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 5116
    new-instance v0, Ljava/net/URL;

    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DefaultHttpClient;->connection:Ljava/net/URLConnection;

    .line 5117
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DefaultHttpClient;->connection:Ljava/net/URLConnection;

    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getReadTimeout()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/net/URLConnection;->setReadTimeout(I)V

    .line 5118
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DefaultHttpClient;->connection:Ljava/net/URLConnection;

    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getConnectTimeout()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    .line 5119
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 5120
    const-string v1, "bytes=%d-"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getDownloadedBytes()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    aput-object v4, v2, v3

    .line 5119
    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 5121
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DefaultHttpClient;->connection:Ljava/net/URLConnection;

    const-string v2, "Range"

    invoke-virtual {v1, v2, v0}, Ljava/net/URLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 5122
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DefaultHttpClient;->connection:Ljava/net/URLConnection;

    const-string v1, "User-Agent"

    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getUserAgent()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/net/URLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 5123
    invoke-direct {p0, p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DefaultHttpClient;->addHeaders(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)V

    .line 5124
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DefaultHttpClient;->connection:Ljava/net/URLConnection;

    invoke-virtual {v0}, Ljava/net/URLConnection;->connect()V

    .line 5125
    return-void
.end method

.method public getContentLength()J
    .registers 3

    .prologue
    .line 5143
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DefaultHttpClient;->connection:Ljava/net/URLConnection;

    const-string v1, "Content-Length"

    invoke-virtual {v0, v1}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 5145
    :try_start_8
    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    :try_end_b
    .catch Ljava/lang/NumberFormatException; {:try_start_8 .. :try_end_b} :catch_d

    move-result-wide v0

    .line 5147
    :goto_c
    return-wide v0

    :catch_d
    move-exception v0

    const-wide/16 v0, -0x1

    goto :goto_c
.end method

.method public getErrorStream()Ljava/io/InputStream;
    .registers 2

    .prologue
    .line 5168
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DefaultHttpClient;->connection:Ljava/net/URLConnection;

    instance-of v0, v0, Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_f

    .line 5169
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DefaultHttpClient;->connection:Ljava/net/URLConnection;

    check-cast v0, Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v0

    .line 5171
    :goto_e
    return-object v0

    :cond_f
    const/4 v0, 0x0

    goto :goto_e
.end method

.method public getHeaderFields()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .prologue
    .line 5163
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DefaultHttpClient;->connection:Ljava/net/URLConnection;

    invoke-virtual {v0}, Ljava/net/URLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public getInputStream()Ljava/io/InputStream;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 5138
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DefaultHttpClient;->connection:Ljava/net/URLConnection;

    invoke-virtual {v0}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    return-object v0
.end method

.method public getResponseCode()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 5129
    const/4 v0, 0x0

    .line 5130
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DefaultHttpClient;->connection:Ljava/net/URLConnection;

    instance-of v1, v1, Ljava/net/HttpURLConnection;

    if-eqz v1, :cond_f

    .line 5131
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DefaultHttpClient;->connection:Ljava/net/URLConnection;

    check-cast v0, Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    .line 5133
    :cond_f
    return v0
.end method

.method public getResponseHeader(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 5153
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DefaultHttpClient;->connection:Ljava/net/URLConnection;

    invoke-virtual {v0, p1}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.DownloadExecutor (com.jatodoshackers.returnsffh4v151.AppsActivity$DownloadExecutor)
.class public Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadExecutor;
.super Ljava/util/concurrent/ThreadPoolExecutor;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DownloadExecutor"
.end annotation


# direct methods
.method constructor <init>(ILjava/util/concurrent/ThreadFactory;)V
    .registers 12

    .prologue
    .line 4684
    const-wide/16 v4, 0x0

    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 4685
    new-instance v7, Ljava/util/concurrent/PriorityBlockingQueue;

    invoke-direct {v7}, Ljava/util/concurrent/PriorityBlockingQueue;-><init>()V

    move-object v1, p0

    move v2, p1

    move v3, p1

    move-object v8, p2

    invoke-direct/range {v1 .. v8}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    .line 4686
    return-void
.end method


# virtual methods
.method public submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Runnable;",
            ")",
            "Ljava/util/concurrent/Future",
            "<*>;"
        }
    .end annotation

    .prologue
    .line 4690
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadFutureTask;

    check-cast p1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRunnable;

    invoke-direct {v0, p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadFutureTask;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRunnable;)V

    .line 4691
    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadExecutor;->execute(Ljava/lang/Runnable;)V

    .line 4692
    return-object v0
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.DownloadFutureTask (com.jatodoshackers.returnsffh4v151.AppsActivity$DownloadFutureTask)
.class public Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadFutureTask;
.super Ljava/util/concurrent/FutureTask;
.source "AppsActivity.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DownloadFutureTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/concurrent/FutureTask",
        "<",
        "Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRunnable;",
        ">;",
        "Ljava/lang/Comparable",
        "<",
        "Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadFutureTask;",
        ">;"
    }
.end annotation


# instance fields
.field private final runnable:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRunnable;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRunnable;)V
    .registers 3

    .prologue
    .line 4701
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/lang/Runnable;Ljava/lang/Object;)V

    .line 4702
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadFutureTask;->runnable:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRunnable;

    .line 4703
    return-void
.end method


# virtual methods
.method public compareTo(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadFutureTask;)I
    .registers 4

    .prologue
    .line 4707
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadFutureTask;->runnable:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRunnable;

    iget-object v0, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRunnable;->priority:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;

    .line 4708
    iget-object v1, p1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadFutureTask;->runnable:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRunnable;

    iget-object v1, v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRunnable;->priority:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;

    .line 4709
    if-ne v0, v1, :cond_14

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadFutureTask;->runnable:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRunnable;

    iget v0, v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRunnable;->sequence:I

    iget-object v1, p1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadFutureTask;->runnable:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRunnable;

    iget v1, v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRunnable;->sequence:I

    sub-int/2addr v0, v1

    :goto_13
    return v0

    :cond_14
    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;->ordinal()I

    move-result v1

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;->ordinal()I

    move-result v0

    sub-int v0, v1, v0

    goto :goto_13
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .registers 3

    .prologue
    .line 1
    check-cast p1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadFutureTask;

    invoke-virtual {p0, p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadFutureTask;->compareTo(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadFutureTask;)I

    move-result v0

    return v0
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.DownloadModel (com.jatodoshackers.returnsffh4v151.AppsActivity$DownloadModel)
.class public Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;
.super Ljava/lang/Object;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DownloadModel"
.end annotation


# static fields
.field static final DIR_PATH:Ljava/lang/String; = "dir_path"

.field static final DOWNLOADED_BYTES:Ljava/lang/String; = "downloaded_bytes"

.field static final ETAG:Ljava/lang/String; = "etag"

.field static final FILE_NAME:Ljava/lang/String; = "file_name"

.field static final ID:Ljava/lang/String; = "id"

.field static final LAST_MODIFIED_AT:Ljava/lang/String; = "last_modified_at"

.field static final TOTAL_BYTES:Ljava/lang/String; = "total_bytes"

.field static final URL:Ljava/lang/String; = "url"


# instance fields
.field private dirPath:Ljava/lang/String;

.field private downloadedBytes:J

.field private eTag:Ljava/lang/String;

.field private fileName:Ljava/lang/String;

.field private id:I

.field private lastModifiedAt:J

.field private totalBytes:J

.field private url:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 4947
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDirPath()Ljava/lang/String;
    .registers 2

    .prologue
    .line 4992
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->dirPath:Ljava/lang/String;

    return-object v0
.end method

.method public getDownloadedBytes()J
    .registers 3

    .prologue
    .line 5016
    iget-wide v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->downloadedBytes:J

    return-wide v0
.end method

.method public getETag()Ljava/lang/String;
    .registers 2

    .prologue
    .line 4984
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->eTag:Ljava/lang/String;

    return-object v0
.end method

.method public getFileName()Ljava/lang/String;
    .registers 2

    .prologue
    .line 5000
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->fileName:Ljava/lang/String;

    return-object v0
.end method

.method public getId()I
    .registers 2

    .prologue
    .line 4968
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->id:I

    return v0
.end method

.method public getLastModifiedAt()J
    .registers 3

    .prologue
    .line 5024
    iget-wide v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->lastModifiedAt:J

    return-wide v0
.end method

.method public getTotalBytes()J
    .registers 3

    .prologue
    .line 5008
    iget-wide v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->totalBytes:J

    return-wide v0
.end method

.method public getUrl()Ljava/lang/String;
    .registers 2

    .prologue
    .line 4976
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->url:Ljava/lang/String;

    return-object v0
.end method

.method public setDirPath(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 4996
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->dirPath:Ljava/lang/String;

    .line 4997
    return-void
.end method

.method public setDownloadedBytes(J)V
    .registers 4

    .prologue
    .line 5020
    iput-wide p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->downloadedBytes:J

    .line 5021
    return-void
.end method

.method public setETag(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 4988
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->eTag:Ljava/lang/String;

    .line 4989
    return-void
.end method

.method public setFileName(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 5004
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->fileName:Ljava/lang/String;

    .line 5005
    return-void
.end method

.method public setId(I)V
    .registers 2

    .prologue
    .line 4972
    iput p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->id:I

    .line 4973
    return-void
.end method

.method public setLastModifiedAt(J)V
    .registers 4

    .prologue
    .line 5028
    iput-wide p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->lastModifiedAt:J

    .line 5029
    return-void
.end method

.method public setTotalBytes(J)V
    .registers 4

    .prologue
    .line 5012
    iput-wide p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->totalBytes:J

    .line 5013
    return-void
.end method

.method public setUrl(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 4980
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->url:Ljava/lang/String;

    .line 4981
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.DownloadRequest (com.jatodoshackers.returnsffh4v151.AppsActivity$DownloadRequest)
.class public Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;
.super Ljava/lang/Object;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DownloadRequest"
.end annotation


# instance fields
.field private connectTimeout:I

.field private dirPath:Ljava/lang/String;

.field private downloadId:I

.field private downloadedBytes:J

.field private fileName:Ljava/lang/String;

.field private future:Ljava/util/concurrent/Future;

.field private headerMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private onCancelListener:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnCancelListener;

.field private onDownloadListener:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnDownloadListener;

.field private onPauseListener:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnPauseListener;

.field private onProgressListener:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnProgressListener;

.field private onStartOrResumeListener:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnStartOrResumeListener;

.field private priority:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;

.field private readTimeout:I

.field private sequenceNumber:I

.field private status:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

.field private tag:Ljava/lang/Object;

.field private totalBytes:J

.field private url:Ljava/lang/String;

.field private userAgent:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;)V
    .registers 3

    .prologue
    .line 5912
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5913
    iget-object v0, p1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;->url:Ljava/lang/String;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->url:Ljava/lang/String;

    .line 5914
    iget-object v0, p1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;->dirPath:Ljava/lang/String;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->dirPath:Ljava/lang/String;

    .line 5915
    iget-object v0, p1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;->fileName:Ljava/lang/String;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->fileName:Ljava/lang/String;

    .line 5916
    iget-object v0, p1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;->headerMap:Ljava/util/HashMap;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->headerMap:Ljava/util/HashMap;

    .line 5917
    iget-object v0, p1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;->priority:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->priority:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;

    .line 5918
    iget-object v0, p1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;->tag:Ljava/lang/Object;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->tag:Ljava/lang/Object;

    .line 5920
    iget v0, p1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;->readTimeout:I

    if-eqz v0, :cond_30

    .line 5921
    iget v0, p1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;->readTimeout:I

    .line 5919
    :goto_21
    iput v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->readTimeout:I

    .line 5924
    iget v0, p1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;->connectTimeout:I

    if-eqz v0, :cond_35

    .line 5925
    iget v0, p1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;->connectTimeout:I

    .line 5923
    :goto_29
    iput v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->connectTimeout:I

    .line 5927
    iget-object v0, p1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;->userAgent:Ljava/lang/String;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->userAgent:Ljava/lang/String;

    .line 5928
    return-void

    .line 5922
    :cond_30
    invoke-direct {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getReadTimeoutFromConfig()I

    move-result v0

    goto :goto_21

    .line 5926
    :cond_35
    invoke-direct {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getConnectTimeoutFromConfig()I

    move-result v0

    goto :goto_29
.end method

.method static synthetic access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnDownloadListener;
    .registers 2

    .prologue
    .line 5904
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->onDownloadListener:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnDownloadListener;

    return-object v0
.end method

.method static synthetic access$1(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)V
    .registers 1

    .prologue
    .line 6161
    invoke-direct {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->finish()V

    return-void
.end method

.method static synthetic access$2(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnStartOrResumeListener;
    .registers 2

    .prologue
    .line 5905
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->onStartOrResumeListener:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnStartOrResumeListener;

    return-object v0
.end method

.method static synthetic access$3(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnPauseListener;
    .registers 2

    .prologue
    .line 5906
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->onPauseListener:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnPauseListener;

    return-object v0
.end method

.method static synthetic access$4(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnCancelListener;
    .registers 2

    .prologue
    .line 5907
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->onCancelListener:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnCancelListener;

    return-object v0
.end method

.method private deliverCancelEvent()V
    .registers 3

    .prologue
    .line 6142
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;->getInstance()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;->getExecutorSupplier()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ExecutorSupplier;

    move-result-object v0

    invoke-interface {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ExecutorSupplier;->forMainThreadTasks()Ljava/util/concurrent/Executor;

    move-result-object v0

    .line 6143
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest$5;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest$5;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 6150
    return-void
.end method

.method private destroy()V
    .registers 2

    .prologue
    const/4 v0, 0x0

    .line 6167
    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->onProgressListener:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnProgressListener;

    .line 6168
    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->onDownloadListener:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnDownloadListener;

    .line 6169
    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->onStartOrResumeListener:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnStartOrResumeListener;

    .line 6170
    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->onPauseListener:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnPauseListener;

    .line 6171
    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->onCancelListener:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnCancelListener;

    .line 6172
    return-void
.end method

.method private finish()V
    .registers 2

    .prologue
    .line 6162
    invoke-direct {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->destroy()V

    .line 6163
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->getInstance()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->finish(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)V

    .line 6164
    return-void
.end method

.method private getConnectTimeoutFromConfig()I
    .registers 2

    .prologue
    .line 6179
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->getInstance()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->getConnectTimeout()I

    move-result v0

    return v0
.end method

.method private getReadTimeoutFromConfig()I
    .registers 2

    .prologue
    .line 6175
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->getInstance()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->getReadTimeout()I

    move-result v0

    return v0
.end method


# virtual methods
.method public cancel()V
    .registers 3

    .prologue
    .line 6153
    sget-object v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->CANCELLED:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->status:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    .line 6154
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->future:Ljava/util/concurrent/Future;

    if-eqz v0, :cond_e

    .line 6155
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->future:Ljava/util/concurrent/Future;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 6157
    :cond_e
    invoke-direct {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->deliverCancelEvent()V

    .line 6158
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->dirPath:Ljava/lang/String;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->fileName:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Utils;->getTempPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->downloadId:I

    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Utils;->deleteTempFileAndDatabaseEntryInBackground(Ljava/lang/String;I)V

    .line 6159
    return-void
.end method

.method public deliverError(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;)V
    .registers 4

    .prologue
    .line 6086
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->status:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    sget-object v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->CANCELLED:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    if-eq v0, v1, :cond_1f

    .line 6087
    sget-object v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->FAILED:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->setStatus(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;)V

    .line 6088
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;->getInstance()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;->getExecutorSupplier()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ExecutorSupplier;

    move-result-object v0

    invoke-interface {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ExecutorSupplier;->forMainThreadTasks()Ljava/util/concurrent/Executor;

    move-result-object v0

    .line 6089
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest$1;

    invoke-direct {v1, p0, p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 6098
    :cond_1f
    return-void
.end method

.method public deliverPauseEvent()V
    .registers 3

    .prologue
    .line 6129
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->status:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    sget-object v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->CANCELLED:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    if-eq v0, v1, :cond_1a

    .line 6130
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;->getInstance()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;->getExecutorSupplier()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ExecutorSupplier;

    move-result-object v0

    invoke-interface {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ExecutorSupplier;->forMainThreadTasks()Ljava/util/concurrent/Executor;

    move-result-object v0

    .line 6131
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest$4;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest$4;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 6139
    :cond_1a
    return-void
.end method

.method public deliverStartEvent()V
    .registers 3

    .prologue
    .line 6116
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->status:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    sget-object v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->CANCELLED:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    if-eq v0, v1, :cond_1a

    .line 6117
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;->getInstance()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;->getExecutorSupplier()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ExecutorSupplier;

    move-result-object v0

    invoke-interface {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ExecutorSupplier;->forMainThreadTasks()Ljava/util/concurrent/Executor;

    move-result-object v0

    .line 6118
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest$3;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest$3;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 6126
    :cond_1a
    return-void
.end method

.method public deliverSuccess()V
    .registers 3

    .prologue
    .line 6101
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->status:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    sget-object v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->CANCELLED:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    if-eq v0, v1, :cond_1f

    .line 6102
    sget-object v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->COMPLETED:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->setStatus(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;)V

    .line 6103
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;->getInstance()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;->getExecutorSupplier()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ExecutorSupplier;

    move-result-object v0

    invoke-interface {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ExecutorSupplier;->forMainThreadTasks()Ljava/util/concurrent/Executor;

    move-result-object v0

    .line 6104
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest$2;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest$2;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 6113
    :cond_1f
    return-void
.end method

.method public executeSync()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Response;
    .registers 4

    .prologue
    .line 6081
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->url:Ljava/lang/String;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->dirPath:Ljava/lang/String;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->fileName:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Utils;->getUniqueId(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->downloadId:I

    .line 6082
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$SynchronousCall;

    invoke-direct {v0, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$SynchronousCall;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)V

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$SynchronousCall;->execute()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Response;

    move-result-object v0

    return-object v0
.end method

.method public getConnectTimeout()I
    .registers 2

    .prologue
    .line 6015
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->connectTimeout:I

    return v0
.end method

.method public getDirPath()Ljava/lang/String;
    .registers 2

    .prologue
    .line 5955
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->dirPath:Ljava/lang/String;

    return-object v0
.end method

.method public getDownloadId()I
    .registers 2

    .prologue
    .line 6034
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->downloadId:I

    return v0
.end method

.method public getDownloadedBytes()J
    .registers 3

    .prologue
    .line 5991
    iget-wide v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->downloadedBytes:J

    return-wide v0
.end method

.method public getFileName()Ljava/lang/String;
    .registers 2

    .prologue
    .line 5963
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->fileName:Ljava/lang/String;

    return-object v0
.end method

.method public getFuture()Ljava/util/concurrent/Future;
    .registers 2

    .prologue
    .line 5983
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->future:Ljava/util/concurrent/Future;

    return-object v0
.end method

.method public getHeaders()Ljava/util/HashMap;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .prologue
    .line 5979
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->headerMap:Ljava/util/HashMap;

    return-object v0
.end method

.method public getOnProgressListener()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnProgressListener;
    .registers 2

    .prologue
    .line 6050
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->onProgressListener:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnProgressListener;

    return-object v0
.end method

.method public getPriority()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;
    .registers 2

    .prologue
    .line 5931
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->priority:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;

    return-object v0
.end method

.method public getReadTimeout()I
    .registers 2

    .prologue
    .line 6007
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->readTimeout:I

    return v0
.end method

.method public getSequenceNumber()I
    .registers 2

    .prologue
    .line 5971
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->sequenceNumber:I

    return v0
.end method

.method public getStatus()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;
    .registers 2

    .prologue
    .line 6042
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->status:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    return-object v0
.end method

.method public getTag()Ljava/lang/Object;
    .registers 2

    .prologue
    .line 5939
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->tag:Ljava/lang/Object;

    return-object v0
.end method

.method public getTotalBytes()J
    .registers 3

    .prologue
    .line 5999
    iget-wide v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->totalBytes:J

    return-wide v0
.end method

.method public getUrl()Ljava/lang/String;
    .registers 2

    .prologue
    .line 5947
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->url:Ljava/lang/String;

    return-object v0
.end method

.method public getUserAgent()Ljava/lang/String;
    .registers 2

    .prologue
    .line 6023
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->userAgent:Ljava/lang/String;

    if-nez v0, :cond_e

    .line 6024
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->getInstance()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->getUserAgent()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->userAgent:Ljava/lang/String;

    .line 6026
    :cond_e
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->userAgent:Ljava/lang/String;

    return-object v0
.end method

.method public setConnectTimeout(I)V
    .registers 2

    .prologue
    .line 6019
    iput p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->connectTimeout:I

    .line 6020
    return-void
.end method

.method public setDirPath(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 5959
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->dirPath:Ljava/lang/String;

    .line 5960
    return-void
.end method

.method public setDownloadId(I)V
    .registers 2

    .prologue
    .line 6038
    iput p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->downloadId:I

    .line 6039
    return-void
.end method

.method public setDownloadedBytes(J)V
    .registers 4

    .prologue
    .line 5995
    iput-wide p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->downloadedBytes:J

    .line 5996
    return-void
.end method

.method public setFileName(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 5967
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->fileName:Ljava/lang/String;

    .line 5968
    return-void
.end method

.method public setFuture(Ljava/util/concurrent/Future;)V
    .registers 2

    .prologue
    .line 5987
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->future:Ljava/util/concurrent/Future;

    .line 5988
    return-void
.end method

.method public setOnCancelListener(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnCancelListener;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;
    .registers 2

    .prologue
    .line 6069
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->onCancelListener:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnCancelListener;

    .line 6070
    return-object p0
.end method

.method public setOnPauseListener(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnPauseListener;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;
    .registers 2

    .prologue
    .line 6064
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->onPauseListener:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnPauseListener;

    .line 6065
    return-object p0
.end method

.method public setOnProgressListener(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnProgressListener;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;
    .registers 2

    .prologue
    .line 6059
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->onProgressListener:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnProgressListener;

    .line 6060
    return-object p0
.end method

.method public setOnStartOrResumeListener(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnStartOrResumeListener;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;
    .registers 2

    .prologue
    .line 6054
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->onStartOrResumeListener:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnStartOrResumeListener;

    .line 6055
    return-object p0
.end method

.method public setPriority(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;)V
    .registers 2

    .prologue
    .line 5935
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->priority:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;

    .line 5936
    return-void
.end method

.method public setReadTimeout(I)V
    .registers 2

    .prologue
    .line 6011
    iput p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->readTimeout:I

    .line 6012
    return-void
.end method

.method public setSequenceNumber(I)V
    .registers 2

    .prologue
    .line 5975
    iput p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->sequenceNumber:I

    .line 5976
    return-void
.end method

.method public setStatus(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;)V
    .registers 2

    .prologue
    .line 6046
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->status:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    .line 6047
    return-void
.end method

.method public setTag(Ljava/lang/Object;)V
    .registers 2

    .prologue
    .line 5943
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->tag:Ljava/lang/Object;

    .line 5944
    return-void
.end method

.method public setTotalBytes(J)V
    .registers 4

    .prologue
    .line 6003
    iput-wide p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->totalBytes:J

    .line 6004
    return-void
.end method

.method public setUrl(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 5951
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->url:Ljava/lang/String;

    .line 5952
    return-void
.end method

.method public setUserAgent(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 6030
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->userAgent:Ljava/lang/String;

    .line 6031
    return-void
.end method

.method public start(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnDownloadListener;)I
    .registers 5

    .prologue
    .line 6074
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->onDownloadListener:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnDownloadListener;

    .line 6075
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->url:Ljava/lang/String;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->dirPath:Ljava/lang/String;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->fileName:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Utils;->getUniqueId(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->downloadId:I

    .line 6076
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->getInstance()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->addRequest(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)V

    .line 6077
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->downloadId:I

    return v0
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.DownloadRequest.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.AppsActivity$DownloadRequest$1)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest$1;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->deliverError(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

.field private final synthetic val$error:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;)V
    .registers 3

    .prologue
    .line 6089
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest$1;->val$error:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 6091
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnDownloadListener;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 6092
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnDownloadListener;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest$1;->val$error:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;

    invoke-interface {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnDownloadListener;->onError(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;)V

    .line 6094
    :cond_13
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->access$1(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)V

    .line 6095
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.DownloadRequest.AnonymousClass2 (com.jatodoshackers.returnsffh4v151.AppsActivity$DownloadRequest$2)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest$2;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->deliverSuccess()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)V
    .registers 2

    .prologue
    .line 6104
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 6106
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnDownloadListener;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 6107
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnDownloadListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnDownloadListener;->onDownloadComplete()V

    .line 6109
    :cond_11
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->access$1(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)V

    .line 6110
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.DownloadRequest.AnonymousClass3 (com.jatodoshackers.returnsffh4v151.AppsActivity$DownloadRequest$3)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest$3;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->deliverStartEvent()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)V
    .registers 2

    .prologue
    .line 6118
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest$3;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 6120
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest$3;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->access$2(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnStartOrResumeListener;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 6121
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest$3;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->access$2(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnStartOrResumeListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnStartOrResumeListener;->onStartOrResume()V

    .line 6123
    :cond_11
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.DownloadRequest.AnonymousClass4 (com.jatodoshackers.returnsffh4v151.AppsActivity$DownloadRequest$4)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest$4;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->deliverPauseEvent()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)V
    .registers 2

    .prologue
    .line 6131
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest$4;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 6133
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest$4;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->access$3(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnPauseListener;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 6134
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest$4;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->access$3(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnPauseListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnPauseListener;->onPause()V

    .line 6136
    :cond_11
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.DownloadRequest.AnonymousClass5 (com.jatodoshackers.returnsffh4v151.AppsActivity$DownloadRequest$5)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest$5;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->deliverCancelEvent()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)V
    .registers 2

    .prologue
    .line 6143
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest$5;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 6145
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest$5;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->access$4(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnCancelListener;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 6146
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest$5;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->access$4(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnCancelListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnCancelListener;->onCancel()V

    .line 6148
    :cond_11
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.DownloadRequestBuilder (com.jatodoshackers.returnsffh4v151.AppsActivity$DownloadRequestBuilder)
.class public Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Lcom/jatodoshackers/returnsffh4v151/AppsActivity$RequestBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DownloadRequestBuilder"
.end annotation


# instance fields
.field connectTimeout:I

.field dirPath:Ljava/lang/String;

.field fileName:Ljava/lang/String;

.field headerMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field priority:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;

.field readTimeout:I

.field tag:Ljava/lang/Object;

.field url:Ljava/lang/String;

.field userAgent:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 6196
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6189
    sget-object v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;->MEDIUM:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;->priority:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;

    .line 6197
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;->url:Ljava/lang/String;

    .line 6198
    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;->dirPath:Ljava/lang/String;

    .line 6199
    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;->fileName:Ljava/lang/String;

    .line 6200
    return-void
.end method


# virtual methods
.method public build()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;
    .registers 2

    .prologue
    .line 6249
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-direct {v0, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;)V

    return-object v0
.end method

.method public setConnectTimeout(I)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;
    .registers 2

    .prologue
    .line 6238
    iput p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;->connectTimeout:I

    .line 6239
    return-object p0
.end method

.method public bridge synthetic setConnectTimeout(I)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$RequestBuilder;
    .registers 3

    .prologue
    .line 1
    invoke-virtual {p0, p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;->setConnectTimeout(I)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;

    move-result-object v0

    return-object v0
.end method

.method public setHeader(Ljava/lang/String;Ljava/lang/String;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;
    .registers 5

    .prologue
    .line 6204
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;->headerMap:Ljava/util/HashMap;

    if-nez v0, :cond_b

    .line 6205
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;->headerMap:Ljava/util/HashMap;

    .line 6207
    :cond_b
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;->headerMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 6208
    if-nez v0, :cond_1f

    .line 6209
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 6210
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;->headerMap:Ljava/util/HashMap;

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 6212
    :cond_1f
    invoke-interface {v0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_28

    .line 6213
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 6215
    :cond_28
    return-object p0
.end method

.method public bridge synthetic setHeader(Ljava/lang/String;Ljava/lang/String;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$RequestBuilder;
    .registers 4

    .prologue
    .line 1
    invoke-virtual {p0, p1, p2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;->setHeader(Ljava/lang/String;Ljava/lang/String;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;

    move-result-object v0

    return-object v0
.end method

.method public setPriority(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;
    .registers 2

    .prologue
    .line 6220
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;->priority:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;

    .line 6221
    return-object p0
.end method

.method public bridge synthetic setPriority(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$RequestBuilder;
    .registers 3

    .prologue
    .line 1
    invoke-virtual {p0, p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;->setPriority(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;

    move-result-object v0

    return-object v0
.end method

.method public setReadTimeout(I)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;
    .registers 2

    .prologue
    .line 6232
    iput p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;->readTimeout:I

    .line 6233
    return-object p0
.end method

.method public bridge synthetic setReadTimeout(I)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$RequestBuilder;
    .registers 3

    .prologue
    .line 1
    invoke-virtual {p0, p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;->setReadTimeout(I)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;

    move-result-object v0

    return-object v0
.end method

.method public setTag(Ljava/lang/Object;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;
    .registers 2

    .prologue
    .line 6226
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;->tag:Ljava/lang/Object;

    .line 6227
    return-object p0
.end method

.method public bridge synthetic setTag(Ljava/lang/Object;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$RequestBuilder;
    .registers 3

    .prologue
    .line 1
    invoke-virtual {p0, p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;->setTag(Ljava/lang/Object;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;

    move-result-object v0

    return-object v0
.end method

.method public setUserAgent(Ljava/lang/String;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;
    .registers 2

    .prologue
    .line 6244
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;->userAgent:Ljava/lang/String;

    .line 6245
    return-object p0
.end method

.method public bridge synthetic setUserAgent(Ljava/lang/String;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$RequestBuilder;
    .registers 3

    .prologue
    .line 1
    invoke-virtual {p0, p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;->setUserAgent(Ljava/lang/String;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;

    move-result-object v0

    return-object v0
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.DownloadRequestQueue (com.jatodoshackers.returnsffh4v151.AppsActivity$DownloadRequestQueue)
.class public Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;
.super Ljava/lang/Object;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DownloadRequestQueue"
.end annotation


# static fields
.field private static instance:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;


# instance fields
.field private final currentRequestMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/Integer;",
            "Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;",
            ">;"
        }
    .end annotation
.end field

.field private final sequenceGenerator:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method private constructor <init>()V
    .registers 2

    .prologue
    .line 5380
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5381
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->currentRequestMap:Ljava/util/Map;

    .line 5382
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->sequenceGenerator:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 5383
    return-void
.end method

.method private cancelAndRemoveFromMap(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)V
    .registers 4

    .prologue
    .line 5423
    if-eqz p1, :cond_12

    .line 5424
    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->cancel()V

    .line 5425
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->currentRequestMap:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getDownloadId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5427
    :cond_12
    return-void
.end method

.method public static getInstance()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;
    .registers 2

    .prologue
    .line 5390
    sget-object v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->instance:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;

    if-nez v0, :cond_13

    .line 5391
    const-class v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;

    monitor-enter v1

    .line 5392
    :try_start_7
    sget-object v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->instance:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;

    if-nez v0, :cond_12

    .line 5393
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;

    invoke-direct {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;-><init>()V

    sput-object v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->instance:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;

    .line 5391
    :cond_12
    monitor-exit v1
    :try_end_13
    .catchall {:try_start_7 .. :try_end_13} :catchall_16

    .line 5397
    :cond_13
    sget-object v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->instance:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;

    return-object v0

    .line 5391
    :catchall_16
    move-exception v0

    :try_start_17
    monitor-exit v1
    :try_end_18
    .catchall {:try_start_17 .. :try_end_18} :catchall_16

    throw v0
.end method

.method private getSequenceNumber()I
    .registers 2

    .prologue
    .line 5401
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->sequenceGenerator:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    return v0
.end method

.method public static initialize()V
    .registers 0

    .prologue
    .line 5386
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->getInstance()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;

    .line 5387
    return-void
.end method


# virtual methods
.method public addRequest(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)V
    .registers 4

    .prologue
    .line 5465
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->currentRequestMap:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getDownloadId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5466
    sget-object v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->QUEUED:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    invoke-virtual {p1, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->setStatus(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;)V

    .line 5467
    invoke-direct {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->getSequenceNumber()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->setSequenceNumber(I)V

    .line 5468
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;->getInstance()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;

    move-result-object v0

    .line 5469
    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;->getExecutorSupplier()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ExecutorSupplier;

    move-result-object v0

    .line 5470
    invoke-interface {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ExecutorSupplier;->forDownloadTasks()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadExecutor;

    move-result-object v0

    .line 5471
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRunnable;

    invoke-direct {v1, p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRunnable;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)V

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadExecutor;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v0

    .line 5468
    invoke-virtual {p1, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->setFuture(Ljava/util/concurrent/Future;)V

    .line 5472
    return-void
.end method

.method public cancel(I)V
    .registers 4

    .prologue
    .line 5430
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->currentRequestMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    .line 5431
    invoke-direct {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->cancelAndRemoveFromMap(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)V

    .line 5432
    return-void
.end method

.method public cancel(Ljava/lang/Object;)V
    .registers 6

    .prologue
    .line 5435
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->currentRequestMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_a
    :goto_a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_11

    .line 5447
    return-void

    .line 5435
    :cond_11
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 5436
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    .line 5437
    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getTag()Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Ljava/lang/String;

    if-eqz v1, :cond_3c

    instance-of v1, p1, Ljava/lang/String;

    if-eqz v1, :cond_3c

    .line 5438
    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    move-object v2, p1

    .line 5439
    check-cast v2, Ljava/lang/String;

    .line 5440
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 5441
    invoke-direct {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->cancelAndRemoveFromMap(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)V

    goto :goto_a

    .line 5443
    :cond_3c
    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 5444
    invoke-direct {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->cancelAndRemoveFromMap(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)V

    goto :goto_a
.end method

.method public cancelAll()V
    .registers 3

    .prologue
    .line 5450
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->currentRequestMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_11

    .line 5454
    return-void

    .line 5450
    :cond_11
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 5451
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    .line 5452
    invoke-direct {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->cancelAndRemoveFromMap(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)V

    goto :goto_a
.end method

.method public finish(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)V
    .registers 4

    .prologue
    .line 5475
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->currentRequestMap:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getDownloadId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5476
    return-void
.end method

.method public getStatus(I)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;
    .registers 4

    .prologue
    .line 5457
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->currentRequestMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    .line 5458
    if-eqz v0, :cond_13

    .line 5459
    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getStatus()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    move-result-object v0

    .line 5461
    :goto_12
    return-object v0

    :cond_13
    sget-object v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->UNKNOWN:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    goto :goto_12
.end method

.method public pause(I)V
    .registers 4

    .prologue
    .line 5405
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->currentRequestMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    .line 5406
    if-eqz v0, :cond_13

    .line 5407
    sget-object v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->PAUSED:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->setStatus(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;)V

    .line 5409
    :cond_13
    return-void
.end method

.method public resume(I)V
    .registers 5

    .prologue
    .line 5412
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->currentRequestMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    .line 5413
    if-eqz v0, :cond_2b

    .line 5414
    sget-object v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->QUEUED:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->setStatus(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;)V

    .line 5415
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;->getInstance()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;

    move-result-object v1

    .line 5416
    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;->getExecutorSupplier()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ExecutorSupplier;

    move-result-object v1

    .line 5417
    invoke-interface {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ExecutorSupplier;->forDownloadTasks()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadExecutor;

    move-result-object v1

    .line 5418
    new-instance v2, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRunnable;

    invoke-direct {v2, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRunnable;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)V

    invoke-virtual {v1, v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadExecutor;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v1

    .line 5415
    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->setFuture(Ljava/util/concurrent/Future;)V

    .line 5420
    :cond_2b
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.DownloadRunnable (com.jatodoshackers.returnsffh4v151.AppsActivity$DownloadRunnable)
.class public Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRunnable;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DownloadRunnable"
.end annotation


# instance fields
.field public final priority:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;

.field public final request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

.field public final sequence:I


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)V
    .registers 3

    .prologue
    .line 5485
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5486
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRunnable;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    .line 5487
    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getPriority()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRunnable;->priority:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;

    .line 5488
    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getSequenceNumber()I

    move-result v0

    iput v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRunnable;->sequence:I

    .line 5489
    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 5493
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRunnable;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    sget-object v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->RUNNING:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->setStatus(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;)V

    .line 5494
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRunnable;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->create(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;

    move-result-object v0

    .line 5495
    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->run()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Response;

    move-result-object v0

    .line 5496
    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Response;->isSuccessful()Z

    move-result v1

    if-eqz v1, :cond_1d

    .line 5497
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRunnable;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->deliverSuccess()V

    .line 5505
    :cond_1c
    :goto_1c
    return-void

    .line 5498
    :cond_1d
    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Response;->isPaused()Z

    move-result v1

    if-eqz v1, :cond_29

    .line 5499
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRunnable;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->deliverPauseEvent()V

    goto :goto_1c

    .line 5500
    :cond_29
    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Response;->getError()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;

    move-result-object v1

    if-eqz v1, :cond_39

    .line 5501
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRunnable;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Response;->getError()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->deliverError(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;)V

    goto :goto_1c

    .line 5502
    :cond_39
    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Response;->isCancelled()Z

    move-result v0

    if-nez v0, :cond_1c

    .line 5503
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRunnable;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;

    invoke-direct {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;-><init>()V

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->deliverError(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;)V

    goto :goto_1c
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.DownloadTask (com.jatodoshackers.returnsffh4v151.AppsActivity$DownloadTask)
.class public Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;
.super Ljava/lang/Object;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DownloadTask"
.end annotation


# static fields
.field private static final BUFFER_SIZE:I = 0x1000

.field private static final MIN_BYTES_FOR_SYNC:J = 0x10000L

.field private static final TIME_GAP_FOR_SYNC:J = 0x7d0L


# instance fields
.field private eTag:Ljava/lang/String;

.field private httpClient:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

.field private inputStream:Ljava/io/InputStream;

.field private isResumeSupported:Z

.field private lastSyncBytes:J

.field private lastSyncTime:J

.field private outputStream:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;

.field private progressHandler:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgressHandler;

.field private final request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

.field private responseCode:I

.field private tempPath:Ljava/lang/String;

.field private totalBytes:J


# direct methods
.method private constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)V
    .registers 2

    .prologue
    .line 5542
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5543
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    .line 5544
    return-void
.end method

.method private checkIfFreshStartRequiredAndStart(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .prologue
    const-wide/16 v2, 0x0

    .line 5746
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->responseCode:I

    const/16 v1, 0x1a0

    if-eq v0, v1, :cond_e

    invoke-direct {p0, p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->isETagChanged(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;)Z

    move-result v0

    if-eqz v0, :cond_45

    .line 5747
    :cond_e
    if-eqz p1, :cond_13

    .line 5748
    invoke-direct {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->removeNoMoreNeededModelFromDatabase()V

    .line 5750
    :cond_13
    invoke-direct {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->deleteTempFile()V

    .line 5751
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v0, v2, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->setDownloadedBytes(J)V

    .line 5752
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v0, v2, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->setTotalBytes(J)V

    .line 5753
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->getInstance()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->getHttpClient()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->httpClient:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

    .line 5754
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->httpClient:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-interface {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;->connect(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)V

    .line 5755
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->httpClient:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Utils;->getRedirectedConnectionIfAny(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->httpClient:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

    .line 5756
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->httpClient:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

    invoke-interface {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;->getResponseCode()I

    move-result v0

    iput v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->responseCode:I

    .line 5757
    const/4 v0, 0x1

    .line 5759
    :goto_44
    return v0

    :cond_45
    const/4 v0, 0x0

    goto :goto_44
.end method

.method private closeAllSafely(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;)V
    .registers 4

    .prologue
    .line 5830
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->httpClient:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

    if-eqz v0, :cond_9

    .line 5832
    :try_start_4
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->httpClient:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

    invoke-interface {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;->close()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_9} :catch_1d

    .line 5837
    :cond_9
    :goto_9
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->inputStream:Ljava/io/InputStream;

    if-eqz v0, :cond_12

    .line 5839
    :try_start_d
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->inputStream:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_12} :catch_22

    .line 5845
    :cond_12
    :goto_12
    if-eqz p1, :cond_17

    .line 5847
    :try_start_14
    invoke-direct {p0, p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->sync(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;)V
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_17} :catch_27
    .catchall {:try_start_14 .. :try_end_17} :catchall_2c

    .line 5853
    :cond_17
    :goto_17
    if-eqz p1, :cond_1c

    .line 5855
    :try_start_19
    invoke-interface {p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;->close()V
    :try_end_1c
    .catch Ljava/io/IOException; {:try_start_19 .. :try_end_1c} :catch_38

    .line 5860
    :cond_1c
    :goto_1c
    return-void

    .line 5833
    :catch_1d
    move-exception v0

    .line 5834
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_9

    .line 5840
    :catch_22
    move-exception v0

    .line 5841
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_12

    .line 5848
    :catch_27
    move-exception v0

    .line 5849
    :try_start_28
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_2b
    .catchall {:try_start_28 .. :try_end_2b} :catchall_2c

    goto :goto_17

    .line 5852
    :catchall_2c
    move-exception v0

    .line 5853
    if-eqz p1, :cond_32

    .line 5855
    :try_start_2f
    invoke-interface {p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;->close()V
    :try_end_32
    .catch Ljava/io/IOException; {:try_start_2f .. :try_end_32} :catch_33

    .line 5859
    :cond_32
    :goto_32
    throw v0

    .line 5856
    :catch_33
    move-exception v1

    .line 5857
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_32

    .line 5856
    :catch_38
    move-exception v0

    .line 5857
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1c
.end method

.method private convertStreamToString(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 6

    .prologue
    .line 5863
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 5864
    if-eqz p1, :cond_1d

    .line 5866
    const/4 v1, 0x0

    .line 5868
    :try_start_8
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-direct {v3, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_12} :catch_46
    .catchall {:try_start_8 .. :try_end_12} :catchall_2f

    .line 5869
    :goto_12
    :try_start_12
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_15} :catch_26
    .catchall {:try_start_12 .. :try_end_15} :catchall_42

    move-result-object v1

    if-nez v1, :cond_22

    .line 5876
    if-eqz v0, :cond_1d

    .line 5877
    :try_start_1a
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_1d
    .catch Ljava/lang/NullPointerException; {:try_start_1a .. :try_end_1d} :catch_3e
    .catch Ljava/io/IOException; {:try_start_1a .. :try_end_1d} :catch_40

    .line 5884
    :cond_1d
    :goto_1d
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 5870
    :cond_22
    :try_start_22
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_25
    .catch Ljava/io/IOException; {:try_start_22 .. :try_end_25} :catch_26
    .catchall {:try_start_22 .. :try_end_25} :catchall_42

    goto :goto_12

    :catch_26
    move-exception v1

    .line 5876
    :goto_27
    if-eqz v0, :cond_1d

    .line 5877
    :try_start_29
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_2c
    .catch Ljava/lang/NullPointerException; {:try_start_29 .. :try_end_2c} :catch_2d
    .catch Ljava/io/IOException; {:try_start_29 .. :try_end_2c} :catch_38

    goto :goto_1d

    .line 5879
    :catch_2d
    move-exception v0

    goto :goto_1d

    .line 5874
    :catchall_2f
    move-exception v0

    move-object v2, v0

    move-object v3, v1

    .line 5876
    :goto_32
    if-eqz v3, :cond_37

    .line 5877
    :try_start_34
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_37
    .catch Ljava/lang/NullPointerException; {:try_start_34 .. :try_end_37} :catch_3a
    .catch Ljava/io/IOException; {:try_start_34 .. :try_end_37} :catch_3c

    .line 5882
    :cond_37
    :goto_37
    throw v2

    .line 5879
    :catch_38
    move-exception v0

    goto :goto_1d

    :catch_3a
    move-exception v0

    goto :goto_37

    :catch_3c
    move-exception v0

    goto :goto_37

    :catch_3e
    move-exception v0

    goto :goto_1d

    :catch_40
    move-exception v0

    goto :goto_1d

    .line 5874
    :catchall_42
    move-exception v1

    move-object v2, v1

    move-object v3, v0

    goto :goto_32

    :catch_46
    move-exception v0

    move-object v0, v1

    goto :goto_27
.end method

.method static create(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;
    .registers 2

    .prologue
    .line 5547
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;

    invoke-direct {v0, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)V

    return-object v0
.end method

.method private createAndInsertNewModel()V
    .registers 5

    .prologue
    .line 5772
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;

    invoke-direct {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;-><init>()V

    .line 5773
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getDownloadId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->setId(I)V

    .line 5774
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->setUrl(Ljava/lang/String;)V

    .line 5775
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->eTag:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->setETag(Ljava/lang/String;)V

    .line 5776
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getDirPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->setDirPath(Ljava/lang/String;)V

    .line 5777
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getFileName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->setFileName(Ljava/lang/String;)V

    .line 5778
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getDownloadedBytes()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->setDownloadedBytes(J)V

    .line 5779
    iget-wide v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->totalBytes:J

    invoke-virtual {v0, v2, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->setTotalBytes(J)V

    .line 5780
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->setLastModifiedAt(J)V

    .line 5781
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->getInstance()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;

    move-result-object v1

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->getDbHelper()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DbHelper;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DbHelper;->insert(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;)V

    .line 5782
    return-void
.end method

.method private deleteTempFile()V
    .registers 3

    .prologue
    .line 5728
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->tempPath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 5729
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_10

    .line 5731
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 5733
    :cond_10
    return-void
.end method

.method private getDownloadModelIfAlreadyPresentInDatabase()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;
    .registers 3

    .prologue
    .line 5768
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->getInstance()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->getDbHelper()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DbHelper;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getDownloadId()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DbHelper;->find(I)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;

    move-result-object v0

    return-object v0
.end method

.method private isETagChanged(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;)Z
    .registers 4

    .prologue
    .line 5763
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->eTag:Ljava/lang/String;

    if-eqz v0, :cond_1a

    if-eqz p1, :cond_1a

    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->getETag()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1a

    .line 5764
    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->getETag()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->eTag:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    .line 5763
    const/4 v0, 0x1

    :goto_19
    return v0

    :cond_1a
    const/4 v0, 0x0

    goto :goto_19
.end method

.method private isSuccessful()Z
    .registers 3

    .prologue
    .line 5736
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->responseCode:I

    const/16 v1, 0xc8

    if-lt v0, v1, :cond_e

    .line 5737
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->responseCode:I

    const/16 v1, 0x12c

    .line 5736
    if-ge v0, v1, :cond_e

    const/4 v0, 0x1

    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_d
.end method

.method private removeNoMoreNeededModelFromDatabase()V
    .registers 3

    .prologue
    .line 5785
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->getInstance()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->getDbHelper()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DbHelper;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getDownloadId()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DbHelper;->remove(I)V

    .line 5786
    return-void
.end method

.method private sendProgress()V
    .registers 9

    .prologue
    .line 5789
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getStatus()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    move-result-object v0

    sget-object v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->CANCELLED:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    if-eq v0, v1, :cond_25

    .line 5790
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->progressHandler:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgressHandler;

    if-eqz v0, :cond_25

    .line 5791
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->progressHandler:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgressHandler;

    .line 5792
    const/4 v1, 0x1

    .line 5793
    new-instance v2, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Progress;

    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getDownloadedBytes()J

    move-result-wide v4

    .line 5794
    iget-wide v6, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->totalBytes:J

    .line 5793
    invoke-direct {v2, v4, v5, v6, v7}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Progress;-><init>(JJ)V

    .line 5792
    invoke-virtual {v0, v1, v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgressHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 5794
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 5797
    :cond_25
    return-void
.end method

.method private setResumeSupportedOrNot()V
    .registers 3

    .prologue
    .line 5741
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->responseCode:I

    const/16 v1, 0xce

    if-ne v0, v1, :cond_a

    const/4 v0, 0x1

    :goto_7
    iput-boolean v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->isResumeSupported:Z

    .line 5742
    return-void

    .line 5741
    :cond_a
    const/4 v0, 0x0

    goto :goto_7
.end method

.method private sync(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;)V
    .registers 8

    .prologue
    .line 5814
    :try_start_0
    invoke-interface {p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;->flushAndSync()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_3} :catch_26

    .line 5815
    const/4 v0, 0x1

    .line 5820
    :goto_4
    if-eqz v0, :cond_25

    iget-boolean v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->isResumeSupported:Z

    if-eqz v0, :cond_25

    .line 5821
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->getInstance()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->getDbHelper()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DbHelper;

    move-result-object v0

    .line 5822
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getDownloadId()I

    move-result v1

    .line 5823
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getDownloadedBytes()J

    move-result-wide v2

    .line 5824
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 5822
    invoke-interface/range {v0 .. v5}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DbHelper;->updateProgress(IJJ)V

    .line 5827
    :cond_25
    return-void

    .line 5816
    :catch_26
    move-exception v1

    .line 5817
    const/4 v0, 0x0

    .line 5818
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_4
.end method

.method private syncIfRequired(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;)V
    .registers 12

    .prologue
    .line 5800
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getDownloadedBytes()J

    move-result-wide v0

    .line 5801
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 5802
    iget-wide v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->lastSyncBytes:J

    sub-long v4, v0, v4

    .line 5803
    iget-wide v6, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->lastSyncTime:J

    sub-long v6, v2, v6

    .line 5804
    const-wide/32 v8, 0x10000

    cmp-long v4, v4, v8

    if-lez v4, :cond_26

    const-wide/16 v4, 0x7d0

    cmp-long v4, v6, v4

    if-lez v4, :cond_26

    .line 5805
    invoke-direct {p0, p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->sync(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;)V

    .line 5806
    iput-wide v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->lastSyncBytes:J

    .line 5807
    iput-wide v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->lastSyncTime:J

    .line 5809
    :cond_26
    return-void
.end method


# virtual methods
.method run()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Response;
    .registers 11

    .prologue
    const/4 v1, 0x0

    const-wide/16 v8, 0x0

    const/4 v4, 0x1

    .line 5552
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Response;

    invoke-direct {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Response;-><init>()V

    .line 5554
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getStatus()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    move-result-object v2

    sget-object v3, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->CANCELLED:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    if-ne v2, v3, :cond_17

    .line 5555
    invoke-virtual {v0, v4}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Response;->setCancelled(Z)V

    .line 5724
    :goto_16
    return-object v0

    .line 5557
    :cond_17
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getStatus()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    move-result-object v2

    sget-object v3, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->PAUSED:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    if-ne v2, v3, :cond_25

    .line 5558
    invoke-virtual {v0, v4}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Response;->setPaused(Z)V

    goto :goto_16

    .line 5564
    :cond_25
    :try_start_25
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getOnProgressListener()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnProgressListener;

    move-result-object v2

    if-eqz v2, :cond_3a

    .line 5565
    new-instance v2, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgressHandler;

    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getOnProgressListener()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnProgressListener;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgressHandler;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnProgressListener;)V

    iput-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->progressHandler:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgressHandler;

    .line 5568
    :cond_3a
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getDirPath()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getFileName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Utils;->getTempPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->tempPath:Ljava/lang/String;

    .line 5570
    new-instance v3, Ljava/io/File;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->tempPath:Ljava/lang/String;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 5572
    invoke-direct {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->getDownloadModelIfAlreadyPresentInDatabase()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;

    move-result-object v2

    .line 5574
    if-eqz v2, :cond_71

    .line 5575
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_96

    .line 5576
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->getTotalBytes()J

    move-result-wide v6

    invoke-virtual {v4, v6, v7}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->setTotalBytes(J)V

    .line 5577
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->getDownloadedBytes()J

    move-result-wide v6

    invoke-virtual {v4, v6, v7}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->setDownloadedBytes(J)V

    .line 5586
    :cond_71
    :goto_71
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->getInstance()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;

    move-result-object v4

    invoke-virtual {v4}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->getHttpClient()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

    move-result-object v4

    iput-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->httpClient:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

    .line 5588
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->httpClient:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-interface {v4, v5}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;->connect(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)V

    .line 5590
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v4}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getStatus()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    move-result-object v4

    sget-object v5, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->CANCELLED:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    if-ne v4, v5, :cond_a9

    .line 5591
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Response;->setCancelled(Z)V
    :try_end_90
    .catch Ljava/io/IOException; {:try_start_25 .. :try_end_90} :catch_1da
    .catch Ljava/lang/IllegalAccessException; {:try_start_25 .. :try_end_90} :catch_291
    .catchall {:try_start_25 .. :try_end_90} :catchall_28a

    .line 5721
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->outputStream:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;

    invoke-direct {p0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->closeAllSafely(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;)V

    goto :goto_16

    .line 5579
    :cond_96
    :try_start_96
    invoke-direct {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->removeNoMoreNeededModelFromDatabase()V

    .line 5580
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    const-wide/16 v4, 0x0

    invoke-virtual {v2, v4, v5}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->setDownloadedBytes(J)V

    .line 5581
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    const-wide/16 v4, 0x0

    invoke-virtual {v2, v4, v5}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->setTotalBytes(J)V

    move-object v2, v1

    .line 5582
    goto :goto_71

    .line 5593
    :cond_a9
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v4}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getStatus()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    move-result-object v4

    sget-object v5, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->PAUSED:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    if-ne v4, v5, :cond_be

    .line 5594
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Response;->setPaused(Z)V
    :try_end_b7
    .catch Ljava/io/IOException; {:try_start_96 .. :try_end_b7} :catch_1da
    .catch Ljava/lang/IllegalAccessException; {:try_start_96 .. :try_end_b7} :catch_291
    .catchall {:try_start_96 .. :try_end_b7} :catchall_28a

    .line 5721
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->outputStream:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;

    invoke-direct {p0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->closeAllSafely(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;)V

    goto/16 :goto_16

    .line 5598
    :cond_be
    :try_start_be
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->httpClient:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-static {v4, v5}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Utils;->getRedirectedConnectionIfAny(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

    move-result-object v4

    iput-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->httpClient:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

    .line 5600
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->httpClient:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

    invoke-interface {v4}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;->getResponseCode()I

    move-result v4

    iput v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->responseCode:I

    .line 5602
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->httpClient:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

    const-string v5, "ETag"

    invoke-interface {v4, v5}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;->getResponseHeader(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->eTag:Ljava/lang/String;

    .line 5604
    invoke-direct {p0, v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->checkIfFreshStartRequiredAndStart(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;)Z

    move-result v4

    if-eqz v4, :cond_294

    .line 5608
    :goto_e0
    invoke-direct {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->isSuccessful()Z

    move-result v2

    if-nez v2, :cond_114

    .line 5609
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;

    invoke-direct {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;-><init>()V

    .line 5610
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;->setServerError(Z)V

    .line 5611
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->httpClient:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

    invoke-interface {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;->getErrorStream()Ljava/io/InputStream;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->convertStreamToString(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;->setServerErrorMessage(Ljava/lang/String;)V

    .line 5612
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->httpClient:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

    invoke-interface {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;->getHeaderFields()Ljava/util/Map;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;->setHeaderFields(Ljava/util/Map;)V

    .line 5613
    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->responseCode:I

    invoke-virtual {v1, v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;->setResponseCode(I)V

    .line 5614
    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Response;->setError(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;)V
    :try_end_10d
    .catch Ljava/io/IOException; {:try_start_be .. :try_end_10d} :catch_1da
    .catch Ljava/lang/IllegalAccessException; {:try_start_be .. :try_end_10d} :catch_291
    .catchall {:try_start_be .. :try_end_10d} :catchall_28a

    .line 5721
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->outputStream:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;

    invoke-direct {p0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->closeAllSafely(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;)V

    goto/16 :goto_16

    .line 5618
    :cond_114
    :try_start_114
    invoke-direct {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->setResumeSupportedOrNot()V

    .line 5620
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getTotalBytes()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->totalBytes:J

    .line 5622
    iget-boolean v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->isResumeSupported:Z

    if-nez v2, :cond_126

    .line 5623
    invoke-direct {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->deleteTempFile()V

    .line 5626
    :cond_126
    iget-wide v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->totalBytes:J

    cmp-long v2, v4, v8

    if-nez v2, :cond_13b

    .line 5627
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->httpClient:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

    invoke-interface {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;->getContentLength()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->totalBytes:J

    .line 5628
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    iget-wide v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->totalBytes:J

    invoke-virtual {v2, v4, v5}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->setTotalBytes(J)V

    .line 5631
    :cond_13b
    iget-boolean v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->isResumeSupported:Z

    if-eqz v2, :cond_144

    if-nez v1, :cond_144

    .line 5632
    invoke-direct {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->createAndInsertNewModel()V

    .line 5635
    :cond_144
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getStatus()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    move-result-object v1

    sget-object v2, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->CANCELLED:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    if-ne v1, v2, :cond_159

    .line 5636
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Response;->setCancelled(Z)V
    :try_end_152
    .catch Ljava/io/IOException; {:try_start_114 .. :try_end_152} :catch_1da
    .catch Ljava/lang/IllegalAccessException; {:try_start_114 .. :try_end_152} :catch_291
    .catchall {:try_start_114 .. :try_end_152} :catchall_28a

    .line 5721
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->outputStream:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;

    invoke-direct {p0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->closeAllSafely(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;)V

    goto/16 :goto_16

    .line 5638
    :cond_159
    :try_start_159
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getStatus()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    move-result-object v1

    sget-object v2, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->PAUSED:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    if-ne v1, v2, :cond_16e

    .line 5639
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Response;->setPaused(Z)V
    :try_end_167
    .catch Ljava/io/IOException; {:try_start_159 .. :try_end_167} :catch_1da
    .catch Ljava/lang/IllegalAccessException; {:try_start_159 .. :try_end_167} :catch_291
    .catchall {:try_start_159 .. :try_end_167} :catchall_28a

    .line 5721
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->outputStream:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;

    invoke-direct {p0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->closeAllSafely(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;)V

    goto/16 :goto_16

    .line 5643
    :cond_16e
    :try_start_16e
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->deliverStartEvent()V

    .line 5645
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->httpClient:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

    invoke-interface {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    iput-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->inputStream:Ljava/io/InputStream;

    .line 5647
    const/16 v1, 0x1000

    new-array v1, v1, [B

    .line 5649
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_1a2

    .line 5650
    invoke-virtual {v3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_1d6

    invoke-virtual {v3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_1d6

    .line 5651
    invoke-virtual {v3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    move-result v2

    if-eqz v2, :cond_1a2

    .line 5653
    invoke-virtual {v3}, Ljava/io/File;->createNewFile()Z

    .line 5661
    :cond_1a2
    :goto_1a2
    invoke-static {v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadRandomAccessFile;->create(Ljava/io/File;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;

    move-result-object v2

    iput-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->outputStream:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;

    .line 5663
    iget-boolean v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->isResumeSupported:Z

    if-eqz v2, :cond_1c1

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getDownloadedBytes()J

    move-result-wide v2

    cmp-long v2, v2, v8

    if-eqz v2, :cond_1c1

    .line 5664
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->outputStream:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;

    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getDownloadedBytes()J

    move-result-wide v4

    invoke-interface {v2, v4, v5}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;->seek(J)V

    .line 5667
    :cond_1c1
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getStatus()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    move-result-object v2

    sget-object v3, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->CANCELLED:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    if-ne v2, v3, :cond_1f8

    .line 5668
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Response;->setCancelled(Z)V
    :try_end_1cf
    .catch Ljava/io/IOException; {:try_start_16e .. :try_end_1cf} :catch_1da
    .catch Ljava/lang/IllegalAccessException; {:try_start_16e .. :try_end_1cf} :catch_291
    .catchall {:try_start_16e .. :try_end_1cf} :catchall_28a

    .line 5721
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->outputStream:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;

    invoke-direct {p0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->closeAllSafely(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;)V

    goto/16 :goto_16

    .line 5657
    :cond_1d6
    :try_start_1d6
    invoke-virtual {v3}, Ljava/io/File;->createNewFile()Z
    :try_end_1d9
    .catch Ljava/io/IOException; {:try_start_1d6 .. :try_end_1d9} :catch_1da
    .catch Ljava/lang/IllegalAccessException; {:try_start_1d6 .. :try_end_1d9} :catch_291
    .catchall {:try_start_1d6 .. :try_end_1d9} :catchall_28a

    goto :goto_1a2

    .line 5712
    :catch_1da
    move-exception v1

    .line 5713
    :goto_1db
    :try_start_1db
    iget-boolean v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->isResumeSupported:Z

    if-nez v2, :cond_1e2

    .line 5714
    invoke-direct {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->deleteTempFile()V

    .line 5716
    :cond_1e2
    new-instance v2, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;

    invoke-direct {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;-><init>()V

    .line 5717
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;->setConnectionError(Z)V

    .line 5718
    invoke-virtual {v2, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;->setConnectionException(Ljava/lang/Throwable;)V

    .line 5719
    invoke-virtual {v0, v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Response;->setError(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;)V
    :try_end_1f1
    .catchall {:try_start_1db .. :try_end_1f1} :catchall_28a

    .line 5721
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->outputStream:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;

    invoke-direct {p0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->closeAllSafely(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;)V

    goto/16 :goto_16

    .line 5670
    :cond_1f8
    :try_start_1f8
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getStatus()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    move-result-object v2

    sget-object v3, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->PAUSED:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    if-ne v2, v3, :cond_20d

    .line 5671
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Response;->setPaused(Z)V
    :try_end_206
    .catch Ljava/io/IOException; {:try_start_1f8 .. :try_end_206} :catch_1da
    .catch Ljava/lang/IllegalAccessException; {:try_start_1f8 .. :try_end_206} :catch_291
    .catchall {:try_start_1f8 .. :try_end_206} :catchall_28a

    .line 5721
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->outputStream:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;

    invoke-direct {p0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->closeAllSafely(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;)V

    goto/16 :goto_16

    .line 5677
    :cond_20d
    :try_start_20d
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->inputStream:Ljava/io/InputStream;

    const/4 v3, 0x0

    const/16 v4, 0x1000

    invoke-virtual {v2, v1, v3, v4}, Ljava/io/InputStream;->read([BII)I

    move-result v2

    .line 5679
    const/4 v3, -0x1

    if-ne v2, v3, :cond_240

    .line 5702
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getDirPath()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getFileName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Utils;->getPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 5704
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->tempPath:Ljava/lang/String;

    invoke-static {v2, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Utils;->renameFileName(Ljava/lang/String;Ljava/lang/String;)V

    .line 5706
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Response;->setSuccessful(Z)V

    .line 5708
    iget-boolean v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->isResumeSupported:Z

    if-eqz v1, :cond_239

    .line 5709
    invoke-direct {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->removeNoMoreNeededModelFromDatabase()V
    :try_end_239
    .catch Ljava/io/IOException; {:try_start_20d .. :try_end_239} :catch_1da
    .catch Ljava/lang/IllegalAccessException; {:try_start_20d .. :try_end_239} :catch_291
    .catchall {:try_start_20d .. :try_end_239} :catchall_28a

    .line 5721
    :cond_239
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->outputStream:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;

    invoke-direct {p0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->closeAllSafely(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;)V

    goto/16 :goto_16

    .line 5683
    :cond_240
    :try_start_240
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->outputStream:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;

    const/4 v4, 0x0

    invoke-interface {v3, v1, v4, v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;->write([BII)V

    .line 5685
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v4}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getDownloadedBytes()J

    move-result-wide v4

    int-to-long v6, v2

    add-long/2addr v4, v6

    invoke-virtual {v3, v4, v5}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->setDownloadedBytes(J)V

    .line 5687
    invoke-direct {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->sendProgress()V

    .line 5689
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->outputStream:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;

    invoke-direct {p0, v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->syncIfRequired(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;)V

    .line 5691
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getStatus()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    move-result-object v2

    sget-object v3, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->CANCELLED:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    if-ne v2, v3, :cond_270

    .line 5692
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Response;->setCancelled(Z)V
    :try_end_269
    .catch Ljava/io/IOException; {:try_start_240 .. :try_end_269} :catch_1da
    .catch Ljava/lang/IllegalAccessException; {:try_start_240 .. :try_end_269} :catch_291
    .catchall {:try_start_240 .. :try_end_269} :catchall_28a

    .line 5721
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->outputStream:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;

    invoke-direct {p0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->closeAllSafely(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;)V

    goto/16 :goto_16

    .line 5694
    :cond_270
    :try_start_270
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-virtual {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->getStatus()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    move-result-object v2

    sget-object v3, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->PAUSED:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    if-ne v2, v3, :cond_20d

    .line 5695
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->outputStream:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;

    invoke-direct {p0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->sync(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;)V

    .line 5696
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Response;->setPaused(Z)V
    :try_end_283
    .catch Ljava/io/IOException; {:try_start_270 .. :try_end_283} :catch_1da
    .catch Ljava/lang/IllegalAccessException; {:try_start_270 .. :try_end_283} :catch_291
    .catchall {:try_start_270 .. :try_end_283} :catchall_28a

    .line 5721
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->outputStream:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;

    invoke-direct {p0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->closeAllSafely(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;)V

    goto/16 :goto_16

    .line 5720
    :catchall_28a
    move-exception v0

    .line 5721
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->outputStream:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;

    invoke-direct {p0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->closeAllSafely(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;)V

    .line 5722
    throw v0

    .line 5712
    :catch_291
    move-exception v1

    goto/16 :goto_1db

    :cond_294
    move-object v1, v2

    goto/16 :goto_e0
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.Error (com.jatodoshackers.returnsffh4v151.AppsActivity$Error)
.class public Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;
.super Ljava/lang/Object;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Error"
.end annotation


# instance fields
.field private connectionException:Ljava/lang/Throwable;

.field private headerFields:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private isConnectionError:Z

.field private isServerError:Z

.field private responseCode:I

.field private serverErrorMessage:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 6428
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getConnectionException()Ljava/lang/Throwable;
    .registers 2

    .prologue
    .line 6474
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;->connectionException:Ljava/lang/Throwable;

    return-object v0
.end method

.method public getHeaderFields()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .prologue
    .line 6466
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;->headerFields:Ljava/util/Map;

    return-object v0
.end method

.method public getResponseCode()I
    .registers 2

    .prologue
    .line 6482
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;->responseCode:I

    return v0
.end method

.method public getServerErrorMessage()Ljava/lang/String;
    .registers 2

    .prologue
    .line 6458
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;->serverErrorMessage:Ljava/lang/String;

    return-object v0
.end method

.method public isConnectionError()Z
    .registers 2

    .prologue
    .line 6446
    iget-boolean v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;->isConnectionError:Z

    return v0
.end method

.method public isServerError()Z
    .registers 2

    .prologue
    .line 6438
    iget-boolean v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;->isServerError:Z

    return v0
.end method

.method public setConnectionError(Z)V
    .registers 2

    .prologue
    .line 6450
    iput-boolean p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;->isConnectionError:Z

    .line 6451
    return-void
.end method

.method public setConnectionException(Ljava/lang/Throwable;)V
    .registers 2

    .prologue
    .line 6470
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;->connectionException:Ljava/lang/Throwable;

    .line 6471
    return-void
.end method

.method public setHeaderFields(Ljava/util/Map;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;>;)V"
        }
    .end annotation

    .prologue
    .line 6462
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;->headerFields:Ljava/util/Map;

    .line 6463
    return-void
.end method

.method public setResponseCode(I)V
    .registers 2

    .prologue
    .line 6478
    iput p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;->responseCode:I

    .line 6479
    return-void
.end method

.method public setServerError(Z)V
    .registers 2

    .prologue
    .line 6442
    iput-boolean p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;->isServerError:Z

    .line 6443
    return-void
.end method

.method public setServerErrorMessage(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 6454
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;->serverErrorMessage:Ljava/lang/String;

    .line 6455
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.ExecutorSupplier (com.jatodoshackers.returnsffh4v151.AppsActivity$ExecutorSupplier)
.class public interface abstract Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ExecutorSupplier;
.super Ljava/lang/Object;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ExecutorSupplier"
.end annotation


# virtual methods
.method public abstract forBackgroundTasks()Ljava/util/concurrent/Executor;
.end method

.method public abstract forDownloadTasks()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadExecutor;
.end method

.method public abstract forMainThreadTasks()Ljava/util/concurrent/Executor;
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.FileDownloadOutputStream (com.jatodoshackers.returnsffh4v151.AppsActivity$FileDownloadOutputStream)
.class public interface abstract Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;
.super Ljava/lang/Object;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "FileDownloadOutputStream"
.end annotation


# virtual methods
.method public abstract close()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract flushAndSync()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract seek(J)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalAccessException;
        }
    .end annotation
.end method

.method public abstract setLength(J)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalAccessException;
        }
    .end annotation
.end method

.method public abstract write([BII)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.FileDownloadRandomAccessFile (com.jatodoshackers.returnsffh4v151.AppsActivity$FileDownloadRandomAccessFile)
.class public Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadRandomAccessFile;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FileDownloadRandomAccessFile"
.end annotation


# instance fields
.field private final fd:Ljava/io/FileDescriptor;

.field private final out:Ljava/io/BufferedOutputStream;

.field private final randomAccess:Ljava/io/RandomAccessFile;


# direct methods
.method private constructor <init>(Ljava/io/File;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 5254
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5255
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v1, "rw"

    invoke-direct {v0, p1, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadRandomAccessFile;->randomAccess:Ljava/io/RandomAccessFile;

    .line 5256
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadRandomAccessFile;->randomAccess:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadRandomAccessFile;->fd:Ljava/io/FileDescriptor;

    .line 5257
    new-instance v0, Ljava/io/BufferedOutputStream;

    new-instance v1, Ljava/io/FileOutputStream;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadRandomAccessFile;->randomAccess:Ljava/io/RandomAccessFile;

    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->getFD()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadRandomAccessFile;->out:Ljava/io/BufferedOutputStream;

    .line 5258
    return-void
.end method

.method public static create(Ljava/io/File;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadOutputStream;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 5288
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadRandomAccessFile;

    invoke-direct {v0, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadRandomAccessFile;-><init>(Ljava/io/File;)V

    return-object v0
.end method


# virtual methods
.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 5273
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadRandomAccessFile;->out:Ljava/io/BufferedOutputStream;

    invoke-virtual {v0}, Ljava/io/BufferedOutputStream;->close()V

    .line 5274
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadRandomAccessFile;->randomAccess:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    .line 5275
    return-void
.end method

.method public flushAndSync()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 5267
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadRandomAccessFile;->out:Ljava/io/BufferedOutputStream;

    invoke-virtual {v0}, Ljava/io/BufferedOutputStream;->flush()V

    .line 5268
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadRandomAccessFile;->fd:Ljava/io/FileDescriptor;

    invoke-virtual {v0}, Ljava/io/FileDescriptor;->sync()V

    .line 5269
    return-void
.end method

.method public seek(J)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 5279
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadRandomAccessFile;->randomAccess:Ljava/io/RandomAccessFile;

    invoke-virtual {v0, p1, p2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 5280
    return-void
.end method

.method public setLength(J)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 5284
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadRandomAccessFile;->randomAccess:Ljava/io/RandomAccessFile;

    invoke-virtual {v0, p1, p2}, Ljava/io/RandomAccessFile;->setLength(J)V

    .line 5285
    return-void
.end method

.method public write([BII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 5262
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$FileDownloadRandomAccessFile;->out:Ljava/io/BufferedOutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/BufferedOutputStream;->write([BII)V

    .line 5263
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.HttpClient (com.jatodoshackers.returnsffh4v151.AppsActivity$HttpClient)
.class public interface abstract Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "HttpClient"
.end annotation


# virtual methods
.method public abstract clone()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;
.end method

.method public abstract close()V
.end method

.method public abstract connect(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract getContentLength()J
.end method

.method public abstract getErrorStream()Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract getHeaderFields()Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end method

.method public abstract getInputStream()Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract getResponseCode()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract getResponseHeader(Ljava/lang/String;)Ljava/lang/String;
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.MainThreadExecutor (com.jatodoshackers.returnsffh4v151.AppsActivity$MainThreadExecutor)
.class public Lcom/jatodoshackers/returnsffh4v151/AppsActivity$MainThreadExecutor;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Ljava/util/concurrent/Executor;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MainThreadExecutor"
.end annotation


# instance fields
.field private final handler:Landroid/os/Handler;


# direct methods
.method public constructor <init>()V
    .registers 3

    .prologue
    .line 4723
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4725
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$MainThreadExecutor;->handler:Landroid/os/Handler;

    .line 4723
    return-void
.end method


# virtual methods
.method public execute(Ljava/lang/Runnable;)V
    .registers 3

    .prologue
    .line 4729
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$MainThreadExecutor;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 4730
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.NoOpsDbHelper (com.jatodoshackers.returnsffh4v151.AppsActivity$NoOpsDbHelper)
.class public Lcom/jatodoshackers/returnsffh4v151/AppsActivity$NoOpsDbHelper;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DbHelper;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "NoOpsDbHelper"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 5035
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5037
    return-void
.end method


# virtual methods
.method public clear()V
    .registers 1

    .prologue
    .line 5072
    return-void
.end method

.method public find(I)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;
    .registers 3

    .prologue
    .line 5041
    const/4 v0, 0x0

    return-object v0
.end method

.method public getUnwantedModels(I)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List",
            "<",
            "Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;",
            ">;"
        }
    .end annotation

    .prologue
    .line 5066
    const/4 v0, 0x0

    return-object v0
.end method

.method public insert(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;)V
    .registers 2

    .prologue
    .line 5047
    return-void
.end method

.method public remove(I)V
    .registers 2

    .prologue
    .line 5062
    return-void
.end method

.method public update(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;)V
    .registers 2

    .prologue
    .line 5052
    return-void
.end method

.method public updateProgress(IJJ)V
    .registers 6

    .prologue
    .line 5057
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.OnCancelListener (com.jatodoshackers.returnsffh4v151.AppsActivity$OnCancelListener)
.class public interface abstract Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnCancelListener;
.super Ljava/lang/Object;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnCancelListener"
.end annotation


# virtual methods
.method public abstract onCancel()V
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.OnDownloadListener (com.jatodoshackers.returnsffh4v151.AppsActivity$OnDownloadListener)
.class public interface abstract Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnDownloadListener;
.super Ljava/lang/Object;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnDownloadListener"
.end annotation


# virtual methods
.method public abstract onDownloadComplete()V
.end method

.method public abstract onError(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;)V
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.OnPauseListener (com.jatodoshackers.returnsffh4v151.AppsActivity$OnPauseListener)
.class public interface abstract Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnPauseListener;
.super Ljava/lang/Object;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnPauseListener"
.end annotation


# virtual methods
.method public abstract onPause()V
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.OnProgressListener (com.jatodoshackers.returnsffh4v151.AppsActivity$OnProgressListener)
.class public interface abstract Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnProgressListener;
.super Ljava/lang/Object;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnProgressListener"
.end annotation


# virtual methods
.method public abstract onProgress(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Progress;)V
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.OnStartOrResumeListener (com.jatodoshackers.returnsffh4v151.AppsActivity$OnStartOrResumeListener)
.class public interface abstract Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnStartOrResumeListener;
.super Ljava/lang/Object;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnStartOrResumeListener"
.end annotation


# virtual methods
.method public abstract onStartOrResume()V
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.PRDownloader (com.jatodoshackers.returnsffh4v151.AppsActivity$PRDownloader)
.class public Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloader;
.super Ljava/lang/Object;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PRDownloader"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 6523
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6524
    return-void
.end method

.method public static cancel(I)V
    .registers 2

    .prologue
    .line 6582
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->getInstance()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->cancel(I)V

    .line 6583
    return-void
.end method

.method public static cancel(Ljava/lang/Object;)V
    .registers 2

    .prologue
    .line 6591
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->getInstance()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->cancel(Ljava/lang/Object;)V

    .line 6592
    return-void
.end method

.method public static cancelAll()V
    .registers 1

    .prologue
    .line 6598
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->getInstance()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->cancelAll()V

    .line 6599
    return-void
.end method

.method public static cleanUp(I)V
    .registers 1

    .prologue
    .line 6617
    invoke-static {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Utils;->deleteUnwantedModelsAndTempFiles(I)V

    .line 6618
    return-void
.end method

.method public static download(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;
    .registers 4

    .prologue
    .line 6555
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;

    invoke-direct {v0, p0, p1, p2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestBuilder;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public static getStatus(I)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;
    .registers 2

    .prologue
    .line 6608
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->getInstance()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->getStatus(I)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    move-result-object v0

    return-object v0
.end method

.method public static initialize(Landroid/content/Context;)V
    .registers 2

    .prologue
    .line 6532
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig;->newBuilder()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig$Builder;->build()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloader;->initialize(Landroid/content/Context;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig;)V

    .line 6533
    return-void
.end method

.method public static initialize(Landroid/content/Context;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig;)V
    .registers 3

    .prologue
    .line 6542
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->getInstance()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->init(Landroid/content/Context;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig;)V

    .line 6543
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->initialize()V

    .line 6544
    return-void
.end method

.method public static pause(I)V
    .registers 2

    .prologue
    .line 6564
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->getInstance()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->pause(I)V

    .line 6565
    return-void
.end method

.method public static resume(I)V
    .registers 2

    .prologue
    .line 6573
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->getInstance()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequestQueue;->resume(I)V

    .line 6574
    return-void
.end method

.method public static shutDown()V
    .registers 0

    .prologue
    .line 6624
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;->shutDown()V

    .line 6625
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.PRDownloaderConfig (com.jatodoshackers.returnsffh4v151.AppsActivity$PRDownloaderConfig)
.class public Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig;
.super Ljava/lang/Object;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PRDownloaderConfig"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig$Builder;
    }
.end annotation


# instance fields
.field private connectTimeout:I

.field private databaseEnabled:Z

.field private httpClient:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

.field private readTimeout:I

.field private userAgent:Ljava/lang/String;


# direct methods
.method private constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig$Builder;)V
    .registers 3

    .prologue
    .line 6637
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6638
    iget v0, p1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig$Builder;->readTimeout:I

    iput v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig;->readTimeout:I

    .line 6639
    iget v0, p1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig$Builder;->connectTimeout:I

    iput v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig;->connectTimeout:I

    .line 6640
    iget-object v0, p1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig$Builder;->userAgent:Ljava/lang/String;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig;->userAgent:Ljava/lang/String;

    .line 6641
    iget-object v0, p1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig$Builder;->httpClient:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig;->httpClient:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

    .line 6642
    iget-boolean v0, p1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig$Builder;->databaseEnabled:Z

    iput-boolean v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig;->databaseEnabled:Z

    .line 6643
    return-void
.end method

.method synthetic constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig$Builder;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig;)V
    .registers 3

    .prologue
    .line 6637
    invoke-direct {p0, p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig$Builder;)V

    return-void
.end method

.method public static newBuilder()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig$Builder;
    .registers 1

    .prologue
    .line 6686
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig$Builder;

    invoke-direct {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig$Builder;-><init>()V

    return-object v0
.end method


# virtual methods
.method public getConnectTimeout()I
    .registers 2

    .prologue
    .line 6654
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig;->connectTimeout:I

    return v0
.end method

.method public getHttpClient()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;
    .registers 2

    .prologue
    .line 6670
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig;->httpClient:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

    return-object v0
.end method

.method public getReadTimeout()I
    .registers 2

    .prologue
    .line 6646
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig;->readTimeout:I

    return v0
.end method

.method public getUserAgent()Ljava/lang/String;
    .registers 2

    .prologue
    .line 6662
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig;->userAgent:Ljava/lang/String;

    return-object v0
.end method

.method public isDatabaseEnabled()Z
    .registers 2

    .prologue
    .line 6678
    iget-boolean v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig;->databaseEnabled:Z

    return v0
.end method

.method public setConnectTimeout(I)V
    .registers 2

    .prologue
    .line 6658
    iput p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig;->connectTimeout:I

    .line 6659
    return-void
.end method

.method public setDatabaseEnabled(Z)V
    .registers 2

    .prologue
    .line 6682
    iput-boolean p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig;->databaseEnabled:Z

    .line 6683
    return-void
.end method

.method public setHttpClient(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;)V
    .registers 2

    .prologue
    .line 6674
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig;->httpClient:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

    .line 6675
    return-void
.end method

.method public setReadTimeout(I)V
    .registers 2

    .prologue
    .line 6650
    iput p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig;->readTimeout:I

    .line 6651
    return-void
.end method

.method public setUserAgent(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 6666
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig;->userAgent:Ljava/lang/String;

    .line 6667
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.PRDownloaderConfig.Builder (com.jatodoshackers.returnsffh4v151.AppsActivity$PRDownloaderConfig$Builder)
.class public Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig$Builder;
.super Ljava/lang/Object;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field connectTimeout:I

.field databaseEnabled:Z

.field httpClient:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

.field readTimeout:I

.field userAgent:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    const/16 v0, 0x4e20

    .line 6689
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6691
    iput v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig$Builder;->readTimeout:I

    .line 6692
    iput v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig$Builder;->connectTimeout:I

    .line 6693
    const-string v0, "PRDownloader"

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig$Builder;->userAgent:Ljava/lang/String;

    .line 6694
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DefaultHttpClient;

    invoke-direct {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DefaultHttpClient;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig$Builder;->httpClient:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

    .line 6695
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig$Builder;->databaseEnabled:Z

    .line 6689
    return-void
.end method


# virtual methods
.method public build()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig;
    .registers 3

    .prologue
    .line 6723
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig$Builder;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig;)V

    return-object v0
.end method

.method public setConnectTimeout(I)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig$Builder;
    .registers 2

    .prologue
    .line 6703
    iput p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig$Builder;->connectTimeout:I

    .line 6704
    return-object p0
.end method

.method public setDatabaseEnabled(Z)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig$Builder;
    .registers 2

    .prologue
    .line 6718
    iput-boolean p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig$Builder;->databaseEnabled:Z

    .line 6719
    return-object p0
.end method

.method public setHttpClient(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig$Builder;
    .registers 2

    .prologue
    .line 6713
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig$Builder;->httpClient:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

    .line 6714
    return-object p0
.end method

.method public setReadTimeout(I)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig$Builder;
    .registers 2

    .prologue
    .line 6698
    iput p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig$Builder;->readTimeout:I

    .line 6699
    return-object p0
.end method

.method public setUserAgent(Ljava/lang/String;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig$Builder;
    .registers 2

    .prologue
    .line 6708
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PRDownloaderConfig$Builder;->userAgent:Ljava/lang/String;

    .line 6709
    return-object p0
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.Priority (com.jatodoshackers.returnsffh4v151.AppsActivity$Priority)
.class public final enum Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;
.super Ljava/lang/Enum;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Priority"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;

.field public static final enum HIGH:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;

.field public static final enum IMMEDIATE:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;

.field public static final enum LOW:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;

.field public static final enum MEDIUM:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .prologue
    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 6730
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;

    const-string v1, "LOW"

    invoke-direct {v0, v1, v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;-><init>(Ljava/lang/String;I)V

    .line 6733
    sput-object v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;->LOW:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;

    .line 6735
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;

    const-string v1, "MEDIUM"

    invoke-direct {v0, v1, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;-><init>(Ljava/lang/String;I)V

    .line 6738
    sput-object v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;->MEDIUM:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;

    .line 6740
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;

    const-string v1, "HIGH"

    invoke-direct {v0, v1, v4}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;-><init>(Ljava/lang/String;I)V

    .line 6743
    sput-object v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;->HIGH:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;

    .line 6745
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;

    const-string v1, "IMMEDIATE"

    invoke-direct {v0, v1, v5}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;-><init>(Ljava/lang/String;I)V

    .line 6748
    sput-object v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;->IMMEDIATE:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;

    .line 6728
    const/4 v0, 0x4

    new-array v0, v0, [Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;

    sget-object v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;->LOW:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;

    aput-object v1, v0, v2

    sget-object v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;->MEDIUM:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;

    aput-object v1, v0, v3

    sget-object v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;->HIGH:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;

    aput-object v1, v0, v4

    sget-object v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;->IMMEDIATE:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;

    aput-object v1, v0, v5

    sput-object v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;->ENUM$VALUES:[Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .prologue
    .line 6728
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;
    .registers 2

    .prologue
    .line 1
    const-class v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;

    return-object v0
.end method

.method public static values()[Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;
    .registers 4

    .prologue
    const/4 v3, 0x0

    .line 1
    sget-object v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;->ENUM$VALUES:[Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;

    array-length v1, v0

    new-array v2, v1, [Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.PriorityThreadFactory (com.jatodoshackers.returnsffh4v151.AppsActivity$PriorityThreadFactory)
.class public Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PriorityThreadFactory;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Ljava/util/concurrent/ThreadFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PriorityThreadFactory"
.end annotation


# instance fields
.field private final mThreadPriority:I


# direct methods
.method constructor <init>(I)V
    .registers 2

    .prologue
    .line 4737
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4738
    iput p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PriorityThreadFactory;->mThreadPriority:I

    .line 4739
    return-void
.end method

.method static synthetic access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PriorityThreadFactory;)I
    .registers 2

    .prologue
    .line 4735
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PriorityThreadFactory;->mThreadPriority:I

    return v0
.end method


# virtual methods
.method public newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 4

    .prologue
    .line 4743
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PriorityThreadFactory$1;

    invoke-direct {v0, p0, p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PriorityThreadFactory$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PriorityThreadFactory;Ljava/lang/Runnable;)V

    .line 4754
    new-instance v1, Ljava/lang/Thread;

    invoke-direct {v1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    return-object v1
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.PriorityThreadFactory.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.AppsActivity$PriorityThreadFactory$1)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PriorityThreadFactory$1;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PriorityThreadFactory;->newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PriorityThreadFactory;

.field private final synthetic val$runnable:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PriorityThreadFactory;Ljava/lang/Runnable;)V
    .registers 3

    .prologue
    .line 4743
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PriorityThreadFactory$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PriorityThreadFactory;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PriorityThreadFactory$1;->val$runnable:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 4747
    :try_start_0
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PriorityThreadFactory$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PriorityThreadFactory;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PriorityThreadFactory;->access$0(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PriorityThreadFactory;)I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_9} :catch_f

    .line 4751
    :goto_9
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$PriorityThreadFactory$1;->val$runnable:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 4752
    return-void

    :catch_f
    move-exception v0

    goto :goto_9
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.ProgDiagTask (com.jatodoshackers.returnsffh4v151.AppsActivity$ProgDiagTask)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;
.super Landroid/os/AsyncTask;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ProgDiagTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Ljava/lang/String;",
        "Ljava/lang/Integer;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field filename:Ljava/lang/String;

.field prog:Landroid/app/ProgressDialog;

.field result:Ljava/lang/String;

.field size:D

.field sumCount:D

.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;


# direct methods
.method private constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity;)V
    .registers 6

    .prologue
    const-wide/16 v2, 0x0

    .line 8143
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 8159
    const-string v0, ""

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->filename:Ljava/lang/String;

    .line 8160
    const-string v0, ""

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->result:Ljava/lang/String;

    .line 8161
    iput-wide v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->size:D

    .line 8162
    iput-wide v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->sumCount:D

    .line 8143
    return-void
.end method


# virtual methods
.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->doInBackground([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/String;)Ljava/lang/String;
    .registers 14

    .prologue
    const-wide/16 v10, 0x0

    const/4 v1, 0x0

    .line 8167
    const/4 v0, 0x0

    :try_start_4
    aget-object v0, p1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v2, v3}, Landroid/webkit/URLUtil;->guessFileName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->filename:Ljava/lang/String;

    .line 8168
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->prog:Landroid/app/ProgressDialog;

    const-string v2, "\nAtualizando aplicativo: "

    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->filename:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 8171
    new-instance v0, Ljava/net/URL;

    const/4 v2, 0x0

    aget-object v2, p1, v2

    invoke-direct {v0, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 8172
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    .line 8173
    instance-of v2, v0, Ljava/net/HttpURLConnection;

    if-nez v2, :cond_3d

    .line 8174
    new-instance v0, Ljava/io/IOException;

    const-string v1, "URL is not an Http URL"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_33
    .catch Ljava/net/MalformedURLException; {:try_start_4 .. :try_end_33} :catch_33
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_33} :catch_9d
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_33} :catch_db

    .line 8203
    :catch_33
    move-exception v0

    .line 8204
    invoke-virtual {v0}, Ljava/net/MalformedURLException;->getMessage()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->result:Ljava/lang/String;

    .line 8210
    :goto_3a
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->result:Ljava/lang/String;

    return-object v0

    .line 8175
    :cond_3d
    :try_start_3d
    check-cast v0, Ljava/net/HttpURLConnection;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->setAllowUserInteraction(Z)V

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const-string v2, "GET"

    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->connect()V

    .line 8176
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    .line 8177
    const/16 v3, 0xc8

    if-ne v2, v3, :cond_a5

    .line 8178
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    .line 8179
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v0

    int-to-double v2, v0

    iput-wide v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->size:D

    move-object v0, v1

    .line 8183
    :goto_63
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->getExternalStorageDir()Ljava/lang/String;

    move-result-object v1

    const-string v2, "/Jato Downloads/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "nomepath"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 8185
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 8187
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_87
    .catch Ljava/net/MalformedURLException; {:try_start_3d .. :try_end_87} :catch_33
    .catch Ljava/io/IOException; {:try_start_3d .. :try_end_87} :catch_9d
    .catch Ljava/lang/Exception; {:try_start_3d .. :try_end_87} :catch_db

    .line 8190
    const-wide/16 v2, 0x0

    :try_start_89
    iput-wide v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->sumCount:D

    .line 8191
    const/16 v2, 0x400

    new-array v2, v2, [B

    .line 8192
    :cond_8f
    :goto_8f
    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I
    :try_end_92
    .catchall {:try_start_89 .. :try_end_92} :catchall_d6

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_ab

    .line 8200
    :try_start_96
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 8202
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_9c
    .catch Ljava/net/MalformedURLException; {:try_start_96 .. :try_end_9c} :catch_33
    .catch Ljava/io/IOException; {:try_start_96 .. :try_end_9c} :catch_9d
    .catch Ljava/lang/Exception; {:try_start_96 .. :try_end_9c} :catch_db

    goto :goto_3a

    .line 8205
    :catch_9d
    move-exception v0

    .line 8206
    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->result:Ljava/lang/String;

    goto :goto_3a

    .line 8181
    :cond_a5
    :try_start_a5
    const-string v0, "There was an error"

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->result:Ljava/lang/String;
    :try_end_a9
    .catch Ljava/net/MalformedURLException; {:try_start_a5 .. :try_end_a9} :catch_33
    .catch Ljava/io/IOException; {:try_start_a5 .. :try_end_a9} :catch_9d
    .catch Ljava/lang/Exception; {:try_start_a5 .. :try_end_a9} :catch_db

    move-object v0, v1

    goto :goto_63

    .line 8193
    :cond_ab
    const/4 v4, 0x0

    :try_start_ac
    invoke-virtual {v1, v2, v4, v3}, Ljava/io/OutputStream;->write([BII)V

    .line 8194
    iget-wide v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->sumCount:D

    int-to-double v6, v3

    add-double/2addr v4, v6

    iput-wide v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->sumCount:D

    .line 8195
    iget-wide v4, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->size:D

    cmpl-double v3, v4, v10

    if-lez v3, :cond_8f

    .line 8196
    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Integer;

    const/4 v4, 0x0

    iget-wide v6, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->sumCount:D

    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    mul-double/2addr v6, v8

    iget-wide v8, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->size:D

    div-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->round(D)J

    move-result-wide v6

    long-to-int v5, v6

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-virtual {p0, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->publishProgress([Ljava/lang/Object;)V
    :try_end_d5
    .catchall {:try_start_ac .. :try_end_d5} :catchall_d6

    goto :goto_8f

    .line 8199
    :catchall_d6
    move-exception v0

    .line 8200
    :try_start_d7
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 8201
    throw v0
    :try_end_db
    .catch Ljava/net/MalformedURLException; {:try_start_d7 .. :try_end_db} :catch_33
    .catch Ljava/io/IOException; {:try_start_d7 .. :try_end_db} :catch_9d
    .catch Ljava/lang/Exception; {:try_start_d7 .. :try_end_db} :catch_db

    .line 8207
    :catch_db
    move-exception v0

    .line 8208
    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->result:Ljava/lang/String;

    goto/16 :goto_3a
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .registers 2

    .prologue
    .line 1
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->onPostExecute(Ljava/lang/String;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/String;)V
    .registers 6

    .prologue
    .line 8221
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    const-string v1, "/Jato Downloads/"

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "nomepath"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->_Install(Ljava/lang/String;)V

    .line 8222
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->prog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 8223
    return-void
.end method

.method protected onPreExecute()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 8147
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    .line 8148
    new-instance v0, Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->prog:Landroid/app/ProgressDialog;

    .line 8149
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->prog:Landroid/app/ProgressDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setProgressStyle(I)V

    .line 8150
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->prog:Landroid/app/ProgressDialog;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMax(I)V

    .line 8151
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->prog:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 8152
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->prog:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 8153
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->prog:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setCanceledOnTouchOutside(Z)V

    .line 8154
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->prog:Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->this$0:Lcom/jatodoshackers/returnsffh4v151/AppsActivity;

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "nomeapp"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 8155
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->prog:Landroid/app/ProgressDialog;

    const-string v1, "Baixando arquivo"

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 8156
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->prog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 8157
    return-void
.end method

.method protected varargs onProgressUpdate([Ljava/lang/Integer;)V
    .registers 4

    .prologue
    .line 8214
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onProgressUpdate([Ljava/lang/Object;)V

    .line 8215
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->prog:Landroid/app/ProgressDialog;

    array-length v1, p1

    add-int/lit8 v1, v1, -0x1

    aget-object v1, p1, v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setProgress(I)V

    .line 8216
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->prog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->getProgress()I

    .line 8218
    return-void
.end method

.method protected bridge varargs synthetic onProgressUpdate([Ljava/lang/Object;)V
    .registers 2

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgDiagTask;->onProgressUpdate([Ljava/lang/Integer;)V

    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.Progress (com.jatodoshackers.returnsffh4v151.AppsActivity$Progress)
.class public Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Progress;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Progress"
.end annotation


# instance fields
.field public currentBytes:J

.field public totalBytes:J


# direct methods
.method public constructor <init>(JJ)V
    .registers 6

    .prologue
    .line 6757
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6758
    iput-wide p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Progress;->currentBytes:J

    .line 6759
    iput-wide p3, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Progress;->totalBytes:J

    .line 6760
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 5

    .prologue
    .line 6764
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Progress{currentBytes="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6765
    iget-wide v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Progress;->currentBytes:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 6766
    const-string v1, ", totalBytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Progress;->totalBytes:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 6767
    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 6764
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.ProgressHandler (com.jatodoshackers.returnsffh4v151.AppsActivity$ProgressHandler)
.class public Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgressHandler;
.super Landroid/os/Handler;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ProgressHandler"
.end annotation


# instance fields
.field private final listener:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnProgressListener;


# direct methods
.method public constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnProgressListener;)V
    .registers 3

    .prologue
    .line 5080
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 5081
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgressHandler;->listener:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnProgressListener;

    .line 5082
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 4

    .prologue
    .line 5086
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_18

    .line 5094
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 5097
    :cond_8
    :goto_8
    return-void

    .line 5088
    :pswitch_9
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgressHandler;->listener:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnProgressListener;

    if-eqz v0, :cond_8

    .line 5089
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Progress;

    .line 5090
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ProgressHandler;->listener:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnProgressListener;

    invoke-interface {v1, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$OnProgressListener;->onProgress(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Progress;)V

    goto :goto_8

    .line 5086
    nop

    :pswitch_data_18
    .packed-switch 0x1
        :pswitch_9
    .end packed-switch
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.RequestBuilder (com.jatodoshackers.returnsffh4v151.AppsActivity$RequestBuilder)
.class public interface abstract Lcom/jatodoshackers/returnsffh4v151/AppsActivity$RequestBuilder;
.super Ljava/lang/Object;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "RequestBuilder"
.end annotation


# virtual methods
.method public abstract setConnectTimeout(I)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$RequestBuilder;
.end method

.method public abstract setHeader(Ljava/lang/String;Ljava/lang/String;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$RequestBuilder;
.end method

.method public abstract setPriority(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Priority;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$RequestBuilder;
.end method

.method public abstract setReadTimeout(I)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$RequestBuilder;
.end method

.method public abstract setTag(Ljava/lang/Object;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$RequestBuilder;
.end method

.method public abstract setUserAgent(Ljava/lang/String;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$RequestBuilder;
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.Response (com.jatodoshackers.returnsffh4v151.AppsActivity$Response)
.class public Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Response;
.super Ljava/lang/Object;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Response"
.end annotation


# instance fields
.field private error:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;

.field private isCancelled:Z

.field private isPaused:Z

.field private isSuccessful:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 6771
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getError()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;
    .registers 2

    .prologue
    .line 6779
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Response;->error:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;

    return-object v0
.end method

.method public isCancelled()Z
    .registers 2

    .prologue
    .line 6803
    iget-boolean v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Response;->isCancelled:Z

    return v0
.end method

.method public isPaused()Z
    .registers 2

    .prologue
    .line 6795
    iget-boolean v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Response;->isPaused:Z

    return v0
.end method

.method public isSuccessful()Z
    .registers 2

    .prologue
    .line 6787
    iget-boolean v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Response;->isSuccessful:Z

    return v0
.end method

.method public setCancelled(Z)V
    .registers 2

    .prologue
    .line 6807
    iput-boolean p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Response;->isCancelled:Z

    .line 6808
    return-void
.end method

.method public setError(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;)V
    .registers 2

    .prologue
    .line 6783
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Response;->error:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Error;

    .line 6784
    return-void
.end method

.method public setPaused(Z)V
    .registers 2

    .prologue
    .line 6799
    iput-boolean p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Response;->isPaused:Z

    .line 6800
    return-void
.end method

.method public setSuccessful(Z)V
    .registers 2

    .prologue
    .line 6791
    iput-boolean p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Response;->isSuccessful:Z

    .line 6792
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.Status (com.jatodoshackers.returnsffh4v151.AppsActivity$Status)
.class public final enum Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;
.super Ljava/lang/Enum;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Status"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum CANCELLED:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

.field public static final enum COMPLETED:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

.field private static final synthetic ENUM$VALUES:[Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

.field public static final enum FAILED:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

.field public static final enum PAUSED:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

.field public static final enum QUEUED:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

.field public static final enum RUNNING:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

.field public static final enum UNKNOWN:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .prologue
    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 6814
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    const-string v1, "QUEUED"

    invoke-direct {v0, v1, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->QUEUED:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    .line 6816
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    const-string v1, "RUNNING"

    invoke-direct {v0, v1, v4}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->RUNNING:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    .line 6818
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    const-string v1, "PAUSED"

    invoke-direct {v0, v1, v5}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->PAUSED:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    .line 6820
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    const-string v1, "COMPLETED"

    invoke-direct {v0, v1, v6}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->COMPLETED:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    .line 6822
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    const-string v1, "CANCELLED"

    invoke-direct {v0, v1, v7}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->CANCELLED:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    .line 6824
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    const-string v1, "FAILED"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->FAILED:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    .line 6826
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->UNKNOWN:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    .line 6812
    const/4 v0, 0x7

    new-array v0, v0, [Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    sget-object v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->QUEUED:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    aput-object v1, v0, v3

    sget-object v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->RUNNING:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    aput-object v1, v0, v4

    sget-object v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->PAUSED:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    aput-object v1, v0, v5

    sget-object v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->COMPLETED:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    aput-object v1, v0, v6

    sget-object v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->CANCELLED:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    aput-object v1, v0, v7

    const/4 v1, 0x5

    sget-object v2, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->FAILED:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->UNKNOWN:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    aput-object v2, v0, v1

    sput-object v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->ENUM$VALUES:[Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .prologue
    .line 6812
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;
    .registers 2

    .prologue
    .line 1
    const-class v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    return-object v0
.end method

.method public static values()[Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;
    .registers 4

    .prologue
    const/4 v3, 0x0

    .line 1
    sget-object v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;->ENUM$VALUES:[Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    array-length v1, v0

    new-array v2, v1, [Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Status;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.SynchronousCall (com.jatodoshackers.returnsffh4v151.AppsActivity$SynchronousCall)
.class public Lcom/jatodoshackers/returnsffh4v151/AppsActivity$SynchronousCall;
.super Ljava/lang/Object;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SynchronousCall"
.end annotation


# instance fields
.field public final request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;


# direct methods
.method public constructor <init>(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)V
    .registers 2

    .prologue
    .line 5513
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5514
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$SynchronousCall;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    .line 5515
    return-void
.end method


# virtual methods
.method public execute()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Response;
    .registers 2

    .prologue
    .line 5518
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$SynchronousCall;->request:Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->create(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;

    move-result-object v0

    .line 5519
    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadTask;->run()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Response;

    move-result-object v0

    return-object v0
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.Utils (com.jatodoshackers.returnsffh4v151.AppsActivity$Utils)
.class public final Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Utils;
.super Ljava/lang/Object;
.source "AppsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Utils"
.end annotation


# static fields
.field private static final MAX_REDIRECTION:I = 0xa


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 6274
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6276
    return-void
.end method

.method public static deleteTempFileAndDatabaseEntryInBackground(Ljava/lang/String;I)V
    .registers 4

    .prologue
    .line 6307
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;->getInstance()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;->getExecutorSupplier()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ExecutorSupplier;

    move-result-object v0

    invoke-interface {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ExecutorSupplier;->forBackgroundTasks()Ljava/util/concurrent/Executor;

    move-result-object v0

    .line 6308
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Utils$1;

    invoke-direct {v1, p1, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Utils$1;-><init>(ILjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 6319
    return-void
.end method

.method public static deleteUnwantedModelsAndTempFiles(I)V
    .registers 3

    .prologue
    .line 6322
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;->getInstance()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Core;->getExecutorSupplier()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ExecutorSupplier;

    move-result-object v0

    invoke-interface {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ExecutorSupplier;->forBackgroundTasks()Ljava/util/concurrent/Executor;

    move-result-object v0

    .line 6323
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Utils$2;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Utils$2;-><init>(I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 6342
    return-void
.end method

.method public static getPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .prologue
    .line 6279
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getRedirectedConnectionIfAny(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .prologue
    .line 6372
    const/4 v2, 0x0

    .line 6373
    invoke-interface {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;->getResponseCode()I

    move-result v1

    .line 6374
    const-string v0, "Location"

    invoke-interface {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;->getResponseHeader(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 6376
    :cond_b
    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Utils;->isRedirection(I)Z

    move-result v1

    if-nez v1, :cond_12

    .line 6393
    return-object p0

    .line 6377
    :cond_12
    if-nez v0, :cond_1c

    .line 6378
    new-instance v0, Ljava/lang/IllegalAccessException;

    const-string v1, "Location is null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalAccessException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 6380
    :cond_1c
    invoke-interface {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;->close()V

    .line 6382
    invoke-virtual {p1, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;->setUrl(Ljava/lang/String;)V

    .line 6383
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->getInstance()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->getHttpClient()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;

    move-result-object p0

    .line 6384
    invoke-interface {p0, p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;->connect(Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadRequest;)V

    .line 6385
    invoke-interface {p0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;->getResponseCode()I

    move-result v1

    .line 6386
    const-string v0, "Location"

    invoke-interface {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$HttpClient;->getResponseHeader(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 6387
    add-int/lit8 v2, v2, 0x1

    .line 6388
    const/16 v3, 0xa

    if-lt v2, v3, :cond_b

    .line 6389
    new-instance v0, Ljava/lang/IllegalAccessException;

    const-string v1, "Max redirection done"

    invoke-direct {v0, v1}, Ljava/lang/IllegalAccessException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static getTempPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .prologue
    .line 6283
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p0, p1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Utils;->getPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ".temp"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getUniqueId(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .registers 10

    .prologue
    .line 6346
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 6351
    :try_start_21
    const-string v1, "MD5"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    const-string v2, "UTF-8"

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/security/MessageDigest;->digest([B)[B
    :try_end_30
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_21 .. :try_end_30} :catch_46
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_21 .. :try_end_30} :catch_4f

    move-result-object v1

    .line 6358
    new-instance v2, Ljava/lang/StringBuilder;

    array-length v0, v1

    mul-int/lit8 v0, v0, 0x2

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 6360
    array-length v3, v1

    const/4 v0, 0x0

    :goto_3b
    if-lt v0, v3, :cond_58

    .line 6365
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0

    .line 6352
    :catch_46
    move-exception v0

    .line 6353
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "NoSuchAlgorithmException"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 6354
    :catch_4f
    move-exception v0

    .line 6355
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "UnsupportedEncodingException"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 6360
    :cond_58
    aget-byte v4, v1, v0

    .line 6361
    and-int/lit16 v5, v4, 0xff

    const/16 v6, 0x10

    if-ge v5, v6, :cond_65

    const-string v5, "0"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6362
    :cond_65
    and-int/lit16 v4, v4, 0xff

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6360
    add-int/lit8 v0, v0, 0x1

    goto :goto_3b
.end method

.method private static isRedirection(I)Z
    .registers 2

    .prologue
    .line 6397
    const/16 v0, 0x12d

    if-eq p0, v0, :cond_1a

    .line 6398
    const/16 v0, 0x12e

    if-eq p0, v0, :cond_1a

    .line 6399
    const/16 v0, 0x12f

    if-eq p0, v0, :cond_1a

    .line 6400
    const/16 v0, 0x12c

    if-eq p0, v0, :cond_1a

    .line 6401
    const/16 v0, 0x133

    if-eq p0, v0, :cond_1a

    .line 6402
    const/16 v0, 0x134

    if-eq p0, v0, :cond_1a

    .line 6397
    const/4 v0, 0x0

    :goto_19
    return v0

    :cond_1a
    const/4 v0, 0x1

    goto :goto_19
.end method

.method public static renameFileName(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 6287
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 6289
    :try_start_5
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 6290
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_29

    .line 6291
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v2

    if-nez v2, :cond_29

    .line 6292
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Deletion Failed"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1e
    .catchall {:try_start_5 .. :try_end_1e} :catchall_1e

    .line 6298
    :catchall_1e
    move-exception v0

    .line 6299
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_28

    .line 6301
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 6303
    :cond_28
    throw v0

    .line 6295
    :cond_29
    :try_start_29
    invoke-virtual {v1, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_37

    .line 6296
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Rename Failed"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_37
    .catchall {:try_start_29 .. :try_end_37} :catchall_1e

    .line 6299
    :cond_37
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_40

    .line 6301
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 6304
    :cond_40
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.Utils.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.AppsActivity$Utils$1)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Utils$1;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Utils;->deleteTempFileAndDatabaseEntryInBackground(Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$downloadId:I

.field private final synthetic val$path:Ljava/lang/String;


# direct methods
.method constructor <init>(ILjava/lang/String;)V
    .registers 3

    .prologue
    .line 6308
    iput p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Utils$1;->val$downloadId:I

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Utils$1;->val$path:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 6311
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->getInstance()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->getDbHelper()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DbHelper;

    move-result-object v0

    iget v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Utils$1;->val$downloadId:I

    invoke-interface {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DbHelper;->remove(I)V

    .line 6312
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Utils$1;->val$path:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 6313
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1d

    .line 6315
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 6317
    :cond_1d
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.AppsActivity.Utils.AnonymousClass2 (com.jatodoshackers.returnsffh4v151.AppsActivity$Utils$2)
.class Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Utils$2;
.super Ljava/lang/Object;
.source "AppsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Utils;->deleteUnwantedModelsAndTempFiles(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$days:I


# direct methods
.method constructor <init>(I)V
    .registers 2

    .prologue
    .line 6323
    iput p1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Utils$2;->val$days:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 6326
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->getInstance()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;

    move-result-object v0

    .line 6327
    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->getDbHelper()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DbHelper;

    move-result-object v0

    .line 6328
    iget v1, p0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Utils$2;->val$days:I

    invoke-interface {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DbHelper;->getUnwantedModels(I)Ljava/util/List;

    move-result-object v0

    .line 6329
    if-eqz v0, :cond_1a

    .line 6330
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_14
    :goto_14
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1b

    .line 6340
    :cond_1a
    return-void

    .line 6330
    :cond_1b
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;

    .line 6331
    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->getDirPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->getFileName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$Utils;->getTempPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 6332
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->getInstance()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;

    move-result-object v3

    invoke-virtual {v3}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$ComponentHolder;->getDbHelper()Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DbHelper;

    move-result-object v3

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DownloadModel;->getId()I

    move-result v0

    invoke-interface {v3, v0}, Lcom/jatodoshackers/returnsffh4v151/AppsActivity$DbHelper;->remove(I)V

    .line 6333
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 6334
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_14

    .line 6336
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    goto :goto_14
.end method
