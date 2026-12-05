###### Class com.jatodoshackers.returnsffh4v151.IconAppActivity (com.jatodoshackers.returnsffh4v151.IconAppActivity)
.class public Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "IconAppActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter;
    }
.end annotation


# instance fields
.field private _timer:Ljava/util/Timer;

.field private intent:Landroid/content/Intent;

.field private map_icon:Ljava/util/ArrayList;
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

.field private viewpager1:Landroidx/viewpager/widget/ViewPager;


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    .line 48
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 50
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;->_timer:Ljava/util/Timer;

    .line 52
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;->map_icon:Ljava/util/ArrayList;

    .line 57
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;->intent:Landroid/content/Intent;

    .line 48
    return-void
.end method

.method static synthetic access$0(Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;Ljava/util/TimerTask;)V
    .registers 2

    .prologue
    .line 56
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;->t:Ljava/util/TimerTask;

    return-void
.end method

.method static synthetic access$1(Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;)Ljava/util/Timer;
    .registers 2

    .prologue
    .line 50
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;->_timer:Ljava/util/Timer;

    return-object v0
.end method

.method static synthetic access$2(Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;)Ljava/util/TimerTask;
    .registers 2

    .prologue
    .line 56
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;->t:Ljava/util/TimerTask;

    return-object v0
.end method

.method private initialize(Landroid/os/Bundle;)V
    .registers 3

    .prologue
    .line 69
    const v0, 0x7f080408

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/viewpager/widget/ViewPager;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;->viewpager1:Landroidx/viewpager/widget/ViewPager;

    .line 70
    return-void
.end method

.method private initializeLogic()V
    .registers 5

    .prologue
    .line 73
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x13

    if-le v0, v1, :cond_19

    .line 74
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 75
    const/high16 v1, 0x4000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 76
    const/high16 v1, -0x80000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 77
    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 79
    :cond_19
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/high16 v1, 0xff0000

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 81
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 82
    const-string v1, "imagem"

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "icon"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;->map_icon:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 85
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;->viewpager1:Landroidx/viewpager/widget/ViewPager;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;->map_icon:Ljava/util/ArrayList;

    invoke-direct {v1, p0, v2}, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter;-><init>(Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;Ljava/util/ArrayList;)V

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 86
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;->viewpager1:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/viewpager/widget/PagerAdapter;->notifyDataSetChanged()V

    .line 87
    return-void
.end method


# virtual methods
.method public _Ripple_Drawable(Landroid/view/View;Ljava/lang/String;)V
    .registers 9

    .prologue
    const/4 v5, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 90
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

    .line 91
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
    .line 196
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 197
    invoke-virtual {p1}, Landroid/widget/ListView;->getCheckedItemPositions()Landroid/util/SparseBooleanArray;

    move-result-object v2

    .line 198
    const/4 v0, 0x0

    :goto_a
    invoke-virtual {v2}, Landroid/util/SparseBooleanArray;->size()I

    move-result v3

    if-lt v0, v3, :cond_11

    .line 202
    return-object v1

    .line 199
    :cond_11
    invoke-virtual {v2, v0}, Landroid/util/SparseBooleanArray;->valueAt(I)Z

    move-result v3

    if-eqz v3, :cond_23

    .line 200
    invoke-virtual {v2, v0}, Landroid/util/SparseBooleanArray;->keyAt(I)I

    move-result v3

    int-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 198
    :cond_23
    add-int/lit8 v0, v0, 0x1

    goto :goto_a
.end method

.method public getDip(I)F
    .registers 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 207
    const/4 v0, 0x1

    int-to-float v1, p1

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;->getResources()Landroid/content/res/Resources;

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
    .line 217
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;->getResources()Landroid/content/res/Resources;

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
    .line 212
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;->getResources()Landroid/content/res/Resources;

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
    .line 176
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 177
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 178
    const/4 v1, 0x0

    aget v0, v0, v1

    return v0
.end method

.method public getLocationY(Landroid/view/View;)I
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 183
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 184
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 185
    const/4 v1, 0x1

    aget v0, v0, v1

    return v0
.end method

.method public getRandom(II)I
    .registers 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 190
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    .line 191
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
    .line 61
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 62
    const v0, 0x7f0b0067

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;->setContentView(I)V

    .line 63
    invoke-direct {p0, p1}, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;->initialize(Landroid/os/Bundle;)V

    .line 64
    invoke-static {p0}, Lcom/google/firebase/FirebaseApp;->initializeApp(Landroid/content/Context;)Lcom/google/firebase/FirebaseApp;

    .line 65
    invoke-direct {p0}, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;->initializeLogic()V

    .line 66
    return-void
.end method

.method public showMessage(Ljava/lang/String;)V
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 171
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 172
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.IconAppActivity.Viewpager1Adapter (com.jatodoshackers.returnsffh4v151.IconAppActivity$Viewpager1Adapter)
.class public Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter;
.super Landroidx/viewpager/widget/PagerAdapter;
.source "IconAppActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;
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

.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;


# direct methods
.method public constructor <init>(Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;Landroid/content/Context;Ljava/util/ArrayList;)V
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
    .line 98
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter;->this$0:Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;

    invoke-direct {p0}, Landroidx/viewpager/widget/PagerAdapter;-><init>()V

    .line 99
    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter;->_context:Landroid/content/Context;

    .line 100
    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter;->_data:Ljava/util/ArrayList;

    .line 101
    return-void
.end method

.method public constructor <init>(Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;Ljava/util/ArrayList;)V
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
    .line 103
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter;->this$0:Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;

    invoke-direct {p0}, Landroidx/viewpager/widget/PagerAdapter;-><init>()V

    .line 104
    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter;->_context:Landroid/content/Context;

    .line 105
    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter;->_data:Ljava/util/ArrayList;

    .line 106
    return-void
