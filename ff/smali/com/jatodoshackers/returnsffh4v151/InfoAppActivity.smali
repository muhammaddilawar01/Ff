###### Class com.jatodoshackers.returnsffh4v151.InfoAppActivity (com.jatodoshackers.returnsffh4v151.InfoAppActivity)
.class public Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "InfoAppActivity.java"


# static fields
.field private static final MAX_SCRIM_ALPHA:I = 0x50

.field private static final SCRIM_B:I

.field private static final SCRIM_COLOR:I = -0x1000000

.field private static final SCRIM_G:I

.field private static final SCRIM_R:I


# instance fields
.field private MIN_DISTANCE:F

.field private about_app:Landroid/widget/TextView;

.field private convertFromTranslucent:Ljava/lang/reflect/Method;

.field private convertToTranslucent:Ljava/lang/reflect/Method;

.field private downX:F

.field private downY:F

.field private enableSwipe:Z

.field private getActivityOptions:Ljava/lang/reflect/Method;

.field private imageview4:Landroid/widget/ImageView;

.field private linear1:Landroid/widget/LinearLayout;

.field private linear10:Landroid/widget/LinearLayout;

.field private linear13:Landroid/widget/LinearLayout;

.field private linear14:Landroid/widget/LinearLayout;

.field private linear15:Landroid/widget/LinearLayout;

.field private linear16:Landroid/widget/LinearLayout;

.field private linear17:Landroid/widget/LinearLayout;

.field private linear18:Landroid/widget/LinearLayout;

.field private linear19:Landroid/widget/LinearLayout;

.field private linear20:Landroid/widget/LinearLayout;

.field private linear6:Landroid/widget/LinearLayout;

.field private linear7:Landroid/widget/LinearLayout;

.field private linear8:Landroid/widget/LinearLayout;

.field private linear9:Landroid/widget/LinearLayout;

.field private lockSwipe:Z

.field private maxAlpha:I

.field private more_info:Landroid/widget/TextView;

.field private options:Ljava/lang/Object;

.field private rootView:Landroid/view/ViewGroup;

.field private sobre:Landroid/content/Intent;

.field private textApp:Landroid/widget/TextView;

.field private textAtualizado:Landroid/widget/TextView;

.field private textLancado:Landroid/widget/TextView;

.field private textSobre:Landroid/widget/TextView;

.field private textview11:Landroid/widget/TextView;

.field private textview13:Landroid/widget/TextView;

.field private textview14:Landroid/widget/TextView;

.field private textview15:Landroid/widget/TextView;

.field private textview16:Landroid/widget/TextView;

.field private textview17:Landroid/widget/TextView;

.field private toolbar:Landroid/widget/LinearLayout;

.field private vscroll1:Landroid/widget/ScrollView;

.field private whats_new:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    const/high16 v1, -0x1000000

    .line 661
    invoke-static {v1}, Landroid/graphics/Color;->red(I)I

    move-result v0

    sput v0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->SCRIM_R:I

    .line 662
    invoke-static {v1}, Landroid/graphics/Color;->green(I)I

    move-result v0

    sput v0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->SCRIM_G:I

    .line 663
    invoke-static {v1}, Landroid/graphics/Color;->blue(I)I

    move-result v0

    sput v0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->SCRIM_B:I

    .line 664
    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 44
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 77
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->sobre:Landroid/content/Intent;

    .line 667
    iput-boolean v1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->enableSwipe:Z

    .line 668
    iput-boolean v1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->lockSwipe:Z

    .line 44
    return-void
.end method

.method static synthetic access$0(Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;)Landroid/widget/TextView;
    .registers 2

    .prologue
    .line 51
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textview16:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$1(Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;)Ljava/lang/reflect/Method;
    .registers 2

    .prologue
    .line 673
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->convertFromTranslucent:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method private initialize(Landroid/os/Bundle;)V
    .registers 4

    .prologue
    .line 89
    const v0, 0x7f0801ce

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear19:Landroid/widget/LinearLayout;

    .line 90
    const v0, 0x7f0803d4

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->toolbar:Landroid/widget/LinearLayout;

    .line 91
    const v0, 0x7f08040b

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->vscroll1:Landroid/widget/ScrollView;

    .line 92
    const v0, 0x7f080179

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->imageview4:Landroid/widget/ImageView;

    .line 93
    const v0, 0x7f0801d0

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear20:Landroid/widget/LinearLayout;

    .line 94
    const v0, 0x7f080394

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textview16:Landroid/widget/TextView;

    .line 95
    const v0, 0x7f080395

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textview17:Landroid/widget/TextView;

    .line 96
    const v0, 0x7f0801c3

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear1:Landroid/widget/LinearLayout;

    .line 97
    const v0, 0x7f0801f9

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear6:Landroid/widget/LinearLayout;

    .line 98
    const v0, 0x7f080201

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear7:Landroid/widget/LinearLayout;

    .line 99
    const v0, 0x7f080208

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear8:Landroid/widget/LinearLayout;

    .line 100
    const v0, 0x7f080213

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear9:Landroid/widget/LinearLayout;

    .line 101
    const v0, 0x7f0801c4

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear10:Landroid/widget/LinearLayout;

    .line 102
    const v0, 0x7f0801c8

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear13:Landroid/widget/LinearLayout;

    .line 103
    const v0, 0x7f0801ca

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear15:Landroid/widget/LinearLayout;

    .line 104
    const v0, 0x7f0801cc

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear17:Landroid/widget/LinearLayout;

    .line 105
    const v0, 0x7f080411

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->whats_new:Landroid/widget/TextView;

    .line 106
    const v0, 0x7f080379

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textSobre:Landroid/widget/TextView;

    .line 107
    const v0, 0x7f08002b

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->about_app:Landroid/widget/TextView;

    .line 108
    const v0, 0x7f08036d

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textApp:Landroid/widget/TextView;

    .line 109
    const v0, 0x7f08024e

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->more_info:Landroid/widget/TextView;

    .line 110
    const v0, 0x7f08038f

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textview11:Landroid/widget/TextView;

    .line 111
    const v0, 0x7f0801c9

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear14:Landroid/widget/LinearLayout;

    .line 112
    const v0, 0x7f08036e

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textAtualizado:Landroid/widget/TextView;

    .line 113
    const v0, 0x7f080391

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textview13:Landroid/widget/TextView;

    .line 114
    const v0, 0x7f0801cb

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear16:Landroid/widget/LinearLayout;

    .line 115
    const v0, 0x7f080392

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textview14:Landroid/widget/TextView;

    .line 116
    const v0, 0x7f080393

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textview15:Landroid/widget/TextView;

    .line 117
    const v0, 0x7f0801cd

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear18:Landroid/widget/LinearLayout;

    .line 118
    const v0, 0x7f080378

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textLancado:Landroid/widget/TextView;

    .line 120
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->imageview4:Landroid/widget/ImageView;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 126
    return-void
.end method

