###### Class com.jatodoshackers.returnsffh4v151.IconViewActivity (com.jatodoshackers.returnsffh4v151.IconViewActivity)
.class public Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "IconViewActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter;
    }
.end annotation


# instance fields
.field private _timer:Ljava/util/Timer;

.field private current_page:D

.field private icon_url:Ljava/lang/String;

.field private intent:Landroid/content/Intent;

.field private map_imagens:Ljava/util/ArrayList;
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

.field private t:Ljava/util/TimerTask;

.field private textview1:Landroid/widget/TextView;

.field private viewpager1:Landroidx/viewpager/widget/ViewPager;


# direct methods
.method public constructor <init>()V
    .registers 3

    .prologue
    .line 49
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 51
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->_timer:Ljava/util/Timer;

    .line 53
    const-string v0, ""

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->icon_url:Ljava/lang/String;

    .line 54
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->current_page:D

    .line 56
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->map_imagens:Ljava/util/ArrayList;

    .line 61
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->intent:Landroid/content/Intent;

    .line 49
    return-void
.end method

.method static synthetic access$0(Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;Ljava/util/TimerTask;)V
    .registers 2

    .prologue
    .line 62
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->t:Ljava/util/TimerTask;

    return-void
.end method

.method static synthetic access$1(Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;)Ljava/util/Timer;
    .registers 2

    .prologue
    .line 51
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->_timer:Ljava/util/Timer;

    return-object v0
.end method

.method static synthetic access$2(Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;)Ljava/util/TimerTask;
    .registers 2

    .prologue
    .line 62
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->t:Ljava/util/TimerTask;

    return-object v0
.end method

.method private initialize(Landroid/os/Bundle;)V
    .registers 3

    .prologue
    .line 74
    const v0, 0x7f080408

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/viewpager/widget/ViewPager;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->viewpager1:Landroidx/viewpager/widget/ViewPager;

    .line 75
    const v0, 0x7f08038d

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->textview1:Landroid/widget/TextView;

    .line 76
    return-void
.end method

.method private initializeLogic()V
    .registers 5

    .prologue
    const v2, -0xd6d7c8

    .line 79
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x13

    if-le v0, v1, :cond_1a

    .line 80
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 81
    const/high16 v1, 0x4000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 82
    const/high16 v1, -0x80000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 83
    invoke-virtual {v0, v2}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 85
    :cond_1a
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 87
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 88
    const-string v1, "imagem"

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "icon"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 89
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->map_imagens:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 92
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 93
    const-string v1, "imagem"

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "icon2"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->map_imagens:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 97
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 98
    const-string v1, "imagem"

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "icon3"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 99
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->map_imagens:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 101
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->viewpager1:Landroidx/viewpager/widget/ViewPager;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->map_imagens:Ljava/util/ArrayList;

    invoke-direct {v1, p0, v2}, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter;-><init>(Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;Ljava/util/ArrayList;)V

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 102
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->viewpager1:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/viewpager/widget/PagerAdapter;->notifyDataSetChanged()V

    .line 103
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "tela"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9d

    .line 104
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->viewpager1:Landroidx/viewpager/widget/ViewPager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    .line 106
    :cond_9d
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "tela"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b5

    .line 107
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->viewpager1:Landroidx/viewpager/widget/ViewPager;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    .line 109
    :cond_b5
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "tela"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "2"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_cd

    .line 110
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->viewpager1:Landroidx/viewpager/widget/ViewPager;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    .line 112
    :cond_cd
    return-void
.end method


