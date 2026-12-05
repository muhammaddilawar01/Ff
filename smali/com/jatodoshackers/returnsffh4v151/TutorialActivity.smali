###### Class com.jatodoshackers.returnsffh4v151.TutorialActivity (com.jatodoshackers.returnsffh4v151.TutorialActivity)
.class public Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "TutorialActivity.java"


# instance fields
.field private _app_bar:Lcom/google/android/material/appbar/AppBarLayout;

.field private _coordinator:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

.field private _toolbar:Landroidx/appcompat/widget/Toolbar;


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 40
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method private initialize(Landroid/os/Bundle;)V
    .registers 4

    .prologue
    const/4 v1, 0x1

    .line 56
    const v0, 0x7f080025

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/appbar/AppBarLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->_app_bar:Lcom/google/android/material/appbar/AppBarLayout;

    .line 57
    const v0, 0x7f080026

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->_coordinator:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    .line 58
    const v0, 0x7f08002a

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/Toolbar;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->_toolbar:Landroidx/appcompat/widget/Toolbar;

    .line 59
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->_toolbar:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    .line 60
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 61
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/ActionBar;->setHomeButtonEnabled(Z)V

    .line 62
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->_toolbar:Landroidx/appcompat/widget/Toolbar;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$1;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;)V

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/Toolbar;->setNavigationOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 68
    return-void
.end method