.method private initializeLogic()V
    .registers 11

    .prologue
    const/4 v9, 0x1

    const/4 v1, 0x0

    .line 129
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->_initSlideActivity()V

    .line 130
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x13

    if-le v0, v2, :cond_1f

    .line 131
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 132
    const/high16 v2, 0x4000000

    invoke-virtual {v0, v2}, Landroid/view/Window;->clearFlags(I)V

    .line 133
    const/high16 v2, -0x80000000

    invoke-virtual {v0, v2}, Landroid/view/Window;->addFlags(I)V

    .line 134
    const v2, -0xd6d7c8

    invoke-virtual {v0, v2}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 136
    :cond_1f
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->toolbar:Landroid/widget/LinearLayout;

    const/high16 v2, 0x41300000    # 11.0f

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 138
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 142
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x15

    if-lt v2, v3, :cond_4a

    .line 143
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    const v3, -0xfaf5ec

    invoke-virtual {v2, v3}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 144
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    const v3, -0xfaf5ec

    invoke-virtual {v2, v3}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 219
    :cond_4a
    new-instance v2, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;

    invoke-direct {v2, p0, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;-><init>(Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;F)V

    .line 287
    const v0, 0x1020002

    :try_start_52
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 288
    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 290
    if-eqz v3, :cond_b3

    const-string v4, "JATO_INFO_ROOT"

    invoke-virtual {v3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_b3

    .line 291
    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 293
    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 294
    const-string v5, "JATO_INFO_ROOT"

    invoke-virtual {v4, v5}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    .line 296
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    .line 297
    sget-object v6, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    .line 298
    const/4 v7, 0x3

    new-array v7, v7, [I

    fill-array-data v7, :array_6ca

    .line 296
    invoke-direct {v5, v6, v7}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 300
    invoke-virtual {v4, v5}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 302
    new-instance v5, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;

    invoke-direct {v5, p0, p0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;-><init>(Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;Landroid/content/Context;)V

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    .line 303
    const/4 v7, -0x1

    .line 304
    const/4 v8, -0x1

    invoke-direct {v6, v7, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 302
    invoke-virtual {v4, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 307
    const/4 v5, 0x0

    invoke-virtual {v3, v5}, Landroid/view/View;->setBackgroundColor(I)V

    .line 309
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    .line 310
    const/4 v6, -0x1

    .line 311
    const/4 v7, -0x1

    invoke-direct {v5, v6, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 309
    invoke-virtual {v4, v3, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 314
    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    .line 315
    const/4 v5, -0x1

    .line 316
    const/4 v6, -0x1

    invoke-direct {v3, v5, v6}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 314
    invoke-virtual {v0, v4, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_b3
    .catch Ljava/lang/Exception; {:try_start_52 .. :try_end_b3} :catch_6c6

    .line 323
    :cond_b3
    :goto_b3
    :try_start_b3
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear19:Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 324
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->vscroll1:Landroid/widget/ScrollView;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 325
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear1:Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 327
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->vscroll1:Landroid/widget/ScrollView;

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 328
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->vscroll1:Landroid/widget/ScrollView;

    const/4 v3, 0x2

    invoke-virtual {v0, v3}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 329
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear1:Landroid/widget/LinearLayout;

    const/high16 v3, 0x41000000    # 8.0f

    invoke-virtual {v2, v3}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v2, v4}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v4

    const/high16 v5, 0x41000000    # 8.0f

    invoke-virtual {v2, v5}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v5

    const/high16 v6, 0x41c00000    # 24.0f

    invoke-virtual {v2, v6}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v6

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V
    :try_end_ee
    .catch Ljava/lang/Exception; {:try_start_b3 .. :try_end_ee} :catch_6c3

    .line 334
    :goto_ee
    :try_start_ee
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->toolbar:Landroid/widget/LinearLayout;

    const v3, -0xdfaf5ec

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 335
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->toolbar:Landroid/widget/LinearLayout;

    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v2, v3}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-virtual {v2, v4}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v4

    const/high16 v5, 0x41400000    # 12.0f

    invoke-virtual {v2, v5}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v5

    const/high16 v6, 0x41000000    # 8.0f

    invoke-virtual {v2, v6}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v6

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 337
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x15

    if-lt v0, v3, :cond_125

    .line 338
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->toolbar:Landroid/widget/LinearLayout;

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-virtual {v2, v3}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 341
    :cond_125
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->imageview4:Landroid/widget/ImageView;

    const v3, -0xc5faf5

    const v4, -0xe1d3

    const/high16 v5, 0x3fc00000    # 1.5f

    invoke-virtual {v2, v3, v4, v5}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->oval(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 342
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->imageview4:Landroid/widget/ImageView;

    const/high16 v3, 0x40000000    # 2.0f

    invoke-virtual {v2, v3}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    invoke-virtual {v2, v4}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    invoke-virtual {v2, v5}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    invoke-virtual {v2, v6}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v6

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 343
    const-string v0, "https://jatodosmods.com/wp-content/uploads/2024/01/cropped-Logo-Jato.png"

    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->imageview4:Landroid/widget/ImageView;

    invoke-virtual {v2, v0, v3}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->load(Ljava/lang/String;Landroid/widget/ImageView;)V

    .line 345
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear20:Landroid/widget/LinearLayout;

    const/16 v3, 0x10

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 346
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear20:Landroid/widget/LinearLayout;

    const/high16 v3, 0x40800000    # 4.0f

    invoke-virtual {v2, v3}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 348
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textview16:Landroid/widget/TextView;

    const/4 v3, -0x1

    const/high16 v4, 0x41880000    # 17.0f

    const/4 v5, 0x1

    invoke-virtual {v2, v0, v3, v4, v5}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->text(Landroid/widget/TextView;IFI)V

    .line 349
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textview16:Landroid/widget/TextView;

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 350
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textview16:Landroid/widget/TextView;

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 352
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textview17:Landroid/widget/TextView;

    const v3, -0x473f2a

    const/high16 v4, 0x41300000    # 11.0f

    const/4 v5, 0x1

    invoke-virtual {v2, v0, v3, v4, v5}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->text(Landroid/widget/TextView;IFI)V

    .line 353
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textview17:Landroid/widget/TextView;

    const-string v3, "Informa\u00e7\u00f5es do aplicativo"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 354
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textview17:Landroid/widget/TextView;

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 355
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textview17:Landroid/widget/TextView;

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
    :try_end_1a4
    .catch Ljava/lang/Exception; {:try_start_ee .. :try_end_1a4} :catch_6c0

    .line 360
    :goto_1a4
    :try_start_1a4
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear6:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->card(Landroid/view/View;)V

    .line 361
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear8:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->card(Landroid/view/View;)V

    .line 363
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 364
    const/4 v3, -0x1

    .line 365
    const/4 v4, -0x2

    .line 363
    invoke-direct {v0, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 367
    const/high16 v3, 0x41000000    # 8.0f

    invoke-virtual {v2, v3}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-virtual {v2, v4}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v4

    const/high16 v5, 0x41000000    # 8.0f

    invoke-virtual {v2, v5}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v5

    const/high16 v6, 0x41200000    # 10.0f

    invoke-virtual {v2, v6}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v6

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 368
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear6:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 370
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 371
    const/4 v3, -0x1

    .line 372
    const/4 v4, -0x2

    .line 370
    invoke-direct {v0, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 374
    const/high16 v3, 0x41000000    # 8.0f

    invoke-virtual {v2, v3}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-virtual {v2, v4}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v4

    const/high16 v5, 0x41000000    # 8.0f

    invoke-virtual {v2, v5}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v5

    const/high16 v6, 0x41200000    # 10.0f

    invoke-virtual {v2, v6}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v6

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 375
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear8:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 377
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->whats_new:Landroid/widget/TextView;

    const/4 v3, -0x1

    const/high16 v4, 0x41800000    # 16.0f

    const/4 v5, 0x1

    invoke-virtual {v2, v0, v3, v4, v5}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->text(Landroid/widget/TextView;IFI)V

    .line 378
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->whats_new:Landroid/widget/TextView;

    const-string v3, "Descri\u00e7\u00e3o"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 379
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->whats_new:Landroid/widget/TextView;

    const/high16 v3, 0x40800000    # 4.0f

    invoke-virtual {v2, v3}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    invoke-virtual {v2, v4}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v4

    const/high16 v5, 0x40800000    # 4.0f

    invoke-virtual {v2, v5}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v5

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-virtual {v2, v6}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v6

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 381
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textSobre:Landroid/widget/TextView;

    const v3, -0x473f2a

    const/high16 v4, 0x41500000    # 13.0f

    const/4 v5, 0x0

    invoke-virtual {v2, v0, v3, v4, v5}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->text(Landroid/widget/TextView;IFI)V

    .line 382
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textSobre:Landroid/widget/TextView;

    const/high16 v3, 0x40800000    # 4.0f

    invoke-virtual {v2, v3}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v3

    const/high16 v4, 0x40800000    # 4.0f

    invoke-virtual {v2, v4}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v4

    const/high16 v5, 0x40800000    # 4.0f

    invoke-virtual {v2, v5}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v5

    const/high16 v6, 0x40800000    # 4.0f

    invoke-virtual {v2, v6}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v6

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 383
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textSobre:Landroid/widget/TextView;

    const/high16 v3, 0x40400000    # 3.0f

    invoke-virtual {v2, v3}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v0, v3, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 385
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->about_app:Landroid/widget/TextView;

    const/4 v3, -0x1

    const/high16 v4, 0x41800000    # 16.0f

    const/4 v5, 0x1

    invoke-virtual {v2, v0, v3, v4, v5}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->text(Landroid/widget/TextView;IFI)V

    .line 386
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->about_app:Landroid/widget/TextView;

    const-string v3, "Sobre este aplicativo"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 387
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->about_app:Landroid/widget/TextView;

    const/high16 v3, 0x40800000    # 4.0f

    invoke-virtual {v2, v3}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    invoke-virtual {v2, v4}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v4

    const/high16 v5, 0x40800000    # 4.0f

    invoke-virtual {v2, v5}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v5

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-virtual {v2, v6}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v6

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 389
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textApp:Landroid/widget/TextView;

    const v3, -0x473f2a

    const/high16 v4, 0x41500000    # 13.0f

    const/4 v5, 0x0

    invoke-virtual {v2, v0, v3, v4, v5}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->text(Landroid/widget/TextView;IFI)V

    .line 390
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textApp:Landroid/widget/TextView;

    const/high16 v3, 0x40800000    # 4.0f

    invoke-virtual {v2, v3}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v3

    const/high16 v4, 0x40800000    # 4.0f

    invoke-virtual {v2, v4}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v4

    const/high16 v5, 0x40800000    # 4.0f

    invoke-virtual {v2, v5}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v5

    const/high16 v6, 0x40800000    # 4.0f

    invoke-virtual {v2, v6}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v6

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 391
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textApp:Landroid/widget/TextView;

    const/high16 v3, 0x40400000    # 3.0f

    invoke-virtual {v2, v3}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v0, v3, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V
    :try_end_2c2
    .catch Ljava/lang/Exception; {:try_start_1a4 .. :try_end_2c2} :catch_6bd

    .line 396
    :goto_2c2
    :try_start_2c2
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear7:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->redLine(Landroid/view/View;)V

    .line 397
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear9:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->redLine(Landroid/view/View;)V

    .line 399
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 400
    const/4 v3, -0x1

    .line 401
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v2, v4}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v4

    .line 399
    invoke-direct {v0, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 403
    const/high16 v3, 0x41a00000    # 20.0f

    invoke-virtual {v2, v3}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v3

    const/4 v4, 0x0

    const/high16 v5, 0x41a00000    # 20.0f

    invoke-virtual {v2, v5}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v5

    const/4 v6, 0x0

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 404
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear7:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 406
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 407
    const/4 v3, -0x1

    .line 408
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v2, v4}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v4

    .line 406
    invoke-direct {v0, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 410
    const/high16 v3, 0x41a00000    # 20.0f

    invoke-virtual {v2, v3}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v3

    const/4 v4, 0x0

    const/high16 v5, 0x41a00000    # 20.0f

    invoke-virtual {v2, v5}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v5

    const/4 v6, 0x0

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 411
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear9:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_310
    .catch Ljava/lang/Exception; {:try_start_2c2 .. :try_end_310} :catch_6ba

    .line 416
    :goto_310
    :try_start_310
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear10:Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 417
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear10:Landroid/widget/LinearLayout;

    const/high16 v3, 0x41000000    # 8.0f

    invoke-virtual {v2, v3}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v2, v4}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v4

    const/high16 v5, 0x41000000    # 8.0f

    invoke-virtual {v2, v5}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v5

    const/high16 v6, 0x40800000    # 4.0f

    invoke-virtual {v2, v6}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v6

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 419
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->more_info:Landroid/widget/TextView;

    const/4 v3, -0x1

    const/high16 v4, 0x41880000    # 17.0f

    const/4 v5, 0x1

    invoke-virtual {v2, v0, v3, v4, v5}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->text(Landroid/widget/TextView;IFI)V

    .line 420
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->more_info:Landroid/widget/TextView;

    const-string v3, "Informa\u00e7\u00f5es"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 421
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->more_info:Landroid/widget/TextView;

    const/high16 v3, 0x41000000    # 8.0f

    invoke-virtual {v2, v3}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v3

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-virtual {v2, v4}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v4

    const/high16 v5, 0x41000000    # 8.0f

    invoke-virtual {v2, v5}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v5

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-virtual {v2, v6}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v6

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V
    :try_end_360
    .catch Ljava/lang/Exception; {:try_start_310 .. :try_end_360} :catch_6b4

    .line 424
    :try_start_360
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 425
    const v3, -0xe1d3

    invoke-virtual {v0, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 427
    const-string v3, "JATO_MORE_LINE"

    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear10:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getTag()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3bf

    .line 428
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear10:Landroid/widget/LinearLayout;

    const-string v4, "JATO_MORE_LINE"

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 430
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 431
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 432
    const/16 v4, 0x10

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 434
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    .line 435
    const/4 v5, -0x2

    .line 436
    const/4 v6, -0x1

    .line 434
    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 438
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x40800000    # 4.0f

    invoke-virtual {v2, v7}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v7

    const/4 v8, 0x0

    invoke-virtual {v4, v5, v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 440
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear10:Landroid/widget/LinearLayout;

    const/4 v6, 0x0

    invoke-virtual {v5, v3, v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 442
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    .line 443
    const/high16 v5, 0x40800000    # 4.0f

    invoke-virtual {v2, v5}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v5

    .line 444
    const/high16 v6, 0x41e00000    # 28.0f

    invoke-virtual {v2, v6}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v6

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 442
    invoke-virtual {v3, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_3bf
    .catch Ljava/lang/Exception; {:try_start_360 .. :try_end_3bf} :catch_6b7

    .line 453
    :cond_3bf
    :goto_3bf
    :try_start_3bf
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear13:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->row(Landroid/view/View;)V

    .line 454
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear15:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->row(Landroid/view/View;)V

    .line 455
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear17:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->row(Landroid/view/View;)V

    .line 457
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 458
    const/4 v3, -0x1

    .line 459
    const/4 v4, -0x2

    .line 457
    invoke-direct {v0, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 461
    const/high16 v3, 0x41000000    # 8.0f

    invoke-virtual {v2, v3}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v3

    const/high16 v4, 0x40800000    # 4.0f

    invoke-virtual {v2, v4}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v4

    const/high16 v5, 0x41000000    # 8.0f

    invoke-virtual {v2, v5}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v5

    const/high16 v6, 0x40e00000    # 7.0f

    invoke-virtual {v2, v6}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v6

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 462
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear13:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 464
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 465
    const/4 v3, -0x1

    .line 466
    const/4 v4, -0x2

    .line 464
    invoke-direct {v0, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 468
    const/high16 v3, 0x41000000    # 8.0f

    invoke-virtual {v2, v3}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v3

    const/high16 v4, 0x40800000    # 4.0f

    invoke-virtual {v2, v4}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v4

    const/high16 v5, 0x41000000    # 8.0f

    invoke-virtual {v2, v5}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v5

    const/high16 v6, 0x40e00000    # 7.0f

    invoke-virtual {v2, v6}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v6

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 469
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear15:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 471
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 472
    const/4 v3, -0x1

    .line 473
    const/4 v4, -0x2

    .line 471
    invoke-direct {v0, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 475
    const/high16 v3, 0x41000000    # 8.0f

    invoke-virtual {v2, v3}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v3

    const/high16 v4, 0x40800000    # 4.0f

    invoke-virtual {v2, v4}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v4

    const/high16 v5, 0x41000000    # 8.0f

    invoke-virtual {v2, v5}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v5

    const/high16 v6, 0x41200000    # 10.0f

    invoke-virtual {v2, v6}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v6

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 476
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear17:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 478
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear14:Landroid/widget/LinearLayout;

    const/16 v3, 0x15

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 479
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear16:Landroid/widget/LinearLayout;

    const/16 v3, 0x15

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 480
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear18:Landroid/widget/LinearLayout;

    const/16 v3, 0x15

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 482
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textview11:Landroid/widget/TextView;

    const v3, -0x473f2a

    const/high16 v4, 0x41500000    # 13.0f

    const/4 v5, 0x1

    invoke-virtual {v2, v0, v3, v4, v5}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->text(Landroid/widget/TextView;IFI)V

    .line 483
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textview11:Landroid/widget/TextView;

    const-string v3, "Atualizado em"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 485
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textAtualizado:Landroid/widget/TextView;

    const/4 v3, -0x1

    const/high16 v4, 0x41500000    # 13.0f

    const/4 v5, 0x1

    invoke-virtual {v2, v0, v3, v4, v5}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->text(Landroid/widget/TextView;IFI)V

    .line 487
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textview13:Landroid/widget/TextView;

    const v3, -0x473f2a

    const/high16 v4, 0x41500000    # 13.0f

    const/4 v5, 0x1

    invoke-virtual {v2, v0, v3, v4, v5}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->text(Landroid/widget/TextView;IFI)V

    .line 488
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textview13:Landroid/widget/TextView;

    const-string v3, "Enviado por"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 490
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textview14:Landroid/widget/TextView;

    const v3, -0xe1d3

    const/high16 v4, 0x41500000    # 13.0f

    const/4 v5, 0x1

    invoke-virtual {v2, v0, v3, v4, v5}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->text(Landroid/widget/TextView;IFI)V

    .line 491
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textview14:Landroid/widget/TextView;

    const-string v3, "@JatoDosMods"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 493
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textview15:Landroid/widget/TextView;

    const v3, -0x473f2a

    const/high16 v4, 0x41500000    # 13.0f

    const/4 v5, 0x1

    invoke-virtual {v2, v0, v3, v4, v5}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->text(Landroid/widget/TextView;IFI)V

    .line 494
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textview15:Landroid/widget/TextView;

    const-string v3, "Lan\u00e7ado em"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 496
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textLancado:Landroid/widget/TextView;

    const/4 v3, -0x1

    const/high16 v4, 0x41500000    # 13.0f

    const/4 v5, 0x1

    invoke-virtual {v2, v0, v3, v4, v5}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->text(Landroid/widget/TextView;IFI)V
    :try_end_4b2
    .catch Ljava/lang/Exception; {:try_start_3bf .. :try_end_4b2} :catch_6b1

    .line 501
    :goto_4b2
    :try_start_4b2
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 502
    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 503
    const/16 v3, 0x10

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 504
    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v2, v3}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-virtual {v2, v4}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v4

    const/high16 v5, 0x41400000    # 12.0f

    invoke-virtual {v2, v5}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v5

    const/high16 v6, 0x41200000    # 10.0f

    invoke-virtual {v2, v6}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v6

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 505
    const v3, -0x22eee7d9

    const/high16 v4, 0x41900000    # 18.0f

    const v5, 0x44ff1e2d

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3, v4, v5, v6}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->stroke(IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 507
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 508
    const-string v4, "\u25cf"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 509
    const v4, -0x8900fd

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 510
    const/high16 v4, 0x41600000    # 14.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 511
    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 513
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    .line 514
    const/high16 v5, 0x41e00000    # 28.0f

    invoke-virtual {v2, v5}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v5

    .line 515
    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 513
    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 518
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 519
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 520
    const/16 v4, 0x10

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 522
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    .line 523
    const/4 v5, 0x0

    .line 524
    const/4 v6, -0x2

    .line 525
    const/high16 v7, 0x3f800000    # 1.0f

    .line 522
    invoke-direct {v4, v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 527
    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 529
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 530
    const-string v5, "Aplicativo verificado"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 531
    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 532
    const/high16 v5, 0x41500000    # 13.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 533
    const-string v5, "sans"

    const/4 v6, 0x1

    invoke-static {v5, v6}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 534
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 536
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 537
    const-string v5, "Informa\u00e7\u00f5es carregadas com seguran\u00e7a."

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 538
    const v5, -0x473f2a

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 539
    const/high16 v5, 0x41300000    # 11.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 540
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 542
    const-string v3, "JATO_STATUS_CARD"

    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear1:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getTag()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5a8

    .line 543
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear1:Landroid/widget/LinearLayout;

    const-string v4, "JATO_STATUS_CARD"

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 545
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 546
    const/4 v4, -0x1

    .line 547
    const/4 v5, -0x2

    .line 545
    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 549
    const/high16 v4, 0x41000000    # 8.0f

    invoke-virtual {v2, v4}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v4

    const/high16 v5, 0x41000000    # 8.0f

    invoke-virtual {v2, v5}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v5

    const/high16 v6, 0x41000000    # 8.0f

    invoke-virtual {v2, v6}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v6

    const/high16 v7, 0x41200000    # 10.0f

    invoke-virtual {v2, v7}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v7

    invoke-virtual {v3, v4, v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 551
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear1:Landroid/widget/LinearLayout;

    const/4 v5, 0x0

    invoke-virtual {v4, v0, v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 554
    :cond_5a8
    new-instance v3, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoPressTouch;

    invoke-direct {v3, p0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoPressTouch;-><init>(Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
    :try_end_5b0
    .catch Ljava/lang/Exception; {:try_start_4b2 .. :try_end_5b0} :catch_6ae

    .line 559
    :goto_5b0
    const/4 v0, 0x6

    :try_start_5b1
    new-array v3, v0, [Landroid/view/View;

    const/4 v0, 0x0

    .line 560
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear6:Landroid/widget/LinearLayout;

    aput-object v4, v3, v0

    const/4 v0, 0x1

    .line 561
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear8:Landroid/widget/LinearLayout;

    aput-object v4, v3, v0

    const/4 v0, 0x2

    .line 562
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear10:Landroid/widget/LinearLayout;

    aput-object v4, v3, v0

    const/4 v0, 0x3

    .line 563
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear13:Landroid/widget/LinearLayout;

    aput-object v4, v3, v0

    const/4 v0, 0x4

    .line 564
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear15:Landroid/widget/LinearLayout;

    aput-object v4, v3, v0

    const/4 v0, 0x5

    .line 565
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->linear17:Landroid/widget/LinearLayout;

    aput-object v4, v3, v0

    move v0, v1

    .line 568
    :goto_5d2
    array-length v1, v3
    :try_end_5d3
    .catch Ljava/lang/Exception; {:try_start_5b1 .. :try_end_5d3} :catch_6ab

    if-lt v0, v1, :cond_66c

    .line 582
    :goto_5d5
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    .line 583
    new-array v1, v9, [I

    .line 585
    new-instance v3, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$2;

    invoke-direct {v3, p0, v1, v2, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$2;-><init>(Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;[ILcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;Landroid/os/Handler;)V

    .line 608
    const-wide/16 v4, 0x15e

    invoke-virtual {v0, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 609
    sget-object v0, Landroid/os/Build$VERSION;->SDK:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    const-wide/high16 v2, 0x4039000000000000L    # 25.0

    cmpl-double v0, v0, v2

    if-lez v0, :cond_69f

    .line 610
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->imageview4:Landroid/widget/ImageView;

    const-string v1, "Voltar"

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setTooltipText(Ljava/lang/CharSequence;)V

    .line 620
    :goto_5f9
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const v1, -0xd6d7c8

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 621
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->imageview4:Landroid/widget/ImageView;

    const-string v1, "#FFFFFF"

    invoke-virtual {p0, v0, v1}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->_Ripple_Drawable(Landroid/view/View;Ljava/lang/String;)V

    .line 622
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textSobre:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "novidades"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 623
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textSobre:Landroid/widget/TextView;

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 624
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textview16:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "appnome"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 625
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textApp:Landroid/widget/TextView;

    const-string v1, "\u2022"

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "appnome"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 626
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textAtualizado:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "atualizado"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 627
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textLancado:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "lancamento"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 628
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->textSobre:Landroid/widget/TextView;

    const-string v1, "#FF0000"

    invoke-virtual {p0, v0, v1}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->_Linkify(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 629
    return-void

    .line 569
    :cond_66c
    :try_start_66c
    aget-object v1, v3, v0

    .line 570
    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Landroid/view/View;->setAlpha(F)V

    .line 571
    const/high16 v4, 0x41600000    # 14.0f

    invoke-virtual {v2, v4}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v1, v4}, Landroid/view/View;->setTranslationY(F)V

    .line 572
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 573
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v1, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 574
    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 575
    mul-int/lit8 v4, v0, 0x46

    int-to-long v4, v4

    invoke-virtual {v1, v4, v5}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 576
    const-wide/16 v4, 0x104

    invoke-virtual {v1, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 577
    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_69b
    .catch Ljava/lang/Exception; {:try_start_66c .. :try_end_69b} :catch_6ab

    .line 568
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_5d2

    .line 612
    :cond_69f
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->imageview4:Landroid/widget/ImageView;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$3;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$3;-><init>(Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    goto/16 :goto_5f9

    :catch_6ab
    move-exception v0

    goto/16 :goto_5d5

    :catch_6ae
    move-exception v0

    goto/16 :goto_5b0

    :catch_6b1
    move-exception v0

    goto/16 :goto_4b2

    :catch_6b4
    move-exception v0

    goto/16 :goto_3bf

    :catch_6b7
    move-exception v0

    goto/16 :goto_3bf

    :catch_6ba
    move-exception v0

    goto/16 :goto_310

    :catch_6bd
    move-exception v0

    goto/16 :goto_2c2

    :catch_6c0
    move-exception v0

    goto/16 :goto_1a4

    :catch_6c3
    move-exception v0

    goto/16 :goto_ee

    :catch_6c6
    move-exception v0

    goto/16 :goto_b3

    .line 298
    nop

    :array_6ca
    .array-data 4
        -0xfaf5ec
        -0xf5efe0
        -0xeee7d9
    .end array-data
.end method


# virtual methods
.method public _Linkify(Landroid/widget/TextView;Ljava/lang/String;)V
    .registers 7

    .prologue
    const/4 v3, 0x1

    .line 774
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setClickable(Z)V

    .line 776
    invoke-static {p1, v3}, Landroid/text/util/Linkify;->addLinks(Landroid/widget/TextView;I)Z

    .line 778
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

    .line 780
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setLinksClickable(Z)V

    .line 781
    return-void
.end method

.method public _Ripple_Drawable(Landroid/view/View;Ljava/lang/String;)V
    .registers 9

    .prologue
    const/4 v5, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 769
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

    .line 770
    return-void
.end method

.method public _initSlideActivity()V
    .registers 8

    .prologue
    const/4 v2, 0x0

    .line 632
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const v1, 0x106000d

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    .line 633
    invoke-static {p0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    .line 634
    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->MIN_DISTANCE:F

    .line 636
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->rootView:Landroid/view/ViewGroup;

    .line 638
    const/16 v0, 0xb4

    iput v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->maxAlpha:I

    .line 640
    :try_start_2d
    const-class v0, Landroid/app/Activity;

    const-string v1, "convertFromTranslucent"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->convertFromTranslucent:Ljava/lang/reflect/Method;

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->convertFromTranslucent:Ljava/lang/reflect/Method;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 641
    const-class v0, Landroid/app/Activity;

    const-string v1, "getActivityOptions"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 642
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->options:Ljava/lang/Object;

    .line 643
    const-class v0, Landroid/app/Activity;

    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredClasses()[Ljava/lang/Class;

    move-result-object v3

    .line 644
    const/4 v1, 0x0

    .line 645
    array-length v4, v3

    :goto_60
    if-lt v2, v4, :cond_7e

    .line 650
    const-class v0, Landroid/app/Activity;

    const-string v2, "convertToTranslucent"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Class;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const/4 v1, 0x1

    const-class v4, Landroid/app/ActivityOptions;

    aput-object v4, v3, v1

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->convertToTranslucent:Ljava/lang/reflect/Method;

    .line 651
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->convertToTranslucent:Ljava/lang/reflect/Method;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 655
    :goto_7d
    return-void

    .line 645
    :cond_7e
    aget-object v0, v3, v2

    .line 646
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "TranslucentConversionListener"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    :try_end_89
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_89} :catch_90

    move-result v5

    if-eqz v5, :cond_99

    .line 645
    :goto_8c
    add-int/lit8 v2, v2, 0x1

    move-object v1, v0

    goto :goto_60

    .line 652
    :catch_90
    move-exception v0

    .line 653
    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->showMessage(Ljava/lang/String;)V

    goto :goto_7d

    :cond_99
    move-object v0, v1

    goto :goto_8c
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 8

    .prologue
    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    const/4 v0, 0x1

    const/4 v3, 0x0

    const/4 v1, 0x0

    .line 681
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    packed-switch v2, :pswitch_data_10c

    .line 755
    iput-boolean v1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->enableSwipe:Z

    .line 756
    iput-boolean v1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->lockSwipe:Z

    .line 759
    :cond_10
    :goto_10
    iget-boolean v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->enableSwipe:Z

    if-eqz v0, :cond_18

    .line 760
    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->setAction(I)V

    .line 762
    :cond_18
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0

    .line 683
    :pswitch_1d
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->downX:F

    .line 684
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iput v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->downY:F

    .line 685
    iput-boolean v1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->enableSwipe:Z

    .line 686
    iput-boolean v1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->lockSwipe:Z

    .line 689
    :try_start_2d
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->convertToTranslucent:Ljava/lang/reflect/Method;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    const/4 v3, 0x0

    aput-object v3, v1, v2

    const/4 v2, 0x1

    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->options:Ljava/lang/Object;

    aput-object v3, v1, v2

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3e
    .catch Ljava/lang/Throwable; {:try_start_2d .. :try_end_3e} :catch_3f

    goto :goto_10

    .line 692
    :catch_3f
    move-exception v0

    goto :goto_10

    .line 694
    :pswitch_41
    iget-boolean v2, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->lockSwipe:Z

    if-nez v2, :cond_10

    .line 695
    iget-boolean v2, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->enableSwipe:Z

    if-eqz v2, :cond_9b

    .line 696
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget v1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->downX:F

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->MIN_DISTANCE:F

    sub-float/2addr v0, v1

    .line 697
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->rootView:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getWidth()I

    move-result v1

    int-to-float v1, v1

    cmpl-float v1, v0, v1

    if-gez v1, :cond_62

    cmpg-float v1, v0, v3

    if-gtz v1, :cond_68

    .line 698
    :cond_62
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->rootView:Landroid/view/ViewGroup;

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->setTranslationX(F)V

    goto :goto_10

    .line 700
    :cond_68
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->rootView:Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->setTranslationX(F)V

    .line 702
    float-to-double v0, v0

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->rootView:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getWidth()I

    move-result v2

    int-to-double v2, v2

    div-double/2addr v0, v2

    mul-double/2addr v0, v4

    double-to-int v0, v0

    .line 706
    iget v1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->maxAlpha:I

    int-to-double v2, v1

    div-double/2addr v2, v4

    int-to-double v0, v0

    mul-double/2addr v0, v2

    double-to-int v0, v0

    .line 709
    iget v1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->maxAlpha:I

    sub-int v0, v1, v0

    .line 711
    sget v1, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->SCRIM_R:I

    sget v2, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->SCRIM_G:I

    sget v3, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->SCRIM_B:I

    invoke-static {v0, v1, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    .line 713
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v2, v0}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_10

    .line 716
    :cond_9b
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    iget v3, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->downY:F

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v3, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->MIN_DISTANCE:F

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_b2

    .line 717
    iput-boolean v1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->enableSwipe:Z

    .line 718
    iput-boolean v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->lockSwipe:Z

    goto/16 :goto_10

    .line 720
    :cond_b2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    iget v3, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->downX:F

    sub-float/2addr v2, v3

    iget v3, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->MIN_DISTANCE:F

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_c3

    :goto_bf
    iput-boolean v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->enableSwipe:Z

    goto/16 :goto_10

    :cond_c3
    move v0, v1

    goto :goto_bf

    .line 726
    :pswitch_c5
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->rootView:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getTranslationX()F

    move-result v0

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->rootView:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x5

    int-to-float v2, v2

    cmpl-float v0, v0, v2

    if-lez v0, :cond_f3

    .line 727
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->rootView:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 728
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->rootView:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 730
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$4;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$4;-><init>(Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;)V

    .line 729
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    goto/16 :goto_10

    .line 739
    :cond_f3
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->rootView:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 740
    invoke-virtual {v0, v3}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 742
    new-instance v2, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$5;

    invoke-direct {v2, p0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$5;-><init>(Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;)V

    .line 741
    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    .line 750
    iput-boolean v1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->enableSwipe:Z

    .line 751
    iput-boolean v1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->lockSwipe:Z

    goto/16 :goto_10

    .line 681
    nop

    :pswitch_data_10c
    .packed-switch 0x0
        :pswitch_1d
        :pswitch_c5
        :pswitch_41
    .end packed-switch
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
    .line 811
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 812
    invoke-virtual {p1}, Landroid/widget/ListView;->getCheckedItemPositions()Landroid/util/SparseBooleanArray;

    move-result-object v2

    .line 813
    const/4 v0, 0x0

    :goto_a
    invoke-virtual {v2}, Landroid/util/SparseBooleanArray;->size()I

    move-result v3

    if-lt v0, v3, :cond_11

    .line 817
    return-object v1

    .line 814
    :cond_11
    invoke-virtual {v2, v0}, Landroid/util/SparseBooleanArray;->valueAt(I)Z

    move-result v3

    if-eqz v3, :cond_23

    .line 815
    invoke-virtual {v2, v0}, Landroid/util/SparseBooleanArray;->keyAt(I)I

    move-result v3

    int-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 813
    :cond_23
    add-int/lit8 v0, v0, 0x1

    goto :goto_a
.end method

.method public getDip(I)F
    .registers 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 822
    const/4 v0, 0x1

    int-to-float v1, p1

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->getResources()Landroid/content/res/Resources;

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
    .line 832
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->getResources()Landroid/content/res/Resources;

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
    .line 827
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->getResources()Landroid/content/res/Resources;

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
    .line 791
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 792
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 793
    const/4 v1, 0x0

    aget v0, v0, v1

    return v0
.end method

.method public getLocationY(Landroid/view/View;)I
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 798
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 799
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 800
    const/4 v1, 0x1

    aget v0, v0, v1

    return v0
.end method

.method public getRandom(II)I
    .registers 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 805
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    .line 806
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
    .line 81
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 82
    const v0, 0x7f0b006e

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->setContentView(I)V

    .line 83
    invoke-direct {p0, p1}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->initialize(Landroid/os/Bundle;)V

    .line 84
    invoke-static {p0}, Lcom/google/firebase/FirebaseApp;->initializeApp(Landroid/content/Context;)Lcom/google/firebase/FirebaseApp;

    .line 85
    invoke-direct {p0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->initializeLogic()V

    .line 86
    return-void
.end method

.method public showMessage(Ljava/lang/String;)V
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 786
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 787
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.InfoAppActivity.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.InfoAppActivity$1)
.class Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1;
.super Ljava/lang/Object;
.source "InfoAppActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->initialize(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;)V
    .registers 2

    .prologue
    .line 120
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1;->this$0:Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 123
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1;->this$0:Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->finish()V

    .line 124
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.InfoAppActivity.C1JatoInfoTheme (com.jatodoshackers.returnsffh4v151.InfoAppActivity$1JatoInfoTheme)
.class Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;
.super Ljava/lang/Object;
.source "InfoAppActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "JatoInfoTheme"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;

.field private final synthetic val$jatoDen:F


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;F)V
    .registers 3

    .prologue
    .line 147
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->this$0:Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;

    iput p2, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->val$jatoDen:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method bg(IF)Landroid/graphics/drawable/GradientDrawable;
    .registers 5

    .prologue
    .line 153
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 154
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 155
    invoke-virtual {p0, p2}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 156
    return-object v0
.end method

.method card(Landroid/view/View;)V
    .registers 6

    .prologue
    .line 187
    const v0, -0x22eee7d9

    const/high16 v1, 0x41900000    # 18.0f

    const v2, 0x44ff1e2d

    const/high16 v3, 0x3f800000    # 1.0f

    :try_start_a
    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->stroke(IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 188
    const/high16 v0, 0x41400000    # 12.0f

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v0

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0, v1}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v1

    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {p0, v2}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {p0, v3}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v3

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 189
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_3c

    .line 190
    const/high16 v0, 0x40000000    # 2.0f

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setElevation(F)V
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_3c} :catch_3d

    .line 194
    :cond_3c
    :goto_3c
    return-void

    :catch_3d
    move-exception v0

    goto :goto_3c
.end method

.method dp(F)I
    .registers 4

    .prologue
    .line 149
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->val$jatoDen:F

    mul-float/2addr v0, p1

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method load(Ljava/lang/String;Landroid/widget/ImageView;)V
    .registers 5

    .prologue
    .line 213
    :try_start_0
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->this$0:Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestManager;->load(Landroid/net/Uri;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_15} :catch_16

    .line 216
    :goto_15
    return-void

    :catch_16
    move-exception v0

    goto :goto_15
.end method

.method oval(IIF)Landroid/graphics/drawable/GradientDrawable;
    .registers 6

    .prologue
    .line 168
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 169
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 170
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 171
    invoke-virtual {p0, p3}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v1

    invoke-virtual {v0, v1, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 172
    return-object v0
.end method

.method redLine(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 206
    const v0, 0x55ff1e2d

    :try_start_3
    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundColor(I)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_6} :catch_7

    .line 209
    :goto_6
    return-void

    :catch_7
    move-exception v0

    goto :goto_6
.end method

.method row(Landroid/view/View;)V
    .registers 6

    .prologue
    .line 198
    const v0, -0x66eee7d9

    const/high16 v1, 0x41600000    # 14.0f

    const v2, 0x223a4356

    const/high16 v3, 0x3f800000    # 1.0f

    :try_start_a
    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->stroke(IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 199
    const/high16 v0, 0x41000000    # 8.0f

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v0

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-virtual {p0, v1}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v1

    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v2

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-virtual {p0, v3}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v3

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/view/View;->setPadding(IIII)V
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_2c} :catch_2d

    .line 202
    :goto_2c
    return-void

    :catch_2d
    move-exception v0

    goto :goto_2c
.end method

.method stroke(IFIF)Landroid/graphics/drawable/GradientDrawable;
    .registers 7

    .prologue
    .line 160
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 161
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 162
    invoke-virtual {p0, p2}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 163
    invoke-virtual {p0, p4}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v1

    invoke-virtual {v0, v1, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 164
    return-object v0
.end method

.method text(Landroid/widget/TextView;IFI)V
    .registers 6

    .prologue
    .line 177
    :try_start_0
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 178
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 179
    const-string v0, "sans"

    invoke-static {v0, p4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 180
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_13} :catch_14

    .line 183
    :goto_13
    return-void

    :catch_14
    move-exception v0

    goto :goto_13
.end method

###### Class com.jatodoshackers.returnsffh4v151.InfoAppActivity.C1JatoParticlesView (com.jatodoshackers.returnsffh4v151.InfoAppActivity$1JatoParticlesView)
.class Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;
.super Landroid/view/View;
.source "InfoAppActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "JatoParticlesView"
.end annotation


# instance fields
.field p:Landroid/graphics/Paint;

.field r:Ljava/util/Random;

.field ss:[F

.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;

.field total:I

.field xs:[F

.field ys:[F


# direct methods
.method public constructor <init>(Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;Landroid/content/Context;)V
    .registers 5

    .prologue
    .line 229
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;->this$0:Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;

    .line 230
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 222
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;->p:Landroid/graphics/Paint;

    .line 223
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;->r:Ljava/util/Random;

    .line 227
    const/16 v0, 0x55

    iput v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;->total:I

    .line 231
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 8

    .prologue
    .line 248
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 250
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;->xs:[F

    if-eqz v0, :cond_c

    .line 251
    const/4 v0, 0x0

    :goto_8
    iget v1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;->total:I

    if-lt v0, v1, :cond_12

    .line 270
    :cond_c
    const-wide/16 v0, 0x1c

    invoke-virtual {p0, v0, v1}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;->postInvalidateDelayed(J)V

    .line 271
    return-void

    .line 252
    :cond_12
    rem-int/lit8 v1, v0, 0x4

    if-nez v1, :cond_80

    .line 253
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;->p:Landroid/graphics/Paint;

    const v2, 0x77ff1e2d

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 258
    :goto_1e
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;->xs:[F

    aget v1, v1, v0

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;->ys:[F

    aget v2, v2, v0

    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;->ss:[F

    aget v3, v3, v0

    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 260
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;->ys:[F

    aget v2, v1, v0

    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;->ss:[F

    aget v3, v3, v0

    const v4, 0x3f8ccccd    # 1.1f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    aput v2, v1, v0

    .line 261
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;->xs:[F

    aget v2, v1, v0

    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;->ys:[F

    aget v3, v3, v0

    const/high16 v4, 0x42000000    # 32.0f

    div-float/2addr v3, v4

    float-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v3, v4

    const v4, 0x3f333333    # 0.7f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    aput v2, v1, v0

    .line 263
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;->ys:[F

    aget v1, v1, v0

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    cmpl-float v1, v1, v2

    if-lez v1, :cond_7d

    .line 264
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;->ys:[F

    const/high16 v2, -0x3ec00000    # -12.0f

    aput v2, v1, v0

    .line 265
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;->xs:[F

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;->r:Ljava/util/Random;

    const/4 v3, 0x1

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;->getWidth()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    int-to-float v2, v2

    aput v2, v1, v0

    .line 251
    :cond_7d
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 255
    :cond_80
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;->p:Landroid/graphics/Paint;

    const v2, 0x33ffffff

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_1e
.end method

.method protected onSizeChanged(IIII)V
    .registers 10

    .prologue
    const/4 v4, 0x1

    .line 235
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;->total:I

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;->xs:[F

    .line 236
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;->total:I

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;->ys:[F

    .line 237
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;->total:I

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;->ss:[F

    .line 239
    const/4 v0, 0x0

    :goto_14
    iget v1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;->total:I

    if-lt v0, v1, :cond_19

    .line 244
    return-void

    .line 240
    :cond_19
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;->xs:[F

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;->r:Ljava/util/Random;

    invoke-static {v4, p1}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    int-to-float v2, v2

    aput v2, v1, v0

    .line 241
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;->ys:[F

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;->r:Ljava/util/Random;

    invoke-static {v4, p2}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    int-to-float v2, v2

    aput v2, v1, v0

    .line 242
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;->ss:[F

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoParticlesView;->r:Ljava/util/Random;

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    int-to-float v2, v2

    aput v2, v1, v0

    .line 239
    add-int/lit8 v0, v0, 0x1

    goto :goto_14
.end method

###### Class com.jatodoshackers.returnsffh4v151.InfoAppActivity.C1JatoPressTouch (com.jatodoshackers.returnsffh4v151.InfoAppActivity$1JatoPressTouch)
.class Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoPressTouch;
.super Ljava/lang/Object;
.source "InfoAppActivity.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "JatoPressTouch"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;)V
    .registers 2

    .prologue
    .line 274
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoPressTouch;->this$0:Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 7

    .prologue
    const v1, 0x3f79999a    # 0.975f

    const/high16 v2, 0x3f800000    # 1.0f

    .line 277
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_29

    .line 278
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const v1, 0x3f6147ae    # 0.88f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0x50

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 282
    :cond_27
    :goto_27
    const/4 v0, 0x0

    return v0

    .line 279
    :cond_29
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_37

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_27

    .line 280
    :cond_37
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0x82

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_27
.end method

###### Class com.jatodoshackers.returnsffh4v151.InfoAppActivity.AnonymousClass2 (com.jatodoshackers.returnsffh4v151.InfoAppActivity$2)
.class Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$2;
.super Ljava/lang/Object;
.source "InfoAppActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;

.field private final synthetic val$jatoTitleHandler:Landroid/os/Handler;

.field private final synthetic val$jatoTitleStep:[I

.field private final synthetic val$ji:Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;[ILcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;Landroid/os/Handler;)V
    .registers 5

    .prologue
    .line 585
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$2;->this$0:Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$2;->val$jatoTitleStep:[I

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$2;->val$ji:Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;

    iput-object p4, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$2;->val$jatoTitleHandler:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .prologue
    .line 589
    :try_start_0
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$2;->val$jatoTitleStep:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    rem-int/lit8 v0, v0, 0x4

    .line 591
    if-nez v0, :cond_31

    .line 592
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$2;->this$0:Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->access$0(Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$2;->val$ji:Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-virtual {v1, v2}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v1

    int-to-float v1, v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const v4, -0x6600e1d3

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 601
    :goto_20
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$2;->val$jatoTitleStep:[I

    const/4 v1, 0x0

    aget v2, v0, v1

    add-int/lit8 v2, v2, 0x1

    aput v2, v0, v1

    .line 602
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$2;->val$jatoTitleHandler:Landroid/os/Handler;

    const-wide/16 v2, 0x2bc

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 605
    :goto_30
    return-void

    .line 593
    :cond_31
    const/4 v1, 0x1

    if-ne v0, v1, :cond_4e

    .line 594
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$2;->this$0:Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->access$0(Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$2;->val$ji:Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;

    const/high16 v2, 0x40800000    # 4.0f

    invoke-virtual {v1, v2}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v1

    int-to-float v1, v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const v4, -0x4400e1d3

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    goto :goto_20

    :catch_4c
    move-exception v0

    goto :goto_30

    .line 595
    :cond_4e
    const/4 v1, 0x2

    if-ne v0, v1, :cond_69

    .line 596
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$2;->this$0:Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->access$0(Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$2;->val$ji:Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-virtual {v1, v2}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$1JatoInfoTheme;->dp(F)I

    move-result v1

    int-to-float v1, v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const v4, 0x7776ff03

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    goto :goto_20

    .line 598
    :cond_69
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$2;->this$0:Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->access$0(Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/TextView;->setShadowLayer(FFFI)V
    :try_end_76
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_76} :catch_4c

    goto :goto_20
.end method

###### Class com.jatodoshackers.returnsffh4v151.InfoAppActivity.AnonymousClass3 (com.jatodoshackers.returnsffh4v151.InfoAppActivity$3)
.class Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$3;
.super Ljava/lang/Object;
.source "InfoAppActivity.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;)V
    .registers 2

    .prologue
    .line 612
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .registers 4

    .prologue
    .line 615
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "Voltar"

    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 616
    const/4 v0, 0x1

    return v0
.end method

###### Class com.jatodoshackers.returnsffh4v151.InfoAppActivity.AnonymousClass4 (com.jatodoshackers.returnsffh4v151.InfoAppActivity$4)
.class Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$4;
.super Landroid/animation/AnimatorListenerAdapter;
.source "InfoAppActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;)V
    .registers 2

    .prologue
    .line 730
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$4;->this$0:Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 733
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    .line 734
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$4;->this$0:Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->finish()V

    .line 735
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$4;->this$0:Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;

    invoke-virtual {v0, v1, v1}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->overridePendingTransition(II)V

    .line 737
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.InfoAppActivity.AnonymousClass5 (com.jatodoshackers.returnsffh4v151.InfoAppActivity$5)
.class Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$5;
.super Landroid/animation/AnimatorListenerAdapter;
.source "InfoAppActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;)V
    .registers 2

    .prologue
    .line 742
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 4

    .prologue
    .line 744
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    .line 747
    :try_start_3
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;->access$1(Lcom/jatodoshackers/returnsffh4v151/InfoAppActivity;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_f
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_f} :catch_10

    .line 749
    :goto_f
    return-void

    :catch_10
    move-exception v0

    goto :goto_f
.end method