# virtual methods
.method public _GetTransition(Landroid/view/View;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 115
    invoke-virtual {p1, p2}, Landroid/view/View;->setTransitionName(Ljava/lang/String;)V

    .line 116
    return-void
.end method

.method public _StartTransitionActivity(Landroid/content/Intent;Landroid/view/View;Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 121
    invoke-virtual {p2, p3}, Landroid/view/View;->setTransitionName(Ljava/lang/String;)V

    .line 124
    invoke-static {p0, p2, p3}, Landroid/app/ActivityOptions;->makeSceneTransitionAnimation(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)Landroid/app/ActivityOptions;

    move-result-object v0

    .line 125
    invoke-virtual {v0}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    .line 126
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
    .line 222
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 223
    invoke-virtual {p1}, Landroid/widget/ListView;->getCheckedItemPositions()Landroid/util/SparseBooleanArray;

    move-result-object v2

    .line 224
    const/4 v0, 0x0

    :goto_a
    invoke-virtual {v2}, Landroid/util/SparseBooleanArray;->size()I

    move-result v3

    if-lt v0, v3, :cond_11

    .line 228
    return-object v1

    .line 225
    :cond_11
    invoke-virtual {v2, v0}, Landroid/util/SparseBooleanArray;->valueAt(I)Z

    move-result v3

    if-eqz v3, :cond_23

    .line 226
    invoke-virtual {v2, v0}, Landroid/util/SparseBooleanArray;->keyAt(I)I

    move-result v3

    int-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 224
    :cond_23
    add-int/lit8 v0, v0, 0x1

    goto :goto_a
.end method

.method public getDip(I)F
    .registers 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 233
    const/4 v0, 0x1

    int-to-float v1, p1

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->getResources()Landroid/content/res/Resources;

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
    .line 243
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->getResources()Landroid/content/res/Resources;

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
    .line 238
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->getResources()Landroid/content/res/Resources;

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
    .line 202
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 203
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 204
    const/4 v1, 0x0

    aget v0, v0, v1

    return v0
.end method

.method public getLocationY(Landroid/view/View;)I
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 209
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 210
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 211
    const/4 v1, 0x1

    aget v0, v0, v1

    return v0
.end method

.method public getRandom(II)I
    .registers 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 216
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    .line 217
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
    .line 66
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 67
    const v0, 0x7f0b0068

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->setContentView(I)V

    .line 68
    invoke-direct {p0, p1}, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->initialize(Landroid/os/Bundle;)V

    .line 69
    invoke-static {p0}, Lcom/google/firebase/FirebaseApp;->initializeApp(Landroid/content/Context;)Lcom/google/firebase/FirebaseApp;

    .line 70
    invoke-direct {p0}, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->initializeLogic()V

    .line 71
    return-void
.end method

.method public showMessage(Ljava/lang/String;)V
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 197
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 198
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.IconViewActivity.Viewpager1Adapter (com.jatodoshackers.returnsffh4v151.IconViewActivity$Viewpager1Adapter)
.class public Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter;
.super Landroidx/viewpager/widget/PagerAdapter;
.source "IconViewActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Viewpager1Adapter"
.end annotation


# instance fields
.field _context:Landroid/content/Context;

.field _data:Ljava/util/ArrayList;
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

.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;


# direct methods
.method public constructor <init>(Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;Landroid/content/Context;Ljava/util/ArrayList;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;)V"
        }
    .end annotation

    .prologue
    .line 133
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter;->this$0:Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;

    invoke-direct {p0}, Landroidx/viewpager/widget/PagerAdapter;-><init>()V

    .line 134
    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter;->_context:Landroid/content/Context;

    .line 135
    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter;->_data:Ljava/util/ArrayList;

    .line 136
    return-void
.end method

.method public constructor <init>(Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;Ljava/util/ArrayList;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;)V"
        }
    .end annotation

    .prologue
    .line 138
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter;->this$0:Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;

    invoke-direct {p0}, Landroidx/viewpager/widget/PagerAdapter;-><init>()V

    .line 139
    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter;->_context:Landroid/content/Context;

    .line 140
    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter;->_data:Ljava/util/ArrayList;

    .line 141
    return-void
.end method

.method static synthetic access$0(Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter;)Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;
    .registers 2

    .prologue
    .line 128
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter;->this$0:Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;

    return-object v0
.end method


