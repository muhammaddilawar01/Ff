###### Class com.jatodoshackers.returnsffh4v151.ArquivosActivity (com.jatodoshackers.returnsffh4v151.ArquivosActivity)
.class public Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "ArquivosActivity.java"


# static fields
.field static final OLD_REQUEST:I = 0x7d0

.field static final REQUEST_CODE:I = 0x14d

.field private static final new_folder:I = 0x2b


# instance fields
.field private PermissionNumber:D

.field private _net_request_listener:Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;

.field private bbt:Landroid/content/Intent;

.field private button1:Landroid/widget/Button;

.field private button2:Landroid/widget/Button;

.field private circleimageview1:Lde/hdodenhof/circleimageview/CircleImageView;

.field private circleimageview2:Lde/hdodenhof/circleimageview/CircleImageView;

.field private conf:Landroid/app/AlertDialog$Builder;

.field private dFile:Landroidx/documentfile/provider/DocumentFile;

.field private deletarr:Landroid/content/Intent;

.field private ffdata:Landroid/app/AlertDialog$Builder;

.field private fp:Landroid/content/SharedPreferences;

.field private fromStorage:Z

.field private i:Landroid/content/Intent;

.field private imageview1:Landroid/widget/ImageView;

.field private imageview3:Landroid/widget/ImageView;

.field private imgvi:Landroid/app/AlertDialog$Builder;

.field private linear26:Landroid/widget/LinearLayout;

.field private linear29:Landroid/widget/LinearLayout;

.field private linear32:Landroid/widget/LinearLayout;

.field private linear33:Landroid/widget/LinearLayout;

.field private linear34:Landroid/widget/LinearLayout;

.field private linear35:Landroid/widget/LinearLayout;

.field private linear37:Landroid/widget/LinearLayout;

.field private linear38_fin:Landroid/widget/LinearLayout;

.field private linear39:Landroid/widget/LinearLayout;

.field private linear40:Landroid/widget/LinearLayout;

.field private listmaps:Ljava/util/ArrayList;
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

.field private muri:Landroid/net/Uri;

.field private net:Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;

.field private pathOut:Ljava/lang/String;

.field private ppq:Landroid/app/AlertDialog$Builder;

.field private prog:Landroid/app/ProgressDialog;

.field private release:Ljava/lang/String;

.field private sha:Landroid/content/SharedPreferences;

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

.field private textview1:Landroid/widget/TextView;

.field private textview11:Landroid/widget/TextView;

.field private textview12:Landroid/widget/TextView;

.field private textview13:Landroid/widget/TextView;

.field private textview2:Landroid/widget/TextView;

.field private textview3:Landroid/widget/TextView;

.field private textview5:Landroid/widget/TextView;

.field private textview6:Landroid/widget/TextView;

.field private textview7:Landroid/widget/TextView;

.field private textview8:Landroid/widget/TextView;

.field private textview9:Landroid/widget/TextView;

.field private uriFor1:Ljava/lang/String;

.field private uriFor2:Ljava/lang/String;

.field private vc:Landroid/app/AlertDialog$Builder;

.field private vscroll3:Landroid/widget/ScrollView;


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    .line 55
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 57
    const-string v0, ""

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->release:Ljava/lang/String;

    .line 58
    const-string v0, ""

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->pathOut:Ljava/lang/String;

    .line 60
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->listmaps:Ljava/util/ArrayList;

    .line 61
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->string:Ljava/util/ArrayList;

    .line 97
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->deletarr:Landroid/content/Intent;

    .line 101
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->bbt:Landroid/content/Intent;

    .line 946
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->fromStorage:Z

    .line 950
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->i:Landroid/content/Intent;

    .line 952
    const-string v0, ""

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor1:Ljava/lang/String;

    .line 953
    const-string v0, ""

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor2:Ljava/lang/String;

    .line 55
    return-void
.end method

.method static synthetic access$0(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;Ljava/util/ArrayList;)V
    .registers 2

    .prologue
    .line 60
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->listmaps:Ljava/util/ArrayList;

    return-void
.end method