.method private initializeLogic()V
    .registers 10

    .prologue
    const/4 v8, 0x2

    const/4 v7, 0x0

    const/4 v6, 0x1

    .line 79
    invoke-virtual {p0, v6}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->setRequestedOrientation(I)V

    .line 83
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const-string v1, "#02050D"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 84
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const-string v1, "#02050D"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 85
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 86
    const/16 v1, 0x80

    .line 85
    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 89
    new-array v3, v6, [I

    .line 90
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v0

    aput v0, v3, v7

    .line 93
    new-array v2, v6, [Z

    .line 96
    new-instance v4, Landroid/webkit/WebView;

    invoke-direct {v4, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    .line 98
    const-string v0, "#02050D"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v4, v0}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 99
    const/4 v0, 0x0

    invoke-virtual {v4, v8, v0}, Landroid/webkit/WebView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 100
    invoke-virtual {v4, v6}, Landroid/webkit/WebView;->setFocusableInTouchMode(Z)V

    .line 101
    invoke-virtual {v4, v7}, Landroid/webkit/WebView;->setVerticalScrollBarEnabled(Z)V

    .line 102
    invoke-virtual {v4, v7}, Landroid/webkit/WebView;->setHorizontalScrollBarEnabled(Z)V

    .line 103
    invoke-virtual {v4, v8}, Landroid/webkit/WebView;->setOverScrollMode(I)V

    .line 105
    invoke-virtual {p0, v4}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->setContentView(Landroid/view/View;)V

    .line 106
    invoke-virtual {v4}, Landroid/webkit/WebView;->requestFocus()Z

    .line 108
    invoke-virtual {v4}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    .line 109
    invoke-virtual {v0, v6}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 110
    invoke-virtual {v0, v6}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 111
    invoke-virtual {v0, v6}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 112
    invoke-virtual {v0, v6}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 113
    invoke-virtual {v0, v7}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V

    .line 114
    invoke-virtual {v0, v7}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    .line 115
    invoke-virtual {v0, v7}, Landroid/webkit/WebSettings;->setDisplayZoomControls(Z)V

    .line 116
    const-string v1, "UTF-8"

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setDefaultTextEncodingName(Ljava/lang/String;)V

    .line 117
    invoke-virtual {v0, v8}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    .line 118
    invoke-virtual {v0, v7}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V

    .line 119
    invoke-virtual {v0, v6}, Landroid/webkit/WebSettings;->setLoadsImagesAutomatically(Z)V

    .line 121
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x15

    if-lt v1, v5, :cond_8f

    .line 122
    invoke-virtual {v0, v8}, Landroid/webkit/WebSettings;->setMixedContentMode(I)V

    .line 127
    :cond_8f
    new-instance v0, Landroid/webkit/WebChromeClient;

    invoke-direct {v0}, Landroid/webkit/WebChromeClient;-><init>()V

    invoke-virtual {v4, v0}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 129
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$2;

    invoke-direct {v0, p0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$2;-><init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;)V

    invoke-virtual {v4, v0}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 159
    new-array v5, v6, [Ljava/lang/Runnable;

    .line 161
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;-><init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;[Z[ILandroid/webkit/WebView;[Ljava/lang/Runnable;)V

    .line 1588
    const-string v1, "Aplicativo"

    .line 161
    invoke-virtual {v4, v0, v1}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1590
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$4;

    invoke-direct {v0, p0, v4, v3}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$4;-><init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;Landroid/webkit/WebView;[I)V

    invoke-virtual {v4, v0}, Landroid/webkit/WebView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 1631
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;

    invoke-direct {v0, p0, v4}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;-><init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;Landroid/webkit/WebView;)V

    aput-object v0, v5, v7

    .line 2641
    aget-object v0, v5, v7

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 2643
    return-void
.end method


# virtual methods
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
    .line 2673
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2674
    invoke-virtual {p1}, Landroid/widget/ListView;->getCheckedItemPositions()Landroid/util/SparseBooleanArray;

    move-result-object v2

    .line 2675
    const/4 v0, 0x0

    :goto_a
    invoke-virtual {v2}, Landroid/util/SparseBooleanArray;->size()I

    move-result v3

    if-lt v0, v3, :cond_11

    .line 2679
    return-object v1

    .line 2676
    :cond_11
    invoke-virtual {v2, v0}, Landroid/util/SparseBooleanArray;->valueAt(I)Z

    move-result v3

    if-eqz v3, :cond_23

    .line 2677
    invoke-virtual {v2, v0}, Landroid/util/SparseBooleanArray;->keyAt(I)I

    move-result v3

    int-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2675
    :cond_23
    add-int/lit8 v0, v0, 0x1

    goto :goto_a
.end method

.method public getDip(I)F
    .registers 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 2684
    const/4 v0, 0x1

    int-to-float v1, p1

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->getResources()Landroid/content/res/Resources;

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
    .line 2694
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->getResources()Landroid/content/res/Resources;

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
    .line 2689
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->getResources()Landroid/content/res/Resources;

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
    .line 2653
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 2654
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 2655
    const/4 v1, 0x0

    aget v0, v0, v1

    return v0
.end method

.method public getLocationY(Landroid/view/View;)I
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 2660
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 2661
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 2662
    const/4 v1, 0x1

    aget v0, v0, v1

    return v0
.end method

.method public getRandom(II)I
    .registers 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 2667
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    .line 2668
    sub-int v1, p2, p1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    add-int/2addr v0, p1

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 3

    .prologue
    .line 48
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 49
    const v0, 0x7f0b00d2

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->setContentView(I)V

    .line 50
    invoke-direct {p0, p1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->initialize(Landroid/os/Bundle;)V

    .line 51
    invoke-static {p0}, Lcom/google/firebase/FirebaseApp;->initializeApp(Landroid/content/Context;)Lcom/google/firebase/FirebaseApp;

    .line 52
    invoke-direct {p0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->initializeLogic()V

    .line 53
    return-void
.end method

.method public showMessage(Ljava/lang/String;)V
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 2648
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2649
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.TutorialActivity.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.TutorialActivity$1)
.class Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$1;
.super Ljava/lang/Object;
.source "TutorialActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->initialize(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;)V
    .registers 2

    .prologue
    .line 62
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$1;->this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 65
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$1;->this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->onBackPressed()V

    .line 66
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.TutorialActivity.AnonymousClass2 (com.jatodoshackers.returnsffh4v151.TutorialActivity$2)
.class Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$2;
.super Landroid/webkit/WebViewClient;
.source "TutorialActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;)V
    .registers 2

    .prologue
    .line 129
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$2;->this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .registers 7

    .prologue
    const/4 v3, 0x1

    .line 135
    if-eqz p2, :cond_f

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 155
    :cond_f
    :goto_f
    return v3

    .line 141
    :cond_10
    :try_start_10
    new-instance v0, Landroid/content/Intent;

    .line 142
    const-string v1, "android.intent.action.VIEW"

    .line 143
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 141
    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 146
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$2;->this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    invoke-virtual {v1, v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_20} :catch_21

    goto :goto_f

    .line 149
    :catch_21
    move-exception v0

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$2;->this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    .line 150
    const-string v1, "N\u00e3o foi poss\u00edvel abrir o endere\u00e7o."

    .line 151
    const/4 v2, 0x0

    .line 148
    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 152
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_f
.end method

###### Class com.jatodoshackers.returnsffh4v151.TutorialActivity.AnonymousClass3 (com.jatodoshackers.returnsffh4v151.TutorialActivity$3)
.class Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;
.super Ljava/lang/Object;
.source "TutorialActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;
    }
.end annotation


# instance fields
.field private dialogDownloadAtivo:Landroid/app/Dialog;

.field private downloadEmAndamento:Z

.field private downloadSessao:I

.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

.field private threadDownloadAtiva:Ljava/lang/Thread;

.field private final travaDownload:Ljava/lang/Object;

.field private final synthetic val$carregarTutorial:[Ljava/lang/Runnable;

.field private final synthetic val$interfaceOriginal:[I

.field private final synthetic val$playerEmTelaCheia:[Z

.field private final synthetic val$web:Landroid/webkit/WebView;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;[Z[ILandroid/webkit/WebView;[Ljava/lang/Runnable;)V
    .registers 8

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x0

    .line 161
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->val$playerEmTelaCheia:[Z

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->val$interfaceOriginal:[I

    iput-object p4, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->val$web:Landroid/webkit/WebView;

    iput-object p5, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->val$carregarTutorial:[Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 232
    iput-boolean v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->downloadEmAndamento:Z

    .line 233
    iput v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->downloadSessao:I

    .line 234
    iput-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->dialogDownloadAtivo:Landroid/app/Dialog;

    .line 235
    iput-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->threadDownloadAtiva:Ljava/lang/Thread;

    .line 236
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->travaDownload:Ljava/lang/Object;

    .line 161
    return-void
.end method

.method static synthetic access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)V
    .registers 1

    .prologue
    .line 163
    invoke-direct {p0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->restaurarBarras()V

    return-void
.end method

.method static synthetic access$1(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Z
    .registers 2

    .prologue
    .line 232
    iget-boolean v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->downloadEmAndamento:Z

    return v0
.end method

.method static synthetic access$10(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .prologue
    .line 317
    invoke-direct {p0, p1, p2}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->detectarNomeRemoto(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$11(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 238
    invoke-direct {p0, p1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->limparNomeArquivo(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$12(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 448
    invoke-direct {p0, p1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->mimePorNome(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$13(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 878
    invoke-direct {p0, p1, p2}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->prepararDestinoMediaStore(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$14(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Ljava/lang/String;)Ljava/io/File;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 959
    invoke-direct {p0, p1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->prepararDestinoLegado(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$15(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Ljava/lang/Thread;)V
    .registers 2

    .prologue
    .line 235
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->threadDownloadAtiva:Ljava/lang/Thread;

    return-void
.end method

.method static synthetic access$16(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V
    .registers 5

    .prologue
    .line 608
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->mostrarDialogFinalDownload(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V

    return-void
.end method

.method static synthetic access$17(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Ljava/lang/Thread;
    .registers 2

    .prologue
    .line 235
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->threadDownloadAtiva:Ljava/lang/Thread;

    return-object v0
.end method

.method static synthetic access$18(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;
    .registers 2

    .prologue
    .line 161
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    return-object v0
.end method

.method static synthetic access$2(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Landroid/app/Dialog;
    .registers 2

    .prologue
    .line 234
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->dialogDownloadAtivo:Landroid/app/Dialog;

    return-object v0
.end method

.method static synthetic access$3(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Landroid/app/Dialog;F)V
    .registers 3

    .prologue
    .line 572
    invoke-direct {p0, p1, p2}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->prepararJanelaCentral(Landroid/app/Dialog;F)V

    return-void
.end method

.method static synthetic access$4(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Z)V
    .registers 2

    .prologue
    .line 232
    iput-boolean p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->downloadEmAndamento:Z

    return-void
.end method

.method static synthetic access$5(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)I
    .registers 2

    .prologue
    .line 233
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->downloadSessao:I

    return v0
.end method

.method static synthetic access$6(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;I)V
    .registers 2

    .prologue
    .line 233
    iput p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->downloadSessao:I

    return-void
.end method

.method static synthetic access$7(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Landroid/app/Dialog;)V
    .registers 2

    .prologue
    .line 234
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->dialogDownloadAtivo:Landroid/app/Dialog;

    return-void
.end method

.method static synthetic access$8(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;F)Landroid/widget/TextView;
    .registers 3

    .prologue
    .line 590
    invoke-direct {p0, p1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->criarX(F)Landroid/widget/TextView;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$9(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Ljava/lang/Object;
    .registers 2

    .prologue
    .line 236
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->travaDownload:Ljava/lang/Object;

    return-object v0
.end method

.method private criarX(F)Landroid/widget/TextView;
    .registers 6

    .prologue
    .line 591
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 592
    const-string v1, "\u00d7"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 593
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 594
    const/high16 v1, 0x41c80000    # 25.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 595
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 597
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 598
    const-string v2, "#101D2B"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 599
    const/high16 v2, 0x41500000    # 13.0f

    mul-float/2addr v2, p1

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 601
    const/high16 v2, 0x3f800000    # 1.0f

    mul-float/2addr v2, p1

    float-to-int v2, v2

    .line 602
    const-string v3, "#29445B"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    .line 600
    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 604
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 605
    return-object v0
.end method

.method private detectarNomeRemoto(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 14

    .prologue
    const/16 v10, 0x12e

    const/16 v9, 0x12d

    const/4 v5, 0x0

    const/4 v2, 0x0

    .line 318
    invoke-direct {p0, p2}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->limparNomeArquivo(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 319
    const-string v3, ""

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_13

    .line 430
    :cond_12
    :goto_12
    return-object v1

    :cond_13
    move v6, v2

    move-object v4, p1

    move-object v3, p1

    .line 326
    :goto_16
    const/16 v1, 0x8

    if-lt v6, v1, :cond_97

    :cond_1a
    move-object v2, v5

    move-object v3, v5

    .line 385
    :cond_1c
    :goto_1c
    if-eqz v3, :cond_2a

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v6, ""

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_200

    .line 389
    :cond_2a
    :try_start_2a
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    .line 388
    check-cast v1, Ljava/net/HttpURLConnection;
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_35} :catch_1e9
    .catchall {:try_start_2a .. :try_end_35} :catchall_1f7

    .line 390
    const/4 v5, 0x1

    :try_start_36
    invoke-virtual {v1, v5}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 391
    const-string v5, "GET"

    invoke-virtual {v1, v5}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 392
    const/16 v5, 0x2ee0

    invoke-virtual {v1, v5}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 393
    const/16 v5, 0x2ee0

    invoke-virtual {v1, v5}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 394
    const/4 v5, 0x0

    invoke-virtual {v1, v5}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 395
    const-string v5, "User-Agent"

    const-string v6, "JatoSystem-Download/3.0"

    invoke-virtual {v1, v5, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 396
    const-string v5, "Accept"

    const-string v6, "*/*"

    invoke-virtual {v1, v5, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 397
    const-string v5, "Range"

    const-string v6, "bytes=0-0"

    invoke-virtual {v1, v5, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 398
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    .line 399
    const-string v5, "Content-Disposition"

    invoke-virtual {v1, v5}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 400
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getContentType()Ljava/lang/String;

    move-result-object v2

    .line 401
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getURL()Ljava/net/URL;

    move-result-object v5

    if-eqz v5, :cond_7c

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getURL()Ljava/net/URL;

    move-result-object v5

    invoke-virtual {v5}, Ljava/net/URL;->toString()Ljava/lang/String;
    :try_end_7b
    .catch Ljava/lang/Exception; {:try_start_36 .. :try_end_7b} :catch_253
    .catchall {:try_start_36 .. :try_end_7b} :catchall_250

    move-result-object v4

    .line 404
    :cond_7c
    if-eqz v1, :cond_200

    .line 405
    :try_start_7e
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_81
    .catch Ljava/lang/Exception; {:try_start_7e .. :try_end_81} :catch_1ff

    move-object v1, v2

    .line 410
    :goto_82
    invoke-direct {p0, v3}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->nomePorContentDisposition(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 411
    const-string v5, ""

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_203

    invoke-direct {p0, v2}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->nomeGenerico(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_203

    move-object v1, v2

    goto/16 :goto_12

    .line 330
    :cond_97
    :try_start_97
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    .line 329
    check-cast v1, Ljava/net/HttpURLConnection;
    :try_end_a2
    .catch Ljava/lang/Exception; {:try_start_97 .. :try_end_a2} :catch_1d2
    .catchall {:try_start_97 .. :try_end_a2} :catchall_1e1

    .line 331
    const/4 v2, 0x0

    :try_start_a3
    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 332
    const-string v2, "HEAD"

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 333
    const/16 v2, 0x2ee0

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 334
    const/16 v2, 0x2ee0

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 335
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 336
    const-string v2, "User-Agent"

    const-string v7, "JatoSystem-Download/3.0"

    invoke-virtual {v1, v2, v7}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 337
    const-string v2, "Accept"

    const-string v7, "*/*"

    invoke-virtual {v1, v2, v7}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 339
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    .line 340
    if-eq v2, v9, :cond_db

    if-eq v2, v10, :cond_db

    const/16 v7, 0x12f

    if-eq v2, v7, :cond_db

    const/16 v7, 0x133

    if-eq v2, v7, :cond_db

    const/16 v7, 0x134

    if-ne v2, v7, :cond_11c

    .line 341
    :cond_db
    const-string v2, "Location"

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 342
    if-eqz v2, :cond_ef

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    const-string v8, ""

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_ec
    .catch Ljava/lang/Exception; {:try_start_a3 .. :try_end_ec} :catch_258
    .catchall {:try_start_a3 .. :try_end_ec} :catchall_255

    move-result v7

    if-eqz v7, :cond_fd

    .line 379
    :cond_ef
    if-eqz v1, :cond_1a

    .line 380
    :try_start_f1
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_f4
    .catch Ljava/lang/Exception; {:try_start_f1 .. :try_end_f4} :catch_f8

    move-object v2, v5

    move-object v3, v5

    goto/16 :goto_1c

    .line 342
    :catch_f8
    move-exception v1

    move-object v2, v5

    move-object v3, v5

    goto/16 :goto_1c

    .line 343
    :cond_fd
    :try_start_fd
    new-instance v7, Ljava/net/URL;

    invoke-direct {v7, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 344
    new-instance v3, Ljava/net/URL;

    invoke-direct {v3, v7, v2}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/URL;->toString()Ljava/lang/String;
    :try_end_10a
    .catch Ljava/lang/Exception; {:try_start_fd .. :try_end_10a} :catch_258
    .catchall {:try_start_fd .. :try_end_10a} :catchall_255

    move-result-object v2

    .line 379
    if-eqz v1, :cond_262

    .line 380
    :try_start_10d
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_110
    .catch Ljava/lang/Exception; {:try_start_10d .. :try_end_110} :catch_118

    move-object v1, v2

    move-object v3, v2

    .line 326
    :goto_112
    add-int/lit8 v2, v6, 0x1

    move v6, v2

    move-object v4, v1

    goto/16 :goto_16

    .line 346
    :catch_118
    move-exception v1

    move-object v1, v2

    move-object v3, v2

    goto :goto_112

    .line 349
    :cond_11c
    const/16 v7, 0x193

    if-eq v2, v7, :cond_128

    const/16 v7, 0x195

    if-eq v2, v7, :cond_128

    const/16 v7, 0x1f5

    if-ne v2, v7, :cond_1b6

    .line 350
    :cond_128
    :try_start_128
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_12b
    .catch Ljava/lang/Exception; {:try_start_128 .. :try_end_12b} :catch_247
    .catchall {:try_start_128 .. :try_end_12b} :catchall_255

    .line 352
    :goto_12b
    :try_start_12b
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    .line 351
    move-object v0, v2

    check-cast v0, Ljava/net/HttpURLConnection;

    move-object v1, v0

    .line 353
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 354
    const-string v2, "GET"

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 355
    const/16 v2, 0x2ee0

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 356
    const/16 v2, 0x2ee0

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 357
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 358
    const-string v2, "User-Agent"

    const-string v7, "JatoSystem-Download/3.0"

    invoke-virtual {v1, v2, v7}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 359
    const-string v2, "Accept"

    const-string v7, "*/*"

    invoke-virtual {v1, v2, v7}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 360
    const-string v2, "Range"

    const-string v7, "bytes=0-0"

    invoke-virtual {v1, v2, v7}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 361
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    .line 362
    if-eq v2, v9, :cond_178

    if-eq v2, v10, :cond_178

    const/16 v7, 0x12f

    if-eq v2, v7, :cond_178

    const/16 v7, 0x133

    if-eq v2, v7, :cond_178

    const/16 v7, 0x134

    if-ne v2, v7, :cond_1b6

    .line 363
    :cond_178
    const-string v2, "Location"

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 364
    if-eqz v2, :cond_18c

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    const-string v8, ""

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_189
    .catch Ljava/lang/Exception; {:try_start_12b .. :try_end_189} :catch_258
    .catchall {:try_start_12b .. :try_end_189} :catchall_255

    move-result v7

    if-eqz v7, :cond_19a

    .line 379
    :cond_18c
    if-eqz v1, :cond_1a

    .line 380
    :try_start_18e
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_191
    .catch Ljava/lang/Exception; {:try_start_18e .. :try_end_191} :catch_195

    move-object v2, v5

    move-object v3, v5

    goto/16 :goto_1c

    .line 364
    :catch_195
    move-exception v1

    move-object v2, v5

    move-object v3, v5

    goto/16 :goto_1c

    .line 365
    :cond_19a
    :try_start_19a
    new-instance v7, Ljava/net/URL;

    invoke-direct {v7, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 366
    new-instance v3, Ljava/net/URL;

    invoke-direct {v3, v7, v2}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/URL;->toString()Ljava/lang/String;
    :try_end_1a7
    .catch Ljava/lang/Exception; {:try_start_19a .. :try_end_1a7} :catch_258
    .catchall {:try_start_19a .. :try_end_1a7} :catchall_255

    move-result-object v2

    .line 379
    if-eqz v1, :cond_262

    .line 380
    :try_start_1aa
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_1ad
    .catch Ljava/lang/Exception; {:try_start_1aa .. :try_end_1ad} :catch_1b1

    move-object v1, v2

    move-object v3, v2

    goto/16 :goto_112

    .line 368
    :catch_1b1
    move-exception v1

    move-object v1, v2

    move-object v3, v2

    goto/16 :goto_112

    .line 372
    :cond_1b6
    :try_start_1b6
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getURL()Ljava/net/URL;

    move-result-object v2

    invoke-virtual {v2}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v4

    .line 373
    const-string v2, "Content-Disposition"

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;
    :try_end_1c3
    .catch Ljava/lang/Exception; {:try_start_1b6 .. :try_end_1c3} :catch_258
    .catchall {:try_start_1b6 .. :try_end_1c3} :catchall_255

    move-result-object v3

    .line 374
    :try_start_1c4
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getContentType()Ljava/lang/String;
    :try_end_1c7
    .catch Ljava/lang/Exception; {:try_start_1c4 .. :try_end_1c7} :catch_25c
    .catchall {:try_start_1c4 .. :try_end_1c7} :catchall_255

    move-result-object v2

    .line 379
    if-eqz v1, :cond_1c

    .line 380
    :try_start_1ca
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_1cd
    .catch Ljava/lang/Exception; {:try_start_1ca .. :try_end_1cd} :catch_1cf

    goto/16 :goto_1c

    .line 375
    :catch_1cf
    move-exception v1

    goto/16 :goto_1c

    :catch_1d2
    move-exception v1

    move-object v1, v5

    move-object v3, v5

    .line 379
    :goto_1d5
    if-eqz v1, :cond_25f

    .line 380
    :try_start_1d7
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_1da
    .catch Ljava/lang/Exception; {:try_start_1d7 .. :try_end_1da} :catch_1dd

    move-object v2, v5

    goto/16 :goto_1c

    .line 377
    :catch_1dd
    move-exception v1

    move-object v2, v5

    goto/16 :goto_1c

    .line 378
    :catchall_1e1
    move-exception v1

    move-object v2, v1

    .line 379
    :goto_1e3
    if-eqz v5, :cond_1e8

    .line 380
    :try_start_1e5
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_1e8
    .catch Ljava/lang/Exception; {:try_start_1e5 .. :try_end_1e8} :catch_24a

    .line 382
    :cond_1e8
    :goto_1e8
    throw v2

    :catch_1e9
    move-exception v1

    move-object v1, v5

    .line 404
    :goto_1eb
    if-eqz v1, :cond_200

    .line 405
    :try_start_1ed
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_1f0
    .catch Ljava/lang/Exception; {:try_start_1ed .. :try_end_1f0} :catch_1f3

    move-object v1, v2

    goto/16 :goto_82

    :catch_1f3
    move-exception v1

    move-object v1, v2

    goto/16 :goto_82

    .line 403
    :catchall_1f7
    move-exception v1

    move-object v2, v1

    .line 404
    :goto_1f9
    if-eqz v5, :cond_1fe

    .line 405
    :try_start_1fb
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_1fe
    .catch Ljava/lang/Exception; {:try_start_1fb .. :try_end_1fe} :catch_24c

    .line 407
    :cond_1fe
    :goto_1fe
    throw v2

    :catch_1ff
    move-exception v1

    :cond_200
    move-object v1, v2

    goto/16 :goto_82

    .line 413
    :cond_203
    invoke-direct {p0, v4}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->ultimoSegmentoUtil(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 414
    const-string v5, ""

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_218

    invoke-direct {p0, v2}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->nomeGenerico(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_218

    move-object v1, v2

    goto/16 :goto_12

    .line 416
    :cond_218
    invoke-direct {p0, p1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->ultimoSegmentoUtil(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 417
    const-string v5, ""

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_22d

    invoke-direct {p0, v2}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->nomeGenerico(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_22d

    move-object v1, v2

    goto/16 :goto_12

    .line 420
    :cond_22d
    :try_start_22d
    invoke-static {v4, v3, v1}, Landroid/webkit/URLUtil;->guessFileName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 425
    invoke-direct {p0, v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->limparNomeArquivo(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 426
    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_243

    invoke-direct {p0, v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->nomeGenerico(Ljava/lang/String;)Z
    :try_end_240
    .catch Ljava/lang/Exception; {:try_start_22d .. :try_end_240} :catch_24e

    move-result v2

    if-eqz v2, :cond_12

    .line 430
    :cond_243
    :goto_243
    const-string v1, "arquivo.download"

    goto/16 :goto_12

    :catch_247
    move-exception v2

    goto/16 :goto_12b

    :catch_24a
    move-exception v1

    goto :goto_1e8

    :catch_24c
    move-exception v1

    goto :goto_1fe

    :catch_24e
    move-exception v1

    goto :goto_243

    .line 403
    :catchall_250
    move-exception v2

    move-object v5, v1

    goto :goto_1f9

    :catch_253
    move-exception v5

    goto :goto_1eb

    .line 378
    :catchall_255
    move-exception v2

    move-object v5, v1

    goto :goto_1e3

    :catch_258
    move-exception v2

    move-object v3, v5

    goto/16 :goto_1d5

    :catch_25c
    move-exception v2

    goto/16 :goto_1d5

    :cond_25f
    move-object v2, v5

    goto/16 :goto_1c

    :cond_262
    move-object v1, v2

    move-object v3, v2

    goto/16 :goto_112
.end method

.method private limparNomeArquivo(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .prologue
    const/4 v2, 0x1

    .line 239
    if-nez p1, :cond_6

    const-string v0, ""

    .line 253
    :cond_5
    return-object v0

    .line 241
    :cond_6
    :try_start_6
    const-string v0, "UTF-8"

    invoke-static {p1, v0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_b} :catch_64

    move-result-object p1

    .line 244
    :goto_c
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 245
    const-string v1, "\""

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_30

    const-string v1, "\""

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_30

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v2, :cond_30

    .line 246
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 248
    :cond_30
    const-string v1, "[\\\\/:*?\"<>|]"

    const-string v2, "_"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 249
    const-string v1, "[\\r\\n\\t]"

    const-string v2, " "

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 250
    :goto_44
    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_54

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 251
    :cond_54
    const/4 v1, 0x0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_44

    :catch_64
    move-exception v0

    goto :goto_c
.end method

.method private mimePorNome(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .prologue
    .line 450
    :try_start_0
    invoke-static {p1}, Ljava/net/URLConnection;->guessContentTypeFromName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 451
    if-eqz v0, :cond_14

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_f} :catch_13

    move-result v1

    if-nez v1, :cond_14

    .line 454
    :goto_12
    return-object v0

    :catch_13
    move-exception v0

    :cond_14
    const-string v0, "application/octet-stream"

    goto :goto_12
.end method

.method private mostrarDialogFinalDownload(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V
    .registers 19

    .prologue
    .line 614
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v2, v1, Landroid/util/DisplayMetrics;->density:F

    .line 615
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 617
    const/high16 v3, 0x42100000    # 36.0f

    mul-float/2addr v3, v2

    float-to-int v3, v3

    sub-int/2addr v1, v3

    .line 618
    const/high16 v3, 0x43b90000    # 370.0f

    mul-float/2addr v3, v2

    float-to-int v3, v3

    .line 616
    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 621
    new-instance v4, Landroid/app/Dialog;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    invoke-direct {v4, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 622
    const/4 v1, 0x1

    invoke-virtual {v4, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 623
    const/4 v1, 0x1

    invoke-virtual {v4, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 624
    const/4 v1, 0x1

    invoke-virtual {v4, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 627
    new-instance v5, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    invoke-direct {v5, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 628
    const/4 v1, 0x0

    invoke-virtual {v5, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 630
    const/high16 v1, 0x41900000    # 18.0f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    .line 631
    const/high16 v6, 0x41900000    # 18.0f

    mul-float/2addr v6, v2

    float-to-int v6, v6

    .line 632
    const/high16 v7, 0x41900000    # 18.0f

    mul-float/2addr v7, v2

    float-to-int v7, v7

    .line 633
    const/high16 v8, 0x41900000    # 18.0f

    mul-float/2addr v8, v2

    float-to-int v8, v8

    .line 629
    invoke-virtual {v5, v1, v6, v7, v8}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 637
    new-instance v6, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    const/high16 v7, 0x41b00000    # 22.0f

    invoke-direct {v6, p0, v1, v7}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;-><init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Landroid/content/Context;F)V

    .line 639
    const/high16 v1, 0x40400000    # 3.0f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    .line 640
    const/high16 v7, 0x40400000    # 3.0f

    mul-float/2addr v7, v2

    float-to-int v7, v7

    .line 641
    const/high16 v8, 0x40400000    # 3.0f

    mul-float/2addr v8, v2

    float-to-int v8, v8

    .line 642
    const/high16 v9, 0x40400000    # 3.0f

    mul-float/2addr v9, v2

    float-to-int v9, v9

    .line 638
    invoke-virtual {v6, v1, v7, v8, v9}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->setPadding(IIII)V

    .line 646
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    invoke-direct {v7, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 647
    const/4 v1, 0x1

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 648
    const/4 v1, 0x1

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 650
    const/high16 v1, 0x41a80000    # 21.0f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    .line 651
    const/high16 v8, 0x41900000    # 18.0f

    mul-float/2addr v8, v2

    float-to-int v8, v8

    .line 652
    const/high16 v9, 0x41a80000    # 21.0f

    mul-float/2addr v9, v2

    float-to-int v9, v9

    .line 653
    const/high16 v10, 0x41b00000    # 22.0f

    mul-float/2addr v10, v2

    float-to-int v10, v10

    .line 649
    invoke-virtual {v7, v1, v8, v9, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 657
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    .line 658
    sget-object v8, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    .line 659
    const/4 v9, 0x2

    new-array v9, v9, [I

    const/4 v10, 0x0

    .line 660
    const-string v11, "#091725"

    invoke-static {v11}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v11

    aput v11, v9, v10

    const/4 v10, 0x1

    .line 661
    const-string v11, "#040A12"

    invoke-static {v11}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v11

    aput v11, v9, v10

    .line 657
    invoke-direct {v1, v8, v9}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 664
    const/high16 v8, 0x41a00000    # 20.0f

    mul-float/2addr v8, v2

    invoke-virtual {v1, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 665
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 666
    const/high16 v1, 0x41800000    # 16.0f

    mul-float/2addr v1, v2

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 669
    new-instance v8, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 670
    const/4 v1, 0x0

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 671
    const/16 v1, 0x10

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 674
    new-instance v9, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    invoke-direct {v9, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 675
    if-eqz p3, :cond_2e8

    const-string v1, "DOWNLOAD FINALIZADO"

    :goto_da
    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 677
    if-eqz p3, :cond_2ec

    const-string v1, "#00FFB3"

    :goto_e1
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    .line 676
    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 679
    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 681
    sget-object v1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    .line 682
    const/4 v10, 0x1

    .line 680
    invoke-virtual {v9, v1, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 686
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 687
    const/4 v10, 0x0

    .line 688
    const/4 v11, -0x2

    .line 689
    const/high16 v12, 0x3f800000    # 1.0f

    .line 686
    invoke-direct {v1, v10, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 684
    invoke-virtual {v8, v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 693
    invoke-direct {p0, v2}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->criarX(F)Landroid/widget/TextView;

    move-result-object v9

    .line 696
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 697
    const/high16 v10, 0x42280000    # 42.0f

    mul-float/2addr v10, v2

    float-to-int v10, v10

    .line 698
    const/high16 v11, 0x42280000    # 42.0f

    mul-float/2addr v11, v2

    float-to-int v11, v11

    .line 696
    invoke-direct {v1, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 694
    invoke-virtual {v8, v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 703
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 704
    const/4 v10, -0x1

    .line 705
    const/4 v11, -0x2

    .line 703
    invoke-direct {v1, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 707
    const/high16 v10, 0x41880000    # 17.0f

    mul-float/2addr v10, v2

    float-to-int v10, v10

    iput v10, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 708
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 709
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 712
    new-instance v8, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    invoke-direct {v8, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 713
    if-eqz p3, :cond_2f0

    const-string v1, "\u2713"

    :goto_131
    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 714
    const/high16 v1, 0x41f00000    # 30.0f

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 716
    if-eqz p3, :cond_2f4

    const-string v1, "#03120E"

    :goto_13d
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    .line 715
    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 718
    const/16 v1, 0x11

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 720
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 721
    const/4 v10, 0x1

    .line 719
    invoke-virtual {v8, v1, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 724
    new-instance v10, Landroid/graphics/drawable/GradientDrawable;

    .line 725
    sget-object v11, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    .line 726
    if-eqz p3, :cond_2f8

    .line 727
    const/4 v1, 0x2

    new-array v1, v1, [I

    const/4 v12, 0x0

    .line 728
    const-string v13, "#00FFB3"

    invoke-static {v13}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v13

    aput v13, v1, v12

    const/4 v12, 0x1

    .line 729
    const-string v13, "#00D8FF"

    invoke-static {v13}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v13

    aput v13, v1, v12

    .line 724
    :goto_16a
    invoke-direct {v10, v11, v1}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 736
    const/4 v1, 0x1

    invoke-virtual {v10, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 737
    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 739
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 740
    const/high16 v10, 0x428c0000    # 70.0f

    mul-float/2addr v10, v2

    float-to-int v10, v10

    .line 741
    const/high16 v11, 0x428c0000    # 70.0f

    mul-float/2addr v11, v2

    float-to-int v11, v11

    .line 739
    invoke-direct {v1, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 743
    const/high16 v10, 0x41700000    # 15.0f

    mul-float/2addr v10, v2

    float-to-int v10, v10

    iput v10, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 744
    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 745
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 748
    new-instance v8, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    invoke-direct {v8, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 749
    if-eqz p3, :cond_30f

    const-string v1, "DOWNLOAD CONCLU\u00cdDO"

    :goto_198
    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 750
    const/4 v1, -0x1

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 751
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 752
    const/16 v1, 0x11

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 754
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 755
    const/4 v10, 0x1

    .line 753
    invoke-virtual {v8, v1, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 757
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 760
    new-instance v1, Landroid/widget/TextView;

    iget-object v8, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    invoke-direct {v1, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 762
    if-eqz p3, :cond_313

    .line 763
    const-string p4, "O arquivo foi baixado com sucesso e substituiu a c\u00f3pia anterior."

    .line 761
    :cond_1bd
    :goto_1bd
    move-object/from16 v0, p4

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 768
    const-string v8, "#9DB1C4"

    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 769
    const/high16 v8, 0x41500000    # 13.0f

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 770
    const/16 v8, 0x11

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 771
    const/4 v8, 0x0

    const v10, 0x3f933333    # 1.15f

    invoke-virtual {v1, v8, v10}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 773
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    .line 774
    const/4 v10, -0x1

    .line 775
    const/4 v11, -0x2

    .line 773
    invoke-direct {v8, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 777
    const/high16 v10, 0x41000000    # 8.0f

    mul-float/2addr v10, v2

    float-to-int v10, v10

    iput v10, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 778
    const/high16 v10, 0x41600000    # 14.0f

    mul-float/2addr v10, v2

    float-to-int v10, v10

    iput v10, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 779
    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 780
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 783
    new-instance v1, Landroid/widget/TextView;

    iget-object v8, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    invoke-direct {v1, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 784
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 785
    const-string v8, "#DCEAF4"

    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 786
    const/high16 v8, 0x41400000    # 12.0f

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 787
    const/16 v8, 0x11

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 788
    const/4 v8, 0x0

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 789
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 791
    if-eqz p3, :cond_29a

    .line 793
    new-instance v1, Landroid/widget/TextView;

    iget-object v8, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    invoke-direct {v1, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 794
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v10, "DOWNLOAD CRIADO EM:\n"

    invoke-direct {v8, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, p2

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 795
    const-string v8, "#00FFB3"

    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 796
    const/high16 v8, 0x41300000    # 11.0f

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 797
    const/16 v8, 0x11

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 798
    const/4 v8, 0x0

    const v10, 0x3f8ccccd    # 1.1f

    invoke-virtual {v1, v8, v10}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 800
    const/high16 v8, 0x41200000    # 10.0f

    mul-float/2addr v8, v2

    float-to-int v8, v8

    .line 801
    const/high16 v10, 0x41200000    # 10.0f

    mul-float/2addr v10, v2

    float-to-int v10, v10

    .line 802
    const/high16 v11, 0x41200000    # 10.0f

    mul-float/2addr v11, v2

    float-to-int v11, v11

    .line 803
    const/high16 v12, 0x41200000    # 10.0f

    mul-float/2addr v12, v2

    float-to-int v12, v12

    .line 799
    invoke-virtual {v1, v8, v10, v11, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 806
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 807
    const-string v10, "#071C1C"

    invoke-static {v10}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v8, v10}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 808
    const/high16 v10, 0x41400000    # 12.0f

    mul-float/2addr v10, v2

    invoke-virtual {v8, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 810
    const/high16 v10, 0x3f800000    # 1.0f

    mul-float/2addr v10, v2

    float-to-int v10, v10

    .line 811
    const-string v11, "#246B61"

    invoke-static {v11}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v11

    .line 809
    invoke-virtual {v8, v10, v11}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 813
    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 815
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    .line 816
    const/4 v10, -0x1

    .line 817
    const/4 v11, -0x2

    .line 815
    invoke-direct {v8, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 819
    const/high16 v10, 0x41600000    # 14.0f

    mul-float/2addr v2, v10

    float-to-int v2, v2

    iput v2, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 820
    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 821
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 826
    :cond_29a
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 827
    const/4 v2, -0x1

    .line 828
    const/4 v8, -0x2

    .line 826
    invoke-direct {v1, v2, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 824
    invoke-virtual {v6, v7, v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 833
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 835
    const/4 v2, -0x2

    .line 836
    const/16 v7, 0x11

    .line 833
    invoke-direct {v1, v3, v2, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 838
    invoke-virtual {v5, v6, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 839
    invoke-virtual {v4, v5}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 841
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$4;

    invoke-direct {v1, p0, v4}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$4;-><init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Landroid/app/Dialog;)V

    invoke-virtual {v5, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 847
    const/4 v1, 0x1

    invoke-virtual {v6, v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->setClickable(Z)V

    .line 848
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$5;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$5;-><init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)V

    invoke-virtual {v6, v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 854
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$6;

    invoke-direct {v1, p0, v4}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$6;-><init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Landroid/app/Dialog;)V

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 861
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$7;

    invoke-direct {v1, p0, v6}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$7;-><init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;)V

    invoke-virtual {v4, v1}, Landroid/app/Dialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 867
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$8;

    invoke-direct {v1, p0, v6}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$8;-><init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;)V

    invoke-virtual {v4, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 874
    invoke-virtual {v4}, Landroid/app/Dialog;->show()V

    .line 875
    const v1, 0x3f570a3d    # 0.84f

    invoke-direct {p0, v4, v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->prepararJanelaCentral(Landroid/app/Dialog;F)V

    .line 876
    return-void

    .line 675
    :cond_2e8
    const-string v1, "FALHA NO DOWNLOAD"

    goto/16 :goto_da

    .line 677
    :cond_2ec
    const-string v1, "#FF5C7A"

    goto/16 :goto_e1

    .line 713
    :cond_2f0
    const-string v1, "!"

    goto/16 :goto_131

    .line 716
    :cond_2f4
    const-string v1, "#FFFFFF"

    goto/16 :goto_13d

    .line 731
    :cond_2f8
    const/4 v1, 0x2

    new-array v1, v1, [I

    const/4 v12, 0x0

    .line 732
    const-string v13, "#FF5C7A"

    invoke-static {v13}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v13

    aput v13, v1, v12

    const/4 v12, 0x1

    .line 733
    const-string v13, "#A83352"

    invoke-static {v13}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v13

    aput v13, v1, v12

    goto/16 :goto_16a

    .line 749
    :cond_30f
    const-string v1, "DOWNLOAD N\u00c3O CONCLU\u00cdDO"

    goto/16 :goto_198

    .line 764
    :cond_313
    if-eqz p4, :cond_321

    invoke-virtual/range {p4 .. p4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    const-string v10, ""

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1bd

    .line 765
    :cond_321
    const-string p4, "N\u00e3o foi poss\u00edvel concluir o download."

    goto/16 :goto_1bd
.end method

.method private nomeEhCopia(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 8

    .prologue
    const/4 v1, 0x0

    .line 434
    if-eqz p1, :cond_5

    if-nez p2, :cond_7

    :cond_5
    move v0, v1

    .line 444
    :goto_6
    return v0

    .line 435
    :cond_7
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    move v0, v1

    goto :goto_6

    .line 437
    :cond_f
    const/16 v0, 0x2e

    invoke-virtual {p2, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    .line 438
    if-lez v3, :cond_66

    invoke-virtual {p2, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    move-object v2, v0

    .line 439
    :goto_1c
    if-lez v3, :cond_68

    invoke-virtual {p2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 441
    :goto_22
    invoke-static {v2}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 442
    invoke-static {v0}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 444
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "\\s*\\(\\d+\\)"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_6b

    .line 445
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "[-_]\\d+"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_6b

    move v0, v1

    .line 444
    goto :goto_6

    :cond_66
    move-object v2, p2

    .line 438
    goto :goto_1c

    .line 439
    :cond_68
    const-string v0, ""

    goto :goto_22

    .line 444
    :cond_6b
    const/4 v0, 0x1

    goto :goto_6
.end method

.method private nomeGenerico(Ljava/lang/String;)Z
    .registers 5

    .prologue
    const/4 v0, 0x1

    .line 292
    if-nez p1, :cond_4

    .line 294
    :cond_3
    :goto_3
    return v0

    .line 293
    :cond_4
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 294
    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 295
    const-string v2, "download"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 296
    const-string v2, "download.bin"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 297
    const-string v2, "file"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 298
    const-string v2, "file.bin"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 299
    const-string v2, "arquivo"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 300
    const-string v2, "arquivo.bin"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 301
    const-string v2, "index.html"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 294
    const/4 v0, 0x0

    goto :goto_3
.end method

.method private nomePorContentDisposition(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .prologue
    .line 257
    if-eqz p1, :cond_e

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 258
    :cond_e
    const-string v0, ""

    .line 288
    :goto_10
    return-object v0

    .line 262
    :cond_11
    :try_start_11
    const-string v0, "(?i)filename\\*\\s*=\\s*UTF-8\'\'([^;]+)"

    .line 261
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 263
    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 264
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_36

    .line 265
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_29} :catch_35

    move-result-object v0

    .line 267
    :try_start_2a
    const-string v1, "UTF-8"

    invoke-static {v0, v1}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_2f} :catch_6f

    move-result-object v0

    .line 270
    :goto_30
    :try_start_30
    invoke-direct {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->limparNomeArquivo(Ljava/lang/String;)Ljava/lang/String;
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_33} :catch_35

    move-result-object v0

    goto :goto_10

    :catch_35
    move-exception v0

    .line 276
    :cond_36
    :try_start_36
    const-string v0, "(?i)filename\\s*=\\s*\"([^\"]+)\""

    .line 275
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 277
    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 278
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_51

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->limparNomeArquivo(Ljava/lang/String;)Ljava/lang/String;
    :try_end_4e
    .catch Ljava/lang/Exception; {:try_start_36 .. :try_end_4e} :catch_50

    move-result-object v0

    goto :goto_10

    :catch_50
    move-exception v0

    .line 283
    :cond_51
    :try_start_51
    const-string v0, "(?i)filename\\s*=\\s*([^;]+)"

    .line 282
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 284
    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 285
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_6c

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->limparNomeArquivo(Ljava/lang/String;)Ljava/lang/String;
    :try_end_69
    .catch Ljava/lang/Exception; {:try_start_51 .. :try_end_69} :catch_6b

    move-result-object v0

    goto :goto_10

    :catch_6b
    move-exception v0

    .line 288
    :cond_6c
    const-string v0, ""

    goto :goto_10

    :catch_6f
    move-exception v1

    goto :goto_30
.end method

.method private prepararDestinoLegado(Ljava/lang/String;)Ljava/io/File;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 960
    new-instance v1, Ljava/io/File;

    .line 962
    sget-object v0, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    .line 961
    invoke-static {v0}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 964
    const-string v2, "JatoDesban"

    .line 960
    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 966
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_21

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-nez v0, :cond_21

    .line 967
    new-instance v0, Ljava/io/IOException;

    const-string v1, "N\u00e3o foi poss\u00edvel criar a pasta JatoDesban."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 970
    :cond_21
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    .line 971
    if-eqz v2, :cond_2b

    .line 972
    array-length v3, v2

    const/4 v0, 0x0

    :goto_29
    if-lt v0, v3, :cond_31

    .line 979
    :cond_2b
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0

    .line 972
    :cond_31
    aget-object v4, v2, v0

    .line 973
    if-eqz v4, :cond_42

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5, p1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->nomeEhCopia(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_42

    .line 974
    :try_start_3f
    invoke-virtual {v4}, Ljava/io/File;->delete()Z
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_3f .. :try_end_42} :catch_45

    .line 972
    :cond_42
    :goto_42
    add-int/lit8 v0, v0, 0x1

    goto :goto_29

    :catch_45
    move-exception v4

    goto :goto_42
.end method

.method private prepararDestinoMediaStore(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v12, 0x1

    const/4 v6, 0x0

    .line 882
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 883
    sget-object v1, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    .line 884
    new-instance v2, Ljava/lang/StringBuilder;

    sget-object v3, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "/JatoDesban/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 886
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 892
    const/4 v2, 0x3

    :try_start_25
    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    .line 893
    const-string v4, "_id"

    aput-object v4, v2, v3

    const/4 v3, 0x1

    .line 894
    const-string v4, "_display_name"

    aput-object v4, v2, v3

    const/4 v3, 0x2

    .line 895
    const-string v4, "relative_path"

    aput-object v4, v2, v3

    .line 897
    const-string v3, "relative_path=?"

    .line 898
    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v7, v4, v5

    .line 899
    const/4 v5, 0x0

    .line 890
    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    :try_end_42
    .catchall {:try_start_25 .. :try_end_42} :catchall_ea

    move-result-object v2

    .line 902
    if-eqz v2, :cond_ed

    .line 904
    :try_start_45
    const-string v3, "_id"

    .line 903
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    .line 907
    const-string v3, "_display_name"

    .line 906
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    move-object v3, v6

    .line 910
    :cond_52
    :goto_52
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z
    :try_end_55
    .catchall {:try_start_45 .. :try_end_55} :catchall_98

    move-result v6

    if-nez v6, :cond_7e

    .line 930
    :goto_58
    if-eqz v2, :cond_5d

    .line 931
    :try_start_5a
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_5d
    .catch Ljava/lang/Exception; {:try_start_5a .. :try_end_5d} :catch_e5

    .line 935
    :cond_5d
    :goto_5d
    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_61
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_aa

    .line 939
    if-eqz v3, :cond_b8

    .line 940
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 941
    const-string v2, "is_pending"

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 942
    const/4 v2, 0x0

    const/4 v4, 0x0

    :try_start_79
    invoke-virtual {v0, v3, v1, v2, v4}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_7c
    .catch Ljava/lang/Exception; {:try_start_79 .. :try_end_7c} :catch_e8

    :goto_7c
    move-object v0, v3

    .line 956
    :cond_7d
    return-object v0

    .line 911
    :cond_7e
    :try_start_7e
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v10

    .line 912
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    .line 913
    invoke-static {v1, v10, v11}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v6

    .line 918
    invoke-virtual {p1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_a0

    .line 919
    if-nez v3, :cond_94

    move-object v3, v6

    .line 921
    goto :goto_52

    .line 922
    :cond_94
    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_97
    .catchall {:try_start_7e .. :try_end_97} :catchall_98

    goto :goto_52

    .line 929
    :catchall_98
    move-exception v0

    move-object v1, v2

    .line 930
    :goto_9a
    if-eqz v1, :cond_9f

    .line 931
    :try_start_9c
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_9f
    .catch Ljava/lang/Exception; {:try_start_9c .. :try_end_9f} :catch_e3

    .line 933
    :cond_9f
    :goto_9f
    throw v0

    .line 924
    :cond_a0
    :try_start_a0
    invoke-direct {p0, v9, p1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->nomeEhCopia(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_52

    .line 925
    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_a9
    .catchall {:try_start_a0 .. :try_end_a9} :catchall_98

    goto :goto_52

    .line 935
    :cond_aa
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/Uri;

    .line 936
    const/4 v5, 0x0

    const/4 v6, 0x0

    :try_start_b2
    invoke-virtual {v0, v2, v5, v6}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_b5
    .catch Ljava/lang/Exception; {:try_start_b2 .. :try_end_b5} :catch_b6

    goto :goto_61

    :catch_b6
    move-exception v2

    goto :goto_61

    .line 946
    :cond_b8
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 947
    const-string v3, "_display_name"

    invoke-virtual {v2, v3, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 948
    const-string v3, "mime_type"

    invoke-virtual {v2, v3, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 949
    const-string v3, "relative_path"

    invoke-virtual {v2, v3, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 950
    const-string v3, "is_pending"

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 952
    invoke-virtual {v0, v1, v2}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v0

    .line 953
    if-nez v0, :cond_7d

    .line 954
    new-instance v0, Ljava/io/IOException;

    const-string v1, "N\u00e3o foi poss\u00edvel criar o arquivo em Download/JatoDesban."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_e3
    move-exception v1

    goto :goto_9f

    :catch_e5
    move-exception v2

    goto/16 :goto_5d

    :catch_e8
    move-exception v0

    goto :goto_7c

    .line 929
    :catchall_ea
    move-exception v0

    move-object v1, v6

    goto :goto_9a

    :cond_ed
    move-object v3, v6

    goto/16 :goto_58
.end method

.method private prepararJanelaCentral(Landroid/app/Dialog;F)V
    .registers 8

    .prologue
    const/16 v4, 0x11

    const/4 v3, -0x1

    .line 573
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 574
    if-nez v0, :cond_a

    .line 588
    :goto_9
    return-void

    .line 577
    :cond_a
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    .line 576
    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 579
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 580
    invoke-virtual {v0, v4}, Landroid/view/Window;->setGravity(I)V

    .line 582
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 583
    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 584
    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 585
    iput v4, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 586
    iput p2, v1, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    .line 587
    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    goto :goto_9
.end method

.method private restaurarBarras()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 164
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->val$playerEmTelaCheia:[Z

    aput-boolean v2, v0, v2

    .line 166
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 167
    const/16 v1, 0x400

    .line 166
    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 170
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 171
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->val$interfaceOriginal:[I

    aget v1, v1, v2

    .line 170
    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 173
    return-void
.end method

.method private ultimoSegmentoUtil(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .prologue
    .line 305
    if-eqz p1, :cond_e

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    :cond_e
    const-string v0, ""

    .line 314
    :cond_10
    :goto_10
    return-object v0

    .line 307
    :cond_11
    :try_start_11
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 308
    invoke-virtual {v0}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->limparNomeArquivo(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 309
    if-eqz v0, :cond_37

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_37

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_37

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_34} :catch_3a

    move-result v1

    if-eqz v1, :cond_10

    .line 314
    :cond_37
    :goto_37
    const-string v0, ""

    goto :goto_10

    :catch_3a
    move-exception v0

    goto :goto_37
.end method


# virtual methods
.method public abrirLink(Ljava/lang/String;)V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 204
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$3;

    invoke-direct {v1, p0, p1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$3;-><init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 224
    return-void
.end method

.method public baixarArquivo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 988
    if-nez p1, :cond_27

    const-string v0, ""

    .line 991
    :goto_4
    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1c

    .line 992
    const-string v1, "http://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2c

    const-string v1, "https://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2c

    .line 994
    :cond_1c
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$9;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$9;-><init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)V

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1552
    :goto_26
    return-void

    .line 988
    :cond_27
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    .line 1011
    :cond_2c
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    new-instance v2, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;

    invoke-direct {v2, p0, v0, p3}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;-><init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_26
.end method

.method public entrarPlayer()V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 1557
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$11;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->val$playerEmTelaCheia:[Z

    invoke-direct {v1, p0, v2}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$11;-><init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;[Z)V

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1576
    return-void
.end method

.method public fechar()V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 177
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$1;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->val$web:Landroid/webkit/WebView;

    invoke-direct {v1, p0, v2}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Landroid/webkit/WebView;)V

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 185
    return-void
.end method

.method public recarregar()V
    .registers 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 189
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$2;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->val$web:Landroid/webkit/WebView;

    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->val$carregarTutorial:[Ljava/lang/Runnable;

    invoke-direct {v1, p0, v2, v3}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$2;-><init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Landroid/webkit/WebView;[Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 200
    return-void
.end method

.method public sairPlayer()V
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 1580
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$12;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$12;-><init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)V

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1586
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.TutorialActivity.AnonymousClass3.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.TutorialActivity$3$1)
.class Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$1;
.super Ljava/lang/Object;
.source "TutorialActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->fechar()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

.field private final synthetic val$web:Landroid/webkit/WebView;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Landroid/webkit/WebView;)V
    .registers 3

    .prologue
    .line 177
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$1;->val$web:Landroid/webkit/WebView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 180
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)V

    .line 181
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$1;->val$web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->onPause()V

    .line 182
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$18(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->finish()V

    .line 183
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.TutorialActivity.AnonymousClass3.AnonymousClass10 (com.jatodoshackers.returnsffh4v151.TutorialActivity$3$10)
.class Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;
.super Ljava/lang/Object;
.source "TutorialActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->baixarArquivo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

.field private final synthetic val$nomeOnline:Ljava/lang/String;

.field private final synthetic val$urlDownload:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 1011
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->val$urlDownload:Ljava/lang/String;

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->val$nomeOnline:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;
    .registers 2

    .prologue
    .line 1011
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    return-object v0
.end method


# virtual methods
.method public run()V
    .registers 19

    .prologue
    .line 1015
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$1(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Z

    move-result v1

    if-eqz v1, :cond_52

    .line 1016
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$2(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Landroid/app/Dialog;

    move-result-object v1

    if-eqz v1, :cond_3f

    .line 1018
    :try_start_14
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$2(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Landroid/app/Dialog;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Dialog;->isShowing()Z

    move-result v1

    if-nez v1, :cond_3f

    .line 1019
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$2(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Landroid/app/Dialog;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 1020
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-static {v2}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$2(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Landroid/app/Dialog;

    move-result-object v2

    const v3, 0x3f570a3d    # 0.84f

    invoke-static {v1, v2, v3}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$3(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Landroid/app/Dialog;F)V
    :try_end_3f
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_3f} :catch_45e

    .line 1026
    :cond_3f
    :goto_3f
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$18(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v1

    .line 1027
    const-string v2, "Este arquivo j\u00e1 est\u00e1 sendo baixado."

    .line 1028
    const/4 v3, 0x0

    .line 1025
    invoke-static {v1, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    .line 1029
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 1550
    :goto_51
    return-void

    .line 1033
    :cond_52
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$4(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Z)V

    .line 1034
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$5(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-static {v1, v2}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$6(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;I)V

    .line 1035
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$5(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)I

    move-result v3

    .line 1037
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$18(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v1

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 1038
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-static {v2}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$18(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 1040
    const/high16 v4, 0x42100000    # 36.0f

    mul-float/2addr v4, v1

    float-to-int v4, v4

    sub-int/2addr v2, v4

    .line 1041
    const/high16 v4, 0x43b90000    # 370.0f

    mul-float/2addr v4, v1

    float-to-int v4, v4

    .line 1039
    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 1045
    new-instance v7, Landroid/app/Dialog;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-static {v4}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$18(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v4

    invoke-direct {v7, v4}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 1046
    const/4 v4, 0x1

    invoke-virtual {v7, v4}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 1047
    const/4 v4, 0x1

    invoke-virtual {v7, v4}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 1048
    const/4 v4, 0x1

    invoke-virtual {v7, v4}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 1049
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-static {v4, v7}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$7(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Landroid/app/Dialog;)V

    .line 1052
    new-instance v4, Landroid/widget/FrameLayout;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-static {v5}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$18(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1053
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 1055
    const/high16 v5, 0x41900000    # 18.0f

    mul-float/2addr v5, v1

    float-to-int v5, v5

    .line 1056
    const/high16 v6, 0x41900000    # 18.0f

    mul-float/2addr v6, v1

    float-to-int v6, v6

    .line 1057
    const/high16 v8, 0x41900000    # 18.0f

    mul-float/2addr v8, v1

    float-to-int v8, v8

    .line 1058
    const/high16 v9, 0x41900000    # 18.0f

    mul-float/2addr v9, v1

    float-to-int v9, v9

    .line 1054
    invoke-virtual {v4, v5, v6, v8, v9}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 1062
    new-instance v5, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-static {v8}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$18(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v8

    const/high16 v9, 0x41b00000    # 22.0f

    invoke-direct {v5, v6, v8, v9}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;-><init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Landroid/content/Context;F)V

    .line 1064
    const/high16 v6, 0x40400000    # 3.0f

    mul-float/2addr v6, v1

    float-to-int v6, v6

    .line 1065
    const/high16 v8, 0x40400000    # 3.0f

    mul-float/2addr v8, v1

    float-to-int v8, v8

    .line 1066
    const/high16 v9, 0x40400000    # 3.0f

    mul-float/2addr v9, v1

    float-to-int v9, v9

    .line 1067
    const/high16 v10, 0x40400000    # 3.0f

    mul-float/2addr v10, v1

    float-to-int v10, v10

    .line 1063
    invoke-virtual {v5, v6, v8, v9, v10}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->setPadding(IIII)V

    .line 1071
    new-instance v6, Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-static {v8}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$18(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v8

    invoke-direct {v6, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1072
    const/4 v8, 0x1

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1073
    const/4 v8, 0x1

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1075
    const/high16 v8, 0x41a80000    # 21.0f

    mul-float/2addr v8, v1

    float-to-int v8, v8

    .line 1076
    const/high16 v9, 0x41880000    # 17.0f

    mul-float/2addr v9, v1

    float-to-int v9, v9

    .line 1077
    const/high16 v10, 0x41a80000    # 21.0f

    mul-float/2addr v10, v1

    float-to-int v10, v10

    .line 1078
    const/high16 v11, 0x41b00000    # 22.0f

    mul-float/2addr v11, v1

    float-to-int v11, v11

    .line 1074
    invoke-virtual {v6, v8, v9, v10, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1082
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    .line 1083
    sget-object v9, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    .line 1084
    const/4 v10, 0x2

    new-array v10, v10, [I

    const/4 v11, 0x0

    .line 1085
    const-string v12, "#091725"

    invoke-static {v12}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v12

    aput v12, v10, v11

    const/4 v11, 0x1

    .line 1086
    const-string v12, "#040A12"

    invoke-static {v12}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v12

    aput v12, v10, v11

    .line 1082
    invoke-direct {v8, v9, v10}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 1089
    const/high16 v9, 0x41a00000    # 20.0f

    mul-float/2addr v9, v1

    invoke-virtual {v8, v9}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1090
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1091
    const/high16 v8, 0x41800000    # 16.0f

    mul-float/2addr v8, v1

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 1094
    new-instance v8, Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-static {v9}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$18(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v9

    invoke-direct {v8, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1095
    const/4 v9, 0x0

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1096
    const/16 v9, 0x10

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1099
    new-instance v9, Landroid/widget/TextView;

    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-static {v10}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$18(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v10

    invoke-direct {v9, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1100
    const-string v10, "DOWNLOAD DIRETO"

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1101
    const-string v10, "#00FFB3"

    invoke-static {v10}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1102
    const/high16 v10, 0x41200000    # 10.0f

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1104
    sget-object v10, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    .line 1105
    const/4 v11, 0x1

    .line 1103
    invoke-virtual {v9, v10, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 1109
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    .line 1110
    const/4 v11, 0x0

    .line 1111
    const/4 v12, -0x2

    .line 1112
    const/high16 v13, 0x3f800000    # 1.0f

    .line 1109
    invoke-direct {v10, v11, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1107
    invoke-virtual {v8, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1116
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-static {v9, v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$8(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;F)Landroid/widget/TextView;

    move-result-object v14

    .line 1119
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    .line 1120
    const/high16 v10, 0x42280000    # 42.0f

    mul-float/2addr v10, v1

    float-to-int v10, v10

    .line 1121
    const/high16 v11, 0x42280000    # 42.0f

    mul-float/2addr v11, v1

    float-to-int v11, v11

    .line 1119
    invoke-direct {v9, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1117
    invoke-virtual {v8, v14, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1126
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    .line 1127
    const/4 v10, -0x1

    .line 1128
    const/4 v11, -0x2

    .line 1126
    invoke-direct {v9, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1130
    const/high16 v10, 0x41600000    # 14.0f

    mul-float/2addr v10, v1

    float-to-int v10, v10

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1131
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1132
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1135
    new-instance v8, Landroid/widget/TextView;

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-static {v9}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$18(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v9

    invoke-direct {v8, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1136
    const-string v9, "\u2193"

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1137
    const/high16 v9, 0x42000000    # 32.0f

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1138
    const-string v9, "#03120E"

    invoke-static {v9}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1139
    const/16 v9, 0x11

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 1141
    sget-object v9, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 1142
    const/4 v10, 0x1

    .line 1140
    invoke-virtual {v8, v9, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 1145
    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    .line 1146
    sget-object v10, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    .line 1147
    const/4 v11, 0x2

    new-array v11, v11, [I

    const/4 v12, 0x0

    .line 1148
    const-string v13, "#00FFB3"

    invoke-static {v13}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v13

    aput v13, v11, v12

    const/4 v12, 0x1

    .line 1149
    const-string v13, "#00D8FF"

    invoke-static {v13}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v13

    aput v13, v11, v12

    .line 1145
    invoke-direct {v9, v10, v11}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 1152
    const/4 v10, 0x1

    invoke-virtual {v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 1153
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1155
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    .line 1156
    const/high16 v10, 0x42880000    # 68.0f

    mul-float/2addr v10, v1

    float-to-int v10, v10

    .line 1157
    const/high16 v11, 0x42880000    # 68.0f

    mul-float/2addr v11, v1

    float-to-int v11, v11

    .line 1155
    invoke-direct {v9, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1159
    const/high16 v10, 0x41600000    # 14.0f

    mul-float/2addr v10, v1

    float-to-int v10, v10

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1160
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1161
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1164
    new-instance v13, Landroid/widget/TextView;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-static {v8}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$18(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v8

    invoke-direct {v13, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1165
    const-string v8, "PREPARANDO DOWNLOAD"

    invoke-virtual {v13, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1166
    const/4 v8, -0x1

    invoke-virtual {v13, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1167
    const/high16 v8, 0x41a00000    # 20.0f

    invoke-virtual {v13, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1168
    const/16 v8, 0x11

    invoke-virtual {v13, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 1170
    sget-object v8, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 1171
    const/4 v9, 0x1

    .line 1169
    invoke-virtual {v13, v8, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 1173
    invoke-virtual {v6, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1176
    new-instance v11, Landroid/widget/TextView;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-static {v8}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$18(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v8

    invoke-direct {v11, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1177
    const-string v8, "Detectando nome original do arquivo..."

    invoke-virtual {v11, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1178
    const-string v8, "#DCEAF4"

    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v11, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1179
    const/high16 v8, 0x41400000    # 12.0f

    invoke-virtual {v11, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1180
    const/16 v8, 0x11

    invoke-virtual {v11, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 1181
    const/4 v8, 0x0

    invoke-virtual {v11, v8}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1183
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    .line 1184
    const/4 v9, -0x1

    .line 1185
    const/4 v10, -0x2

    .line 1183
    invoke-direct {v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1187
    const/high16 v9, 0x40e00000    # 7.0f

    mul-float/2addr v9, v1

    float-to-int v9, v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1188
    const/high16 v9, 0x41600000    # 14.0f

    mul-float/2addr v9, v1

    float-to-int v9, v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1189
    invoke-virtual {v11, v8}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1190
    invoke-virtual {v6, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1193
    new-instance v12, Landroid/widget/TextView;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-static {v8}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$18(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v8

    invoke-direct {v12, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1194
    const-string v8, "Destino:\n/Download/JatoDesban/"

    invoke-virtual {v12, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1195
    const-string v8, "#7FD9EE"

    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v12, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1196
    const/high16 v8, 0x41300000    # 11.0f

    invoke-virtual {v12, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1197
    const/16 v8, 0x11

    invoke-virtual {v12, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 1199
    const/high16 v8, 0x41200000    # 10.0f

    mul-float/2addr v8, v1

    float-to-int v8, v8

    .line 1200
    const/high16 v9, 0x41100000    # 9.0f

    mul-float/2addr v9, v1

    float-to-int v9, v9

    .line 1201
    const/high16 v10, 0x41200000    # 10.0f

    mul-float/2addr v10, v1

    float-to-int v10, v10

    .line 1202
    const/high16 v15, 0x41100000    # 9.0f

    mul-float/2addr v15, v1

    float-to-int v15, v15

    .line 1198
    invoke-virtual {v12, v8, v9, v10, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1205
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1206
    const-string v9, "#071622"

    invoke-static {v9}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v8, v9}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1207
    const/high16 v9, 0x41400000    # 12.0f

    mul-float/2addr v9, v1

    invoke-virtual {v8, v9}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1209
    const/high16 v9, 0x3f800000    # 1.0f

    mul-float/2addr v9, v1

    float-to-int v9, v9

    .line 1210
    const-string v10, "#163D50"

    invoke-static {v10}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v10

    .line 1208
    invoke-virtual {v8, v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1212
    invoke-virtual {v12, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1214
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    .line 1215
    const/4 v9, -0x1

    .line 1216
    const/4 v10, -0x2

    .line 1214
    invoke-direct {v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1218
    const/high16 v9, 0x41800000    # 16.0f

    mul-float/2addr v9, v1

    float-to-int v9, v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1219
    invoke-virtual {v12, v8}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1220
    invoke-virtual {v6, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1223
    new-instance v8, Landroid/widget/ProgressBar;

    .line 1224
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-static {v9}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$18(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v9

    .line 1225
    const/4 v10, 0x0

    .line 1226
    const v15, 0x1010078

    .line 1223
    invoke-direct {v8, v9, v10, v15}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 1228
    const/16 v9, 0x3e8

    invoke-virtual {v8, v9}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 1229
    const/4 v9, 0x0

    invoke-virtual {v8, v9}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 1230
    const/4 v9, 0x1

    invoke-virtual {v8, v9}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 1232
    :try_start_32f
    invoke-virtual {v8}, Landroid/widget/ProgressBar;->getIndeterminateDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v9

    .line 1233
    const-string v10, "#00FFB3"

    invoke-static {v10}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v10

    .line 1234
    sget-object v15, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    .line 1232
    invoke-virtual {v9, v10, v15}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 1236
    invoke-virtual {v8}, Landroid/widget/ProgressBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v9

    .line 1237
    const-string v10, "#00FFB3"

    invoke-static {v10}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v10

    .line 1238
    sget-object v15, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    .line 1236
    invoke-virtual {v9, v10, v15}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V
    :try_end_34d
    .catch Ljava/lang/Exception; {:try_start_32f .. :try_end_34d} :catch_45b

    .line 1243
    :goto_34d
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    .line 1244
    const/4 v10, -0x1

    .line 1245
    const/high16 v15, 0x41000000    # 8.0f

    mul-float/2addr v15, v1

    float-to-int v15, v15

    .line 1243
    invoke-direct {v9, v10, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1247
    const/high16 v10, 0x41200000    # 10.0f

    mul-float/2addr v10, v1

    float-to-int v10, v10

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1248
    invoke-virtual {v8, v9}, Landroid/widget/ProgressBar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1249
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1252
    new-instance v9, Landroid/widget/TextView;

    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-static {v10}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$18(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v10

    invoke-direct {v9, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1253
    const-string v10, "..."

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1254
    const-string v10, "#00FFB3"

    invoke-static {v10}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1255
    const/high16 v10, 0x41b00000    # 22.0f

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1256
    const/16 v10, 0x11

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 1258
    sget-object v10, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    .line 1259
    const/4 v15, 0x1

    .line 1257
    invoke-virtual {v9, v10, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 1261
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1264
    new-instance v10, Landroid/widget/TextView;

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-static {v15}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$18(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v15

    invoke-direct {v10, v15}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1265
    const-string v15, "Lendo informa\u00e7\u00f5es do arquivo no servidor..."

    invoke-virtual {v10, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1266
    const-string v15, "#8FA5BA"

    invoke-static {v15}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v15

    invoke-virtual {v10, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1267
    const/high16 v15, 0x41300000    # 11.0f

    invoke-virtual {v10, v15}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1268
    const/16 v15, 0x11

    invoke-virtual {v10, v15}, Landroid/widget/TextView;->setGravity(I)V

    .line 1270
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    .line 1271
    const/16 v16, -0x1

    .line 1272
    const/16 v17, -0x2

    .line 1270
    invoke-direct/range {v15 .. v17}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1274
    const/high16 v16, 0x40800000    # 4.0f

    mul-float v1, v1, v16

    float-to-int v1, v1

    iput v1, v15, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1275
    invoke-virtual {v10, v15}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1276
    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1280
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 1281
    const/4 v15, -0x1

    .line 1282
    const/16 v16, -0x2

    .line 1280
    move/from16 v0, v16

    invoke-direct {v1, v15, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 1278
    invoke-virtual {v5, v6, v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1287
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 1289
    const/4 v6, -0x2

    .line 1290
    const/16 v15, 0x11

    .line 1287
    invoke-direct {v1, v2, v6, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1285
    invoke-virtual {v4, v5, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1293
    invoke-virtual {v7, v4}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 1295
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$1;

    move-object/from16 v0, p0

    invoke-direct {v1, v0, v7}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;Landroid/app/Dialog;)V

    invoke-virtual {v4, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1301
    const/4 v1, 0x1

    invoke-virtual {v5, v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->setClickable(Z)V

    .line 1302
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$2;

    move-object/from16 v0, p0

    invoke-direct {v1, v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$2;-><init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;)V

    invoke-virtual {v5, v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1307
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$3;

    move-object/from16 v0, p0

    invoke-direct {v1, v0, v7}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$3;-><init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;Landroid/app/Dialog;)V

    invoke-virtual {v14, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1315
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$4;

    move-object/from16 v0, p0

    invoke-direct {v1, v0, v5}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$4;-><init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;)V

    .line 1314
    invoke-virtual {v7, v1}, Landroid/app/Dialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 1323
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$5;

    move-object/from16 v0, p0

    invoke-direct {v1, v0, v5}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$5;-><init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;)V

    .line 1322
    invoke-virtual {v7, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 1331
    invoke-virtual {v7}, Landroid/app/Dialog;->show()V

    .line 1332
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    const v2, 0x3f570a3d    # 0.84f

    invoke-static {v1, v7, v2}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$3(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Landroid/app/Dialog;F)V

    .line 1335
    new-instance v6, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v6, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 1337
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    new-instance v15, Ljava/lang/Thread;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->val$urlDownload:Ljava/lang/String;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->val$nomeOnline:Ljava/lang/String;

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v13}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;-><init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;ILjava/lang/String;Ljava/lang/String;Landroid/os/Handler;Landroid/app/Dialog;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-direct {v15, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-static {v14, v15}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$15(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Ljava/lang/Thread;)V

    .line 1549
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$17(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    goto/16 :goto_51

    :catch_45b
    move-exception v9

    goto/16 :goto_34d

    :catch_45e
    move-exception v1

    goto/16 :goto_3f
.end method

###### Class com.jatodoshackers.returnsffh4v151.TutorialActivity.AnonymousClass3.AnonymousClass10.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.TutorialActivity$3$10$1)
.class Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$1;
.super Ljava/lang/Object;
.source "TutorialActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;

.field private final synthetic val$dialogDownload:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;Landroid/app/Dialog;)V
    .registers 3

    .prologue
    .line 1295
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$1;->val$dialogDownload:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 1298
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$1;->val$dialogDownload:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 1299
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.TutorialActivity.AnonymousClass3.AnonymousClass10.AnonymousClass2 (com.jatodoshackers.returnsffh4v151.TutorialActivity$3$10$2)
.class Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$2;
.super Ljava/lang/Object;
.source "TutorialActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;)V
    .registers 2

    .prologue
    .line 1302
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$2;->this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .prologue
    .line 1305
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.TutorialActivity.AnonymousClass3.AnonymousClass10.ViewOnClickListenerC02883 (com.jatodoshackers.returnsffh4v151.TutorialActivity$3$10$3)
.class Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$3;
.super Ljava/lang/Object;
.source "TutorialActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;

.field private final synthetic val$dialogDownload:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;Landroid/app/Dialog;)V
    .registers 3

    .prologue
    .line 1307
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$3;->this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$3;->val$dialogDownload:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 1311
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$3;->val$dialogDownload:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 1312
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.TutorialActivity.AnonymousClass3.AnonymousClass10.AnonymousClass4 (com.jatodoshackers.returnsffh4v151.TutorialActivity$3$10$4)
.class Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$4;
.super Ljava/lang/Object;
.source "TutorialActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;

.field private final synthetic val$moldura:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;)V
    .registers 3

    .prologue
    .line 1315
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$4;->this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$4;->val$moldura:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onShow(Landroid/content/DialogInterface;)V
    .registers 3

    .prologue
    .line 1318
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$4;->val$moldura:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->iniciar()V

    .line 1319
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.TutorialActivity.AnonymousClass3.AnonymousClass10.AnonymousClass5 (com.jatodoshackers.returnsffh4v151.TutorialActivity$3$10$5)
.class Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$5;
.super Ljava/lang/Object;
.source "TutorialActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;

.field private final synthetic val$moldura:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;)V
    .registers 3

    .prologue
    .line 1323
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$5;->this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$5;->val$moldura:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .registers 3

    .prologue
    .line 1326
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$5;->val$moldura:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->parar()V

    .line 1327
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.TutorialActivity.AnonymousClass3.AnonymousClass10.AnonymousClass6 (com.jatodoshackers.returnsffh4v151.TutorialActivity$3$10$6)
.class Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;
.super Ljava/lang/Object;
.source "TutorialActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;

.field private final synthetic val$destinoView:Landroid/widget/TextView;

.field private final synthetic val$dialogDownload:Landroid/app/Dialog;

.field private final synthetic val$nomeOnline:Ljava/lang/String;

.field private final synthetic val$nomeView:Landroid/widget/TextView;

.field private final synthetic val$percentual:Landroid/widget/TextView;

.field private final synthetic val$progresso:Landroid/widget/ProgressBar;

.field private final synthetic val$sessaoAtual:I

.field private final synthetic val$status:Landroid/widget/TextView;

.field private final synthetic val$titulo:Landroid/widget/TextView;

.field private final synthetic val$ui:Landroid/os/Handler;

.field private final synthetic val$urlDownload:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;ILjava/lang/String;Ljava/lang/String;Landroid/os/Handler;Landroid/app/Dialog;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .registers 13

    .prologue
    .line 1337
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;

    iput p2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->val$sessaoAtual:I

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->val$urlDownload:Ljava/lang/String;

    iput-object p4, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->val$nomeOnline:Ljava/lang/String;

    iput-object p5, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->val$ui:Landroid/os/Handler;

    iput-object p6, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->val$dialogDownload:Landroid/app/Dialog;

    iput-object p7, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->val$progresso:Landroid/widget/ProgressBar;

    iput-object p8, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->val$percentual:Landroid/widget/TextView;

    iput-object p9, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->val$status:Landroid/widget/TextView;

    iput-object p10, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->val$nomeView:Landroid/widget/TextView;

    iput-object p11, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->val$destinoView:Landroid/widget/TextView;

    iput-object p12, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->val$titulo:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;
    .registers 2

    .prologue
    .line 1337
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;

    return-object v0
.end method


# virtual methods
.method public run()V
    .registers 26

    .prologue
    .line 1340
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;

    invoke-static {v2}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    move-result-object v2

    invoke-static {v2}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$9(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Ljava/lang/Object;

    move-result-object v24

    monitor-enter v24

    .line 1341
    const/16 v16, 0x0

    .line 1342
    const/4 v15, 0x0

    .line 1344
    const/4 v14, 0x0

    .line 1345
    const/4 v11, 0x0

    .line 1346
    const/4 v10, 0x0

    .line 1347
    :try_start_13
    const-string v5, "arquivo.download"

    .line 1348
    const-string v7, "/Download/JatoDesban/arquivo.download"
    :try_end_17
    .catchall {:try_start_13 .. :try_end_17} :catchall_100

    .line 1351
    :try_start_17
    move-object/from16 v0, p0

    iget v2, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->val$sessaoAtual:I

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;

    invoke-static {v3}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    move-result-object v3

    invoke-static {v3}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$5(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)I
    :try_end_26
    .catch Ljava/io/InterruptedIOException; {:try_start_17 .. :try_end_26} :catch_34e
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_26} :catch_268
    .catchall {:try_start_17 .. :try_end_26} :catchall_2c5

    move-result v3

    if-eq v2, v3, :cond_3a

    .line 1541
    if-eqz v14, :cond_2e

    :try_start_2b
    invoke-virtual {v14}, Ljava/io/InputStream;->close()V
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_2b .. :try_end_2e} :catch_2d7
    .catchall {:try_start_2b .. :try_end_2e} :catchall_100

    .line 1542
    :cond_2e
    :goto_2e
    if-eqz v11, :cond_33

    :try_start_30
    invoke-virtual {v11}, Ljava/io/OutputStream;->close()V
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_33} :catch_2da
    .catchall {:try_start_30 .. :try_end_33} :catchall_100

    .line 1543
    :cond_33
    :goto_33
    if-eqz v10, :cond_38

    :try_start_35
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_35 .. :try_end_38} :catch_2dd
    .catchall {:try_start_35 .. :try_end_38} :catchall_100

    .line 1351
    :cond_38
    :goto_38
    :try_start_38
    monitor-exit v24
    :try_end_39
    .catchall {:try_start_38 .. :try_end_39} :catchall_100

    .line 1546
    :goto_39
    return-void

    .line 1353
    :cond_3a
    :try_start_3a
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;

    invoke-static {v2}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    move-result-object v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->val$urlDownload:Ljava/lang/String;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->val$nomeOnline:Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$10(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1354
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;

    invoke-static {v2}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    move-result-object v2

    invoke-static {v2, v5}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$11(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1355
    const-string v2, ""

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_64

    const-string v5, "arquivo.download"

    .line 1356
    :cond_64
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "/Download/JatoDesban/"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 1360
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->val$ui:Landroid/os/Handler;

    new-instance v2, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$1;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->val$nomeView:Landroid/widget/TextView;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->val$destinoView:Landroid/widget/TextView;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->val$titulo:Landroid/widget/TextView;

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->val$status:Landroid/widget/TextView;

    move-object/from16 v3, p0

    invoke-direct/range {v2 .. v9}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-virtual {v12, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1371
    new-instance v2, Ljava/net/URL;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->val$urlDownload:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    .line 1370
    check-cast v2, Ljava/net/HttpURLConnection;
    :try_end_a0
    .catch Ljava/io/InterruptedIOException; {:try_start_3a .. :try_end_a0} :catch_34e
    .catch Ljava/lang/Exception; {:try_start_3a .. :try_end_a0} :catch_268
    .catchall {:try_start_3a .. :try_end_a0} :catchall_2c5

    .line 1372
    const/4 v3, 0x1

    :try_start_a1
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 1373
    const/16 v3, 0x4e20

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 1374
    const v3, 0x88b8

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 1375
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 1376
    const-string v3, "User-Agent"

    const-string v4, "JatoSystem-Download/3.0"

    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1377
    const-string v3, "Accept"

    const-string v4, "*/*"

    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1378
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->connect()V

    .line 1380
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    .line 1381
    const/16 v4, 0xc8

    if-lt v3, v4, :cond_d0

    const/16 v4, 0x12c

    if-lt v3, v4, :cond_103

    .line 1382
    :cond_d0
    new-instance v4, Ljava/io/IOException;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v8, "Servidor respondeu HTTP "

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, "."

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v4, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4
    :try_end_eb
    .catch Ljava/io/InterruptedIOException; {:try_start_a1 .. :try_end_eb} :catch_eb
    .catch Ljava/lang/Exception; {:try_start_a1 .. :try_end_eb} :catch_317
    .catchall {:try_start_a1 .. :try_end_eb} :catchall_2f9

    :catch_eb
    move-exception v3

    move-object v3, v11

    move-object v5, v14

    .line 1541
    :goto_ee
    if-eqz v5, :cond_f3

    :try_start_f0
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_f3
    .catch Ljava/lang/Exception; {:try_start_f0 .. :try_end_f3} :catch_2e0
    .catchall {:try_start_f0 .. :try_end_f3} :catchall_100

    .line 1542
    :cond_f3
    :goto_f3
    if-eqz v3, :cond_f8

    :try_start_f5
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_f8
    .catch Ljava/lang/Exception; {:try_start_f5 .. :try_end_f8} :catch_2e3
    .catchall {:try_start_f5 .. :try_end_f8} :catchall_100

    .line 1543
    :cond_f8
    :goto_f8
    if-eqz v2, :cond_fd

    :try_start_fa
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_fd
    .catch Ljava/lang/Exception; {:try_start_fa .. :try_end_fd} :catch_2e6
    .catchall {:try_start_fa .. :try_end_fd} :catchall_100

    .line 1340
    :cond_fd
    :goto_fd
    :try_start_fd
    monitor-exit v24

    goto/16 :goto_39

    :catchall_100
    move-exception v2

    monitor-exit v24
    :try_end_102
    .catchall {:try_start_fd .. :try_end_102} :catchall_100

    throw v2

    .line 1385
    :cond_103
    const-wide/16 v12, -0x1

    .line 1387
    :try_start_105
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x18

    if-lt v3, v4, :cond_163

    .line 1388
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getContentLengthLong()J
    :try_end_10e
    .catch Ljava/lang/Exception; {:try_start_105 .. :try_end_10e} :catch_35f
    .catch Ljava/io/InterruptedIOException; {:try_start_105 .. :try_end_10e} :catch_eb
    .catchall {:try_start_105 .. :try_end_10e} :catchall_2f9

    move-result-wide v12

    .line 1395
    :goto_10f
    :try_start_10f
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getContentType()Ljava/lang/String;

    move-result-object v3

    .line 1396
    if-eqz v3, :cond_121

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    const-string v6, ""

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_12d

    .line 1397
    :cond_121
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;

    invoke-static {v3}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    move-result-object v3

    invoke-static {v3, v5}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$12(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1400
    :cond_12d
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x1d

    if-lt v4, v6, :cond_169

    .line 1401
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;

    invoke-static {v4}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    move-result-object v4

    invoke-static {v4, v5, v3}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$13(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;
    :try_end_13e
    .catch Ljava/io/InterruptedIOException; {:try_start_10f .. :try_end_13e} :catch_eb
    .catch Ljava/lang/Exception; {:try_start_10f .. :try_end_13e} :catch_317
    .catchall {:try_start_10f .. :try_end_13e} :catchall_2f9

    move-result-object v15

    .line 1402
    const/4 v9, 0x1

    .line 1403
    :try_start_140
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;

    invoke-static {v3}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    move-result-object v3

    invoke-static {v3}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$18(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v3

    invoke-virtual {v3}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string v4, "w"

    invoke-virtual {v3, v15, v4}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;
    :try_end_155
    .catch Ljava/io/InterruptedIOException; {:try_start_140 .. :try_end_155} :catch_eb
    .catch Ljava/lang/Exception; {:try_start_140 .. :try_end_155} :catch_31f
    .catchall {:try_start_140 .. :try_end_155} :catchall_2f9

    move-result-object v3

    .line 1404
    if-nez v3, :cond_362

    .line 1405
    :try_start_158
    new-instance v4, Ljava/io/IOException;

    .line 1406
    const-string v6, "N\u00e3o foi poss\u00edvel sobrescrever o arquivo existente."

    .line 1405
    invoke-direct {v4, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4
    :try_end_160
    .catch Ljava/io/InterruptedIOException; {:try_start_158 .. :try_end_160} :catch_160
    .catch Ljava/lang/Exception; {:try_start_158 .. :try_end_160} :catch_325
    .catchall {:try_start_158 .. :try_end_160} :catchall_2fd

    :catch_160
    move-exception v4

    move-object v5, v14

    goto :goto_ee

    .line 1390
    :cond_163
    :try_start_163
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getContentLength()I
    :try_end_166
    .catch Ljava/lang/Exception; {:try_start_163 .. :try_end_166} :catch_35f
    .catch Ljava/io/InterruptedIOException; {:try_start_163 .. :try_end_166} :catch_eb
    .catchall {:try_start_163 .. :try_end_166} :catchall_2f9

    move-result v3

    int-to-long v12, v3

    goto :goto_10f

    .line 1410
    :cond_169
    :try_start_169
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;

    invoke-static {v3}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    move-result-object v3

    invoke-static {v3, v5}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$14(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    .line 1411
    new-instance v4, Ljava/io/FileOutputStream;

    const/4 v6, 0x0

    invoke-direct {v4, v3, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_17b
    .catch Ljava/io/InterruptedIOException; {:try_start_169 .. :try_end_17b} :catch_eb
    .catch Ljava/lang/Exception; {:try_start_169 .. :try_end_17b} :catch_317
    .catchall {:try_start_169 .. :try_end_17b} :catchall_2f9

    move/from16 v20, v15

    move-object/from16 v21, v16

    .line 1414
    :goto_17f
    :try_start_17f
    new-instance v19, Ljava/io/BufferedInputStream;

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    move-object/from16 v0, v19

    invoke-direct {v0, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_18a
    .catch Ljava/io/InterruptedIOException; {:try_start_17f .. :try_end_18a} :catch_354
    .catch Ljava/lang/Exception; {:try_start_17f .. :try_end_18a} :catch_32c
    .catchall {:try_start_17f .. :try_end_18a} :catchall_302

    .line 1415
    :try_start_18a
    new-instance v3, Ljava/io/BufferedOutputStream;

    invoke-direct {v3, v4}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_18f
    .catch Ljava/io/InterruptedIOException; {:try_start_18a .. :try_end_18f} :catch_359
    .catch Ljava/lang/Exception; {:try_start_18a .. :try_end_18f} :catch_336
    .catchall {:try_start_18a .. :try_end_18f} :catchall_307

    .line 1417
    const/high16 v4, 0x10000

    :try_start_191
    new-array v4, v4, [B

    .line 1418
    const-wide/16 v14, 0x0

    .line 1419
    const-wide/16 v8, 0x0

    .line 1422
    :cond_197
    :goto_197
    move-object/from16 v0, v19

    invoke-virtual {v0, v4}, Ljava/io/InputStream;->read([B)I

    move-result v6

    const/4 v10, -0x1

    if-ne v6, v10, :cond_205

    .line 1468
    invoke-virtual {v3}, Ljava/io/OutputStream;->flush()V

    .line 1470
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x1d

    if-lt v4, v6, :cond_1d1

    if-eqz v21, :cond_1d1

    .line 1472
    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    .line 1473
    const-string v6, "is_pending"

    const/4 v8, 0x0

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v4, v6, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1474
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;

    invoke-static {v6}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    move-result-object v6

    invoke-static {v6}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$18(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v6

    invoke-virtual {v6}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object/from16 v0, v21

    invoke-virtual {v6, v0, v4, v8, v9}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 1480
    :cond_1d1
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->val$ui:Landroid/os/Handler;

    new-instance v8, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$3;

    move-object/from16 v0, p0

    iget v10, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->val$sessaoAtual:I

    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->val$progresso:Landroid/widget/ProgressBar;

    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->val$percentual:Landroid/widget/TextView;

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->val$dialogDownload:Landroid/app/Dialog;

    move-object/from16 v9, p0

    move-object v14, v5

    move-object v15, v7

    invoke-direct/range {v8 .. v15}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$3;-><init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;ILandroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v4, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1f1
    .catch Ljava/io/InterruptedIOException; {:try_start_191 .. :try_end_1f1} :catch_229
    .catch Ljava/lang/Exception; {:try_start_191 .. :try_end_1f1} :catch_342
    .catchall {:try_start_191 .. :try_end_1f1} :catchall_30e

    .line 1541
    if-eqz v19, :cond_1f6

    :try_start_1f3
    invoke-virtual/range {v19 .. v19}, Ljava/io/InputStream;->close()V
    :try_end_1f6
    .catch Ljava/lang/Exception; {:try_start_1f3 .. :try_end_1f6} :catch_2f3
    .catchall {:try_start_1f3 .. :try_end_1f6} :catchall_100

    .line 1542
    :cond_1f6
    :goto_1f6
    if-eqz v3, :cond_1fb

    :try_start_1f8
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_1fb
    .catch Ljava/lang/Exception; {:try_start_1f8 .. :try_end_1fb} :catch_2f6
    .catchall {:try_start_1f8 .. :try_end_1fb} :catchall_100

    .line 1543
    :cond_1fb
    :goto_1fb
    if-eqz v2, :cond_fd

    :try_start_1fd
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_200
    .catch Ljava/lang/Exception; {:try_start_1fd .. :try_end_200} :catch_202
    .catchall {:try_start_1fd .. :try_end_200} :catchall_100

    goto/16 :goto_fd

    :catch_202
    move-exception v2

    goto/16 :goto_fd

    .line 1423
    :cond_205
    :try_start_205
    move-object/from16 v0, p0

    iget v10, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->val$sessaoAtual:I

    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;

    invoke-static {v11}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    move-result-object v11

    invoke-static {v11}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$5(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)I

    move-result v11

    if-ne v10, v11, :cond_221

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v10

    if-eqz v10, :cond_22e

    .line 1424
    :cond_221
    new-instance v4, Ljava/io/InterruptedIOException;

    const-string v6, "Download substitu\u00eddo."

    invoke-direct {v4, v6}, Ljava/io/InterruptedIOException;-><init>(Ljava/lang/String;)V

    throw v4

    :catch_229
    move-exception v4

    move-object/from16 v5, v19

    goto/16 :goto_ee

    .line 1427
    :cond_22e
    const/4 v10, 0x0

    invoke-virtual {v3, v4, v10, v6}, Ljava/io/OutputStream;->write([BII)V

    .line 1428
    int-to-long v10, v6

    add-long/2addr v14, v10

    .line 1430
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v22

    .line 1431
    sub-long v10, v22, v8

    const-wide/16 v16, 0x8c

    cmp-long v6, v10, v16

    if-ltz v6, :cond_197

    .line 1435
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->val$ui:Landroid/os/Handler;

    new-instance v9, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$2;

    move-object/from16 v0, p0

    iget v11, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->val$sessaoAtual:I

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->val$progresso:Landroid/widget/ProgressBar;

    move-object/from16 v16, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->val$percentual:Landroid/widget/TextView;

    move-object/from16 v17, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->val$status:Landroid/widget/TextView;

    move-object/from16 v18, v0

    move-object/from16 v10, p0

    invoke-direct/range {v9 .. v18}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$2;-><init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;IJJLandroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-virtual {v6, v9}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_264
    .catch Ljava/io/InterruptedIOException; {:try_start_205 .. :try_end_264} :catch_229
    .catch Ljava/lang/Exception; {:try_start_205 .. :try_end_264} :catch_342
    .catchall {:try_start_205 .. :try_end_264} :catchall_30e

    move-wide/from16 v8, v22

    goto/16 :goto_197

    .line 1505
    :catch_268
    move-exception v8

    move-object v6, v5

    move v9, v15

    move-object/from16 v12, v16

    .line 1507
    :goto_26d
    :try_start_26d
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_26f
    .catchall {:try_start_26d .. :try_end_26f} :catchall_2c5

    const/16 v3, 0x1d

    if-lt v2, v3, :cond_29b

    if-eqz v12, :cond_29b

    if-eqz v9, :cond_29b

    .line 1510
    :try_start_277
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 1511
    const-string v3, "is_pending"

    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1512
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;

    invoke-static {v3}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    move-result-object v3

    invoke-static {v3}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$18(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v3

    invoke-virtual {v3}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual {v3, v12, v2, v4, v5}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_29b
    .catch Ljava/lang/Exception; {:try_start_277 .. :try_end_29b} :catch_315
    .catchall {:try_start_277 .. :try_end_29b} :catchall_2c5

    .line 1519
    :cond_29b
    :goto_29b
    :try_start_29b
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->val$ui:Landroid/os/Handler;

    new-instance v2, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$4;

    move-object/from16 v0, p0

    iget v4, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->val$sessaoAtual:I

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->val$dialogDownload:Landroid/app/Dialog;

    move-object/from16 v3, p0

    invoke-direct/range {v2 .. v8}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$4;-><init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;ILandroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V

    invoke-virtual {v9, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_2b1
    .catchall {:try_start_29b .. :try_end_2b1} :catchall_2c5

    .line 1541
    if-eqz v14, :cond_2b6

    :try_start_2b3
    invoke-virtual {v14}, Ljava/io/InputStream;->close()V
    :try_end_2b6
    .catch Ljava/lang/Exception; {:try_start_2b3 .. :try_end_2b6} :catch_2e9
    .catchall {:try_start_2b3 .. :try_end_2b6} :catchall_100

    .line 1542
    :cond_2b6
    :goto_2b6
    if-eqz v11, :cond_2bb

    :try_start_2b8
    invoke-virtual {v11}, Ljava/io/OutputStream;->close()V
    :try_end_2bb
    .catch Ljava/lang/Exception; {:try_start_2b8 .. :try_end_2bb} :catch_2eb
    .catchall {:try_start_2b8 .. :try_end_2bb} :catchall_100

    .line 1543
    :cond_2bb
    :goto_2bb
    if-eqz v10, :cond_fd

    :try_start_2bd
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_2c0
    .catch Ljava/lang/Exception; {:try_start_2bd .. :try_end_2c0} :catch_2c2
    .catchall {:try_start_2bd .. :try_end_2c0} :catchall_100

    goto/16 :goto_fd

    :catch_2c2
    move-exception v2

    goto/16 :goto_fd

    .line 1540
    :catchall_2c5
    move-exception v2

    move-object v5, v2

    .line 1541
    :goto_2c7
    if-eqz v14, :cond_2cc

    :try_start_2c9
    invoke-virtual {v14}, Ljava/io/InputStream;->close()V
    :try_end_2cc
    .catch Ljava/lang/Exception; {:try_start_2c9 .. :try_end_2cc} :catch_2ed
    .catchall {:try_start_2c9 .. :try_end_2cc} :catchall_100

    .line 1542
    :cond_2cc
    :goto_2cc
    if-eqz v11, :cond_2d1

    :try_start_2ce
    invoke-virtual {v11}, Ljava/io/OutputStream;->close()V
    :try_end_2d1
    .catch Ljava/lang/Exception; {:try_start_2ce .. :try_end_2d1} :catch_2ef
    .catchall {:try_start_2ce .. :try_end_2d1} :catchall_100

    .line 1543
    :cond_2d1
    :goto_2d1
    if-eqz v10, :cond_2d6

    :try_start_2d3
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_2d6
    .catch Ljava/lang/Exception; {:try_start_2d3 .. :try_end_2d6} :catch_2f1
    .catchall {:try_start_2d3 .. :try_end_2d6} :catchall_100

    .line 1544
    :cond_2d6
    :goto_2d6
    :try_start_2d6
    throw v5
    :try_end_2d7
    .catchall {:try_start_2d6 .. :try_end_2d7} :catchall_100

    :catch_2d7
    move-exception v2

    goto/16 :goto_2e

    :catch_2da
    move-exception v2

    goto/16 :goto_33

    :catch_2dd
    move-exception v2

    goto/16 :goto_38

    :catch_2e0
    move-exception v4

    goto/16 :goto_f3

    :catch_2e3
    move-exception v3

    goto/16 :goto_f8

    .line 1543
    :catch_2e6
    move-exception v2

    goto/16 :goto_fd

    :catch_2e9
    move-exception v2

    goto :goto_2b6

    :catch_2eb
    move-exception v2

    goto :goto_2bb

    :catch_2ed
    move-exception v2

    goto :goto_2cc

    :catch_2ef
    move-exception v2

    goto :goto_2d1

    :catch_2f1
    move-exception v2

    goto :goto_2d6

    :catch_2f3
    move-exception v4

    goto/16 :goto_1f6

    :catch_2f6
    move-exception v3

    goto/16 :goto_1fb

    .line 1540
    :catchall_2f9
    move-exception v3

    move-object v5, v3

    move-object v10, v2

    goto :goto_2c7

    :catchall_2fd
    move-exception v4

    move-object v5, v4

    move-object v10, v2

    move-object v11, v3

    goto :goto_2c7

    :catchall_302
    move-exception v3

    move-object v5, v3

    move-object v10, v2

    move-object v11, v4

    goto :goto_2c7

    :catchall_307
    move-exception v3

    move-object v5, v3

    move-object v10, v2

    move-object v11, v4

    move-object/from16 v14, v19

    goto :goto_2c7

    :catchall_30e
    move-exception v4

    move-object v5, v4

    move-object v10, v2

    move-object v11, v3

    move-object/from16 v14, v19

    goto :goto_2c7

    :catch_315
    move-exception v2

    goto :goto_29b

    .line 1505
    :catch_317
    move-exception v8

    move-object v6, v5

    move-object v10, v2

    move v9, v15

    move-object/from16 v12, v16

    goto/16 :goto_26d

    :catch_31f
    move-exception v8

    move-object v6, v5

    move-object v10, v2

    move-object v12, v15

    goto/16 :goto_26d

    :catch_325
    move-exception v8

    move-object v6, v5

    move-object v10, v2

    move-object v11, v3

    move-object v12, v15

    goto/16 :goto_26d

    :catch_32c
    move-exception v8

    move-object v6, v5

    move-object v10, v2

    move-object v11, v4

    move/from16 v9, v20

    move-object/from16 v12, v21

    goto/16 :goto_26d

    :catch_336
    move-exception v8

    move-object v6, v5

    move-object v10, v2

    move-object v11, v4

    move-object/from16 v14, v19

    move/from16 v9, v20

    move-object/from16 v12, v21

    goto/16 :goto_26d

    :catch_342
    move-exception v8

    move-object v6, v5

    move-object v10, v2

    move-object v11, v3

    move-object/from16 v14, v19

    move/from16 v9, v20

    move-object/from16 v12, v21

    goto/16 :goto_26d

    :catch_34e
    move-exception v2

    move-object v2, v10

    move-object v3, v11

    move-object v5, v14

    goto/16 :goto_ee

    :catch_354
    move-exception v3

    move-object v3, v4

    move-object v5, v14

    goto/16 :goto_ee

    :catch_359
    move-exception v3

    move-object v3, v4

    move-object/from16 v5, v19

    goto/16 :goto_ee

    :catch_35f
    move-exception v3

    goto/16 :goto_10f

    :cond_362
    move-object v4, v3

    move/from16 v20, v9

    move-object/from16 v21, v15

    goto/16 :goto_17f
.end method

###### Class com.jatodoshackers.returnsffh4v151.TutorialActivity.AnonymousClass3.AnonymousClass10.AnonymousClass6.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.TutorialActivity$3$10$6$1)
.class Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$1;
.super Ljava/lang/Object;
.source "TutorialActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$3:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;

.field private final synthetic val$caminhoUi:Ljava/lang/String;

.field private final synthetic val$destinoView:Landroid/widget/TextView;

.field private final synthetic val$nomeUi:Ljava/lang/String;

.field private final synthetic val$nomeView:Landroid/widget/TextView;

.field private final synthetic val$status:Landroid/widget/TextView;

.field private final synthetic val$titulo:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .registers 8

    .prologue
    .line 1360
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$1;->this$3:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$1;->val$nomeView:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$1;->val$nomeUi:Ljava/lang/String;

    iput-object p4, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$1;->val$destinoView:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$1;->val$caminhoUi:Ljava/lang/String;

    iput-object p6, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$1;->val$titulo:Landroid/widget/TextView;

    iput-object p7, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$1;->val$status:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 1363
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$1;->val$nomeView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$1;->val$nomeUi:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1364
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$1;->val$destinoView:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Ser\u00e1 salvo em:\n"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$1;->val$caminhoUi:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1365
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$1;->val$titulo:Landroid/widget/TextView;

    const-string v1, "BAIXANDO ARQUIVO"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1366
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$1;->val$status:Landroid/widget/TextView;

    const-string v1, "Conectando ao servidor..."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1367
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.TutorialActivity.AnonymousClass3.AnonymousClass10.AnonymousClass6.AnonymousClass2 (com.jatodoshackers.returnsffh4v151.TutorialActivity$3$10$6$2)
.class Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$2;
.super Ljava/lang/Object;
.source "TutorialActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$3:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;

.field private final synthetic val$bUi:J

.field private final synthetic val$percentual:Landroid/widget/TextView;

.field private final synthetic val$progresso:Landroid/widget/ProgressBar;

.field private final synthetic val$sessaoAtual:I

.field private final synthetic val$status:Landroid/widget/TextView;

.field private final synthetic val$tUi:J


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;IJJLandroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .registers 11

    .prologue
    .line 1435
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$2;->this$3:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;

    iput p2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$2;->val$sessaoAtual:I

    iput-wide p3, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$2;->val$tUi:J

    iput-wide p5, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$2;->val$bUi:J

    iput-object p7, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$2;->val$progresso:Landroid/widget/ProgressBar;

    iput-object p8, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$2;->val$percentual:Landroid/widget/TextView;

    iput-object p9, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$2;->val$status:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .prologue
    const-wide/16 v4, 0x3e8

    const-wide/16 v6, 0x0

    .line 1438
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$2;->val$sessaoAtual:I

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$2;->this$3:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;

    move-result-object v1

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    move-result-object v1

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$5(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)I

    move-result v1

    if-eq v0, v1, :cond_17

    .line 1463
    :goto_16
    return-void

    .line 1439
    :cond_17
    iget-wide v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$2;->val$tUi:J

    cmp-long v0, v0, v6

    if-lez v0, :cond_a2

    .line 1442
    iget-wide v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$2;->val$bUi:J

    mul-long/2addr v0, v4

    iget-wide v2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$2;->val$tUi:J

    div-long/2addr v0, v2

    .line 1440
    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    .line 1444
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$2;->val$progresso:Landroid/widget/ProgressBar;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 1445
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$2;->val$progresso:Landroid/widget/ProgressBar;

    invoke-virtual {v1, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 1446
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$2;->val$percentual:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    div-int/lit8 v0, v0, 0xa

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, "%"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1451
    :goto_4d
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$2;->val$status:Landroid/widget/TextView;

    .line 1452
    new-instance v2, Ljava/lang/StringBuilder;

    .line 1453
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$2;->this$3:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$18(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v0

    .line 1454
    iget-wide v4, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$2;->val$bUi:J

    .line 1452
    invoke-static {v0, v4, v5}, Landroid/text/format/Formatter;->formatFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1456
    iget-wide v4, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$2;->val$tUi:J

    cmp-long v0, v4, v6

    if-lez v0, :cond_b0

    .line 1457
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, " / "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1458
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$2;->this$3:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;

    invoke-static {v3}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;

    move-result-object v3

    invoke-static {v3}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    move-result-object v3

    invoke-static {v3}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$18(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v3

    .line 1459
    iget-wide v4, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$2;->val$tUi:J

    .line 1457
    invoke-static {v3, v4, v5}, Landroid/text/format/Formatter;->formatFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1456
    :goto_95
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1452
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1451
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_16

    .line 1448
    :cond_a2
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$2;->val$progresso:Landroid/widget/ProgressBar;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 1449
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$2;->val$percentual:Landroid/widget/TextView;

    const-string v1, "..."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4d

    .line 1461
    :cond_b0
    const-string v0, ""

    goto :goto_95
.end method

###### Class com.jatodoshackers.returnsffh4v151.TutorialActivity.AnonymousClass3.AnonymousClass10.AnonymousClass6.RunnableC02893 (com.jatodoshackers.returnsffh4v151.TutorialActivity$3$10$6$3)
.class Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$3;
.super Ljava/lang/Object;
.source "TutorialActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$3:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;

.field private final synthetic val$caminhoFinal:Ljava/lang/String;

.field private final synthetic val$dialogDownload:Landroid/app/Dialog;

.field private final synthetic val$nomeFinal:Ljava/lang/String;

.field private final synthetic val$percentual:Landroid/widget/TextView;

.field private final synthetic val$progresso:Landroid/widget/ProgressBar;

.field private final synthetic val$sessaoAtual:I


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;ILandroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .prologue
    .line 1480
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$3;->this$3:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;

    iput p2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$3;->val$sessaoAtual:I

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$3;->val$progresso:Landroid/widget/ProgressBar;

    iput-object p4, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$3;->val$percentual:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$3;->val$dialogDownload:Landroid/app/Dialog;

    iput-object p6, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$3;->val$nomeFinal:Ljava/lang/String;

    iput-object p7, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$3;->val$caminhoFinal:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x0

    .line 1483
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$3;->val$sessaoAtual:I

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$3;->this$3:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;

    move-result-object v1

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    move-result-object v1

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$5(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)I

    move-result v1

    if-eq v0, v1, :cond_15

    .line 1500
    :goto_14
    return-void

    .line 1484
    :cond_15
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$3;->this$3:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    move-result-object v0

    invoke-static {v0, v2}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$4(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Z)V

    .line 1485
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$3;->this$3:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    move-result-object v0

    invoke-static {v0, v3}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$15(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Ljava/lang/Thread;)V

    .line 1486
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$3;->val$progresso:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 1487
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$3;->val$progresso:Landroid/widget/ProgressBar;

    const/16 v1, 0x3e8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 1488
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$3;->val$percentual:Landroid/widget/TextView;

    const-string v1, "100%"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1490
    :try_start_42
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$3;->val$dialogDownload:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_4f

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$3;->val$dialogDownload:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_4f
    .catch Ljava/lang/Exception; {:try_start_42 .. :try_end_4f} :catch_71

    .line 1493
    :cond_4f
    :goto_4f
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$3;->this$3:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    move-result-object v0

    invoke-static {v0, v3}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$7(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Landroid/app/Dialog;)V

    .line 1494
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$3;->this$3:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    move-result-object v0

    .line 1495
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$3;->val$nomeFinal:Ljava/lang/String;

    .line 1496
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$3;->val$caminhoFinal:Ljava/lang/String;

    .line 1497
    const/4 v3, 0x1

    .line 1498
    const-string v4, ""

    .line 1494
    invoke-static {v0, v1, v2, v3, v4}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$16(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V

    goto :goto_14

    :catch_71
    move-exception v0

    goto :goto_4f
.end method

###### Class com.jatodoshackers.returnsffh4v151.TutorialActivity.AnonymousClass3.AnonymousClass10.AnonymousClass6.AnonymousClass4 (com.jatodoshackers.returnsffh4v151.TutorialActivity$3$10$6$4)
.class Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$4;
.super Ljava/lang/Object;
.source "TutorialActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$3:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;

.field private final synthetic val$caminhoErro:Ljava/lang/String;

.field private final synthetic val$dialogDownload:Landroid/app/Dialog;

.field private final synthetic val$erro:Ljava/lang/Exception;

.field private final synthetic val$nomeErro:Ljava/lang/String;

.field private final synthetic val$sessaoAtual:I


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;ILandroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V
    .registers 7

    .prologue
    .line 1519
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$4;->this$3:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;

    iput p2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$4;->val$sessaoAtual:I

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$4;->val$dialogDownload:Landroid/app/Dialog;

    iput-object p4, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$4;->val$nomeErro:Ljava/lang/String;

    iput-object p5, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$4;->val$caminhoErro:Ljava/lang/String;

    iput-object p6, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$4;->val$erro:Ljava/lang/Exception;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .prologue
    const/4 v2, 0x0

    const/4 v4, 0x0

    .line 1522
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$4;->val$sessaoAtual:I

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$4;->this$3:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;

    move-result-object v1

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    move-result-object v1

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$5(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)I

    move-result v1

    if-eq v0, v1, :cond_15

    .line 1538
    :goto_14
    return-void

    .line 1523
    :cond_15
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$4;->this$3:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    move-result-object v0

    invoke-static {v0, v4}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$4(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Z)V

    .line 1524
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$4;->this$3:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    move-result-object v0

    invoke-static {v0, v2}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$15(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Ljava/lang/Thread;)V

    .line 1526
    :try_start_2f
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$4;->val$dialogDownload:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_3c

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$4;->val$dialogDownload:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_3c} :catch_6c

    .line 1529
    :cond_3c
    :goto_3c
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$4;->this$3:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    move-result-object v0

    invoke-static {v0, v2}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$7(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Landroid/app/Dialog;)V

    .line 1530
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$4;->this$3:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    move-result-object v1

    .line 1531
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$4;->val$nomeErro:Ljava/lang/String;

    .line 1532
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$4;->val$caminhoErro:Ljava/lang/String;

    .line 1534
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$4;->val$erro:Ljava/lang/Exception;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_65

    .line 1535
    const-string v0, "N\u00e3o foi poss\u00edvel concluir o download."

    .line 1530
    :goto_61
    invoke-static {v1, v2, v3, v4, v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$16(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V

    goto :goto_14

    .line 1536
    :cond_65
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$10$6$4;->val$erro:Ljava/lang/Exception;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_61

    :catch_6c
    move-exception v0

    goto :goto_3c
.end method

###### Class com.jatodoshackers.returnsffh4v151.TutorialActivity.AnonymousClass3.AnonymousClass11 (com.jatodoshackers.returnsffh4v151.TutorialActivity$3$11)
.class Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$11;
.super Ljava/lang/Object;
.source "TutorialActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->entrarPlayer()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

.field private final synthetic val$playerEmTelaCheia:[Z


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;[Z)V
    .registers 3

    .prologue
    .line 1557
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$11;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$11;->val$playerEmTelaCheia:[Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 1560
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$11;->val$playerEmTelaCheia:[Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    aput-boolean v2, v0, v1

    .line 1562
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$11;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$18(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 1563
    const/16 v1, 0x400

    .line 1562
    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 1566
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$11;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$18(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 1567
    const/16 v1, 0x1706

    .line 1566
    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 1574
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.TutorialActivity.AnonymousClass3.AnonymousClass12 (com.jatodoshackers.returnsffh4v151.TutorialActivity$3$12)
.class Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$12;
.super Ljava/lang/Object;
.source "TutorialActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->sairPlayer()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)V
    .registers 2

    .prologue
    .line 1580
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$12;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 1583
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$12;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)V

    .line 1584
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.TutorialActivity.AnonymousClass3.AnonymousClass2 (com.jatodoshackers.returnsffh4v151.TutorialActivity$3$2)
.class Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$2;
.super Ljava/lang/Object;
.source "TutorialActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->recarregar()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

.field private final synthetic val$carregarTutorial:[Ljava/lang/Runnable;

.field private final synthetic val$web:Landroid/webkit/WebView;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Landroid/webkit/WebView;[Ljava/lang/Runnable;)V
    .registers 4

    .prologue
    .line 189
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$2;->val$web:Landroid/webkit/WebView;

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$2;->val$carregarTutorial:[Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 192
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)V

    .line 193
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$2;->val$web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->stopLoading()V

    .line 195
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$2;->val$carregarTutorial:[Ljava/lang/Runnable;

    aget-object v0, v0, v1

    if-eqz v0, :cond_18

    .line 196
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$2;->val$carregarTutorial:[Ljava/lang/Runnable;

    aget-object v0, v0, v1

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 198
    :cond_18
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.TutorialActivity.AnonymousClass3.RunnableC02903 (com.jatodoshackers.returnsffh4v151.TutorialActivity$3$3)
.class Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$3;
.super Ljava/lang/Object;
.source "TutorialActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->abrirLink(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

.field private final synthetic val$endereco:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 204
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$3;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$3;->val$endereco:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 209
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    .line 210
    const-string v1, "android.intent.action.VIEW"

    .line 211
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$3;->val$endereco:Ljava/lang/String;

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 209
    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 214
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$3;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$18(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_16} :catch_17

    .line 222
    :goto_16
    return-void

    .line 217
    :catch_17
    move-exception v0

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$3;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$18(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v0

    .line 218
    const-string v1, "N\u00e3o foi poss\u00edvel abrir o site."

    .line 219
    const/4 v2, 0x0

    .line 216
    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 220
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_16
.end method

###### Class com.jatodoshackers.returnsffh4v151.TutorialActivity.AnonymousClass3.AnonymousClass4 (com.jatodoshackers.returnsffh4v151.TutorialActivity$3$4)
.class Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$4;
.super Ljava/lang/Object;
.source "TutorialActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->mostrarDialogFinalDownload(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

.field private final synthetic val$dialog:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Landroid/app/Dialog;)V
    .registers 3

    .prologue
    .line 841
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$4;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$4;->val$dialog:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 844
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$4;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 845
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.TutorialActivity.AnonymousClass3.AnonymousClass5 (com.jatodoshackers.returnsffh4v151.TutorialActivity$3$5)
.class Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$5;
.super Ljava/lang/Object;
.source "TutorialActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->mostrarDialogFinalDownload(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)V
    .registers 2

    .prologue
    .line 848
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$5;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .prologue
    .line 852
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.TutorialActivity.AnonymousClass3.AnonymousClass6 (com.jatodoshackers.returnsffh4v151.TutorialActivity$3$6)
.class Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$6;
.super Ljava/lang/Object;
.source "TutorialActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->mostrarDialogFinalDownload(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

.field private final synthetic val$dialog:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Landroid/app/Dialog;)V
    .registers 3

    .prologue
    .line 854
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$6;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$6;->val$dialog:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 857
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$6;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 858
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.TutorialActivity.AnonymousClass3.AnonymousClass7 (com.jatodoshackers.returnsffh4v151.TutorialActivity$3$7)
.class Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$7;
.super Ljava/lang/Object;
.source "TutorialActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->mostrarDialogFinalDownload(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

.field private final synthetic val$moldura:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;)V
    .registers 3

    .prologue
    .line 861
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$7;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$7;->val$moldura:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onShow(Landroid/content/DialogInterface;)V
    .registers 3

    .prologue
    .line 864
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$7;->val$moldura:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->iniciar()V

    .line 865
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.TutorialActivity.AnonymousClass3.AnonymousClass8 (com.jatodoshackers.returnsffh4v151.TutorialActivity$3$8)
.class Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$8;
.super Ljava/lang/Object;
.source "TutorialActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->mostrarDialogFinalDownload(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

.field private final synthetic val$moldura:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;)V
    .registers 3

    .prologue
    .line 867
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$8;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$8;->val$moldura:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .registers 3

    .prologue
    .line 870
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$8;->val$moldura:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->parar()V

    .line 871
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.TutorialActivity.AnonymousClass3.AnonymousClass9 (com.jatodoshackers.returnsffh4v151.TutorialActivity$3$9)
.class Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$9;
.super Ljava/lang/Object;
.source "TutorialActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->baixarArquivo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)V
    .registers 2

    .prologue
    .line 994
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$9;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    const/4 v3, 0x1

    .line 998
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$9;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;->access$18(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 999
    const-string v1, "DOWNLOAD INDISPON\u00cdVEL"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1000
    const-string v1, "O link de download ainda n\u00e3o foi configurado no GitHub."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1001
    const-string v1, "FECHAR"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1002
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 1003
    invoke-virtual {v0, v3}, Landroid/app/AlertDialog;->setCancelable(Z)V

    .line 1004
    invoke-virtual {v0, v3}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 1005
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 1006
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.TutorialActivity.AnonymousClass3.MolduraAnimada (com.jatodoshackers.returnsffh4v151.TutorialActivity$3$MolduraAnimada)
.class final Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;
.super Landroid/widget/FrameLayout;
.source "TutorialActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "MolduraAnimada"
.end annotation


# instance fields
.field private animator:Landroid/animation/ValueAnimator;

.field private final base:Landroid/graphics/Paint;

.field private final brilho:Landroid/graphics/Paint;

.field private final caminho:Landroid/graphics/Path;

.field private final densidade:F

.field private fase:F

.field private final linha:Landroid/graphics/Paint;

.field private final medida:Landroid/graphics/PathMeasure;

.field private final raio:F

.field private final rect:Landroid/graphics/RectF;

.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

.field private final trecho:Landroid/graphics/Path;

.field private final trechoExtra:Landroid/graphics/Path;


# direct methods
.method public constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;Landroid/content/Context;F)V
    .registers 7

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 474
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3;

    .line 475
    invoke-direct {p0, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 459
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->base:Landroid/graphics/Paint;

    .line 461
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->brilho:Landroid/graphics/Paint;

    .line 463
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->linha:Landroid/graphics/Paint;

    .line 464
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->rect:Landroid/graphics/RectF;

    .line 465
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->caminho:Landroid/graphics/Path;

    .line 466
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->trecho:Landroid/graphics/Path;

    .line 467
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->trechoExtra:Landroid/graphics/Path;

    .line 468
    new-instance v0, Landroid/graphics/PathMeasure;

    invoke-direct {v0}, Landroid/graphics/PathMeasure;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->medida:Landroid/graphics/PathMeasure;

    .line 471
    const/4 v0, 0x0

    iput v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->fase:F

    .line 476
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->densidade:F

    .line 477
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->densidade:F

    mul-float/2addr v0, p3

    iput v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->raio:F

    .line 478
    invoke-virtual {p0, v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->setWillNotDraw(Z)V

    .line 479
    invoke-virtual {p0, v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->setClipChildren(Z)V

    .line 480
    invoke-virtual {p0, v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->setClipToPadding(Z)V

    .line 481
    return-void
.end method

.method static synthetic access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;F)V
    .registers 2

    .prologue
    .line 471
    iput p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->fase:F

    return-void
.end method


# virtual methods
.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 12

    .prologue
    const/4 v6, 0x0

    const/4 v9, 0x1

    const/4 v1, 0x0

    .line 485
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 487
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->getWidth()I

    move-result v0

    int-to-float v3, v0

    .line 488
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->getHeight()I

    move-result v0

    int-to-float v4, v0

    .line 489
    cmpg-float v0, v3, v1

    if-lez v0, :cond_18

    cmpg-float v0, v4, v1

    if-gtz v0, :cond_19

    .line 543
    :cond_18
    :goto_18
    return-void

    .line 491
    :cond_19
    const v0, 0x400ccccd    # 2.2f

    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->densidade:F

    mul-float/2addr v0, v2

    .line 492
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->rect:Landroid/graphics/RectF;

    sub-float v5, v3, v0

    sub-float v7, v4, v0

    invoke-virtual {v2, v0, v0, v5, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 493
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->caminho:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 494
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->caminho:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->rect:Landroid/graphics/RectF;

    iget v5, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->raio:F

    iget v7, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->raio:F

    sget-object v8, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v2, v5, v7, v8}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 496
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->base:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 497
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->base:Landroid/graphics/Paint;

    const/high16 v2, 0x3f800000    # 1.0f

    iget v5, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->densidade:F

    mul-float/2addr v2, v5

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 498
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->base:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 499
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->base:Landroid/graphics/Paint;

    const-string v2, "#294B60"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 500
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->caminho:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->base:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 502
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->medida:Landroid/graphics/PathMeasure;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->caminho:Landroid/graphics/Path;

    invoke-virtual {v0, v2, v9}, Landroid/graphics/PathMeasure;->setPath(Landroid/graphics/Path;Z)V

    .line 503
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->medida:Landroid/graphics/PathMeasure;

    invoke-virtual {v0}, Landroid/graphics/PathMeasure;->getLength()F

    move-result v0

    .line 504
    cmpg-float v2, v0, v1

    if-lez v2, :cond_18

    .line 506
    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->fase:F

    mul-float/2addr v2, v0

    .line 507
    const v5, 0x3e23d70a    # 0.16f

    mul-float/2addr v5, v0

    .line 508
    add-float/2addr v5, v2

    .line 509
    iget-object v7, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->trecho:Landroid/graphics/Path;

    invoke-virtual {v7}, Landroid/graphics/Path;->reset()V

    .line 510
    iget-object v7, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->trechoExtra:Landroid/graphics/Path;

    invoke-virtual {v7}, Landroid/graphics/Path;->reset()V

    .line 512
    cmpg-float v7, v5, v0

    if-gtz v7, :cond_108

    .line 513
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->medida:Landroid/graphics/PathMeasure;

    iget-object v7, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->trecho:Landroid/graphics/Path;

    invoke-virtual {v0, v2, v5, v7, v9}, Landroid/graphics/PathMeasure;->getSegment(FFLandroid/graphics/Path;Z)Z

    .line 520
    :goto_92
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->brilho:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 521
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->brilho:Landroid/graphics/Paint;

    const/high16 v2, 0x40a00000    # 5.0f

    iget v5, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->densidade:F

    mul-float/2addr v2, v5

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 522
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->brilho:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 523
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->brilho:Landroid/graphics/Paint;

    const-string v2, "#2A00D8FF"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 524
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->trecho:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->brilho:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 526
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->linha:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 527
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->linha:Landroid/graphics/Paint;

    const v2, 0x40066666    # 2.1f

    iget v5, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->densidade:F

    mul-float/2addr v2, v5

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 528
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->linha:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 529
    iget-object v8, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->linha:Landroid/graphics/Paint;

    .line 530
    new-instance v0, Landroid/graphics/LinearGradient;

    .line 532
    const/4 v2, 0x3

    new-array v5, v2, [I

    const/4 v2, 0x0

    .line 533
    const-string v7, "#00FFB3"

    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    aput v7, v5, v2

    .line 534
    const-string v2, "#00D8FF"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    aput v2, v5, v9

    const/4 v2, 0x2

    .line 535
    const/4 v7, -0x1

    aput v7, v5, v2

    .line 538
    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v2, v1

    .line 530
    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 529
    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 541
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->trecho:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->linha:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 542
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->linha:Landroid/graphics/Paint;

    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto/16 :goto_18

    .line 515
    :cond_108
    iget-object v7, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->medida:Landroid/graphics/PathMeasure;

    iget-object v8, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->trecho:Landroid/graphics/Path;

    invoke-virtual {v7, v2, v0, v8, v9}, Landroid/graphics/PathMeasure;->getSegment(FFLandroid/graphics/Path;Z)Z

    .line 516
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->medida:Landroid/graphics/PathMeasure;

    sub-float v0, v5, v0

    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->trechoExtra:Landroid/graphics/Path;

    invoke-virtual {v2, v1, v0, v5, v9}, Landroid/graphics/PathMeasure;->getSegment(FFLandroid/graphics/Path;Z)Z

    .line 517
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->trecho:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->trechoExtra:Landroid/graphics/Path;

    invoke-virtual {v0, v2}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;)V

    goto/16 :goto_92
.end method

.method public iniciar()V
    .registers 5

    .prologue
    .line 546
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->parar()V

    .line 547
    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_3c

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->animator:Landroid/animation/ValueAnimator;

    .line 548
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->animator:Landroid/animation/ValueAnimator;

    const-wide/16 v2, 0x3a98

    invoke-virtual {v0, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 549
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->animator:Landroid/animation/ValueAnimator;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 550
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->animator:Landroid/animation/ValueAnimator;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setRepeatMode(I)V

    .line 551
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->animator:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 552
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->animator:Landroid/animation/ValueAnimator;

    .line 553
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada$1;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;)V

    .line 552
    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 561
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 562
    return-void

    .line 547
    :array_3c
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public parar()V
    .registers 2

    .prologue
    .line 565
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->animator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_c

    .line 566
    :try_start_4
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_9} :catch_d

    .line 567
    :goto_9
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->animator:Landroid/animation/ValueAnimator;

    .line 569
    :cond_c
    return-void

    :catch_d
    move-exception v0

    goto :goto_9
.end method

###### Class com.jatodoshackers.returnsffh4v151.TutorialActivity.AnonymousClass3.MolduraAnimada.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.TutorialActivity$3$MolduraAnimada$1)
.class Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada$1;
.super Ljava/lang/Object;
.source "TutorialActivity.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->iniciar()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;)V
    .registers 2

    .prologue
    .line 553
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 4

    .prologue
    .line 556
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v1, v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;F)V

    .line 557
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$3$MolduraAnimada;->invalidate()V

    .line 558
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.TutorialActivity.AnonymousClass4 (com.jatodoshackers.returnsffh4v151.TutorialActivity$4)
.class Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$4;
.super Ljava/lang/Object;
.source "TutorialActivity.java"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

.field private final synthetic val$interfaceOriginal:[I

.field private final synthetic val$web:Landroid/webkit/WebView;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;Landroid/webkit/WebView;[I)V
    .registers 4

    .prologue
    .line 1590
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$4;->this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$4;->val$web:Landroid/webkit/WebView;

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$4;->val$interfaceOriginal:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$4;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;
    .registers 2

    .prologue
    .line 1590
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$4;->this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    return-object v0
.end method


# virtual methods
.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .registers 9

    .prologue
    const/4 v0, 0x1

    .line 1598
    const/4 v1, 0x4

    if-ne p2, v1, :cond_19

    .line 1599
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    if-ne v1, v0, :cond_19

    .line 1601
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$4;->val$web:Landroid/webkit/WebView;

    .line 1602
    const-string v2, "(function(){if(window.JDMBack){window.JDMBack();return \'handled\';}return \'close\';})()"

    .line 1606
    new-instance v3, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$4$1;

    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$4;->val$interfaceOriginal:[I

    invoke-direct {v3, p0, v4}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$4$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$4;[I)V

    .line 1601
    invoke-virtual {v1, v2, v3}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 1627
    :goto_18
    return v0

    :cond_19
    const/4 v0, 0x0

    goto :goto_18
.end method

###### Class com.jatodoshackers.returnsffh4v151.TutorialActivity.AnonymousClass4.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.TutorialActivity$4$1)
.class Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$4$1;
.super Ljava/lang/Object;
.source "TutorialActivity.java"

# interfaces
.implements Landroid/webkit/ValueCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$4;->onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/webkit/ValueCallback",
        "<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$4;

.field private final synthetic val$interfaceOriginal:[I


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$4;[I)V
    .registers 3

    .prologue
    .line 1606
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$4$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$4;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$4$1;->val$interfaceOriginal:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onReceiveValue(Ljava/lang/Object;)V
    .registers 2

    .prologue
    .line 1
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$4$1;->onReceiveValue(Ljava/lang/String;)V

    return-void
.end method

.method public onReceiveValue(Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 1609
    if-eqz p1, :cond_a

    const-string v0, "close"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_38

    .line 1610
    :cond_a
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$4$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$4;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$4;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$4;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 1611
    const/16 v1, 0x400

    .line 1610
    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 1614
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$4$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$4;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$4;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$4;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 1615
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$4$1;->val$interfaceOriginal:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    .line 1614
    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 1618
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$4$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$4;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$4;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$4;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->finish()V

    .line 1620
    :cond_38
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.TutorialActivity.AnonymousClass5 (com.jatodoshackers.returnsffh4v151.TutorialActivity$5)
.class Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;
.super Ljava/lang/Object;
.source "TutorialActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

.field private final synthetic val$web:Landroid/webkit/WebView;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;Landroid/webkit/WebView;)V
    .registers 3

    .prologue
    .line 1631
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;->val$web:Landroid/webkit/WebView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;
    .registers 2

    .prologue
    .line 1631
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    return-object v0
.end method


# virtual methods
.method public run()V
    .registers 7

    .prologue
    const/4 v1, 0x0

    .line 1636
    const-string v2, "<!doctype html><html><head><meta name=\'viewport\' content=\'width=device-width,initial-scale=1\'><style>*{box-sizing:border-box}body{margin:0;min-height:100vh;display:flex;align-items:center;justify-content:center;background:#02050d;color:#fff;font-family:Arial;text-align:center;overflow:hidden}.grid{position:fixed;inset:0;background-image:linear-gradient(rgba(0,255,179,.05) 1px,transparent 1px),linear-gradient(90deg,rgba(0,216,255,.05) 1px,transparent 1px);background-size:28px 28px}.box{position:relative;z-index:2;padding:25px}.loader{width:62px;height:62px;margin:0 auto 22px;border:3px solid rgba(255,255,255,.12);border-top-color:#00ffb3;border-right-color:#00d8ff;border-radius:50%;animation:girar .75s linear infinite;box-shadow:0 0 30px rgba(0,255,179,.25)}@keyframes girar{to{transform:rotate(360deg)}}h2{margin:0 0 8px;font-size:21px;color:#00ffb3;letter-spacing:2px}p{margin:0;color:#8fa5ba;font-size:14px}</style></head><body><div class=\'grid\'></div><div class=\'box\'><div class=\'loader\'></div><h2>JATO SYSTEM</h2><p>Conectando ao tutorial online...</p></div></body></html>"

    .line 1660
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;->val$web:Landroid/webkit/WebView;

    .line 1663
    const-string v3, "text/html"

    .line 1664
    const-string v4, "UTF-8"

    move-object v5, v1

    .line 1660
    invoke-virtual/range {v0 .. v5}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1668
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;->val$web:Landroid/webkit/WebView;

    invoke-direct {v1, p0, v2}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;Landroid/webkit/WebView;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2637
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 2638
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.TutorialActivity.AnonymousClass5.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.TutorialActivity$5$1)
.class Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;
.super Ljava/lang/Object;
.source "TutorialActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;

.field private final synthetic val$web:Landroid/webkit/WebView;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;Landroid/webkit/WebView;)V
    .registers 3

    .prologue
    .line 1668
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;->val$web:Landroid/webkit/WebView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;
    .registers 2

    .prologue
    .line 1668
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;

    return-object v0
.end method


# virtual methods
.method public run()V
    .registers 10

    .prologue
    const/4 v7, 0x1

    const/4 v3, 0x0

    const/4 v0, 0x0

    .line 1671
    .line 1674
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    .line 1676
    const/4 v2, 0x2

    new-array v6, v2, [Ljava/lang/String;

    .line 1677
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "https://ronaldomods1.github.io/tutorialandroid/?v="

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v6, v0

    .line 1678
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "https://raw.githubusercontent.com/ronaldomods1/tutorialandroid/main/index.html?v="

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1679
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1678
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v6, v7

    move v1, v0

    move-object v2, v3

    .line 1682
    :goto_32
    array-length v0, v6

    if-lt v1, v0, :cond_46

    .line 1765
    :cond_35
    :goto_35
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v0

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;

    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;->val$web:Landroid/webkit/WebView;

    invoke-direct {v1, p0, v3, v2, v4}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;Lorg/json/JSONObject;Ljava/lang/Exception;Landroid/webkit/WebView;)V

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2636
    return-void

    .line 1687
    :cond_46
    :try_start_46
    new-instance v0, Ljava/net/URL;

    aget-object v4, v6, v1

    invoke-direct {v0, v4}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    .line 1686
    check-cast v0, Ljava/net/HttpURLConnection;
    :try_end_53
    .catch Ljava/lang/Exception; {:try_start_46 .. :try_end_53} :catch_124
    .catchall {:try_start_46 .. :try_end_53} :catchall_121

    .line 1689
    :try_start_53
    const-string v4, "GET"

    invoke-virtual {v0, v4}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 1690
    const/16 v4, 0x3a98

    invoke-virtual {v0, v4}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 1691
    const/16 v4, 0x61a8

    invoke-virtual {v0, v4}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 1692
    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 1694
    const-string v4, "User-Agent"

    .line 1695
    const-string v5, "JatoSystem-Tutorial/3.0"

    .line 1693
    invoke-virtual {v0, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1698
    const-string v4, "Accept"

    .line 1699
    const-string v5, "application/json,text/plain,*/*"

    .line 1697
    invoke-virtual {v0, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1702
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4

    .line 1704
    const/16 v5, 0xc8

    if-lt v4, v5, :cond_80

    const/16 v5, 0x12c

    if-lt v4, v5, :cond_9f

    .line 1705
    :cond_80
    new-instance v2, Ljava/io/IOException;

    .line 1706
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v7, "Erro HTTP: "

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1705
    invoke-direct {v2, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_95
    .catch Ljava/lang/Exception; {:try_start_53 .. :try_end_95} :catch_95
    .catchall {:try_start_53 .. :try_end_95} :catchall_f2

    .line 1753
    :catch_95
    move-exception v2

    .line 1756
    :goto_96
    if-eqz v0, :cond_9b

    .line 1757
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 1682
    :cond_9b
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_32

    .line 1711
    :cond_9f
    :try_start_9f
    new-instance v4, Ljava/io/BufferedReader;

    .line 1712
    new-instance v5, Ljava/io/InputStreamReader;

    .line 1713
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v7

    .line 1714
    const-string v8, "UTF-8"

    .line 1712
    invoke-direct {v5, v7, v8}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 1711
    invoke-direct {v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 1718
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 1721
    :goto_b4
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_fa

    .line 1725
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    .line 1727
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 1729
    const-string v5, "\ufeff"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_128

    .line 1730
    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    move-object v5, v4

    .line 1733
    :goto_d7
    const-string v4, "["

    invoke-virtual {v5, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_10a

    .line 1735
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4, v5}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 1737
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-nez v5, :cond_fe

    .line 1738
    new-instance v2, Lorg/json/JSONException;

    .line 1739
    const-string v4, "A lista online est\u00e1 vazia."

    .line 1738
    invoke-direct {v2, v4}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_f2
    .catch Ljava/lang/Exception; {:try_start_9f .. :try_end_f2} :catch_95
    .catchall {:try_start_9f .. :try_end_f2} :catchall_f2

    .line 1755
    :catchall_f2
    move-exception v1

    move-object v3, v0

    .line 1756
    :goto_f4
    if-eqz v3, :cond_f9

    .line 1757
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 1759
    :cond_f9
    throw v1

    .line 1722
    :cond_fa
    :try_start_fa
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_b4

    .line 1743
    :cond_fe
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;
    :try_end_102
    .catch Ljava/lang/Exception; {:try_start_fa .. :try_end_102} :catch_95
    .catchall {:try_start_fa .. :try_end_102} :catchall_f2

    move-result-object v3

    .line 1756
    :goto_103
    if-eqz v0, :cond_35

    .line 1757
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    goto/16 :goto_35

    .line 1744
    :cond_10a
    :try_start_10a
    const-string v4, "{"

    invoke-virtual {v5, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_119

    .line 1745
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    move-object v3, v4

    .line 1746
    goto :goto_103

    .line 1747
    :cond_119
    new-instance v2, Lorg/json/JSONException;

    .line 1748
    const-string v4, "O arquivo online n\u00e3o cont\u00e9m JSON v\u00e1lido."

    .line 1747
    invoke-direct {v2, v4}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_121
    .catch Ljava/lang/Exception; {:try_start_10a .. :try_end_121} :catch_95
    .catchall {:try_start_10a .. :try_end_121} :catchall_f2

    .line 1755
    :catchall_121
    move-exception v0

    move-object v1, v0

    goto :goto_f4

    .line 1753
    :catch_124
    move-exception v2

    move-object v0, v3

    goto/16 :goto_96

    :cond_128
    move-object v5, v4

    goto :goto_d7
.end method

###### Class com.jatodoshackers.returnsffh4v151.TutorialActivity.AnonymousClass5.AnonymousClass1.RunnableC02911 (com.jatodoshackers.returnsffh4v151.TutorialActivity$5$1$1)
.class Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;
.super Ljava/lang/Object;
.source "TutorialActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;

.field private final synthetic val$erroFinal:Ljava/lang/Exception;

.field private final synthetic val$resultado:Lorg/json/JSONObject;

.field private final synthetic val$web:Landroid/webkit/WebView;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;Lorg/json/JSONObject;Ljava/lang/Exception;Landroid/webkit/WebView;)V
    .registers 5

    .prologue
    .line 1765
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;->val$resultado:Lorg/json/JSONObject;

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;->val$erroFinal:Ljava/lang/Exception;

    iput-object p4, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;->val$web:Landroid/webkit/WebView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;
    .registers 2

    .prologue
    .line 1765
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;

    return-object v0
.end method


# virtual methods
.method public run()V
    .registers 15

    .prologue
    const/high16 v13, 0x3f800000    # 1.0f

    const/16 v9, 0x11

    const/4 v12, -0x2

    const/4 v11, -0x1

    const/4 v10, 0x1

    .line 1768
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;->val$resultado:Lorg/json/JSONObject;

    if-nez v0, :cond_26

    .line 1769
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;->val$erroFinal:Ljava/lang/Exception;

    if-eqz v0, :cond_18

    .line 1771
    const-string v0, "JATO_TUTORIAL"

    .line 1772
    const-string v1, "Erro ao carregar tutorial"

    .line 1773
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;->val$erroFinal:Ljava/lang/Exception;

    .line 1770
    invoke-static {v0, v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1778
    :cond_18
    const-string v2, "<!doctype html><html><head><meta name=\'viewport\' content=\'width=device-width,initial-scale=1\'><style>*{box-sizing:border-box}body{margin:0;min-height:100vh;display:flex;align-items:center;justify-content:center;padding:22px;background:#02050d;color:#fff;font-family:Arial;text-align:center}.card{width:100%;max-width:440px;padding:26px 20px;border-radius:22px;background:#07111d;border:1px solid #17364d;box-shadow:0 0 38px rgba(0,216,255,.12)}.icon{width:72px;height:72px;margin:0 auto 18px;display:flex;align-items:center;justify-content:center;border-radius:50%;border:2px solid #ff3d71;color:#ff3d71;font-size:34px;box-shadow:0 0 24px rgba(255,61,113,.25)}h2{margin:0 0 10px}p{margin:0 0 20px;color:#8fa5ba;line-height:1.6}button{width:100%;padding:15px;margin-top:10px;border-radius:14px;border:0;font-weight:bold;font-size:14px;color:#03100d;background:linear-gradient(90deg,#00ffb3,#00d8ff)}.back{color:#fff;background:#0a1725;border:1px solid #17364d}</style></head><body><div class=\'card\'><div class=\'icon\'>!</div><h2>FALHA NA CONEX\u00c3O</h2><p>Verifique sua internet e confirme se o arquivo index.html est\u00e1 publicado no reposit\u00f3rio tutorialandroid.</p><button onclick=\'Aplicativo.recarregar()\'>TENTAR NOVAMENTE</button><button class=\'back\' onclick=\'Aplicativo.fechar()\'>VOLTAR AO APLICATIVO</button></div></body></html>"

    .line 1805
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;->val$web:Landroid/webkit/WebView;

    .line 1806
    const/4 v1, 0x0

    .line 1808
    const-string v3, "text/html"

    .line 1809
    const-string v4, "UTF-8"

    .line 1810
    const/4 v5, 0x0

    .line 1805
    invoke-virtual/range {v0 .. v5}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2634
    :cond_25
    :goto_25
    return-void

    .line 1823
    :cond_26
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;->val$resultado:Lorg/json/JSONObject;

    .line 1824
    const-string v1, "modo"

    .line 1825
    const-string v2, "online"

    .line 1823
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1826
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 1828
    const-string v1, "update"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_352

    .line 1831
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 1834
    new-instance v1, Landroid/app/Dialog;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;

    invoke-static {v2}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;

    move-result-object v2

    invoke-static {v2}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 1836
    invoke-virtual {v1, v10}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 1840
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 1841
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 1844
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;

    invoke-static {v3}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;

    move-result-object v3

    invoke-static {v3}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1846
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1850
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1852
    const/high16 v3, 0x41a00000    # 20.0f

    mul-float/2addr v3, v0

    float-to-int v3, v3

    .line 1854
    invoke-virtual {v2, v3, v3, v3, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1862
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;

    invoke-static {v4}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;

    move-result-object v4

    invoke-static {v4}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1864
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1868
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1872
    const/high16 v4, 0x41b00000    # 22.0f

    mul-float/2addr v4, v0

    float-to-int v4, v4

    .line 1873
    const/high16 v5, 0x41c00000    # 24.0f

    mul-float/2addr v5, v0

    float-to-int v5, v5

    .line 1875
    invoke-virtual {v3, v4, v5, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1883
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1886
    const-string v5, "#07111D"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    .line 1885
    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1889
    const/high16 v5, 0x41b00000    # 22.0f

    mul-float/2addr v5, v0

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1891
    mul-float v5, v13, v0

    float-to-int v5, v5

    .line 1892
    const-string v6, "#1E4359"

    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v6

    .line 1890
    invoke-virtual {v4, v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1895
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x10

    if-lt v5, v6, :cond_33f

    .line 1896
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1901
    :goto_cf
    const/high16 v4, 0x41900000    # 18.0f

    mul-float/2addr v4, v0

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 1904
    new-instance v4, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;

    invoke-static {v5}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;

    move-result-object v5

    invoke-static {v5}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1907
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;->val$resultado:Lorg/json/JSONObject;

    .line 1908
    const-string v6, "update_badge"

    .line 1909
    const-string v7, "\u25cf  GRAVANDO"

    .line 1907
    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1906
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1914
    const-string v5, "#FF5C7A"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    .line 1913
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1917
    const/high16 v5, 0x41300000    # 11.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1918
    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 1920
    sget-object v5, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    .line 1919
    invoke-virtual {v4, v5, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 1925
    const/high16 v5, 0x41500000    # 13.0f

    mul-float/2addr v5, v0

    float-to-int v5, v5

    .line 1926
    const/high16 v6, 0x40e00000    # 7.0f

    mul-float/2addr v6, v0

    float-to-int v6, v6

    .line 1927
    const/high16 v7, 0x41500000    # 13.0f

    mul-float/2addr v7, v0

    float-to-int v7, v7

    .line 1928
    const/high16 v8, 0x40e00000    # 7.0f

    mul-float/2addr v8, v0

    float-to-int v8, v8

    .line 1924
    invoke-virtual {v4, v5, v6, v7, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1932
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1935
    const-string v6, "#22101A"

    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v6

    .line 1934
    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1938
    const/high16 v6, 0x42480000    # 50.0f

    mul-float/2addr v6, v0

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1940
    mul-float v6, v13, v0

    float-to-int v6, v6

    .line 1941
    const-string v7, "#713044"

    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    .line 1939
    invoke-virtual {v5, v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1944
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x10

    if-lt v6, v7, :cond_344

    .line 1945
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1951
    :goto_143
    new-instance v5, Landroid/view/animation/AlphaAnimation;

    const v6, 0x3ed70a3d    # 0.42f

    invoke-direct {v5, v13, v6}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    .line 1953
    const-wide/16 v6, 0x352

    invoke-virtual {v5, v6, v7}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    .line 1955
    const/4 v6, 0x2

    .line 1954
    invoke-virtual {v5, v6}, Landroid/view/animation/AlphaAnimation;->setRepeatMode(I)V

    .line 1957
    invoke-virtual {v5, v11}, Landroid/view/animation/AlphaAnimation;->setRepeatCount(I)V

    .line 1961
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->startAnimation(Landroid/view/animation/Animation;)V

    .line 1964
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1969
    const/high16 v6, 0x41900000    # 18.0f

    mul-float/2addr v6, v0

    float-to-int v6, v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1970
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1971
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1974
    new-instance v4, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;

    invoke-static {v5}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;

    move-result-object v5

    invoke-static {v5}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1976
    const-string v5, "\u25b6"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1977
    const/high16 v5, 0x41c80000    # 25.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1979
    const-string v5, "#00FFB3"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    .line 1978
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1981
    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 1984
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1986
    invoke-virtual {v5, v10}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 1991
    const-string v6, "#081B20"

    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v6

    .line 1990
    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1995
    mul-float v6, v13, v0

    float-to-int v6, v6

    .line 1996
    const-string v7, "#247B69"

    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    .line 1994
    invoke-virtual {v5, v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1999
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x10

    if-lt v6, v7, :cond_349

    .line 2000
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2006
    :goto_1b6
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    .line 2007
    const/high16 v6, 0x42940000    # 74.0f

    mul-float/2addr v6, v0

    float-to-int v6, v6

    .line 2008
    const/high16 v7, 0x42940000    # 74.0f

    mul-float/2addr v7, v0

    float-to-int v7, v7

    .line 2006
    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2011
    const/high16 v6, 0x41900000    # 18.0f

    mul-float/2addr v6, v0

    float-to-int v6, v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 2012
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2013
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2016
    new-instance v4, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;

    invoke-static {v5}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;

    move-result-object v5

    invoke-static {v5}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2019
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;->val$resultado:Lorg/json/JSONObject;

    .line 2020
    const-string v6, "update_titulo"

    .line 2021
    const-string v7, "TUTORIAL EM ATUALIZA\u00c7\u00c3O"

    .line 2019
    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 2018
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2025
    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2029
    const/high16 v5, 0x41b00000    # 22.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2030
    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 2032
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 2031
    invoke-virtual {v4, v5, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 2037
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2042
    const/high16 v6, 0x41200000    # 10.0f

    mul-float/2addr v6, v0

    float-to-int v6, v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 2043
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2044
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2047
    new-instance v4, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;

    invoke-static {v5}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;

    move-result-object v5

    invoke-static {v5}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2050
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;->val$resultado:Lorg/json/JSONObject;

    .line 2051
    const-string v6, "update_texto"

    .line 2052
    const-string v7, "O v\u00eddeo do tutorial est\u00e1 sendo gravado agora. Enquanto finalizamos a grava\u00e7\u00e3o, o tutorial ficar\u00e1 temporariamente indispon\u00edvel. Volte em breve."

    .line 2050
    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 2049
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2059
    const-string v5, "#9DB1C4"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    .line 2058
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2062
    const/high16 v5, 0x41600000    # 14.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2063
    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 2064
    const/4 v5, 0x0

    const v6, 0x3f970a3d    # 1.18f

    invoke-virtual {v4, v5, v6}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 2067
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2072
    const/high16 v6, 0x41800000    # 16.0f

    mul-float/2addr v6, v0

    float-to-int v6, v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 2073
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2074
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2077
    new-instance v4, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;

    invoke-static {v5}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;

    move-result-object v5

    invoke-static {v5}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2080
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;->val$resultado:Lorg/json/JSONObject;

    .line 2081
    const-string v6, "update_status"

    .line 2082
    const-string v7, "STATUS: V\u00cdDEO EM PRODU\u00c7\u00c3O"

    .line 2080
    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 2079
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2087
    const-string v5, "#00D8FF"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    .line 2086
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2090
    const/high16 v5, 0x41300000    # 11.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2091
    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 2093
    sget-object v5, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    .line 2092
    invoke-virtual {v4, v5, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 2098
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2103
    const/high16 v6, 0x41b00000    # 22.0f

    mul-float/2addr v6, v0

    float-to-int v6, v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 2104
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2105
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2108
    new-instance v4, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;

    invoke-static {v5}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;

    move-result-object v5

    invoke-static {v5}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2111
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;->val$resultado:Lorg/json/JSONObject;

    .line 2112
    const-string v6, "update_botao"

    .line 2113
    const-string v7, "SAIR"

    .line 2111
    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 2110
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2118
    const-string v5, "#02110D"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    .line 2117
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2121
    const/high16 v5, 0x41600000    # 14.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2122
    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 2124
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 2123
    invoke-virtual {v4, v5, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 2129
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    .line 2130
    sget-object v6, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    .line 2131
    const/4 v7, 0x2

    new-array v7, v7, [I

    const/4 v8, 0x0

    .line 2132
    const-string v9, "#00FFB3"

    invoke-static {v9}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v9

    aput v9, v7, v8

    .line 2133
    const-string v8, "#00D8FF"

    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v8

    aput v8, v7, v10

    .line 2129
    invoke-direct {v5, v6, v7}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 2137
    const/high16 v6, 0x41600000    # 14.0f

    mul-float/2addr v6, v0

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2139
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x10

    if-lt v6, v7, :cond_34e

    .line 2140
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2146
    :goto_2f0
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    .line 2148
    const/high16 v6, 0x42500000    # 52.0f

    mul-float/2addr v0, v6

    float-to-int v0, v0

    .line 2146
    invoke-direct {v5, v11, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2151
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2152
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2155
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2160
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2161
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2163
    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 2166
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1$1;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;->val$web:Landroid/webkit/WebView;

    invoke-direct {v0, p0, v1, v2}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;Landroid/app/Dialog;Landroid/webkit/WebView;)V

    .line 2165
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2194
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 2197
    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 2199
    if-eqz v0, :cond_25

    .line 2201
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    .line 2202
    const/4 v2, 0x0

    .line 2201
    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    .line 2200
    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 2207
    const/4 v1, 0x2

    .line 2206
    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 2211
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 2213
    iput v11, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 2216
    iput v12, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 2219
    const v2, 0x3f5c28f6    # 0.86f

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    .line 2220
    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    goto/16 :goto_25

    .line 1898
    :cond_33f
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_cf

    .line 1947
    :cond_344
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_143

    .line 2002
    :cond_349
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_1b6

    .line 2142
    :cond_34e
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_2f0

    .line 2228
    :cond_352
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;->val$resultado:Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "</"

    const-string v2, "<\\/"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 2230
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 2231
    const-string v1, "<!DOCTYPE html>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2232
    const-string v1, "<html lang=\"pt-BR\">\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2233
    const-string v1, "<head>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2234
    const-string v1, "<meta charset=\"UTF-8\">\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2235
    const-string v1, "<meta name=\"viewport\" content=\"width=device-width,initial-scale=1,maximum-scale=1,user-scalable=no,viewport-fit=cover\">\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2236
    const-string v1, "<style>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2237
    const-string v1, "*{box-sizing:border-box;-webkit-tap-highlight-color:transparent}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2238
    const-string v1, ":root{\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2239
    const-string v1, "  --bg:#02050d;--card:#07111d;--card2:#0a1725;--line:#16364d;\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2240
    const-string v1, "  --green:#00ffb3;--cyan:#00d8ff;--pink:#ff3d71;--purple:#9c63ff;\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2241
    const-string v1, "  --text:#f4f9ff;--muted:#8fa5ba;--gold:#ffd166;\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2242
    const-string v1, "}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2243
    const-string v1, "html{scroll-behavior:smooth;background:var(--bg)}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2244
    const-string v1, "body{margin:0;min-height:100vh;background:radial-gradient(circle at 50% -10%,#09263a 0,#02050d 38%);color:var(--text);font-family:Arial,Helvetica,sans-serif;overflow-x:hidden}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2245
    const-string v1, "body.lock{overflow:hidden;touch-action:none}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2246
    const-string v1, "body:before{content:\'\';position:fixed;inset:0;z-index:-4;background-image:linear-gradient(rgba(0,255,179,.035) 1px,transparent 1px),linear-gradient(90deg,rgba(0,216,255,.035) 1px,transparent 1px);background-size:28px 28px}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2247
    const-string v1, ".scan{position:fixed;left:0;right:0;top:-140px;height:110px;z-index:-3;background:linear-gradient(transparent,rgba(0,255,179,.065),transparent);animation:scan 7s linear infinite;pointer-events:none}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2248
    const-string v1, "@keyframes scan{to{transform:translateY(130vh)}}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2249
    const-string v1, ".orb{position:fixed;border-radius:50%;filter:blur(50px);opacity:.16;pointer-events:none;z-index:-2;animation:float 8s ease-in-out infinite}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2250
    const-string v1, ".orb.one{width:190px;height:190px;background:var(--green);top:18%;left:-80px}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2251
    const-string v1, ".orb.two{width:220px;height:220px;background:var(--purple);right:-110px;top:52%;animation-delay:-3s}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2252
    const-string v1, "@keyframes float{50%{transform:translateY(-25px) scale(1.08)}}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2253
    const-string v1, ".toolbar{position:sticky;top:0;z-index:60;display:flex;align-items:center;gap:12px;padding:12px 14px;background:rgba(2,5,13,.94);border-bottom:1px solid rgba(0,255,179,.18);backdrop-filter:blur(14px);box-shadow:0 8px 25px rgba(0,0,0,.35)}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2254
    const-string v1, ".back{width:44px;height:44px;flex:0 0 44px;display:flex;align-items:center;justify-content:center;padding:0;border-radius:14px;border:1px solid rgba(0,255,179,.38);background:linear-gradient(145deg,#0a1a29,#06101c);box-shadow:inset 0 0 18px rgba(0,255,179,.07),0 0 18px rgba(0,255,179,.08)}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2255
    const-string v1, ".back svg{width:22px;height:22px;display:block;stroke:var(--green);stroke-width:2.25;stroke-linecap:round;stroke-linejoin:round;fill:none;transform:translateX(-1px)}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2256
    const-string v1, ".toolbarText{min-width:0;flex:1}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2257
    const-string v1, ".toolbarTitle{font-size:16px;font-weight:900;letter-spacing:1.5px;color:var(--green);text-shadow:0 0 14px rgba(0,255,179,.45)}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2258
    const-string v1, ".toolbarSub{margin-top:4px;font-size:10px;color:var(--muted);letter-spacing:.7px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2259
    const-string v1, ".online{width:10px;height:10px;border-radius:50%;background:var(--green);box-shadow:0 0 14px var(--green);animation:pulse 1.4s infinite}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2260
    const-string v1, "@keyframes pulse{50%{opacity:.35;transform:scale(.75)}}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2261
    const-string v1, ".container{width:100%;max-width:780px;margin:auto;padding:17px 15px 34px}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2262
    const-string v1, ".reveal{opacity:0;transform:translateY(18px);animation:reveal .65s cubic-bezier(.2,.8,.2,1) forwards}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2263
    const-string v1, ".reveal:nth-child(2){animation-delay:.06s}.reveal:nth-child(3){animation-delay:.12s}.reveal:nth-child(4){animation-delay:.18s}.reveal:nth-child(5){animation-delay:.24s}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2264
    const-string v1, "@keyframes reveal{to{opacity:1;transform:none}}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2265
    const-string v1, ".card{position:relative;overflow:hidden;padding:19px;margin-bottom:15px;border-radius:21px;background:linear-gradient(145deg,rgba(9,23,37,.98),rgba(4,11,20,.98));border:1px solid var(--line);box-shadow:0 18px 38px rgba(0,0,0,.26)}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2266
    const-string v1, ".card:before{content:\'\';position:absolute;left:0;top:0;width:90px;height:2px;background:linear-gradient(90deg,var(--green),transparent)}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2267
    const-string v1, ".hero{padding:23px 19px;border-color:rgba(0,255,179,.3);background:radial-gradient(circle at top right,rgba(0,216,255,.12),transparent 42%),linear-gradient(145deg,#071a29,#040b14)}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2268
    const-string v1, ".terminal{font:11px monospace;color:var(--green);letter-spacing:.8px;margin-bottom:12px}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2269
    const-string v1, ".badge{display:inline-flex;align-items:center;gap:7px;padding:7px 11px;margin-bottom:13px;border-radius:50px;font-size:10px;font-weight:900;letter-spacing:1px;border:1px solid rgba(255,61,113,.5);color:#ff83a3;background:rgba(255,61,113,.1)}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2270
    const-string v1, ".badge.green{border-color:rgba(0,255,179,.38);color:var(--green);background:rgba(0,255,179,.08)}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2271
    const-string v1, ".badge.cyan{border-color:rgba(0,216,255,.38);color:var(--cyan);background:rgba(0,216,255,.08)}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2272
    const-string v1, ".badge.purple{border-color:rgba(156,99,255,.45);color:#c6a7ff;background:rgba(156,99,255,.1)}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2273
    const-string v1, "h1{margin:0 0 11px;font-size:27px;line-height:1.12}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2274
    const-string v1, "h2{margin:0 0 9px;font-size:20px;line-height:1.25}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2275
    const-string v1, "p{margin:0;color:var(--muted);font-size:14px;line-height:1.62}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2276
    const-string v1, ".sectionTitle{margin:19px 2px 11px;font:700 13px monospace;color:var(--green);letter-spacing:1px}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2277
    const-string v1, ".versions{display:flex;gap:9px;overflow-x:auto;padding:0 1px 13px;scrollbar-width:none}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2278
    const-string v1, ".versions::-webkit-scrollbar{display:none}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2279
    const-string v1, ".version{flex:0 0 auto;padding:13px 15px;border-radius:13px;border:1px solid var(--line);background:#071321;color:#849ab2;font:700 12px monospace}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2280
    const-string v1, ".version.active{color:#03120e;border-color:var(--green);background:linear-gradient(90deg,var(--green),var(--cyan));box-shadow:0 0 22px rgba(0,255,179,.24)}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2281
    const-string v1, ".level{display:inline-block;margin:2px 0 13px;padding:6px 9px;border-radius:8px;font:10px monospace;color:var(--gold);background:rgba(255,209,102,.07);border:1px solid rgba(255,209,102,.25)}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2282
    const-string v1, ".step{display:flex;gap:12px;align-items:flex-start;margin-top:15px}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2283
    const-string v1, ".number{width:34px;height:34px;flex:0 0 34px;display:flex;align-items:center;justify-content:center;border-radius:10px;background:#061b1c;border:1px solid rgba(0,255,179,.35);color:var(--green);font:700 12px monospace;box-shadow:inset 0 0 13px rgba(0,255,179,.08)}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2284
    const-string v1, ".stepText{padding-top:4px;font-size:14px;line-height:1.55;color:#dce9f4}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2285
    const-string v1, ".note{display:none;margin-top:17px;padding:13px;border-radius:13px;border:1px solid rgba(255,209,102,.27);background:rgba(255,209,102,.06);color:var(--gold);font-size:13px;line-height:1.55}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2286
    const-string v1, ".method{border-color:rgba(0,216,255,.3);background:radial-gradient(circle at top right,rgba(0,216,255,.11),transparent 42%),linear-gradient(145deg,#071521,#050d17)}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2287
    const-string v1, ".zicon{width:58px;height:58px;display:flex;align-items:center;justify-content:center;margin-bottom:14px;border-radius:17px;background:linear-gradient(145deg,var(--green),var(--cyan));color:#03110e;font-size:27px;font-weight:900;box-shadow:0 0 28px rgba(0,216,255,.22)}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2288
    const-string v1, ".methodNote{margin-top:14px;padding:12px;border-left:3px solid var(--cyan);border-radius:5px 12px 12px 5px;background:rgba(0,216,255,.055);color:#c6f2ff;font-size:13px;line-height:1.55}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2289
    const-string v1, ".playerCard{border-color:rgba(0,255,179,.3)}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2290
    const-string v1, ".playerShell{position:relative;margin-top:15px;overflow:hidden;border-radius:18px;border:1px solid rgba(0,255,179,.28);background:#000;box-shadow:0 0 34px rgba(0,255,179,.1);isolation:isolate;transition:border-radius .25s ease,box-shadow .25s ease}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2291
    const-string v1, ".stage{position:relative;width:100%;aspect-ratio:16/9;min-height:220px;background:radial-gradient(circle at 50% 50%,#0b2030,#000 72%);overflow:hidden;display:flex;align-items:center;justify-content:center}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2292
    const-string v1, "video{position:absolute;inset:0;display:block;width:100%;height:100%;object-fit:contain;background:#000;z-index:1}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2293
    const-string v1, ".videoGlow{position:absolute;inset:-25%;z-index:0;background:radial-gradient(circle,rgba(0,216,255,.12),transparent 58%);animation:videoGlow 4s ease-in-out infinite;pointer-events:none}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2294
    const-string v1, "@keyframes videoGlow{50%{opacity:.45;transform:scale(1.08)}}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2295
    const-string v1, ".playerOverlay{position:absolute;inset:0;z-index:6;display:flex;flex-direction:column;justify-content:space-between;opacity:1;transition:opacity .22s ease;background:linear-gradient(180deg,rgba(0,0,0,.72) 0,transparent 26%,transparent 54%,rgba(0,0,0,.86) 100%);pointer-events:none}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2296
    const-string v1, ".playerShell.playing:not(.showControls) .playerOverlay{opacity:0}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2297
    const-string v1, ".playerShell.playing:not(.showControls) .centerPlay{opacity:0;transform:translate(-50%,-50%) scale(.86);pointer-events:none}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2298
    const-string v1, ".playerTop{display:flex;align-items:center;justify-content:space-between;gap:10px;padding:12px 12px 22px;pointer-events:none}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2299
    const-string v1, ".playerBrand{min-width:0;display:flex;align-items:center;gap:8px;font:700 11px monospace;color:var(--green);letter-spacing:1.1px;text-shadow:0 0 12px rgba(0,255,179,.6)}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2300
    const-string v1, ".playerBrand:before{content:\'\';width:8px;height:8px;border-radius:50%;background:var(--green);box-shadow:0 0 12px var(--green)}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2301
    const-string v1, ".playerTopActions{display:flex;gap:8px;pointer-events:auto}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2302
    const-string v1, ".topAction{width:40px;height:40px;display:none;align-items:center;justify-content:center;padding:0;border-radius:13px;border:1px solid rgba(255,255,255,.18);background:rgba(5,14,23,.82);backdrop-filter:blur(10px);color:#fff;box-shadow:0 8px 20px rgba(0,0,0,.28)}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2303
    const-string v1, ".topAction svg{width:20px;height:20px;stroke:currentColor;stroke-width:2.1;fill:none;stroke-linecap:round;stroke-linejoin:round}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2304
    const-string v1, ".centerPlay{position:absolute;left:50%;top:50%;z-index:8;transform:translate(-50%,-50%);width:72px;height:72px;display:flex;align-items:center;justify-content:center;padding:0;border-radius:50%;border:1px solid rgba(0,255,179,.62);background:rgba(2,8,14,.78);box-shadow:0 0 35px rgba(0,255,179,.3),inset 0 0 22px rgba(0,216,255,.08);backdrop-filter:blur(9px);transition:.2s ease;color:var(--green)}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2305
    const-string v1, ".centerPlay:active{transform:translate(-50%,-50%) scale(.92)}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2306
    const-string v1, ".centerPlay svg{width:31px;height:31px;fill:currentColor;margin-left:4px}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2307
    const-string v1, ".buffering{position:absolute;left:50%;top:50%;z-index:9;transform:translate(-50%,-50%);width:56px;height:56px;border:3px solid rgba(255,255,255,.15);border-top-color:var(--green);border-right-color:var(--cyan);border-radius:50%;animation:spin .75s linear infinite;display:none;pointer-events:none;box-shadow:0 0 24px rgba(0,255,179,.18)}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2308
    const-string v1, "@keyframes spin{to{transform:translate(-50%,-50%) rotate(360deg)}}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2309
    const-string v1, ".playerError{position:absolute;inset:0;z-index:11;display:none;align-items:center;justify-content:center;padding:22px;background:rgba(1,4,9,.94);text-align:center}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2310
    const-string v1, ".playerErrorBox{max-width:360px}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2311
    const-string v1, ".playerErrorIcon{width:58px;height:58px;margin:0 auto 13px;display:flex;align-items:center;justify-content:center;border-radius:50%;border:1px solid rgba(255,61,113,.65);color:var(--pink);font-size:26px;box-shadow:0 0 24px rgba(255,61,113,.18)}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2312
    const-string v1, ".playerErrorText{color:#ffc6d4;font-size:13px;line-height:1.55}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2313
    const-string v1, ".retryVideo{margin-top:14px;padding:11px 15px;border-radius:12px;border:1px solid rgba(0,255,179,.38);background:rgba(0,255,179,.08);color:var(--green);font-weight:900;font-size:12px}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2314
    const-string v1, ".playerBottom{padding:45px 12px 11px;pointer-events:auto}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2315
    const-string v1, ".progressRow{display:grid;grid-template-columns:42px minmax(0,1fr) 42px;align-items:center;gap:8px}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2316
    const-string v1, ".time{font:10px monospace;color:#d9e5ef;text-align:center;text-shadow:0 1px 4px #000}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2317
    const-string v1, ".seek{width:100%;height:5px;appearance:none;-webkit-appearance:none;border-radius:20px;background:linear-gradient(90deg,var(--green) var(--progress,0%),rgba(255,255,255,.25) var(--progress,0%));outline:none;box-shadow:0 0 10px rgba(0,0,0,.25)}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2318
    const-string v1, ".seek::-webkit-slider-thumb{-webkit-appearance:none;width:16px;height:16px;border-radius:50%;background:#fff;border:3px solid var(--green);box-shadow:0 0 12px rgba(0,255,179,.65)}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2319
    const-string v1, ".controlBar{display:flex;align-items:center;justify-content:space-between;gap:10px;margin-top:11px}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2320
    const-string v1, ".controlGroup{display:flex;align-items:center;gap:7px}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2321
    const-string v1, ".control{height:42px;min-width:42px;display:flex;align-items:center;justify-content:center;padding:0 10px;border-radius:13px;border:1px solid rgba(255,255,255,.16);background:rgba(5,17,28,.78);backdrop-filter:blur(10px);color:#fff;box-shadow:0 7px 18px rgba(0,0,0,.2)}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2322
    const-string v1, ".control.primary{width:48px;height:48px;border:0;background:linear-gradient(145deg,var(--green),var(--cyan));color:#03100d;box-shadow:0 0 20px rgba(0,255,179,.22)}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2323
    const-string v1, ".control svg{width:20px;height:20px;stroke:currentColor;stroke-width:2;fill:none;stroke-linecap:round;stroke-linejoin:round}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2324
    const-string v1, ".control.primary svg{fill:currentColor;stroke:none}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2325
    const-string v1, ".control.full svg{width:21px;height:21px}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2326
    const-string v1, ".tip{padding:10px 12px;text-align:center;font-size:10px;color:#70869a;background:linear-gradient(180deg,#06111d,#040a11);border-top:1px solid rgba(255,255,255,.06)}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2327
    const-string v1, ".playerShell.fullscreen{position:fixed;inset:0;width:100vw;height:100vh;height:100dvh;z-index:2147483647;margin:0;border:0;border-radius:0;background:#000;box-shadow:none;display:flex;flex-direction:column;animation:openPlayer .28s cubic-bezier(.2,.8,.2,1)}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2328
    const-string v1, "@keyframes openPlayer{from{opacity:.2;transform:scale(.96)}to{opacity:1;transform:none}}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2329
    const-string v1, ".playerShell.fullscreen .stage{flex:1;width:100%;height:100%;min-height:0;aspect-ratio:auto}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2330
    const-string v1, ".playerShell.fullscreen .topAction{display:flex}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2331
    const-string v1, ".playerShell.fullscreen .tip{display:none}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2332
    const-string v1, ".playerShell.fullscreen .playerTop{padding-top:max(12px,env(safe-area-inset-top))}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2333
    const-string v1, ".playerShell.fullscreen .playerBottom{padding-bottom:max(14px,env(safe-area-inset-bottom))}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2334
    const-string v1, ".playerShell.fullscreen .centerPlay{width:80px;height:80px}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2335
    const-string v1, ".downloadArea{margin-top:14px;padding:14px;border-radius:16px;border:1px solid rgba(0,216,255,.24);background:linear-gradient(145deg,rgba(0,255,179,.055),rgba(0,216,255,.04))}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2336
    const-string v1, ".downloadHead{display:flex;align-items:center;gap:10px;margin-bottom:8px}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2337
    const-string v1, ".downloadIcon{width:42px;height:42px;flex:0 0 42px;display:flex;align-items:center;justify-content:center;border-radius:13px;background:linear-gradient(145deg,var(--green),var(--cyan));color:#03110e;box-shadow:0 0 20px rgba(0,255,179,.18)}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2338
    const-string v1, ".downloadIcon svg{width:22px;height:22px;stroke:currentColor;stroke-width:2.2;fill:none;stroke-linecap:round;stroke-linejoin:round}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2339
    const-string v1, ".downloadTexts{min-width:0;flex:1}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2340
    const-string v1, ".downloadBadge{font:700 9px monospace;color:var(--cyan);letter-spacing:1px;margin-bottom:4px}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2341
    const-string v1, ".downloadTitle{font-size:15px;font-weight:900;color:#f1f8ff;line-height:1.25}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2342
    const-string v1, ".downloadDescription{margin-top:7px;color:#8fa5ba;font-size:12px;line-height:1.5}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2343
    const-string v1, ".downloadBtn{margin-top:12px;width:100%;min-height:52px;border:0;border-radius:14px;display:flex;align-items:center;justify-content:center;gap:9px;padding:12px 15px;background:linear-gradient(90deg,var(--green),var(--cyan));color:#03110e;font-size:13px;font-weight:900;letter-spacing:.45px;box-shadow:0 0 22px rgba(0,255,179,.17);transition:transform .15s ease,filter .15s ease}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2344
    const-string v1, ".downloadBtn:active{transform:scale(.98);filter:brightness(.92)}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2345
    const-string v1, ".downloadBtn svg{width:21px;height:21px;stroke:currentColor;stroke-width:2.2;fill:none;stroke-linecap:round;stroke-linejoin:round}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2346
    const-string v1, ".downloadDest{margin-top:9px;text-align:center;font:9px monospace;color:#5f8096;letter-spacing:.25px;word-break:break-word}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2347
    const-string v1, ".vip{border-color:rgba(156,99,255,.36);background:radial-gradient(circle at top right,rgba(156,99,255,.15),transparent 45%),linear-gradient(145deg,#130d22,#090b17)}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2348
    const-string v1, ".vipNote{margin:13px 0 15px;padding:11px;border-radius:11px;background:rgba(255,255,255,.04);color:#cbbede;font-size:12px;line-height:1.5}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2349
    const-string v1, ".warning{border-color:rgba(255,61,113,.3);background:radial-gradient(circle at top right,rgba(255,61,113,.1),transparent 45%),linear-gradient(145deg,#170b15,#090b14)}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2350
    const-string v1, ".warning p{color:#ffc7d5}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2351
    const-string v1, ".btn{display:flex;align-items:center;justify-content:center;gap:8px;width:100%;min-height:50px;padding:13px 15px;border-radius:14px;border:0;font-size:13px;font-weight:900;letter-spacing:.4px}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2352
    const-string v1, ".btn.primary{background:linear-gradient(90deg,var(--green),var(--cyan));color:#03100d;box-shadow:0 0 22px rgba(0,255,179,.18)}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2353
    const-string v1, ".btn.vipbtn{background:linear-gradient(90deg,#984fff,var(--pink));color:#fff;box-shadow:0 0 25px rgba(152,79,255,.2)}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2354
    const-string v1, ".btn.dark{margin-top:10px;background:#081522;border:1px solid var(--line);color:#b7c6d6}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2355
    const-string v1, ".footer{padding:22px 5px 5px;text-align:center;font-family:monospace}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2356
    const-string v1, ".footer1{font-size:13px;font-weight:bold;color:var(--green);letter-spacing:2px}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2357
    const-string v1, ".footer2{margin-top:6px;font-size:9px;color:#596d82;letter-spacing:1px}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2358
    const-string v1, "@media(max-width:360px){.control{min-width:38px;height:38px;padding:0 8px}.control.primary{width:44px;height:44px}.controlGroup{gap:5px}.playerBottom{padding-left:8px;padding-right:8px}.time{font-size:9px}}\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2359
    const-string v1, "</style>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2360
    const-string v1, "</head>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2361
    const-string v1, "<body>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2362
    const-string v1, "<div class=\"scan\"></div><div class=\"orb one\"></div><div class=\"orb two\"></div>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2363
    const-string v1, "<header class=\"toolbar\">\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2364
    const-string v1, "  <button class=\"back\" onclick=\"Aplicativo.fechar()\" aria-label=\"Voltar\">\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2365
    const-string v1, "    <svg viewBox=\"0 0 24 24\"><path d=\"M14.5 5.5L8 12l6.5 6.5\"/><path d=\"M8.5 12H20\"/></svg>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2366
    const-string v1, "  </button>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2367
    const-string v1, "  <div class=\"toolbarText\"><div id=\"toolbarTitle\" class=\"toolbarTitle\"></div><div id=\"toolbarSub\" class=\"toolbarSub\"></div></div>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2368
    const-string v1, "  <div class=\"online\"></div>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2369
    const-string v1, "</header>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2370
    const-string v1, "<main class=\"container\">\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2371
    const-string v1, "  <section class=\"card hero reveal\">\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2372
    const-string v1, "    <div class=\"terminal\">&gt; SYSTEM_STORAGE_SCAN.EXE</div>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2373
    const-string v1, "    <div id=\"status\" class=\"badge\"></div>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2374
    const-string v1, "    <h1 id=\"mainTitle\"></h1><p id=\"mainSub\"></p>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2375
    const-string v1, "  </section>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2376
    const-string v1, "  <div id=\"selectorTitle\" class=\"sectionTitle reveal\"></div>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2377
    const-string v1, "  <div id=\"versions\" class=\"versions reveal\"></div>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2378
    const-string v1, "  <section class=\"card reveal\">\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2379
    const-string v1, "    <h2 id=\"androidTitle\"></h2><div id=\"androidLevel\" class=\"level\"></div>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2380
    const-string v1, "    <p id=\"androidSummary\"></p><div id=\"androidSteps\"></div><div id=\"androidNote\" class=\"note\"></div>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2381
    const-string v1, "  </section>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2382
    const-string v1, "  <section class=\"card method reveal\">\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2383
    const-string v1, "    <div class=\"zicon\">Z</div><div id=\"methodBadge\" class=\"badge cyan\"></div>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2384
    const-string v1, "    <h2 id=\"methodTitle\"></h2><p id=\"methodText\"></p><div id=\"methodNote\" class=\"methodNote\"></div>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2385
    const-string v1, "  </section>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2386
    const-string v1, "  <section class=\"card playerCard reveal\">\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2387
    const-string v1, "    <div id=\"videoBadge\" class=\"badge green\"></div><h2 id=\"videoTitle\"></h2><p id=\"videoDescription\"></p>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2388
    const-string v1, "    <div id=\"playerShell\" class=\"playerShell showControls\">\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2389
    const-string v1, "      <div id=\"stage\" class=\"stage\">\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2390
    const-string v1, "        <div class=\"videoGlow\"></div>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2391
    const-string v1, "        <video id=\"video\" playsinline webkit-playsinline preload=\"metadata\"></video>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2392
    const-string v1, "        <div id=\"buffering\" class=\"buffering\"></div>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2393
    const-string v1, "        <div id=\"playerError\" class=\"playerError\">\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2394
    const-string v1, "          <div class=\"playerErrorBox\">\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2395
    const-string v1, "            <div class=\"playerErrorIcon\">!</div>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2396
    const-string v1, "            <div id=\"playerErrorText\" class=\"playerErrorText\"></div>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2397
    const-string v1, "            <button id=\"retryVideo\" class=\"retryVideo\">TENTAR NOVAMENTE</button>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2398
    const-string v1, "          </div>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2399
    const-string v1, "        </div>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2400
    const-string v1, "        <button id=\"centerPlay\" class=\"centerPlay\" aria-label=\"Reproduzir\">\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2401
    const-string v1, "          <svg viewBox=\"0 0 24 24\"><path d=\"M8 5v14l11-7z\"/></svg>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2402
    const-string v1, "        </button>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2403
    const-string v1, "        <div id=\"playerOverlay\" class=\"playerOverlay\">\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2404
    const-string v1, "          <div class=\"playerTop\">\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2405
    const-string v1, "            <div id=\"playerBrand\" class=\"playerBrand\"></div>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2406
    const-string v1, "            <div class=\"playerTopActions\">\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2407
    const-string v1, "              <button id=\"closeFullscreen\" class=\"topAction\" aria-label=\"Sair da tela cheia\">\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2408
    const-string v1, "                <svg viewBox=\"0 0 24 24\"><path d=\"M7 7l10 10M17 7L7 17\"/></svg>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2409
    const-string v1, "              </button>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2410
    const-string v1, "            </div>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2411
    const-string v1, "          </div>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2412
    const-string v1, "          <div class=\"playerBottom\">\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2413
    const-string v1, "            <div class=\"progressRow\">\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2414
    const-string v1, "              <span id=\"current\" class=\"time\">00:00</span>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2415
    const-string v1, "              <input id=\"seek\" class=\"seek\" type=\"range\" min=\"0\" max=\"1000\" value=\"0\" aria-label=\"Progresso do v\u00eddeo\">\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2416
    const-string v1, "              <span id=\"duration\" class=\"time\">00:00</span>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2417
    const-string v1, "            </div>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2418
    const-string v1, "            <div class=\"controlBar\">\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2419
    const-string v1, "              <div class=\"controlGroup\">\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2420
    const-string v1, "                <button id=\"back10\" class=\"control\" aria-label=\"Voltar 10 segundos\">\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2421
    const-string v1, "                  <svg viewBox=\"0 0 24 24\"><path d=\"M9 7H5V3\"/><path d=\"M5.5 7.5A8 8 0 1 1 4 13\"/><path d=\"M10 11v4M14 11v4\"/></svg>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2422
    const-string v1, "                </button>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2423
    const-string v1, "                <button id=\"play\" class=\"control primary\" aria-label=\"Reproduzir\">\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2424
    const-string v1, "                  <svg id=\"playIcon\" viewBox=\"0 0 24 24\"><path d=\"M8 5v14l11-7z\"/></svg>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2425
    const-string v1, "                </button>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2426
    const-string v1, "                <button id=\"forward10\" class=\"control\" aria-label=\"Avan\u00e7ar 10 segundos\">\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2427
    const-string v1, "                  <svg viewBox=\"0 0 24 24\"><path d=\"M15 7h4V3\"/><path d=\"M18.5 7.5A8 8 0 1 0 20 13\"/><path d=\"M10 11v4M14 11v4\"/></svg>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2428
    const-string v1, "                </button>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2429
    const-string v1, "                <button id=\"mute\" class=\"control\" aria-label=\"Som\">\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2430
    const-string v1, "                  <svg id=\"muteIcon\" viewBox=\"0 0 24 24\"><path d=\"M11 5L6 9H3v6h3l5 4z\"/><path d=\"M15 9a4 4 0 0 1 0 6\"/></svg>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2431
    const-string v1, "                </button>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2432
    const-string v1, "              </div>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2433
    const-string v1, "              <button id=\"fullscreen\" class=\"control full\" aria-label=\"Abrir em tela cheia\">\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2434
    const-string v1, "                <svg id=\"fullscreenIcon\" viewBox=\"0 0 24 24\"><path d=\"M8 3H3v5M16 3h5v5M8 21H3v-5M16 21h5v-5\"/></svg>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2435
    const-string v1, "              </button>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2436
    const-string v1, "            </div>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2437
    const-string v1, "          </div>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2438
    const-string v1, "        </div>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2439
    const-string v1, "      </div>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2440
    const-string v1, "      <div class=\"tip\">Toque no v\u00eddeo para mostrar ou esconder os controles.</div>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2441
    const-string v1, "    </div>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2442
    const-string v1, "    <div class=\"downloadArea\">\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2443
    const-string v1, "      <div class=\"downloadHead\">\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2444
    const-string v1, "        <div class=\"downloadIcon\"><svg viewBox=\"0 0 24 24\"><path d=\"M12 3v12M7 10l5 5 5-5\"/><path d=\"M5 20h14\"/></svg></div>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2445
    const-string v1, "        <div class=\"downloadTexts\"><div id=\"downloadBadge\" class=\"downloadBadge\"></div><div id=\"downloadTitle\" class=\"downloadTitle\"></div></div>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2446
    const-string v1, "      </div>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2447
    const-string v1, "      <div id=\"downloadDescription\" class=\"downloadDescription\"></div>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2448
    const-string v1, "      <button id=\"downloadButton\" class=\"downloadBtn\"><svg viewBox=\"0 0 24 24\"><path d=\"M12 3v12M7 10l5 5 5-5\"/><path d=\"M5 20h14\"/></svg><span id=\"downloadButtonText\"></span></button>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2449
    const-string v1, "      <div id=\"downloadDest\" class=\"downloadDest\"></div>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2450
    const-string v1, "    </div>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2451
    const-string v1, "  </section>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2452
    const-string v1, "  <section class=\"card vip reveal\">\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2453
    const-string v1, "    <div id=\"vipBadge\" class=\"badge purple\"></div><h2 id=\"vipTitle\"></h2><p id=\"vipText\"></p>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2454
    const-string v1, "    <div id=\"vipNote\" class=\"vipNote\"></div><button id=\"vipButton\" class=\"btn vipbtn\"></button>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2455
    const-string v1, "  </section>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2456
    const-string v1, "  <section class=\"card warning reveal\"><h2 id=\"warningTitle\"></h2><p id=\"warningText\"></p></section>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2457
    const-string v1, "  <button id=\"reloadButton\" class=\"btn primary reveal\" onclick=\"Aplicativo.recarregar()\"></button>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2458
    const-string v1, "  <button id=\"closeButton\" class=\"btn dark reveal\" onclick=\"Aplicativo.fechar()\"></button>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2459
    const-string v1, "  <footer class=\"footer\"><div id=\"footer1\" class=\"footer1\"></div><div id=\"footer2\" class=\"footer2\"></div></footer>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2460
    const-string v1, "</main>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2461
    const-string v1, "<script>\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2462
    const-string v1, "var D="

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2463
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2464
    const-string v0, ";\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2465
    const-string v0, "function el(id){return document.getElementById(id)}\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2466
    const-string v0, "function text(id,value){var e=el(id);if(e)e.textContent=value||\'\'}\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2467
    const-string v0, "text(\'toolbarTitle\',D.toolbar_titulo);text(\'toolbarSub\',D.toolbar_subtitulo);text(\'status\',D.status);\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2468
    const-string v0, "text(\'mainTitle\',D.titulo);text(\'mainSub\',D.subtitulo);text(\'selectorTitle\',D.seletor_titulo);\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2469
    const-string v0, "text(\'methodBadge\',D.metodo_badge);text(\'methodTitle\',D.metodo_titulo);text(\'methodText\',D.metodo_texto);text(\'methodNote\',D.metodo_aviso);\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2470
    const-string v0, "text(\'videoBadge\',D.video_badge);text(\'videoTitle\',D.video_titulo);text(\'videoDescription\',D.video_descricao);text(\'playerBrand\',D.player_nome||\'JATO PLAYER\');\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2471
    const-string v0, "text(\'downloadBadge\',D.download_badge||\'DOWNLOAD DIRETO\');text(\'downloadTitle\',D.download_titulo||\'BAIXE O ARQUIVO PELO APLICATIVO\');text(\'downloadDescription\',D.download_descricao||\'O arquivo ser\u00e1 salvo em /Download/JatoDesban/.\');text(\'downloadButtonText\',D.download_botao||\'BAIXAR ARQUIVO\');text(\'downloadDest\',(D.download_destino||\'DESTINO: /Download/JatoDesban/\')+\'<nome do arquivo>\');\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2472
    const-string v0, "text(\'vipBadge\',D.vip_badge);text(\'vipTitle\',D.vip_titulo);text(\'vipText\',D.vip_texto);text(\'vipNote\',D.vip_aviso);text(\'vipButton\',D.vip_botao);\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2473
    const-string v0, "text(\'warningTitle\',D.aviso_titulo);text(\'warningText\',D.aviso_texto);text(\'reloadButton\',D.botao_recarregar);text(\'closeButton\',D.botao_voltar);\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2474
    const-string v0, "text(\'footer1\',D.rodape_linha1);text(\'footer2\',D.rodape_linha2);\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2475
    const-string v0, "var androids=D.android||{},currentVersion=String(D.versao_padrao||12);\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2476
    const-string v0, "function renderAndroid(v){\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2477
    const-string v0, "  currentVersion=String(v);\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2478
    const-string v0, "  var buttons=document.querySelectorAll(\'.version\');\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2479
    const-string v0, "  for(var i=0;i<buttons.length;i++){buttons[i].classList.toggle(\'active\',buttons[i].getAttribute(\'data-v\')===currentVersion)}\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2480
    const-string v0, "  var x=androids[currentVersion]||{};\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2481
    const-string v0, "  text(\'androidTitle\',x.titulo);text(\'androidLevel\',x.nivel);text(\'androidSummary\',x.resumo);\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2482
    const-string v0, "  var box=el(\'androidSteps\');box.innerHTML=\'\';\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2483
    const-string v0, "  var steps=x.passos||[];\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2484
    const-string v0, "  for(var j=0;j<steps.length;j++){\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2485
    const-string v0, "    var row=document.createElement(\'div\');row.className=\'step\';\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2486
    const-string v0, "    var n=document.createElement(\'div\');n.className=\'number\';n.textContent=(j+1<10?\'0\':\'\')+(j+1);\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2487
    const-string v0, "    var t=document.createElement(\'div\');t.className=\'stepText\';t.textContent=steps[j];\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2488
    const-string v0, "    row.appendChild(n);row.appendChild(t);box.appendChild(row);\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2489
    const-string v0, "  }\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2490
    const-string v0, "  var note=(x.observacao||\'\').trim();text(\'androidNote\',note);el(\'androidNote\').style.display=note?\'block\':\'none\';\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2491
    const-string v0, "}\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2492
    const-string v0, "for(var v=12;v<=16;v++){\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2493
    const-string v0, "  (function(n){var b=document.createElement(\'button\');b.className=\'version\';b.setAttribute(\'data-v\',String(n));b.textContent=(D.android_prefixo||\'ANDROID\')+\' \'+n;b.onclick=function(){renderAndroid(n)};el(\'versions\').appendChild(b)})(v);\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2494
    const-string v0, "}\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2495
    const-string v0, "renderAndroid(currentVersion);\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2496
    const-string v0, "\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2497
    const-string v0, "var video=el(\'video\');\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2498
    const-string v0, "var shell=el(\'playerShell\');\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2499
    const-string v0, "var stage=el(\'stage\');\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2500
    const-string v0, "var centerPlay=el(\'centerPlay\');\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2501
    const-string v0, "var play=el(\'play\');\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2502
    const-string v0, "var playIcon=el(\'playIcon\');\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2503
    const-string v0, "var buffering=el(\'buffering\');\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2504
    const-string v0, "var seek=el(\'seek\');\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2505
    const-string v0, "var current=el(\'current\');\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2506
    const-string v0, "var duration=el(\'duration\');\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2507
    const-string v0, "var mute=el(\'mute\');\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2508
    const-string v0, "var muteIcon=el(\'muteIcon\');\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2509
    const-string v0, "var fullscreen=el(\'fullscreen\');\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2510
    const-string v0, "var fullscreenIcon=el(\'fullscreenIcon\');\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2511
    const-string v0, "var closeFullscreen=el(\'closeFullscreen\');\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2512
    const-string v0, "var playerError=el(\'playerError\');\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2513
    const-string v0, "var playerErrorText=el(\'playerErrorText\');\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2514
    const-string v0, "var retryVideo=el(\'retryVideo\');\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2515
    const-string v0, "var hideTimer=null;\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2516
    const-string v0, "var seeking=false;\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2517
    const-string v0, "var playerHome=shell.parentNode;\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2518
    const-string v0, "var playerNext=shell.nextSibling;\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2519
    const-string v0, "var savedScroll=0;\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2520
    const-string v0, "\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2521
    const-string v0, "function formatTime(value){\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2522
    const-string v0, "  if(!isFinite(value)||value<0)return\'00:00\';\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2523
    const-string v0, "  var total=Math.floor(value),hours=Math.floor(total/3600),minutes=Math.floor((total%3600)/60),seconds=total%60;\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2524
    const-string v0, "  if(hours>0)return(hours<10?\'0\':\'\')+hours+\':\'+(minutes<10?\'0\':\'\')+minutes+\':\'+(seconds<10?\'0\':\'\')+seconds;\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2525
    const-string v0, "  return(minutes<10?\'0\':\'\')+minutes+\':\'+(seconds<10?\'0\':\'\')+seconds;\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2526
    const-string v0, "}\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2527
    const-string v0, "function setPlayState(isPlaying){\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2528
    const-string v0, "  playIcon.innerHTML=isPlaying?\"<path d=\'M7 5h4v14H7zM13 5h4v14h-4z\'/>\":\"<path d=\'M8 5v14l11-7z\'/>\";\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2529
    const-string v0, "  centerPlay.style.display=isPlaying?\'none\':\'flex\';\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2530
    const-string v0, "  shell.classList.toggle(\'playing\',isPlaying);\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2531
    const-string v0, "  play.setAttribute(\'aria-label\',isPlaying?(D.player_pausar||\'Pausar\'):(D.player_reproduzir||\'Reproduzir\'));\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2532
    const-string v0, "}\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2533
    const-string v0, "function showControls(keep){\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2534
    const-string v0, "  shell.classList.add(\'showControls\');\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2535
    const-string v0, "  if(hideTimer){clearTimeout(hideTimer);hideTimer=null}\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2536
    const-string v0, "  if(!keep&&!video.paused){hideTimer=setTimeout(function(){shell.classList.remove(\'showControls\')},2600)}\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2537
    const-string v0, "}\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2538
    const-string v0, "function toggleControls(){\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2539
    const-string v0, "  if(shell.classList.contains(\'showControls\')&&!video.paused){shell.classList.remove(\'showControls\');if(hideTimer){clearTimeout(hideTimer);hideTimer=null}}\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2540
    const-string v0, "  else showControls(false);\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2541
    const-string v0, "}\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2542
    const-string v0, "function togglePlay(){\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2543
    const-string v0, "  if(video.paused||video.ended){\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2544
    const-string v0, "    var result=video.play();\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2545
    const-string v0, "    if(result&&result.catch){result.catch(function(){showControls(true)})}\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2546
    const-string v0, "  }else video.pause();\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2547
    const-string v0, "}\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2548
    const-string v0, "function updateProgress(){\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2549
    const-string v0, "  if(!seeking&&video.duration&&isFinite(video.duration)){\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2550
    const-string v0, "    var p=(video.currentTime/video.duration)*1000;\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2551
    const-string v0, "    seek.value=String(p);\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2552
    const-string v0, "    seek.style.setProperty(\'--progress\',(p/10)+\'%\');\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2553
    const-string v0, "  }\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2554
    const-string v0, "  current.textContent=formatTime(video.currentTime);\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2555
    const-string v0, "}\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2556
    const-string v0, "function updateMuteIcon(){\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2557
    const-string v0, "  muteIcon.innerHTML=video.muted?\"<path d=\'M11 5L6 9H3v6h3l5 4z\'/><path d=\'M16 9l5 6M21 9l-5 6\'/>\":\"<path d=\'M11 5L6 9H3v6h3l5 4z\'/><path d=\'M15 9a4 4 0 0 1 0 6\'/>\";\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2558
    const-string v0, "  mute.setAttribute(\'aria-label\',video.muted?(D.player_desmutar||\'Ativar som\'):(D.player_mutar||\'Desativar som\'));\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2559
    const-string v0, "}\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2560
    const-string v0, "function mostrarErro(){\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2561
    const-string v0, "  buffering.style.display=\'none\';\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2562
    const-string v0, "  playerErrorText.textContent=D.video_erro||\'N\u00e3o foi poss\u00edvel carregar o v\u00eddeo.\';\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2563
    const-string v0, "  playerError.style.display=\'flex\';\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2564
    const-string v0, "  showControls(true);\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2565
    const-string v0, "}\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2566
    const-string v0, "function esconderErro(){playerError.style.display=\'none\'}\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2567
    const-string v0, "function recarregarVideo(){\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2568
    const-string v0, "  esconderErro();buffering.style.display=\'block\';\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2569
    const-string v0, "  var source=D.video_url||\'\';\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2570
    const-string v0, "  video.pause();video.removeAttribute(\'src\');video.load();video.src=source;video.load();\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2571
    const-string v0, "}\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2572
    const-string v0, "function entrarTelaCheiaPlayer(){\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2573
    const-string v0, "  if(shell.classList.contains(\'fullscreen\'))return;\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2574
    const-string v0, "  savedScroll=window.pageYOffset||document.documentElement.scrollTop||0;\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2575
    const-string v0, "  playerHome=shell.parentNode;playerNext=shell.nextSibling;\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2576
    const-string v0, "  document.body.appendChild(shell);\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2577
    const-string v0, "  shell.classList.add(\'fullscreen\');document.body.classList.add(\'lock\');showControls(false);\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2578
    const-string v0, "  fullscreen.setAttribute(\'aria-label\',D.player_sair_tela_cheia||\'Sair da tela cheia\');\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2579
    const-string v0, "  fullscreenIcon.innerHTML=\"<path d=\'M9 3v6H3M15 3v6h6M9 21v-6H3M15 21v-6h6\'/>\";\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2580
    const-string v0, "  Aplicativo.entrarPlayer();\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2581
    const-string v0, "}\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2582
    const-string v0, "function sairTelaCheiaPlayer(){\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2583
    const-string v0, "  if(!shell.classList.contains(\'fullscreen\'))return;\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2584
    const-string v0, "  shell.classList.remove(\'fullscreen\');document.body.classList.remove(\'lock\');\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2585
    const-string v0, "  if(playerNext&&playerNext.parentNode===playerHome)playerHome.insertBefore(shell,playerNext);else playerHome.appendChild(shell);\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2586
    const-string v0, "  fullscreen.setAttribute(\'aria-label\',D.player_tela_cheia||\'Abrir em tela cheia\');\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2587
    const-string v0, "  fullscreenIcon.innerHTML=\"<path d=\'M8 3H3v5M16 3h5v5M8 21H3v-5M16 21h5v-5\'/>\";\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2588
    const-string v0, "  Aplicativo.sairPlayer();\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2589
    const-string v0, "  setTimeout(function(){window.scrollTo(0,savedScroll);showControls(false)},30);\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2590
    const-string v0, "}\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2591
    const-string v0, "\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2592
    const-string v0, "video.src=D.video_url||\'\';\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2593
    const-string v0, "video.load();\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2594
    const-string v0, "video.addEventListener(\'loadedmetadata\',function(){duration.textContent=formatTime(video.duration);buffering.style.display=\'none\';updateProgress()});\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2595
    const-string v0, "video.addEventListener(\'loadeddata\',function(){buffering.style.display=\'none\';esconderErro()});\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2596
    const-string v0, "video.addEventListener(\'durationchange\',function(){duration.textContent=formatTime(video.duration)});\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2597
    const-string v0, "video.addEventListener(\'timeupdate\',updateProgress);\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2598
    const-string v0, "video.addEventListener(\'play\',function(){setPlayState(true);showControls(false)});\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2599
    const-string v0, "video.addEventListener(\'pause\',function(){setPlayState(false);showControls(true)});\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2600
    const-string v0, "video.addEventListener(\'ended\',function(){setPlayState(false);showControls(true);seek.value=\'1000\';seek.style.setProperty(\'--progress\',\'100%\')});\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2601
    const-string v0, "video.addEventListener(\'waiting\',function(){buffering.style.display=\'block\'});\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2602
    const-string v0, "video.addEventListener(\'seeking\',function(){buffering.style.display=\'block\'});\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2603
    const-string v0, "video.addEventListener(\'playing\',function(){buffering.style.display=\'none\';esconderErro()});\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2604
    const-string v0, "video.addEventListener(\'canplay\',function(){buffering.style.display=\'none\'});\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2605
    const-string v0, "video.addEventListener(\'error\',mostrarErro);\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2606
    const-string v0, "centerPlay.onclick=function(e){e.stopPropagation();togglePlay()};\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2607
    const-string v0, "play.onclick=function(e){e.stopPropagation();togglePlay()};\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2608
    const-string v0, "el(\'back10\').onclick=function(e){e.stopPropagation();video.currentTime=Math.max(0,(video.currentTime||0)-10);showControls(false)};\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2609
    const-string v0, "el(\'forward10\').onclick=function(e){e.stopPropagation();var target=(video.currentTime||0)+10;video.currentTime=video.duration&&isFinite(video.duration)?Math.min(video.duration,target):target;showControls(false)};\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2610
    const-string v0, "mute.onclick=function(e){e.stopPropagation();video.muted=!video.muted;updateMuteIcon();showControls(false)};\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2611
    const-string v0, "fullscreen.onclick=function(e){e.stopPropagation();if(shell.classList.contains(\'fullscreen\'))sairTelaCheiaPlayer();else entrarTelaCheiaPlayer()};\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2612
    const-string v0, "closeFullscreen.onclick=function(e){e.stopPropagation();sairTelaCheiaPlayer()};\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2613
    const-string v0, "retryVideo.onclick=function(e){e.stopPropagation();recarregarVideo()};\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2614
    const-string v0, "seek.addEventListener(\'touchstart\',function(e){e.stopPropagation();seeking=true;showControls(true)});\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2615
    const-string v0, "seek.addEventListener(\'mousedown\',function(e){e.stopPropagation();seeking=true;showControls(true)});\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2616
    const-string v0, "seek.addEventListener(\'input\',function(e){e.stopPropagation();var p=Number(seek.value);seek.style.setProperty(\'--progress\',(p/10)+\'%\');if(video.duration&&isFinite(video.duration)){current.textContent=formatTime((p/1000)*video.duration)}});\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2617
    const-string v0, "seek.addEventListener(\'change\',function(e){e.stopPropagation();if(video.duration&&isFinite(video.duration)){video.currentTime=(Number(seek.value)/1000)*video.duration}seeking=false;showControls(false)});\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2618
    const-string v0, "stage.addEventListener(\'click\',function(e){if(e.target.closest&&e.target.closest(\'button,input\'))return;toggleControls()});\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2619
    const-string v0, "updateMuteIcon();setPlayState(false);showControls(true);\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2620
    const-string v0, "window.JDMBack=function(){if(shell.classList.contains(\'fullscreen\'))sairTelaCheiaPlayer();else Aplicativo.fechar()};\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2621
    const-string v0, "el(\'downloadButton\').onclick=function(){var u=(D.download_url||\'\').trim();Aplicativo.baixarArquivo(u,D.download_botao||\'BAIXAR ARQUIVO\',D.download_nome||\'\')};\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2622
    const-string v0, "el(\'vipButton\').onclick=function(){Aplicativo.abrirLink(D.vip_url||\'https://jatodosmods.com/\')};\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2623
    const-string v0, "</script>\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2624
    const-string v0, "</body>\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2625
    const-string v0, "</html>\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2627
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;->val$web:Landroid/webkit/WebView;

    .line 2628
    const-string v1, "https://ronaldomods1.github.io/tutorialandroid/"

    .line 2629
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2630
    const-string v3, "text/html"

    .line 2631
    const-string v4, "UTF-8"

    .line 2632
    const/4 v5, 0x0

    .line 2627
    invoke-virtual/range {v0 .. v5}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_25
.end method

###### Class com.jatodoshackers.returnsffh4v151.TutorialActivity.AnonymousClass5.AnonymousClass1.RunnableC02911.ViewOnClickListenerC02921 (com.jatodoshackers.returnsffh4v151.TutorialActivity$5$1$1$1)
.class Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1$1;
.super Ljava/lang/Object;
.source "TutorialActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$3:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;

.field private final synthetic val$dialogAtualizacao:Landroid/app/Dialog;

.field private final synthetic val$web:Landroid/webkit/WebView;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;Landroid/app/Dialog;Landroid/webkit/WebView;)V
    .registers 4

    .prologue
    .line 2166
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1$1;->this$3:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1$1;->val$dialogAtualizacao:Landroid/app/Dialog;

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1$1;->val$web:Landroid/webkit/WebView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 2171
    :try_start_0
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1$1;->val$dialogAtualizacao:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_51

    .line 2176
    :goto_5
    :try_start_5
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1$1;->val$web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->stopLoading()V

    .line 2177
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1$1;->val$web:Landroid/webkit/WebView;

    const-string v1, "about:blank"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 2178
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1$1;->val$web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearHistory()V

    .line 2179
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1$1;->val$web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->onPause()V

    .line 2180
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1$1;->val$web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->removeAllViews()V

    .line 2181
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1$1;->val$web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_25} :catch_4f

    .line 2185
    :goto_25
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_3d

    .line 2186
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1$1;->this$3:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->finishAndRemoveTask()V

    .line 2190
    :goto_3c
    return-void

    .line 2188
    :cond_3d
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1$1;->this$3:Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1$1;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5$1;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;->access$0(Lcom/jatodoshackers/returnsffh4v151/TutorialActivity$5;)Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/TutorialActivity;->finishAffinity()V

    goto :goto_3c

    :catch_4f
    move-exception v0

    goto :goto_25

    :catch_51
    move-exception v0

    goto :goto_5
.end method