# virtual methods
.method public destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .registers 4

    .prologue
    .line 155
    check-cast p3, Landroid/view/View;

    invoke-virtual {p1, p3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 156
    return-void
.end method

.method public getCount()I
    .registers 2

    .prologue
    .line 145
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter;->_data:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItemPosition(Ljava/lang/Object;)I
    .registers 3

    .prologue
    .line 160
    invoke-super {p0, p1}, Landroidx/viewpager/widget/PagerAdapter;->getItemPosition(Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public getPageTitle(I)Ljava/lang/CharSequence;
    .registers 4

    .prologue
    .line 166
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "page "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .registers 9

    .prologue
    .line 171
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter;->_context:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b005a

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v2

    .line 173
    const v0, 0x7f0801c3

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 174
    const v0, 0x7f08015c

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/github/chrisbanes/photoview/PhotoView;

    .line 176
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter;->this$0:Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v3

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter;->_data:Ljava/util/ArrayList;

    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/HashMap;

    const-string v4, "imagem"

    invoke-virtual {v1, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v3, v1}, Lcom/bumptech/glide/RequestManager;->load(Landroid/net/Uri;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    .line 177
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter;->this$0:Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;

    new-instance v3, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter$1;

    invoke-direct {v3, p0, v0}, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter;Lcom/github/chrisbanes/photoview/PhotoView;)V

    invoke-static {v1, v3}, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->access$0(Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;Ljava/util/TimerTask;)V

    .line 188
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter;->this$0:Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->access$1(Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;)Ljava/util/Timer;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter;->this$0:Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->access$2(Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;)Ljava/util/TimerTask;

    move-result-object v1

    const-wide/16 v4, 0x1f4

    invoke-virtual {v0, v1, v4, v5}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    .line 190
    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 191
    return-object v2
.end method

.method public isViewFromObject(Landroid/view/View;Ljava/lang/Object;)Z
    .registers 4

    .prologue
    .line 150
    if-ne p1, p2, :cond_4

    const/4 v0, 0x1

    :goto_3
    return v0

    :cond_4
    const/4 v0, 0x0

    goto :goto_3
.end method

###### Class com.jatodoshackers.returnsffh4v151.IconViewActivity.Viewpager1Adapter.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.IconViewActivity$Viewpager1Adapter$1)
.class Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter$1;
.super Ljava/util/TimerTask;
.source "IconViewActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter;->instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter;

.field private final synthetic val$icon:Lcom/github/chrisbanes/photoview/PhotoView;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter;Lcom/github/chrisbanes/photoview/PhotoView;)V
    .registers 3

    .prologue
    .line 177
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter$1;->val$icon:Lcom/github/chrisbanes/photoview/PhotoView;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 180
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter;->access$0(Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter;)Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;

    move-result-object v0

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter$1$1;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter$1;->val$icon:Lcom/github/chrisbanes/photoview/PhotoView;

    invoke-direct {v1, p0, v2}, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter$1$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter$1;Lcom/github/chrisbanes/photoview/PhotoView;)V

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 186
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.IconViewActivity.Viewpager1Adapter.AnonymousClass1.RunnableC01711 (com.jatodoshackers.returnsffh4v151.IconViewActivity$Viewpager1Adapter$1$1)
.class Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter$1$1;
.super Ljava/lang/Object;
.source "IconViewActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter$1;

.field private final synthetic val$icon:Lcom/github/chrisbanes/photoview/PhotoView;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter$1;Lcom/github/chrisbanes/photoview/PhotoView;)V
    .registers 3

    .prologue
    .line 180
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter$1$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter$1;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter$1$1;->val$icon:Lcom/github/chrisbanes/photoview/PhotoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 183
    new-instance v0, Lcom/github/chrisbanes/photoview/PhotoViewAttacher;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/IconViewActivity$Viewpager1Adapter$1$1;->val$icon:Lcom/github/chrisbanes/photoview/PhotoView;

    invoke-direct {v0, v1}, Lcom/github/chrisbanes/photoview/PhotoViewAttacher;-><init>(Landroid/widget/ImageView;)V

    invoke-virtual {v0}, Lcom/github/chrisbanes/photoview/PhotoViewAttacher;->update()V

    .line 184
    return-void
.end method