.method static synthetic access$1(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Ljava/util/ArrayList;
    .registers 2

    .prologue
    .line 60
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->listmaps:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic access$10(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/widget/TextView;
    .registers 2

    .prologue
    .line 90
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->textview9:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$11(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/widget/Button;
    .registers 2

    .prologue
    .line 88
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->button2:Landroid/widget/Button;

    return-object v0
.end method

.method static synthetic access$12(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/widget/TextView;
    .registers 2

    .prologue
    .line 81
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->textview11:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$13(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Lde/hdodenhof/circleimageview/CircleImageView;
    .registers 2

    .prologue
    .line 82
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->circleimageview1:Lde/hdodenhof/circleimageview/CircleImageView;

    return-object v0
.end method

.method static synthetic access$14(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Lde/hdodenhof/circleimageview/CircleImageView;
    .registers 2

    .prologue
    .line 86
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->circleimageview2:Lde/hdodenhof/circleimageview/CircleImageView;

    return-object v0
.end method

.method static synthetic access$15(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;Landroid/content/Intent;)V
    .registers 2

    .prologue
    .line 97
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->deletarr:Landroid/content/Intent;

    return-void
.end method

.method static synthetic access$16(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/content/Intent;
    .registers 2

    .prologue
    .line 97
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->deletarr:Landroid/content/Intent;

    return-object v0
.end method

.method static synthetic access$17(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/app/AlertDialog$Builder;
    .registers 2

    .prologue
    .line 98
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->ppq:Landroid/app/AlertDialog$Builder;

    return-object v0
.end method

.method static synthetic access$18(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 58
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->pathOut:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$19(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 58
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->pathOut:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/widget/TextView;
    .registers 2

    .prologue
    .line 70
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->textview7:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$20(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 812
    invoke-direct {p0, p1, p2}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->copyAssetFolder(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$21(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/app/AlertDialog$Builder;
    .registers 2

    .prologue
    .line 100
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->ffdata:Landroid/app/AlertDialog$Builder;

    return-object v0
.end method

.method static synthetic access$22(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/content/Intent;
    .registers 2

    .prologue
    .line 101
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->bbt:Landroid/content/Intent;

    return-object v0
.end method

.method static synthetic access$23(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/app/AlertDialog$Builder;
    .registers 2

    .prologue
    .line 99
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->vc:Landroid/app/AlertDialog$Builder;

    return-object v0
.end method

.method static synthetic access$3(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/widget/TextView;
    .registers 2

    .prologue
    .line 74
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->textview6:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$4(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/widget/TextView;
    .registers 2

    .prologue
    .line 75
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->textview3:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$5(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/widget/TextView;
    .registers 2

    .prologue
    .line 83
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->textview2:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$6(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/widget/Button;
    .registers 2

    .prologue
    .line 84
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->button1:Landroid/widget/Button;

    return-object v0
.end method

.method static synthetic access$7(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/widget/TextView;
    .registers 2

    .prologue
    .line 77
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->textview1:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$8(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/widget/TextView;
    .registers 2

    .prologue
    .line 79
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->textview5:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$9(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/widget/TextView;
    .registers 2

    .prologue
    .line 89
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->textview8:Landroid/widget/TextView;

    return-object v0
.end method

.method private copyAsset(Ljava/lang/String;Landroid/net/Uri;)Z
    .registers 9

    .prologue
    const/4 v0, 0x0

    .line 779
    .line 782
    :try_start_1
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 784
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    .line 786
    invoke-virtual {v1, p2}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v1

    .line 789
    const/16 v3, 0x400

    new-array v3, v3, [B

    .line 790
    :goto_1d
    invoke-virtual {v2, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-gtz v4, :cond_2e

    .line 793
    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V

    .line 794
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 795
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 805
    const/4 v0, 0x1

    :goto_2d
    return v0

    .line 791
    :cond_2e
    const/4 v5, 0x0

    invoke-virtual {v1, v3, v5, v4}, Ljava/io/OutputStream;->write([BII)V
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_32} :catch_33

    goto :goto_1d

    .line 799
    :catch_33
    move-exception v1

    .line 801
    const-string v2, "/sdcard/log.txt"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\n3   "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->writeFile(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_2d
.end method

.method private copyAssetFolder(Ljava/lang/String;Ljava/lang/String;)V
    .registers 11

    .prologue
    const/4 v2, 0x0

    .line 815
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    .line 817
    const/4 v0, 0x0

    .line 819
    :try_start_6
    invoke-virtual {v1, p1}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_9} :catch_b8

    move-result-object v0

    .line 824
    :goto_a
    new-instance v4, Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {v4, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move v1, v2

    move v3, v2

    .line 829
    :goto_15
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v1, v0, :cond_1c

    .line 879
    :goto_1b
    return-void

    .line 832
    :cond_1c
    :try_start_1c
    invoke-virtual {p0, p2}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->pathToRealUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 834
    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 835
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    .line 837
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v2}, Landroidx/documentfile/provider/DocumentFile;->fromTreeUri(Landroid/content/Context;Landroid/net/Uri;)Landroidx/documentfile/provider/DocumentFile;

    move-result-object v5

    .line 838
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "%2"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 839
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v2}, Landroidx/documentfile/provider/DocumentFile;->fromTreeUri(Landroid/content/Context;Landroid/net/Uri;)Landroidx/documentfile/provider/DocumentFile;
    :try_end_5e
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_5e} :catch_b6

    .line 845
    :try_start_5e
    invoke-virtual {v5, v0}, Landroidx/documentfile/provider/DocumentFile;->findFile(Ljava/lang/String;)Landroidx/documentfile/provider/DocumentFile;

    move-result-object v6

    .line 846
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    invoke-virtual {v6}, Landroidx/documentfile/provider/DocumentFile;->getUri()Landroid/net/Uri;

    move-result-object v6

    invoke-static {v7, v6}, Landroid/provider/DocumentsContract;->deleteDocument(Landroid/content/ContentResolver;Landroid/net/Uri;)Z

    .line 848
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    invoke-static {v6, v2}, Landroid/provider/DocumentsContract;->deleteDocument(Landroid/content/ContentResolver;Landroid/net/Uri;)Z
    :try_end_7c
    .catch Ljava/io/FileNotFoundException; {:try_start_5e .. :try_end_7c} :catch_bd
    .catch Ljava/lang/Exception; {:try_start_5e .. :try_end_7c} :catch_bb

    .line 857
    :goto_7c
    :try_start_7c
    const-string v2, "*/*"

    invoke-virtual {v5, v2, v0}, Landroidx/documentfile/provider/DocumentFile;->createFile(Ljava/lang/String;Ljava/lang/String;)Landroidx/documentfile/provider/DocumentFile;

    move-result-object v2

    .line 858
    invoke-virtual {v2}, Landroidx/documentfile/provider/DocumentFile;->getUri()Landroid/net/Uri;

    move-result-object v2

    .line 862
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, "/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v2}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->copyAsset(Ljava/lang/String;Landroid/net/Uri;)Z

    move-result v0

    if-eqz v0, :cond_ab

    .line 876
    :goto_a3
    add-int/lit8 v2, v3, 0x1

    .line 829
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    move v3, v2

    goto/16 :goto_15

    .line 869
    :cond_ab
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "ERROR 404"

    invoke-static {v0, v2}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_b4
    .catch Ljava/lang/Exception; {:try_start_7c .. :try_end_b4} :catch_b6

    goto/16 :goto_1b

    :catch_b6
    move-exception v0

    goto :goto_a3

    :catch_b8
    move-exception v1

    goto/16 :goto_a

    :catch_bb
    move-exception v2

    goto :goto_7c

    .line 851
    :catch_bd
    move-exception v2

    goto :goto_7c
.end method

.method private initialize(Landroid/os/Bundle;)V
    .registers 4

    .prologue
    .line 113
    const v0, 0x7f0801e5

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->linear38_fin:Landroid/widget/LinearLayout;

    .line 114
    const v0, 0x7f08040d

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->vscroll3:Landroid/widget/ScrollView;

    .line 115
    const v0, 0x7f0801e6

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->linear39:Landroid/widget/LinearLayout;

    .line 116
    const v0, 0x7f0801e4

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->linear37:Landroid/widget/LinearLayout;

    .line 117
    const v0, 0x7f0801e1

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->linear34:Landroid/widget/LinearLayout;

    .line 118
    const v0, 0x7f0801e8

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->linear40:Landroid/widget/LinearLayout;

    .line 119
    const v0, 0x7f080178

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->imageview3:Landroid/widget/ImageView;

    .line 120
    const v0, 0x7f0803c1

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->textview7:Landroid/widget/TextView;

    .line 121
    const v0, 0x7f0801e2

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->linear35:Landroid/widget/LinearLayout;

    .line 122
    const v0, 0x7f080391

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->textview13:Landroid/widget/TextView;

    .line 123
    const v0, 0x7f080390

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->textview12:Landroid/widget/TextView;

    .line 124
    const v0, 0x7f0803be

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->textview6:Landroid/widget/TextView;

    .line 125
    const v0, 0x7f0803a2

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->textview3:Landroid/widget/TextView;

    .line 126
    const v0, 0x7f0801d7

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->linear26:Landroid/widget/LinearLayout;

    .line 127
    const v0, 0x7f08038d

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->textview1:Landroid/widget/TextView;

    .line 128
    const v0, 0x7f0801db

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->linear29:Landroid/widget/LinearLayout;

    .line 129
    const v0, 0x7f0803b6

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->textview5:Landroid/widget/TextView;

    .line 130
    const v0, 0x7f0801df

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->linear32:Landroid/widget/LinearLayout;

    .line 131
    const v0, 0x7f08038f

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->textview11:Landroid/widget/TextView;

    .line 132
    const v0, 0x7f0800d5

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/hdodenhof/circleimageview/CircleImageView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->circleimageview1:Lde/hdodenhof/circleimageview/CircleImageView;

    .line 133
    const v0, 0x7f080398

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->textview2:Landroid/widget/TextView;

    .line 134
    const v0, 0x7f080099

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->button1:Landroid/widget/Button;

    .line 135
    const v0, 0x7f08016a

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->imageview1:Landroid/widget/ImageView;

    .line 136
    const v0, 0x7f0800d6

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/hdodenhof/circleimageview/CircleImageView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->circleimageview2:Lde/hdodenhof/circleimageview/CircleImageView;

    .line 137
    const v0, 0x7f0801e0

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->linear33:Landroid/widget/LinearLayout;

    .line 138
    const v0, 0x7f0800a6

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->button2:Landroid/widget/Button;

    .line 139
    const v0, 0x7f0803c2

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->textview8:Landroid/widget/TextView;

    .line 140
    const v0, 0x7f0803c3

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->textview9:Landroid/widget/TextView;

    .line 141
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->conf:Landroid/app/AlertDialog$Builder;

    .line 142
    const-string v0, "fp"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->fp:Landroid/content/SharedPreferences;

    .line 143
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;

    invoke-direct {v0, p0}, Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->net:Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;

    .line 144
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->imgvi:Landroid/app/AlertDialog$Builder;

    .line 145
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->ppq:Landroid/app/AlertDialog$Builder;

    .line 146
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->vc:Landroid/app/AlertDialog$Builder;

    .line 147
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->ffdata:Landroid/app/AlertDialog$Builder;

    .line 149
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->imageview3:Landroid/widget/ImageView;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$1;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 156
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->button1:Landroid/widget/Button;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$2;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$2;-><init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 163
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->imageview1:Landroid/widget/ImageView;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3;-><init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 199
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->button2:Landroid/widget/Button;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$4;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$4;-><init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 206
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;

    invoke-direct {v0, p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;-><init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->_net_request_listener:Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;

    .line 297
    return-void
.end method

.method private initializeLogic()V
    .registers 13

    .prologue
    const/4 v11, 0x0

    const/4 v10, 0x5

    const/4 v9, 0x1

    const/16 v8, 0x8

    const/4 v7, 0x0

    .line 300
    invoke-virtual {p0, v9}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->_aProGress(Z)V

    .line 301
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->net:Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;

    const-string v1, "GET"

    const-string v2, "https://ronaldomods1.github.io/Imagens/"

    const-string v3, ""

    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->_net_request_listener:Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;->startRequestNetwork(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;)V

    .line 302
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->imageview3:Landroid/widget/ImageView;

    const-string v1, "#9E9E9E"

    invoke-virtual {p0, v0, v1}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->_Ripple_Drawable(Landroid/view/View;Ljava/lang/String;)V

    .line 303
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->button1:Landroid/widget/Button;

    invoke-virtual {v0, v8}, Landroid/widget/Button;->setVisibility(I)V

    .line 304
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->button2:Landroid/widget/Button;

    invoke-virtual {v0, v8}, Landroid/widget/Button;->setVisibility(I)V

    .line 305
    sget-object v0, Landroid/os/Build$VERSION;->SDK:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    const-wide/high16 v2, 0x4039000000000000L    # 25.0

    cmpl-double v0, v0, v2

    if-lez v0, :cond_106

    .line 306
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->imageview3:Landroid/widget/ImageView;

    const-string v1, "Voltar"

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setTooltipText(Ljava/lang/CharSequence;)V

    .line 316
    :goto_3a
    sget-object v0, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    .line 317
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 318
    const-string v2, "#FF33384B"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 319
    new-array v2, v8, [F

    fill-array-data v2, :array_112

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 320
    const-string v2, "#FFFFFFFF"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v10, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 321
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->linear26:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 322
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 323
    const-string v2, "#FF33384B"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 324
    new-array v2, v8, [F

    fill-array-data v2, :array_126

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 325
    const-string v2, "#FFFFFFFF"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v10, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 326
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->linear32:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 327
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 328
    const-string v2, "#FF33384B"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 329
    new-array v2, v8, [F

    fill-array-data v2, :array_13a

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 330
    const-string v2, "#FFFFFFFF"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v10, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 331
    new-instance v2, Landroid/graphics/drawable/RippleDrawable;

    new-instance v3, Landroid/content/res/ColorStateList;

    new-array v4, v9, [[I

    new-array v5, v7, [I

    aput-object v5, v4, v7

    new-array v5, v9, [I

    const-string v6, "#FF90A4AE"

    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v6

    aput v6, v5, v7

    invoke-direct {v3, v4, v5}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    invoke-direct {v2, v3, v1, v11}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 332
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->button1:Landroid/widget/Button;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 333
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 334
    const-string v2, "#FF33384B"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 335
    new-array v2, v8, [F

    fill-array-data v2, :array_14e

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 336
    const-string v2, "#FFFFFFFF"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v10, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 337
    new-instance v2, Landroid/graphics/drawable/RippleDrawable;

    new-instance v3, Landroid/content/res/ColorStateList;

    new-array v4, v9, [[I

    new-array v5, v7, [I

    aput-object v5, v4, v7

    new-array v5, v9, [I

    const-string v6, "#FF90A4AE"

    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v6

    aput v6, v5, v7

    invoke-direct {v3, v4, v5}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    invoke-direct {v2, v3, v1, v11}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 338
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->button2:Landroid/widget/Button;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 339
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->textview12:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 340
    return-void

    .line 308
    :cond_106
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->imageview3:Landroid/widget/ImageView;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$6;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$6;-><init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    goto/16 :goto_3a

    .line 319
    :array_112
    .array-data 4
        0x41700000    # 15.0f
        0x41700000    # 15.0f
        0x41700000    # 15.0f
        0x41700000    # 15.0f
        0x41700000    # 15.0f
        0x41700000    # 15.0f
        0x41700000    # 15.0f
        0x41700000    # 15.0f
    .end array-data

    .line 324
    :array_126
    .array-data 4
        0x41700000    # 15.0f
        0x41700000    # 15.0f
        0x41700000    # 15.0f
        0x41700000    # 15.0f
        0x41700000    # 15.0f
        0x41700000    # 15.0f
        0x41700000    # 15.0f
        0x41700000    # 15.0f
    .end array-data

    .line 329
    :array_13a
    .array-data 4
        0x41400000    # 12.0f
        0x41400000    # 12.0f
        0x41400000    # 12.0f
        0x41400000    # 12.0f
        0x41400000    # 12.0f
        0x41400000    # 12.0f
        0x41400000    # 12.0f
        0x41400000    # 12.0f
    .end array-data

    .line 335
    :array_14e
    .array-data 4
        0x41400000    # 12.0f
        0x41400000    # 12.0f
        0x41400000    # 12.0f
        0x41400000    # 12.0f
        0x41400000    # 12.0f
        0x41400000    # 12.0f
        0x41400000    # 12.0f
        0x41400000    # 12.0f
    .end array-data
.end method


# virtual methods
.method public RequestPermission_Dialog()V
    .registers 7

    .prologue
    const/16 v5, 0x7d0

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 643
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_46

    .line 645
    :try_start_a
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 646
    const-string v1, "android.intent.category.DEFAULT"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 647
    const-string v1, "package: "

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 648
    const/16 v1, 0x7d0

    invoke-virtual {p0, v0, v1}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_36} :catch_37

    .line 657
    :goto_36
    return-void

    .line 650
    :catch_37
    move-exception v0

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 651
    const-string v1, "android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 652
    invoke-virtual {p0, v0, v5}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_36

    .line 655
    :cond_46
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    aput-object v1, v0, v2

    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    aput-object v1, v0, v3

    const/16 v1, 0x14d

    invoke-static {p0, v0, v1}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    goto :goto_36
.end method

.method public _Codtest()V
    .registers 6

    .prologue
    .line 402
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 403
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    .line 404
    const v1, 0x7f0b00b2

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 405
    invoke-virtual {v3, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 407
    const v0, 0x7f080120

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    .line 409
    const v1, 0x7f08009d

    invoke-virtual {v2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 411
    const v4, 0x7f08038d

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 412
    new-instance v2, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$8;

    invoke-direct {v2, p0, v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$8;-><init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;Landroid/widget/EditText;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 427
    const-string v1, "Aten\u00e7\u00e3o"

    invoke-virtual {v3, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 428
    const-string v1, "Confirmar"

    new-instance v2, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;

    invoke-direct {v2, p0, v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;-><init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;Landroid/widget/EditText;)V

    invoke-virtual {v3, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 470
    const-string v0, "PEGAR C\u00d3DIGO"

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$10;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$10;-><init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)V

    invoke-virtual {v3, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 477
    const/4 v0, 0x0

    invoke-virtual {v3, v0}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 478
    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 479
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 480
    return-void
.end method

.method public _ICC(Landroid/widget/ImageView;Ljava/lang/String;Ljava/lang/String;)V
    .registers 11

    .prologue
    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 484
    new-instance v0, Landroid/content/res/ColorStateList;

    new-array v1, v6, [[I

    new-array v2, v5, [I

    const v3, -0x10100a7

    aput v3, v2, v4

    aput-object v2, v1, v4

    new-array v2, v5, [I

    const v3, 0x10100a7

    aput v3, v2, v4

    aput-object v2, v1, v5

    new-array v2, v6, [I

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    aput v3, v2, v4

    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    aput v3, v2, v5

    invoke-direct {v0, v1, v2}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 485
    return-void
.end method

.method public _Ripple_Drawable(Landroid/view/View;Ljava/lang/String;)V
    .registers 9

    .prologue
    const/4 v5, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 489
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

    .line 490
    return-void
.end method

.method public _SetUoVips()V
    .registers 5

    .prologue
    .line 518
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 519
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v1

    .line 520
    const v2, 0x7f0b005c

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 521
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 522
    const-string v1, "Permiss\u00f5es necess\u00e1rias"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 523
    const-string v1, "Entendi"

    new-instance v2, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$11;

    invoke-direct {v2, p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$11;-><init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 528
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 529
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    .line 532
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x19

    if-le v0, v2, :cond_3e

    .line 533
    const/16 v0, 0x7f6

    .line 538
    :goto_33
    invoke-virtual {v1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/Window;->setType(I)V

    .line 539
    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    .line 540
    return-void

    .line 536
    :cond_3e
    const/16 v0, 0x7d2

    goto :goto_33
.end method

.method public _ViewFadeIn(Landroid/view/View;D)V
    .registers 10

    .prologue
    .line 378
    double-to-long v0, p2

    .line 380
    new-instance v2, Landroid/view/animation/AlphaAnimation;

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v4}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    .line 381
    invoke-virtual {v2, v0, v1}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 382
    new-instance v0, Landroid/view/animation/AnimationSet;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    invoke-virtual {v0, v2}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 383
    invoke-virtual {p1, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 384
    return-void
.end method

.method public _aProGress(Z)V
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 494
    if-eqz p1, :cond_32

    .line 495
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->prog:Landroid/app/ProgressDialog;

    if-nez v0, :cond_1e

    .line 496
    new-instance v0, Landroid/app/ProgressDialog;

    invoke-direct {v0, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->prog:Landroid/app/ProgressDialog;

    .line 497
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->prog:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 498
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->prog:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setCanceledOnTouchOutside(Z)V

    .line 500
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->prog:Landroid/app/ProgressDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->requestWindowFeature(I)Z

    .line 503
    :cond_1e
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->prog:Landroid/app/ProgressDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 504
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->prog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 505
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->prog:Landroid/app/ProgressDialog;

    const v1, 0x7f0b0036

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setContentView(I)V

    .line 511
    :cond_31
    :goto_31
    return-void

    .line 507
    :cond_32
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->prog:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_31

    .line 508
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->prog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    goto :goto_31
.end method

.method public _extra()V
    .registers 1

    .prologue
    .line 544
    return-void
.end method

.method public _showSettingScreen(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 390
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 391
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 392
    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_d} :catch_e

    .line 398
    :goto_d
    return-void

    .line 394
    :catch_e
    move-exception v0

    .line 395
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_d
.end method

.method public askPermission(Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 677
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->i:Landroid/content/Intent;

    const/16 v1, 0x43

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 679
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->i:Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT_TREE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->i:Landroid/content/Intent;

    const-string v1, "android.provider.extra.INITIAL_URI"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 680
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->i:Landroid/content/Intent;

    const/16 v1, 0x2b

    invoke-virtual {p0, v0, v1}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 681
    return-void
.end method

.method public checkPermission(Ljava/lang/String;)Z
    .registers 4

    .prologue
    .line 687
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 688
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0}, Landroidx/documentfile/provider/DocumentFile;->fromTreeUri(Landroid/content/Context;Landroid/net/Uri;)Landroidx/documentfile/provider/DocumentFile;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->dFile:Landroidx/documentfile/provider/DocumentFile;

    .line 690
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->dFile:Landroidx/documentfile/provider/DocumentFile;

    invoke-virtual {v0}, Landroidx/documentfile/provider/DocumentFile;->canRead()Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->dFile:Landroidx/documentfile/provider/DocumentFile;

    invoke-virtual {v0}, Landroidx/documentfile/provider/DocumentFile;->canWrite()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 691
    const/4 v0, 0x1

    .line 693
    :goto_1f
    return v0

    :cond_20
    const/4 v0, 0x0

    goto :goto_1f
.end method

.method public copy(Ljava/io/File;Ljava/lang/String;Landroid/content/Context;)Z
    .registers 11

    .prologue
    const/4 v4, 0x0

    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 883
    .line 885
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {p0, p2}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->pathToRealUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-static {v2, v3}, Landroidx/documentfile/provider/DocumentFile;->fromTreeUri(Landroid/content/Context;Landroid/net/Uri;)Landroidx/documentfile/provider/DocumentFile;

    move-result-object v3

    .line 889
    :try_start_13
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v2

    .line 891
    invoke-virtual {v3, v2}, Landroidx/documentfile/provider/DocumentFile;->findFile(Ljava/lang/String;)Landroidx/documentfile/provider/DocumentFile;

    move-result-object v2

    .line 892
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    invoke-virtual {v2}, Landroidx/documentfile/provider/DocumentFile;->getUri()Landroid/net/Uri;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/provider/DocumentsContract;->deleteDocument(Landroid/content/ContentResolver;Landroid/net/Uri;)Z
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_32} :catch_69

    .line 897
    :goto_32
    invoke-virtual {p1}, Ljava/io/File;->toURI()Ljava/net/URI;

    move-result-object v2

    invoke-virtual {v2}, Ljava/net/URI;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->mime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 898
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v2, v5}, Landroidx/documentfile/provider/DocumentFile;->createFile(Ljava/lang/String;Ljava/lang/String;)Landroidx/documentfile/provider/DocumentFile;

    move-result-object v2

    .line 900
    :try_start_46
    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_4b
    .catch Ljava/io/FileNotFoundException; {:try_start_46 .. :try_end_4b} :catch_b4
    .catch Ljava/io/IOException; {:try_start_46 .. :try_end_4b} :catch_84
    .catchall {:try_start_46 .. :try_end_4b} :catchall_96

    .line 902
    :try_start_4b
    invoke-virtual {p3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-virtual {v2}, Landroidx/documentfile/provider/DocumentFile;->getUri()Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;
    :try_end_56
    .catch Ljava/io/FileNotFoundException; {:try_start_4b .. :try_end_56} :catch_b8
    .catch Ljava/io/IOException; {:try_start_4b .. :try_end_56} :catch_af
    .catchall {:try_start_4b .. :try_end_56} :catchall_aa

    move-result-object v3

    .line 903
    const/16 v2, 0x4000

    :try_start_59
    new-array v2, v2, [B

    .line 905
    :goto_5b
    invoke-virtual {v5, v2}, Ljava/io/FileInputStream;->read([B)I
    :try_end_5e
    .catch Ljava/io/FileNotFoundException; {:try_start_59 .. :try_end_5e} :catch_73
    .catch Ljava/io/IOException; {:try_start_59 .. :try_end_5e} :catch_b2
    .catchall {:try_start_59 .. :try_end_5e} :catchall_ad

    move-result v4

    const/4 v6, -0x1

    if-ne v4, v6, :cond_6e

    .line 916
    :try_start_62
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V

    .line 918
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_68
    .catch Ljava/io/IOException; {:try_start_62 .. :try_end_68} :catch_a5

    .line 928
    :goto_68
    return v0

    .line 894
    :catch_69
    move-exception v2

    .line 895
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_32

    .line 906
    :cond_6e
    const/4 v6, 0x0

    :try_start_6f
    invoke-virtual {v3, v2, v6, v4}, Ljava/io/OutputStream;->write([BII)V
    :try_end_72
    .catch Ljava/io/FileNotFoundException; {:try_start_6f .. :try_end_72} :catch_73
    .catch Ljava/io/IOException; {:try_start_6f .. :try_end_72} :catch_b2
    .catchall {:try_start_6f .. :try_end_72} :catchall_ad

    goto :goto_5b

    .line 909
    :catch_73
    move-exception v2

    .line 910
    :goto_74
    :try_start_74
    invoke-virtual {v2}, Ljava/io/FileNotFoundException;->printStackTrace()V
    :try_end_77
    .catchall {:try_start_74 .. :try_end_77} :catchall_ad

    .line 916
    :try_start_77
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V

    .line 918
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_7d
    .catch Ljava/io/IOException; {:try_start_77 .. :try_end_7d} :catch_7e

    goto :goto_68

    .line 924
    :catch_7e
    move-exception v0

    .line 925
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :goto_82
    move v0, v1

    .line 928
    goto :goto_68

    .line 911
    :catch_84
    move-exception v2

    move-object v3, v4

    move-object v5, v4

    .line 912
    :goto_87
    :try_start_87
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V
    :try_end_8a
    .catchall {:try_start_87 .. :try_end_8a} :catchall_ad

    .line 916
    :try_start_8a
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V

    .line 918
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_90
    .catch Ljava/io/IOException; {:try_start_8a .. :try_end_90} :catch_91

    goto :goto_68

    .line 924
    :catch_91
    move-exception v0

    .line 925
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_82

    .line 913
    :catchall_96
    move-exception v1

    move-object v3, v4

    move-object v5, v4

    .line 916
    :goto_99
    :try_start_99
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V

    .line 918
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_9f
    .catch Ljava/io/IOException; {:try_start_99 .. :try_end_9f} :catch_a0

    goto :goto_68

    .line 924
    :catch_a0
    move-exception v0

    .line 925
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 927
    throw v1

    .line 924
    :catch_a5
    move-exception v0

    .line 925
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_82

    .line 913
    :catchall_aa
    move-exception v1

    move-object v3, v4

    goto :goto_99

    :catchall_ad
    move-exception v1

    goto :goto_99

    .line 911
    :catch_af
    move-exception v2

    move-object v3, v4

    goto :goto_87

    :catch_b2
    move-exception v2

    goto :goto_87

    .line 909
    :catch_b4
    move-exception v2

    move-object v3, v4

    move-object v5, v4

    goto :goto_74

    :catch_b8
    move-exception v2

    move-object v3, v4

    goto :goto_74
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
    .line 989
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 990
    invoke-virtual {p1}, Landroid/widget/ListView;->getCheckedItemPositions()Landroid/util/SparseBooleanArray;

    move-result-object v2

    .line 991
    const/4 v0, 0x0

    :goto_a
    invoke-virtual {v2}, Landroid/util/SparseBooleanArray;->size()I

    move-result v3

    if-lt v0, v3, :cond_11

    .line 995
    return-object v1

    .line 992
    :cond_11
    invoke-virtual {v2, v0}, Landroid/util/SparseBooleanArray;->valueAt(I)Z

    move-result v3

    if-eqz v3, :cond_23

    .line 993
    invoke-virtual {v2, v0}, Landroid/util/SparseBooleanArray;->keyAt(I)I

    move-result v3

    int-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 991
    :cond_23
    add-int/lit8 v0, v0, 0x1

    goto :goto_a
.end method

.method public getDip(I)F
    .registers 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 1000
    const/4 v0, 0x1

    int-to-float v1, p1

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->getResources()Landroid/content/res/Resources;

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
    .line 1010
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->getResources()Landroid/content/res/Resources;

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
    .line 1005
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->getResources()Landroid/content/res/Resources;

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
    .line 969
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 970
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 971
    const/4 v1, 0x0

    aget v0, v0, v1

    return v0
.end method

.method public getLocationY(Landroid/view/View;)I
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 976
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 977
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 978
    const/4 v1, 0x1

    aget v0, v0, v1

    return v0
.end method

.method public getRandom(II)I
    .registers 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 983
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    .line 984
    sub-int v1, p2, p1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    add-int/2addr v0, p1

    return v0
.end method

.method public mime(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .prologue
    .line 934
    const-string v0, ""

    .line 935
    invoke-static {p1}, Landroid/webkit/MimeTypeMap;->getFileExtensionFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 936
    if-eqz v1, :cond_10

    .line 937
    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/webkit/MimeTypeMap;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 939
    :cond_10
    return-object v0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 8

    .prologue
    .line 552
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onActivityResult(IILandroid/content/Intent;)V

    .line 554
    const/16 v0, 0x2b

    if-ne p1, v0, :cond_5f

    .line 555
    const/4 v0, -0x1

    if-ne p2, v0, :cond_5f

    .line 556
    if-eqz p3, :cond_5f

    .line 557
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    .line 558
    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, ":"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_70

    .line 559
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->vc:Landroid/app/AlertDialog$Builder;

    const-string v2, "\u26a0\ufe0f Aten\u00e7\u00e3o "

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 560
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->vc:Landroid/app/AlertDialog$Builder;

    const-string v2, "\n\u2699\ufe0fPERMISS\u00c3O NEGADA\n\nPARA CORRIGIR ESTE ERRO VOC\u00ca DEVE ABRIR O FREE FIRE, QUANDO CHEGA NA TELA DE CARREGAMENTO DA PARTIDA VOC\u00ca VOLTA PARA O FFH4X E ATIVA NOVAMENTE.\n\nPRESTA ATEN\u00c7\u00c3O P\u00d3S ESTOU ENSINANDO DIREITINHO \u2196\ufe0f\u2665\ufe0f"

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 561
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->vc:Landroid/app/AlertDialog$Builder;

    const-string v2, "ENTENDI"

    new-instance v3, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$12;

    invoke-direct {v3, p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$12;-><init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)V

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 585
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->vc:Landroid/app/AlertDialog$Builder;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 586
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->vc:Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v2

    .line 588
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x19

    if-le v0, v3, :cond_6d

    .line 589
    const/16 v0, 0x7f6

    .line 594
    :goto_4e
    invoke-virtual {v2}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/view/Window;->setType(I)V

    .line 595
    invoke-virtual {v2}, Landroid/app/AlertDialog;->show()V

    .line 596
    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->askPermission(Ljava/lang/String;)V

    .line 622
    :cond_5f
    :goto_5f
    const/16 v0, 0x7d0

    if-ne p1, v0, :cond_6c

    .line 623
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_6c

    .line 624
    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    .line 637
    :cond_6c
    return-void

    .line 592
    :cond_6d
    const/16 v0, 0x7d2

    goto :goto_4e

    .line 599
    :cond_70
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->i:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getFlags()I

    move-result v0

    and-int/lit8 v0, v0, 0x3

    .line 603
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V

    goto :goto_5f
.end method

.method public onBackPressed()V
    .registers 3

    .prologue
    .line 344
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->fp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "floating"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 345
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->finish()V

    .line 346
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 3

    .prologue
    .line 105
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 106
    const v0, 0x7f0b0030

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->setContentView(I)V

    .line 107
    invoke-direct {p0, p1}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->initialize(Landroid/os/Bundle;)V

    .line 108
    invoke-static {p0}, Lcom/google/firebase/FirebaseApp;->initializeApp(Landroid/content/Context;)Lcom/google/firebase/FirebaseApp;

    .line 109
    invoke-direct {p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->initializeLogic()V

    .line 110
    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 350
    const-string v0, "Tutorial"

    invoke-interface {p1, v1, v1, v1, v0}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v0

    .line 351
    const v1, 0x7f070180

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 352
    const/4 v1, 0x2

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setShowAsAction(I)V

    .line 353
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    move-result v0

    return v0
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .registers 6

    .prologue
    .line 358
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    .line 359
    invoke-interface {p1}, Landroid/view/MenuItem;->getTitle()Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 360
    if-nez v1, :cond_3b

    .line 361
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 362
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v1

    .line 363
    const v2, 0x7f0b00d3

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 364
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 365
    const-string v1, "Tutorial"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 366
    const-string v1, "Ok"

    new-instance v2, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$7;

    invoke-direct {v2, p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$7;-><init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 371
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    .line 372
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 373
    new-instance v0, Landroid/app/AlertDialog$Builder;

    const/4 v1, 0x4

    invoke-direct {v0, p0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    .line 375
    :cond_3b
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    return v0
.end method

.method public pathToRealUri(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .prologue
    const/4 v3, 0x0

    .line 700
    const-string v0, "content://com.android.externalstorage.documents/tree/primary%3A"

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor1:Ljava/lang/String;

    .line 702
    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 703
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 707
    :cond_17
    const-string v0, "/sdcard/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_75

    .line 708
    const-string v0, "/sdcard/"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "/"

    const-string v2, "%2F"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor2:Ljava/lang/String;

    .line 710
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor2:Ljava/lang/String;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor2:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor2:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5d

    .line 712
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor1:Ljava/lang/String;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor2:Ljava/lang/String;

    .line 732
    :cond_5d
    :goto_5d
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor1:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor2:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor1:Ljava/lang/String;

    return-object v0

    .line 718
    :cond_75
    const-string v0, "/storage/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5d

    const-string v0, "/emulated/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5d

    .line 719
    const-string v0, "/storage/emulated/0/"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "/"

    const-string v2, "%2F"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor2:Ljava/lang/String;

    .line 721
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor2:Ljava/lang/String;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor2:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor2:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5d

    .line 723
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor1:Ljava/lang/String;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor2:Ljava/lang/String;

    goto :goto_5d
.end method

.method public pathToUri(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .prologue
    const/4 v3, 0x0

    .line 739
    const-string v0, "content://com.android.externalstorage.documents/tree/primary%3AAndroid/document/primary%3A"

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor1:Ljava/lang/String;

    .line 741
    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 742
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 745
    :cond_17
    const-string v0, "/sdcard/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_75

    .line 746
    const-string v0, "/sdcard/"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "/"

    const-string v2, "%2F"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor2:Ljava/lang/String;

    .line 748
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor2:Ljava/lang/String;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor2:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor2:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5d

    .line 750
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor1:Ljava/lang/String;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor2:Ljava/lang/String;

    .line 771
    :cond_5d
    :goto_5d
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor1:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor2:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor1:Ljava/lang/String;

    return-object v0

    .line 757
    :cond_75
    const-string v0, "/storage/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5d

    const-string v0, "/emulated/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5d

    .line 758
    const-string v0, "/storage/emulated/0/"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "/"

    const-string v2, "%2F"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor2:Ljava/lang/String;

    .line 760
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor2:Ljava/lang/String;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor2:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor2:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5d

    .line 762
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor1:Ljava/lang/String;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->uriFor2:Ljava/lang/String;

    goto :goto_5d
.end method

.method public permission()Z
    .registers 4

    .prologue
    .line 660
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_b

    .line 661
    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v0

    .line 666
    :goto_a
    return v0

    .line 663
    :cond_b
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    .line 664
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "android.permission.READ_EXTERNAL_STORAGE"

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    .line 666
    if-nez v0, :cond_25

    .line 667
    if-nez v1, :cond_25

    .line 666
    const/4 v0, 0x1

    goto :goto_a

    :cond_25
    const/4 v0, 0x0

    goto :goto_a
.end method

.method public showMessage(Ljava/lang/String;)V
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 964
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 965
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.ArquivosActivity.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.ArquivosActivity$1)
.class Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$1;
.super Ljava/lang/Object;
.source "ArquivosActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->initialize(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)V
    .registers 2

    .prologue
    .line 149
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$1;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 152
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$1;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->finish()V

    .line 153
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.ArquivosActivity.AnonymousClass10 (com.jatodoshackers.returnsffh4v151.ArquivosActivity$10)
.class Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$10;
.super Ljava/lang/Object;
.source "ArquivosActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->_Codtest()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)V
    .registers 2

    .prologue
    .line 470
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .prologue
    .line 472
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$22(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "android.intent.action.VIEW"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 473
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$22(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/content/Intent;

    move-result-object v1

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$1(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Ljava/util/ArrayList;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    const-string v2, "linkmeuvideo"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 474
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$22(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->startActivity(Landroid/content/Intent;)V

    .line 475
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.ArquivosActivity.AnonymousClass11 (com.jatodoshackers.returnsffh4v151.ArquivosActivity$11)
.class Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$11;
.super Ljava/lang/Object;
.source "ArquivosActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->_SetUoVips()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)V
    .registers 2

    .prologue
    .line 523
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$11;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .prologue
    .line 526
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.ArquivosActivity.AnonymousClass12 (com.jatodoshackers.returnsffh4v151.ArquivosActivity$12)
.class Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$12;
.super Ljava/lang/Object;
.source "ArquivosActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->onActivityResult(IILandroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)V
    .registers 2

    .prologue
    .line 561
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$12;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .prologue
    .line 564
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$12;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$23(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u26a0\ufe0f\u26a0\ufe0f Aten\u00e7\u00e3o !!!!"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 565
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$12;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$23(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\n\u2699\ufe0fPERMISS\u00c3O NEGADA\n\nPARA CORRIGIR ESTE ERRO VOC\u00ca DEVE ABRIR O FREE FIRE, QUANDO CHEGA NA TELA DE CARREGAMENTO DA PARTIDA VOC\u00ca VOLTA PARA O FFH4X E ATIVA NOVAMENTE.\n\nPRESTA ATEN\u00c7\u00c3O P\u00d3S ESTOU ENSINANDO DIREITINHO \u2196\ufe0f\u2665\ufe0f"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 566
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$12;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$23(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "ENTENDI"

    new-instance v2, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$12$1;

    invoke-direct {v2, p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$12$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$12;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 572
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$12;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$23(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 573
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$12;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$23(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    .line 575
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x19

    if-le v0, v2, :cond_4d

    .line 576
    const/16 v0, 0x7f6

    .line 581
    :goto_42
    invoke-virtual {v1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/Window;->setType(I)V

    .line 582
    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    .line 583
    return-void

    .line 579
    :cond_4d
    const/16 v0, 0x7d2

    goto :goto_42
.end method

###### Class com.jatodoshackers.returnsffh4v151.ArquivosActivity.AnonymousClass12.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.ArquivosActivity$12$1)
.class Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$12$1;
.super Ljava/lang/Object;
.source "ArquivosActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$12;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$12;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$12;)V
    .registers 2

    .prologue
    .line 566
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$12$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$12;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .prologue
    .line 570
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.ArquivosActivity.AnonymousClass2 (com.jatodoshackers.returnsffh4v151.ArquivosActivity$2)
.class Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$2;
.super Ljava/lang/Object;
.source "ArquivosActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->initialize(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)V
    .registers 2

    .prologue
    .line 156
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$2;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 159
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$2;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "Aguarde um momento."

    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 160
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.ArquivosActivity.AnonymousClass3 (com.jatodoshackers.returnsffh4v151.ArquivosActivity$3)
.class Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3;
.super Ljava/lang/Object;
.source "ArquivosActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->initialize(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)V
    .registers 2

    .prologue
    .line 163
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 9

    .prologue
    const/high16 v6, 0x40000000    # 2.0f

    .line 166
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v3

    .line 167
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b006c

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 168
    invoke-virtual {v3, v2}, Landroid/app/AlertDialog;->setView(Landroid/view/View;)V

    .line 169
    invoke-virtual {v3}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v1, 0x106000d

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 171
    const v0, 0x7f0801c3

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 173
    const v1, 0x7f080175

    invoke-virtual {v2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 175
    const v4, 0x7f080398

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 176
    const/high16 v4, 0x41000000    # 8.0f

    const/high16 v5, -0x10000

    invoke-virtual {v2, v4, v6, v6, v5}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 177
    new-instance v4, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3$1;

    invoke-direct {v4, p0, v3}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3;Landroid/app/AlertDialog;)V

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 183
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3$2;

    invoke-direct {v0, p0, v3}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3$2;-><init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3;Landroid/app/AlertDialog;)V

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 189
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3$3;

    invoke-direct {v0, p0, v3}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3$3;-><init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3;Landroid/app/AlertDialog;)V

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 195
    invoke-virtual {v3}, Landroid/app/AlertDialog;->show()V

    .line 196
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.ArquivosActivity.AnonymousClass3.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.ArquivosActivity$3$1)
.class Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3$1;
.super Ljava/lang/Object;
.source "ArquivosActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3;

.field private final synthetic val$imgvi:Landroid/app/AlertDialog;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3;Landroid/app/AlertDialog;)V
    .registers 3

    .prologue
    .line 177
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3$1;->val$imgvi:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 180
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3$1;->val$imgvi:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 181
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.ArquivosActivity.AnonymousClass3.AnonymousClass2 (com.jatodoshackers.returnsffh4v151.ArquivosActivity$3$2)
.class Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3$2;
.super Ljava/lang/Object;
.source "ArquivosActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3;

.field private final synthetic val$imgvi:Landroid/app/AlertDialog;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3;Landroid/app/AlertDialog;)V
    .registers 3

    .prologue
    .line 183
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3$2;->val$imgvi:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 186
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3$2;->val$imgvi:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 187
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.ArquivosActivity.AnonymousClass3.ViewOnClickListenerC01443 (com.jatodoshackers.returnsffh4v151.ArquivosActivity$3$3)
.class Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3$3;
.super Ljava/lang/Object;
.source "ArquivosActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3;

.field private final synthetic val$imgvi:Landroid/app/AlertDialog;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3;Landroid/app/AlertDialog;)V
    .registers 3

    .prologue
    .line 189
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3$3;->this$1:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3$3;->val$imgvi:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 192
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$3$3;->val$imgvi:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 193
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.ArquivosActivity.AnonymousClass4 (com.jatodoshackers.returnsffh4v151.ArquivosActivity$4)
.class Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$4;
.super Ljava/lang/Object;
.source "ArquivosActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->initialize(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)V
    .registers 2

    .prologue
    .line 199
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$4;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 202
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$4;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "Aguarde um momento"

    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 203
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.ArquivosActivity.AnonymousClass5 (com.jatodoshackers.returnsffh4v151.ArquivosActivity$5)
.class Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;
.super Ljava/lang/Object;
.source "ArquivosActivity.java"

# interfaces
.implements Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->initialize(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)V
    .registers 2

    .prologue
    .line 206
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;)Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;
    .registers 2

    .prologue
    .line 206
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    return-object v0
.end method


# virtual methods
.method public onErrorResponse(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 293
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "Sem conex\u00e3o."

    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 294
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->finish()V

    .line 295
    return-void
.end method

.method public onResponse(Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)V
    .registers 8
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
    const/4 v3, 0x0

    .line 210
    .line 212
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    new-instance v2, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$1;

    invoke-direct {v2, p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;)V

    invoke-virtual {v2}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v2

    invoke-virtual {v0, p2, v2}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-static {v1, v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$0(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;Ljava/util/ArrayList;)V

    .line 213
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$1(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_2c

    .line 214
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-virtual {v0, v3}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->_aProGress(Z)V

    .line 287
    :goto_2b
    return-void

    .line 216
    :cond_2c
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-virtual {v0, v3}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->_aProGress(Z)V

    .line 217
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$1(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    const-string v1, "update"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "on"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_256

    .line 218
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$2(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/widget/TextView;

    move-result-object v1

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$1(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    const-string v2, "texto1"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 219
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$3(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/widget/TextView;

    move-result-object v1

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$1(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    const-string v2, "texto2"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 220
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$4(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/widget/TextView;

    move-result-object v1

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$1(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    const-string v2, "texto3"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 221
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$5(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/widget/TextView;

    move-result-object v1

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$1(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    const-string v2, "texto4"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 222
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$6(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/widget/Button;

    move-result-object v1

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$1(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    const-string v2, "texto5"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 223
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$7(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/widget/TextView;

    move-result-object v1

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$1(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    const-string v2, "texto6"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 224
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$8(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/widget/TextView;

    move-result-object v1

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$1(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    const-string v2, "texto7"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 225
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$9(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/widget/TextView;

    move-result-object v1

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$1(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    const-string v2, "texto8"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 226
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$10(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/widget/TextView;

    move-result-object v1

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$1(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    const-string v2, "texto9"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 227
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$11(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/widget/Button;

    move-result-object v1

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$1(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    const-string v2, "texto10"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 228
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$12(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/widget/TextView;

    move-result-object v1

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$1(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    const-string v2, "texto11"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 229
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v1

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$1(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    const-string v2, "imgfiles"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/bumptech/glide/RequestManager;->load(Landroid/net/Uri;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$13(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Lde/hdodenhof/circleimageview/CircleImageView;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    .line 230
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v1

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$1(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    const-string v2, "imgfreefire"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/bumptech/glide/RequestManager;->load(Landroid/net/Uri;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$14(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Lde/hdodenhof/circleimageview/CircleImageView;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    .line 231
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$6(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setVisibility(I)V

    .line 232
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$11(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setVisibility(I)V

    .line 233
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$6(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/widget/Button;

    move-result-object v1

    const-wide v2, 0x407f400000000000L    # 500.0

    invoke-virtual {v0, v1, v2, v3}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->_ViewFadeIn(Landroid/view/View;D)V

    .line 234
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$11(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/widget/Button;

    move-result-object v1

    const-wide v2, 0x408c200000000000L    # 900.0

    invoke-virtual {v0, v1, v2, v3}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->_ViewFadeIn(Landroid/view/View;D)V

    .line 235
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$11(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/widget/Button;

    move-result-object v0

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$2;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$2;-><init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 241
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$6(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/widget/Button;

    move-result-object v0

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3;-><init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto/16 :goto_2b

    .line 283
    :cond_256
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "Falhou."

    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 284
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->finishAffinity()V

    goto/16 :goto_2b
.end method

###### Class com.jatodoshackers.returnsffh4v151.ArquivosActivity.AnonymousClass5.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.ArquivosActivity$5$1)
.class Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$1;
.super Lcom/google/gson/reflect/TypeToken;
.source "ArquivosActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->onResponse(Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/gson/reflect/TypeToken",
        "<",
        "Ljava/util/ArrayList",
        "<",
        "Ljava/util/HashMap",
        "<",
        "Ljava/lang/String;",
        "Ljava/lang/Object;",
        ">;>;>;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;)V
    .registers 2

    .prologue
    .line 212
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;

    invoke-direct {p0}, Lcom/google/gson/reflect/TypeToken;-><init>()V

    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.ArquivosActivity.AnonymousClass5.AnonymousClass2 (com.jatodoshackers.returnsffh4v151.ArquivosActivity$5$2)
.class Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$2;
.super Ljava/lang/Object;
.source "ArquivosActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->onResponse(Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;)V
    .registers 2

    .prologue
    .line 235
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 238
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->access$0(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;)Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->_Codtest()V

    .line 239
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.ArquivosActivity.AnonymousClass5.AnonymousClass3 (com.jatodoshackers.returnsffh4v151.ArquivosActivity$5$3)
.class Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3;
.super Ljava/lang/Object;
.source "ArquivosActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->onResponse(Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;)V
    .registers 2

    .prologue
    .line 241
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3;->this$1:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3;)Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;
    .registers 2

    .prologue
    .line 241
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3;->this$1:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;

    return-object v0
.end method

.method private appInstalledOrNot(Ljava/lang/String;)Z
    .registers 5

    .prologue
    const/4 v0, 0x1

    .line 279
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3;->this$1:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->access$0(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;)Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    move-result-object v1

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/4 v2, 0x1

    :try_start_c
    invoke-virtual {v1, p1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_f
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_c .. :try_end_f} :catch_10

    :goto_f
    return v0

    :catch_10
    move-exception v0

    const/4 v0, 0x0

    goto :goto_f
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .prologue
    .line 245
    const-string v0, "com.google.android.documentsui"

    invoke-direct {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3;->appInstalledOrNot(Ljava/lang/String;)Z

    move-result v0

    .line 247
    if-eqz v0, :cond_3e

    .line 249
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3;->this$1:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->access$0(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;)Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 250
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3;->this$1:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->access$0(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;)Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    move-result-object v1

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v1

    .line 251
    const v2, 0x7f0b00d3

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 252
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 253
    const-string v1, "Tutorial"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 254
    const-string v1, "Remover Atualiza\u00e7\u00f5es"

    new-instance v2, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3$1;

    invoke-direct {v2, p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 263
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    .line 264
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 278
    :goto_3d
    return-void

    .line 268
    :cond_3e
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3;->this$1:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->access$0(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;)Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$17(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "App n\u00e3o encontrado"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 269
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3;->this$1:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->access$0(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;)Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$17(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Parece que seu Android n\u00e3o tem nenhum erro na pasta, isso \u00e9 bom."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 270
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3;->this$1:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->access$0(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;)Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$17(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Ok"

    new-instance v2, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3$2;

    invoke-direct {v2, p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3$2;-><init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 276
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3;->this$1:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->access$0(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;)Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$17(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    goto :goto_3d
.end method

###### Class com.jatodoshackers.returnsffh4v151.ArquivosActivity.AnonymousClass5.AnonymousClass3.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.ArquivosActivity$5$3$1)
.class Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3$1;
.super Ljava/lang/Object;
.source "ArquivosActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3;)V
    .registers 2

    .prologue
    .line 254
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 7

    .prologue
    .line 259
    const-string v0, "package:"

    const-string v1, "com.google.android.documentsui"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3;->access$0(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3;)Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;

    move-result-object v1

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->access$0(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;)Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    move-result-object v1

    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.DELETE"

    invoke-direct {v2, v3, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-static {v1, v2}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$15(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;Landroid/content/Intent;)V

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3;->access$0(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3;)Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->access$0(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;)Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3;->access$0(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3;)Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;

    move-result-object v1

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;->access$0(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5;)Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    move-result-object v1

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$16(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->startActivity(Landroid/content/Intent;)V

    .line 261
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.ArquivosActivity.AnonymousClass5.AnonymousClass3.AnonymousClass2 (com.jatodoshackers.returnsffh4v151.ArquivosActivity$5$3$2)
.class Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3$2;
.super Ljava/lang/Object;
.source "ArquivosActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3;)V
    .registers 2

    .prologue
    .line 270
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3$2;->this$2:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$5$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .prologue
    .line 274
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.ArquivosActivity.AnonymousClass6 (com.jatodoshackers.returnsffh4v151.ArquivosActivity$6)
.class Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$6;
.super Ljava/lang/Object;
.source "ArquivosActivity.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)V
    .registers 2

    .prologue
    .line 308
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$6;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .registers 4

    .prologue
    .line 311
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$6;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "Voltar"

    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 312
    const/4 v0, 0x1

    return v0
.end method

###### Class com.jatodoshackers.returnsffh4v151.ArquivosActivity.AnonymousClass7 (com.jatodoshackers.returnsffh4v151.ArquivosActivity$7)
.class Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$7;
.super Ljava/lang/Object;
.source "ArquivosActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)V
    .registers 2

    .prologue
    .line 366
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$7;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .prologue
    .line 369
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.ArquivosActivity.AnonymousClass8 (com.jatodoshackers.returnsffh4v151.ArquivosActivity$8)
.class Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$8;
.super Ljava/lang/Object;
.source "ArquivosActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->_Codtest()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

.field private final synthetic val$edittext1:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;Landroid/widget/EditText;)V
    .registers 3

    .prologue
    .line 412
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$8;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$8;->val$edittext1:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .prologue
    .line 415
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$8;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    const-string v1, "clipboard"

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 416
    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v0

    .line 417
    if-eqz v0, :cond_2a

    .line 418
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$8;->val$edittext1:Landroid/widget/EditText;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ClipData$Item;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 420
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$8;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    const-string v1, "C\u00f3digo colado com sucesso"

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->showMessage(Ljava/lang/String;)V

    .line 425
    :goto_29
    return-void

    .line 423
    :cond_2a
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$8;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    const-string v1, "Nenhum texto copiado!"

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->showMessage(Ljava/lang/String;)V

    goto :goto_29
.end method

###### Class com.jatodoshackers.returnsffh4v151.ArquivosActivity.AnonymousClass9 (com.jatodoshackers.returnsffh4v151.ArquivosActivity$9)
.class Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;
.super Ljava/lang/Object;
.source "ArquivosActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->_Codtest()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

.field private final synthetic val$edittext1:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;Landroid/widget/EditText;)V
    .registers 3

    .prologue
    .line 428
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;->val$edittext1:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;)Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;
    .registers 2

    .prologue
    .line 428
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    return-object v0
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 8

    .prologue
    const/4 v4, 0x0

    .line 430
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;->val$edittext1:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$1(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    const-string v2, "codigodesban"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_da

    .line 431
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    const-string v1, "/storage/emulated/0/Android/data/com.dts.freefireth/files/contentcache/Optional/android/optionallocres/gameassetbundles"

    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$18(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;Ljava/lang/String;)V

    .line 432
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v2}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$19(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->pathToRealUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->checkPermission(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c3

    .line 433
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    const-string v1, "REVERSO"

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v2}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$19(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$20(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 436
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$11(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/widget/Button;

    move-result-object v0

    const-string v1, "Voltar para o in\u00edcio"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 437
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$11(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/widget/Button;

    move-result-object v1

    const-wide v2, 0x407f400000000000L    # 500.0

    invoke-virtual {v0, v1, v2, v3}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->_ViewFadeIn(Landroid/view/View;D)V

    .line 438
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$11(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/widget/Button;

    move-result-object v1

    const-wide v2, 0x408f400000000000L    # 1000.0

    invoke-virtual {v0, v1, v2, v3}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->_ViewFadeIn(Landroid/view/View;D)V

    .line 439
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$21(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "<font color=\"#FF0000\">Informa\u00e7\u00f5es</font>"

    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 440
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$21(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "<font color=\"#000000\">Est\u00e1 funcionando perfeitamente, volte para tela inicial e entre pelo c\u00f3digo de seguran\u00e7a.</font>"

    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 441
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$21(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "<font color=\"#FF0000\">Ok</font>"

    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    new-instance v2, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9$1;

    invoke-direct {v2, p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 452
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$21(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 453
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$21(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 468
    :goto_c2
    return-void

    .line 456
    :cond_c3
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v2}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$19(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->pathToUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->askPermission(Ljava/lang/String;)V

    .line 460
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->_SetUoVips()V

    goto :goto_c2

    .line 463
    :cond_da
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$1(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    const-string v2, "toastfreeinvalid"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 464
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$22(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "android.intent.action.VIEW"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 465
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$22(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/content/Intent;

    move-result-object v1

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$1(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    const-string v2, "linkmeuvideo"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 466
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$22(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_c2
.end method

###### Class com.jatodoshackers.returnsffh4v151.ArquivosActivity.AnonymousClass9.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.ArquivosActivity$9$1)
.class Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9$1;
.super Ljava/lang/Object;
.source "ArquivosActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;)V
    .registers 2

    .prologue
    .line 441
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9$1;)Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;
    .registers 2

    .prologue
    .line 441
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;

    return-object v0
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .prologue
    .line 444
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;->access$0(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;)Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->access$11(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;)Landroid/widget/Button;

    move-result-object v0

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9$1$1;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9$1$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9$1;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 450
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.ArquivosActivity.AnonymousClass9.AnonymousClass1.ViewOnClickListenerC01451 (com.jatodoshackers.returnsffh4v151.ArquivosActivity$9$1$1)
.class Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9$1$1;
.super Ljava/lang/Object;
.source "ArquivosActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9$1;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9$1;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9$1;)V
    .registers 2

    .prologue
    .line 444
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9$1$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 447
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9$1$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9$1;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9$1;->access$0(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9$1;)Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;->access$0(Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity$9;)Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/ArquivosActivity;->finish()V

    .line 448
    return-void
.end method