.end method

.method static synthetic access$0(Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter;)Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;
    .registers 2

    .prologue
    .line 93
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter;->this$0:Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;

    return-object v0
.end method


# virtual methods
.method public destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .registers 4

    .prologue
    .line 120
    check-cast p3, Landroid/view/View;

    invoke-virtual {p1, p3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 121
    return-void
.end method

.method public getCount()I
    .registers 2

    .prologue
    .line 110
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter;->_data:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItemPosition(Ljava/lang/Object;)I
    .registers 3

    .prologue
    .line 125
    invoke-super {p0, p1}, Landroidx/viewpager/widget/PagerAdapter;->getItemPosition(Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public getPageTitle(I)Ljava/lang/CharSequence;
    .registers 4

    .prologue
    .line 131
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
    .line 136
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter;->_context:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b0066

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v3

    .line 138
    const v0, 0x7f0801c3

    invoke-virtual {v3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 139
    const v0, 0x7f0801cf

    invoke-virtual {v3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 140
    const v0, 0x7f08015c

    invoke-virtual {v3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/github/chrisbanes/photoview/PhotoView;

    .line 141
    const v1, 0x7f08016a

    invoke-virtual {v3, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 143
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter;->this$0:Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;

    invoke-virtual {v2}, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v4

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter;->_data:Ljava/util/ArrayList;

    invoke-virtual {v2, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/HashMap;

    const-string v5, "imagem"

    invoke-virtual {v2, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v4, v2}, Lcom/bumptech/glide/RequestManager;->load(Landroid/net/Uri;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    .line 144
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter;->this$0:Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;

    new-instance v4, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter$1;

    invoke-direct {v4, p0, v0}, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter;Lcom/github/chrisbanes/photoview/PhotoView;)V

    invoke-static {v2, v4}, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;->access$0(Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;Ljava/util/TimerTask;)V

    .line 155
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter;->this$0:Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;->access$1(Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;)Ljava/util/Timer;

    move-result-object v0

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter;->this$0:Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;

    invoke-static {v2}, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;->access$2(Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;)Ljava/util/TimerTask;

    move-result-object v2

    const-wide/16 v4, 0x1f4

    invoke-virtual {v0, v2, v4, v5}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    .line 156
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter;->this$0:Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;

    const-string v2, "#FFFFFF"

    invoke-virtual {v0, v1, v2}, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;->_Ripple_Drawable(Landroid/view/View;Ljava/lang/String;)V

    .line 157
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter$2;

    invoke-direct {v0, p0}, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter$2;-><init>(Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter;)V

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 164
    invoke-virtual {p1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 165
    return-object v3
.end method

.method public isViewFromObject(Landroid/view/View;Ljava/lang/Object;)Z
    .registers 4

    .prologue
    .line 115
    if-ne p1, p2, :cond_4

    const/4 v0, 0x1

    :goto_3
    return v0

    :cond_4
    const/4 v0, 0x0

    goto :goto_3
.end method

###### Class com.jatodoshackers.returnsffh4v151.IconAppActivity.Viewpager1Adapter.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.IconAppActivity$Viewpager1Adapter$1)
.class Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter$1;
.super Ljava/util/TimerTask;
.source "IconAppActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter;->instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter;

.field private final synthetic val$icon:Lcom/github/chrisbanes/photoview/PhotoView;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter;Lcom/github/chrisbanes/photoview/PhotoView;)V
    .registers 3

    .prologue
    .line 144
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter$1;->val$icon:Lcom/github/chrisbanes/photoview/PhotoView;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 147
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter;->access$0(Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter;)Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;

    move-result-object v0

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter$1$1;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter$1;->val$icon:Lcom/github/chrisbanes/photoview/PhotoView;

    invoke-direct {v1, p0, v2}, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter$1$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter$1;Lcom/github/chrisbanes/photoview/PhotoView;)V

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 153
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.IconAppActivity.Viewpager1Adapter.AnonymousClass1.RunnableC01701 (com.jatodoshackers.returnsffh4v151.IconAppActivity$Viewpager1Adapter$1$1)
.class Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter$1$1;
.super Ljava/lang/Object;
.source "IconAppActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter$1;

.field private final synthetic val$icon:Lcom/github/chrisbanes/photoview/PhotoView;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter$1;Lcom/github/chrisbanes/photoview/PhotoView;)V
    .registers 3

    .prologue
    .line 147
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter$1$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter$1;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter$1$1;->val$icon:Lcom/github/chrisbanes/photoview/PhotoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 150
    new-instance v0, Lcom/github/chrisbanes/photoview/PhotoViewAttacher;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter$1$1;->val$icon:Lcom/github/chrisbanes/photoview/PhotoView;

    invoke-direct {v0, v1}, Lcom/github/chrisbanes/photoview/PhotoViewAttacher;-><init>(Landroid/widget/ImageView;)V

    invoke-virtual {v0}, Lcom/github/chrisbanes/photoview/PhotoViewAttacher;->update()V

    .line 151
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.IconAppActivity.Viewpager1Adapter.AnonymousClass2 (com.jatodoshackers.returnsffh4v151.IconAppActivity$Viewpager1Adapter$2)
.class Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter$2;
.super Ljava/lang/Object;
.source "IconAppActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter;->instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter;)V
    .registers 2

    .prologue
    .line 157
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 160
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter;->access$0(Lcom/jatodoshackers/returnsffh4v151/IconAppActivity$Viewpager1Adapter;)Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/IconAppActivity;->finish()V

    .line 161
    return-void
.end method
