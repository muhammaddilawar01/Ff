###### Class com.jatodoshackers.returnsffh4v151.H4xBotActivity (com.jatodoshackers.returnsffh4v151.H4xBotActivity)
.class public Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "H4xBotActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$CustomAssetsManager;
    }
.end annotation


# instance fields
.field private _fab:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

.field private _timer:Ljava/util/Timer;

.field private fwp:Landroid/content/Intent;

.field private imageview1:Landroid/widget/ImageView;

.field private imageview2:Landroid/widget/ImageView;

.field private jro:Landroid/app/AlertDialog$Builder;

.field private linear1:Landroid/widget/LinearLayout;

.field private linear3:Landroid/widget/LinearLayout;

.field private linear4:Landroid/widget/LinearLayout;

.field private linear5:Landroid/widget/LinearLayout;

.field private linear7:Landroid/widget/LinearLayout;

.field private linear_desc:Landroid/widget/LinearLayout;

.field private listmap_jato2:Ljava/util/ArrayList;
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

.field private maplist2:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private pp:Landroid/content/SharedPreferences;

.field private prog:Landroid/app/ProgressDialog;

.field private text1:Landroid/widget/TextView;

.field private text2:Landroid/widget/TextView;

.field private text3:Landroid/widget/EditText;

.field private text4:Landroid/widget/CheckBox;

.field private text5:Landroid/widget/Button;

.field private text6:Landroid/widget/TextView;

.field private textview3:Landroid/widget/TextView;

.field private textview7:Landroid/widget/TextView;

.field private textview8:Landroid/widget/TextView;

.field private tif:Ljava/util/TimerTask;

.field private vscroll1:Landroid/widget/ScrollView;


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    .line 56
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 58
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->_timer:Ljava/util/Timer;

    .line 61
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->maplist2:Ljava/util/HashMap;

    .line 63
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->listmap_jato2:Ljava/util/ArrayList;

    .line 87
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->fwp:Landroid/content/Intent;

    .line 56
    return-void
.end method

.method static synthetic access$0(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;)Landroid/content/Intent;
    .registers 2

    .prologue
    .line 87
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->fwp:Landroid/content/Intent;

    return-object v0
.end method

.method static synthetic access$1(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;)Landroid/widget/EditText;
    .registers 2

    .prologue
    .line 72
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->text3:Landroid/widget/EditText;

    return-object v0
.end method

.method static synthetic access$2(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;)Ljava/util/ArrayList;
    .registers 2

    .prologue
    .line 63
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->listmap_jato2:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic access$3(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;Ljava/util/TimerTask;)V
    .registers 2

    .prologue
    .line 84
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->tif:Ljava/util/TimerTask;

    return-void
.end method

.method static synthetic access$4(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;)Ljava/util/Timer;
    .registers 2

    .prologue
    .line 58
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->_timer:Ljava/util/Timer;

    return-object v0
.end method

.method static synthetic access$5(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;)Ljava/util/TimerTask;
    .registers 2

    .prologue
    .line 84
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->tif:Ljava/util/TimerTask;

    return-object v0
.end method

.method static synthetic access$6(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;)Landroid/app/AlertDialog$Builder;
    .registers 2

    .prologue
    .line 85
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->jro:Landroid/app/AlertDialog$Builder;

    return-object v0
.end method

.method private initialize(Landroid/os/Bundle;)V
    .registers 4

    .prologue
    .line 99
    const v0, 0x7f080028

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->_fab:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    .line 100
    const v0, 0x7f0801c3

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->linear1:Landroid/widget/LinearLayout;

    .line 101
    const v0, 0x7f0801dc

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->linear3:Landroid/widget/LinearLayout;

    .line 102
    const v0, 0x7f08040b

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->vscroll1:Landroid/widget/ScrollView;

    .line 103
    const v0, 0x7f0801e7

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->linear4:Landroid/widget/LinearLayout;

    .line 104
    const v0, 0x7f080367

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->text1:Landroid/widget/TextView;

    .line 105
    const v0, 0x7f080368

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->text2:Landroid/widget/TextView;

    .line 106
    const v0, 0x7f08016a

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->imageview1:Landroid/widget/ImageView;

    .line 107
    const v0, 0x7f080369

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->text3:Landroid/widget/EditText;

    .line 108
    const v0, 0x7f08036a

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->text4:Landroid/widget/CheckBox;

    .line 109
    const v0, 0x7f08036b

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->text5:Landroid/widget/Button;

    .line 110
    const v0, 0x7f0801f2

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->linear5:Landroid/widget/LinearLayout;

    .line 111
    const v0, 0x7f080201

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->linear7:Landroid/widget/LinearLayout;

    .line 112
    const v0, 0x7f08021c

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->linear_desc:Landroid/widget/LinearLayout;

    .line 113
    const v0, 0x7f0803a2

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->textview3:Landroid/widget/TextView;

    .line 114
    const v0, 0x7f08036c

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->text6:Landroid/widget/TextView;

    .line 115
    const v0, 0x7f0803c1

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->textview7:Landroid/widget/TextView;

    .line 116
    const v0, 0x7f080175

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->imageview2:Landroid/widget/ImageView;

    .line 117
    const v0, 0x7f0803c2

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->textview8:Landroid/widget/TextView;

    .line 118
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->jro:Landroid/app/AlertDialog$Builder;

    .line 119
    const-string v0, "pp"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->pp:Landroid/content/SharedPreferences;

    .line 121
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->text6:Landroid/widget/TextView;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$1;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 130
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->_fab:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$2;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$2;-><init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;)V

    invoke-virtual {v0, v1}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 141
    return-void
.end method

.method private initializeLogic()V
    .registers 29

    .prologue
    .line 150
    .line 151
    invoke-virtual/range {p0 .. p0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v7, v4, Landroid/util/DisplayMetrics;->density:F

    .line 157
    const-string v4, "#070C16"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    .line 158
    const-string v5, "#0A1220"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    .line 160
    const-string v5, "#0E192B"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v6

    .line 161
    const-string v5, "#13223A"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    .line 163
    const-string v5, "#168EFF"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v8

    .line 164
    const-string v5, "#55BCFF"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v20

    .line 165
    const-string v5, "#0B63C9"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    .line 167
    const-string v5, "#F5F9FF"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v21

    .line 168
    const-string v5, "#92A6C1"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v22

    .line 169
    const-string v5, "#60738C"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    .line 171
    const-string v9, "#FF4E62"

    invoke-static {v9}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v25

    .line 172
    const-string v9, "#42DDA8"

    invoke-static {v9}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    .line 178
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v10, 0x15

    if-lt v9, v10, :cond_62

    .line 180
    invoke-virtual/range {p0 .. p0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->getWindow()Landroid/view/Window;

    move-result-object v9

    invoke-virtual {v9, v4}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 181
    invoke-virtual/range {p0 .. p0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->getWindow()Landroid/view/Window;

    move-result-object v9

    invoke-virtual {v9, v4}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 190
    :cond_62
    const-string v9, "H4XBOT_LOGIN"

    .line 191
    const/4 v10, 0x0

    .line 189
    move-object/from16 v0, p0

    invoke-virtual {v0, v9, v10}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v17

    .line 199
    new-instance v10, Landroid/widget/FrameLayout;

    move-object/from16 v0, p0

    invoke-direct {v10, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 201
    invoke-virtual {v10, v4}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 208
    new-instance v11, Landroid/view/View;

    move-object/from16 v0, p0

    invoke-direct {v11, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 211
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 214
    const/4 v9, 0x1

    .line 213
    invoke-virtual {v4, v9}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 218
    const-string v9, "#273A8EFF"

    invoke-static {v9}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v9

    .line 217
    invoke-virtual {v4, v9}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 221
    invoke-virtual {v11, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 222
    const v4, 0x3e051eb8    # 0.13f

    invoke-virtual {v11, v4}, Landroid/view/View;->setAlpha(F)V

    .line 225
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    .line 226
    const/high16 v9, 0x438c0000    # 280.0f

    mul-float/2addr v9, v7

    float-to-int v9, v9

    .line 227
    const/high16 v12, 0x438c0000    # 280.0f

    mul-float/2addr v12, v7

    float-to-int v12, v12

    .line 225
    invoke-direct {v4, v9, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 231
    const/16 v9, 0x35

    .line 230
    iput v9, v4, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 235
    const/high16 v9, -0x3cfe0000    # -130.0f

    mul-float/2addr v9, v7

    float-to-int v9, v9

    .line 234
    iput v9, v4, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 238
    const/high16 v9, 0x41a00000    # 20.0f

    mul-float/2addr v9, v7

    float-to-int v9, v9

    .line 237
    iput v9, v4, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 240
    invoke-virtual {v10, v11, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 250
    new-instance v13, Landroid/view/View;

    move-object/from16 v0, p0

    invoke-direct {v13, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 253
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 256
    const/4 v9, 0x1

    .line 255
    invoke-virtual {v4, v9}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 260
    const-string v9, "#20206CFF"

    invoke-static {v9}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v9

    .line 259
    invoke-virtual {v4, v9}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 263
    invoke-virtual {v13, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 264
    const v4, 0x3de147ae    # 0.11f

    invoke-virtual {v13, v4}, Landroid/view/View;->setAlpha(F)V

    .line 267
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    .line 268
    const/high16 v9, 0x43a50000    # 330.0f

    mul-float/2addr v9, v7

    float-to-int v9, v9

    .line 269
    const/high16 v12, 0x43a50000    # 330.0f

    mul-float/2addr v12, v7

    float-to-int v12, v12

    .line 267
    invoke-direct {v4, v9, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 273
    const/16 v9, 0x53

    .line 272
    iput v9, v4, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 277
    const/high16 v9, -0x3cd60000    # -170.0f

    mul-float/2addr v9, v7

    float-to-int v9, v9

    .line 276
    iput v9, v4, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 280
    const/high16 v9, -0x3e100000    # -30.0f

    mul-float/2addr v9, v7

    float-to-int v9, v9

    .line 279
    iput v9, v4, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 282
    invoke-virtual {v10, v13, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 291
    const/4 v4, 0x0

    :goto_fa
    const/4 v9, 0x7

    if-lt v4, v9, :cond_728

    .line 341
    new-instance v4, Landroid/widget/ScrollView;

    move-object/from16 v0, p0

    invoke-direct {v4, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 343
    const/4 v9, 0x1

    invoke-virtual {v4, v9}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 344
    const/4 v9, 0x0

    invoke-virtual {v4, v9}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 345
    const/4 v9, 0x0

    invoke-virtual {v4, v9}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    .line 348
    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    .line 349
    const/4 v12, -0x1

    .line 350
    const/4 v14, -0x1

    .line 348
    invoke-direct {v9, v12, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 353
    invoke-virtual {v10, v4, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 363
    new-instance v14, Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    invoke-direct {v14, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 366
    const/4 v9, 0x1

    .line 365
    invoke-virtual {v14, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 370
    const/4 v9, 0x1

    .line 369
    invoke-virtual {v14, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 374
    const/high16 v9, 0x41b00000    # 22.0f

    mul-float/2addr v9, v7

    float-to-int v9, v9

    .line 375
    const/high16 v12, 0x42280000    # 42.0f

    mul-float/2addr v12, v7

    float-to-int v12, v12

    .line 376
    const/high16 v15, 0x41b00000    # 22.0f

    mul-float/2addr v15, v7

    float-to-int v15, v15

    .line 377
    const/high16 v16, 0x43020000    # 130.0f

    mul-float v16, v16, v7

    move/from16 v0, v16

    float-to-int v0, v0

    move/from16 v16, v0

    .line 373
    move/from16 v0, v16

    invoke-virtual {v14, v9, v12, v15, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 382
    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    .line 383
    const/4 v12, -0x1

    .line 384
    const/4 v15, -0x2

    .line 382
    invoke-direct {v9, v12, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 380
    invoke-virtual {v4, v14, v9}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 393
    new-instance v4, Landroid/widget/TextView;

    move-object/from16 v0, p0

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 395
    const-string v9, "SECURE ACCESS"

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 396
    move/from16 v0, v20

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 397
    const/high16 v9, 0x41200000    # 10.0f

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 399
    const/16 v9, 0x11

    .line 398
    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 403
    sget-object v9, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 404
    const/4 v12, 0x1

    .line 402
    invoke-virtual {v4, v9, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 407
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v12, 0x15

    if-lt v9, v12, :cond_17a

    .line 408
    const v9, 0x3e19999a    # 0.15f

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 412
    :cond_17a
    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v9}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 415
    const-string v12, "#111D31"

    invoke-static {v12}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v12

    .line 414
    invoke-virtual {v9, v12}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 419
    const/high16 v12, 0x42c80000    # 100.0f

    mul-float/2addr v12, v7

    .line 418
    invoke-virtual {v9, v12}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 423
    const/high16 v12, 0x3f800000    # 1.0f

    mul-float/2addr v12, v7

    float-to-int v12, v12

    .line 424
    const-string v15, "#354F94D5"

    invoke-static {v15}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v15

    .line 422
    invoke-virtual {v9, v12, v15}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 427
    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 430
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    .line 431
    const/high16 v12, 0x42fa0000    # 125.0f

    mul-float/2addr v12, v7

    float-to-int v12, v12

    .line 432
    const/high16 v15, 0x41f80000    # 31.0f

    mul-float/2addr v15, v7

    float-to-int v15, v15

    .line 430
    invoke-direct {v9, v12, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 436
    const/high16 v12, 0x41600000    # 14.0f

    mul-float/2addr v12, v7

    float-to-int v12, v12

    .line 435
    iput v12, v9, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 438
    invoke-virtual {v14, v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 448
    new-instance v4, Landroid/widget/TextView;

    move-object/from16 v0, p0

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 450
    const-string v9, "H4XBot Pro!"

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 451
    move/from16 v0, v20

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 452
    const/high16 v9, 0x41f80000    # 31.0f

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 455
    const/16 v9, 0x11

    .line 454
    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 459
    sget-object v9, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 460
    const/4 v12, 0x1

    .line 458
    invoke-virtual {v4, v9, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 465
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    .line 466
    const/4 v12, -0x1

    .line 467
    const/4 v15, -0x2

    .line 465
    invoke-direct {v9, v12, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 463
    invoke-virtual {v14, v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 476
    new-instance v4, Landroid/widget/TextView;

    move-object/from16 v0, p0

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 479
    const-string v9, "Fa\u00e7a login para acessar o bot."

    .line 478
    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 482
    move/from16 v0, v22

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 486
    const/high16 v9, 0x41800000    # 16.0f

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 489
    const/16 v9, 0x11

    .line 488
    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 493
    const/4 v9, 0x0

    .line 494
    const/high16 v12, 0x40a00000    # 5.0f

    mul-float/2addr v12, v7

    float-to-int v12, v12

    .line 495
    const/4 v15, 0x0

    .line 496
    const/16 v16, 0x0

    .line 492
    move/from16 v0, v16

    invoke-virtual {v4, v9, v12, v15, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 501
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    .line 502
    const/4 v12, -0x1

    .line 503
    const/4 v15, -0x2

    .line 501
    invoke-direct {v9, v12, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 499
    invoke-virtual {v14, v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 512
    new-instance v4, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;

    move-object/from16 v0, p0

    move-object/from16 v1, p0

    move/from16 v2, v20

    invoke-direct {v4, v0, v1, v7, v2}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;-><init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;Landroid/content/Context;FI)V

    .line 660
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    .line 661
    const/4 v12, -0x1

    .line 662
    const/high16 v15, 0x42e00000    # 112.0f

    mul-float/2addr v15, v7

    float-to-int v15, v15

    .line 660
    invoke-direct {v9, v12, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 666
    const/high16 v12, 0x40e00000    # 7.0f

    mul-float/2addr v12, v7

    float-to-int v12, v12

    .line 665
    iput v12, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 669
    const/high16 v12, 0x40000000    # 2.0f

    mul-float/2addr v12, v7

    float-to-int v12, v12

    .line 668
    iput v12, v9, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 671
    invoke-virtual {v14, v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 681
    new-instance v9, Landroid/widget/TextView;

    move-object/from16 v0, p0

    invoke-direct {v9, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 684
    const-string v12, "C\u00d3DIGO DE ACESSO"

    .line 683
    invoke-virtual {v9, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 687
    move/from16 v0, v20

    invoke-virtual {v9, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 691
    const/high16 v12, 0x41200000    # 10.0f

    invoke-virtual {v9, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 694
    sget-object v12, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 695
    const/4 v15, 0x1

    .line 693
    invoke-virtual {v9, v12, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 698
    sget v12, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v15, 0x15

    if-lt v12, v15, :cond_25d

    .line 701
    const v12, 0x3e051eb8    # 0.13f

    .line 700
    invoke-virtual {v9, v12}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 706
    :cond_25d
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    .line 707
    const/4 v15, -0x1

    .line 708
    const/16 v16, -0x2

    .line 706
    move/from16 v0, v16

    invoke-direct {v12, v15, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 712
    const/high16 v15, 0x40e00000    # 7.0f

    mul-float/2addr v15, v7

    float-to-int v15, v15

    .line 711
    iput v15, v12, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 714
    invoke-virtual {v14, v9, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 724
    new-instance v9, Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 727
    const/4 v12, 0x0

    .line 726
    invoke-virtual {v9, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 731
    const/16 v12, 0x10

    .line 730
    invoke-virtual {v9, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 735
    const/high16 v12, 0x41800000    # 16.0f

    mul-float/2addr v12, v7

    float-to-int v12, v12

    .line 736
    const/4 v15, 0x0

    .line 737
    const/high16 v16, 0x41200000    # 10.0f

    mul-float v16, v16, v7

    move/from16 v0, v16

    float-to-int v0, v0

    move/from16 v16, v0

    .line 738
    const/16 v18, 0x0

    .line 734
    move/from16 v0, v16

    move/from16 v1, v18

    invoke-virtual {v9, v12, v15, v0, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 742
    new-instance v12, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v12}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 744
    invoke-virtual {v12, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 747
    const/high16 v15, 0x41600000    # 14.0f

    mul-float/2addr v15, v7

    .line 746
    invoke-virtual {v12, v15}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 751
    const v15, 0x3fa66666    # 1.3f

    mul-float/2addr v15, v7

    float-to-int v15, v15

    .line 752
    const-string v16, "#486CAAE1"

    invoke-static/range {v16 .. v16}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v16

    .line 750
    move/from16 v0, v16

    invoke-virtual {v12, v15, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 755
    invoke-virtual {v9, v12}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 757
    sget v12, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v15, 0x15

    if-lt v12, v15, :cond_2c4

    .line 760
    const/high16 v12, 0x40000000    # 2.0f

    mul-float/2addr v12, v7

    .line 759
    invoke-virtual {v9, v12}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 765
    :cond_2c4
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    .line 766
    const/4 v15, -0x1

    .line 767
    const/high16 v16, 0x42800000    # 64.0f

    mul-float v16, v16, v7

    move/from16 v0, v16

    float-to-int v0, v0

    move/from16 v16, v0

    .line 765
    move/from16 v0, v16

    invoke-direct {v12, v15, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 771
    const/high16 v15, 0x41200000    # 10.0f

    mul-float/2addr v15, v7

    float-to-int v15, v15

    .line 770
    iput v15, v12, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 773
    invoke-virtual {v14, v9, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 783
    new-instance v12, Landroid/widget/EditText;

    move-object/from16 v0, p0

    invoke-direct {v12, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 786
    const-string v15, "C\u00f3digo de acesso"

    .line 785
    invoke-virtual {v12, v15}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 790
    const-string v15, "#677A94"

    invoke-static {v15}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v15

    .line 789
    invoke-virtual {v12, v15}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 793
    move/from16 v0, v21

    invoke-virtual {v12, v0}, Landroid/widget/EditText;->setTextColor(I)V

    .line 795
    const/high16 v15, 0x41880000    # 17.0f

    invoke-virtual {v12, v15}, Landroid/widget/EditText;->setTextSize(F)V

    .line 797
    const/4 v15, 0x1

    invoke-virtual {v12, v15}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 800
    const/4 v15, 0x0

    .line 799
    invoke-virtual {v12, v15}, Landroid/widget/EditText;->setBackgroundColor(I)V

    .line 804
    const/4 v15, 0x0

    .line 805
    const/16 v16, 0x0

    .line 806
    const/high16 v18, 0x40c00000    # 6.0f

    mul-float v18, v18, v7

    move/from16 v0, v18

    float-to-int v0, v0

    move/from16 v18, v0

    .line 807
    const/16 v19, 0x0

    .line 803
    move/from16 v0, v16

    move/from16 v1, v18

    move/from16 v2, v19

    invoke-virtual {v12, v15, v0, v1, v2}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 811
    const/16 v15, 0x1001

    .line 810
    invoke-virtual {v12, v15}, Landroid/widget/EditText;->setInputType(I)V

    .line 816
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    .line 817
    const/16 v16, 0x0

    .line 818
    const/16 v18, -0x1

    .line 819
    const/high16 v19, 0x3f800000    # 1.0f

    .line 816
    move/from16 v0, v16

    move/from16 v1, v18

    move/from16 v2, v19

    invoke-direct {v15, v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 822
    invoke-virtual {v9, v12, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 832
    new-instance v15, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;

    move-object/from16 v0, p0

    move-object/from16 v1, p0

    move/from16 v2, v20

    invoke-direct {v15, v0, v1, v2, v7}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;-><init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;Landroid/content/Context;IF)V

    .line 932
    new-instance v16, Landroid/widget/LinearLayout$LayoutParams;

    .line 933
    const/high16 v18, 0x42300000    # 44.0f

    mul-float v18, v18, v7

    move/from16 v0, v18

    float-to-int v0, v0

    move/from16 v18, v0

    .line 934
    const/16 v19, -0x1

    .line 932
    move-object/from16 v0, v16

    move/from16 v1, v18

    move/from16 v2, v19

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 930
    move-object/from16 v0, v16

    invoke-virtual {v9, v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 943
    new-instance v16, Landroid/widget/CheckBox;

    move-object/from16 v0, v16

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 946
    const-string v15, "  Lembrar-se"

    .line 945
    move-object/from16 v0, v16

    invoke-virtual {v0, v15}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 949
    move-object/from16 v0, v16

    move/from16 v1, v21

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 954
    const/high16 v15, 0x41700000    # 15.0f

    .line 953
    move-object/from16 v0, v16

    invoke-virtual {v0, v15}, Landroid/widget/CheckBox;->setTextSize(F)V

    .line 958
    const/16 v15, 0x10

    .line 957
    move-object/from16 v0, v16

    invoke-virtual {v0, v15}, Landroid/widget/CheckBox;->setGravity(I)V

    .line 961
    sget v15, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v18, 0x15

    move/from16 v0, v18

    if-lt v15, v0, :cond_3d7

    .line 964
    const/4 v15, 0x2

    new-array v15, v15, [[I

    const/16 v18, 0x0

    .line 966
    const/16 v19, 0x1

    move/from16 v0, v19

    new-array v0, v0, [I

    move-object/from16 v19, v0

    const/16 v23, 0x0

    .line 967
    const v24, 0x10100a0

    aput v24, v19, v23

    aput-object v19, v15, v18

    const/16 v18, 0x1

    .line 970
    const/16 v19, 0x1

    move/from16 v0, v19

    new-array v0, v0, [I

    move-object/from16 v19, v0

    const/16 v23, 0x0

    .line 971
    const v24, -0x10100a0

    aput v24, v19, v23

    aput-object v19, v15, v18

    .line 977
    const/16 v18, 0x2

    move/from16 v0, v18

    new-array v0, v0, [I

    move-object/from16 v18, v0

    const/16 v19, 0x0

    .line 979
    aput v8, v18, v19

    const/16 v19, 0x1

    .line 981
    const-string v23, "#64758D"

    invoke-static/range {v23 .. v23}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v23

    aput v23, v18, v19

    .line 986
    new-instance v19, Landroid/content/res/ColorStateList;

    move-object/from16 v0, v19

    move-object/from16 v1, v18

    invoke-direct {v0, v15, v1}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    .line 985
    move-object/from16 v0, v16

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    .line 994
    :cond_3d7
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    .line 995
    const/16 v18, -0x1

    .line 996
    const/high16 v19, 0x42440000    # 49.0f

    mul-float v19, v19, v7

    move/from16 v0, v19

    float-to-int v0, v0

    move/from16 v19, v0

    .line 994
    move/from16 v0, v18

    move/from16 v1, v19

    invoke-direct {v15, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1000
    const/high16 v18, 0x41600000    # 14.0f

    mul-float v18, v18, v7

    move/from16 v0, v18

    float-to-int v0, v0

    move/from16 v18, v0

    .line 999
    move/from16 v0, v18

    iput v0, v15, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1002
    move-object/from16 v0, v16

    invoke-virtual {v14, v0, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1012
    new-instance v18, Landroid/widget/TextView;

    move-object/from16 v0, v18

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1015
    const-string v15, "ACESSAR"

    .line 1014
    move-object/from16 v0, v18

    invoke-virtual {v0, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1019
    const/4 v15, -0x1

    .line 1018
    move-object/from16 v0, v18

    invoke-virtual {v0, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1023
    const/high16 v15, 0x41700000    # 15.0f

    .line 1022
    move-object/from16 v0, v18

    invoke-virtual {v0, v15}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1027
    sget-object v15, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 1028
    const/16 v19, 0x1

    .line 1026
    move-object/from16 v0, v18

    move/from16 v1, v19

    invoke-virtual {v0, v15, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 1032
    const/16 v15, 0x11

    .line 1031
    move-object/from16 v0, v18

    invoke-virtual {v0, v15}, Landroid/widget/TextView;->setGravity(I)V

    .line 1035
    sget v15, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v19, 0x15

    move/from16 v0, v19

    if-lt v15, v0, :cond_43c

    .line 1038
    const v15, 0x3db851ec    # 0.09f

    .line 1037
    move-object/from16 v0, v18

    invoke-virtual {v0, v15}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1043
    :cond_43c
    new-instance v15, Landroid/graphics/drawable/GradientDrawable;

    .line 1044
    sget-object v19, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    .line 1046
    const/16 v23, 0x3

    move/from16 v0, v23

    new-array v0, v0, [I

    move-object/from16 v23, v0

    const/16 v24, 0x0

    .line 1048
    const-string v26, "#116ED8"

    invoke-static/range {v26 .. v26}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v26

    aput v26, v23, v24

    const/16 v24, 0x1

    .line 1050
    const-string v26, "#169DFF"

    invoke-static/range {v26 .. v26}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v26

    aput v26, v23, v24

    const/16 v24, 0x2

    .line 1052
    const-string v26, "#35B7FF"

    invoke-static/range {v26 .. v26}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v26

    aput v26, v23, v24

    .line 1043
    move-object/from16 v0, v19

    move-object/from16 v1, v23

    invoke-direct {v15, v0, v1}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 1058
    const/high16 v19, 0x41600000    # 14.0f

    mul-float v19, v19, v7

    .line 1057
    move/from16 v0, v19

    invoke-virtual {v15, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1061
    move-object/from16 v0, v18

    invoke-virtual {v0, v15}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1065
    sget v15, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v19, 0x15

    move/from16 v0, v19

    if-lt v15, v0, :cond_48b

    .line 1068
    const/high16 v15, 0x40e00000    # 7.0f

    mul-float/2addr v15, v7

    .line 1067
    move-object/from16 v0, v18

    invoke-virtual {v0, v15}, Landroid/widget/TextView;->setElevation(F)V

    .line 1073
    :cond_48b
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    .line 1074
    const/16 v19, -0x1

    .line 1075
    const/high16 v23, 0x426c0000    # 59.0f

    mul-float v23, v23, v7

    move/from16 v0, v23

    float-to-int v0, v0

    move/from16 v23, v0

    .line 1073
    move/from16 v0, v19

    move/from16 v1, v23

    invoke-direct {v15, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1079
    const/high16 v19, 0x41900000    # 18.0f

    mul-float v19, v19, v7

    move/from16 v0, v19

    float-to-int v0, v0

    move/from16 v19, v0

    .line 1078
    move/from16 v0, v19

    iput v0, v15, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1081
    move-object/from16 v0, v18

    invoke-virtual {v14, v0, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1091
    new-instance v15, Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    invoke-direct {v15, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1094
    const/16 v19, 0x0

    .line 1093
    move/from16 v0, v19

    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1098
    const/16 v19, 0x11

    .line 1097
    move/from16 v0, v19

    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1102
    new-instance v19, Landroid/widget/TextView;

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1105
    const-string v23, "N\u00e3o tem o c\u00f3digo? "

    .line 1104
    move-object/from16 v0, v19

    move-object/from16 v1, v23

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1108
    move-object/from16 v0, v19

    move/from16 v1, v22

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1113
    const/high16 v23, 0x41600000    # 14.0f

    .line 1112
    move-object/from16 v0, v19

    move/from16 v1, v23

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1116
    move-object/from16 v0, v19

    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1121
    new-instance v19, Landroid/widget/TextView;

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1124
    const-string v23, "Clique aqui"

    .line 1123
    move-object/from16 v0, v19

    move-object/from16 v1, v23

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1127
    invoke-virtual/range {v19 .. v20}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1132
    const/high16 v23, 0x41600000    # 14.0f

    .line 1131
    move-object/from16 v0, v19

    move/from16 v1, v23

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1136
    sget-object v23, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 1137
    const/16 v24, 0x1

    .line 1135
    move-object/from16 v0, v19

    move-object/from16 v1, v23

    move/from16 v2, v24

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 1140
    move-object/from16 v0, v19

    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1146
    new-instance v23, Landroid/widget/LinearLayout$LayoutParams;

    .line 1147
    const/16 v24, -0x1

    .line 1148
    const/high16 v26, 0x42340000    # 45.0f

    mul-float v26, v26, v7

    move/from16 v0, v26

    float-to-int v0, v0

    move/from16 v26, v0

    .line 1146
    move-object/from16 v0, v23

    move/from16 v1, v24

    move/from16 v2, v26

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1144
    move-object/from16 v0, v23

    invoke-virtual {v14, v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1157
    new-instance v15, Landroid/widget/TextView;

    move-object/from16 v0, p0

    invoke-direct {v15, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1160
    const-string v23, "CONEX\u00c3O PROTEGIDA"

    .line 1159
    move-object/from16 v0, v23

    invoke-virtual {v15, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1163
    invoke-virtual {v15, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1168
    const/high16 v5, 0x41100000    # 9.0f

    .line 1167
    invoke-virtual {v15, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1172
    const/16 v5, 0x11

    .line 1171
    invoke-virtual {v15, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 1176
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 1177
    const/16 v23, 0x1

    .line 1175
    move/from16 v0, v23

    invoke-virtual {v15, v5, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 1180
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v23, 0x15

    move/from16 v0, v23

    if-lt v5, v0, :cond_56a

    .line 1183
    const v5, 0x3e19999a    # 0.15f

    .line 1182
    invoke-virtual {v15, v5}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1188
    :cond_56a
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    .line 1189
    const/16 v23, -0x1

    .line 1190
    const/16 v24, -0x2

    .line 1188
    move/from16 v0, v23

    move/from16 v1, v24

    invoke-direct {v5, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1194
    const/high16 v23, 0x41a00000    # 20.0f

    mul-float v23, v23, v7

    move/from16 v0, v23

    float-to-int v0, v0

    move/from16 v23, v0

    .line 1193
    move/from16 v0, v23

    iput v0, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1196
    invoke-virtual {v14, v15, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1206
    new-instance v15, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;

    move-object/from16 v0, p0

    move-object/from16 v1, p0

    move/from16 v2, v20

    invoke-direct {v15, v0, v1, v7, v2}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;-><init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;Landroid/content/Context;FI)V

    .line 1330
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1333
    const/16 v23, 0x1

    .line 1332
    move/from16 v0, v23

    invoke-virtual {v5, v0}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 1337
    const-string v23, "#101A2C"

    invoke-static/range {v23 .. v23}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v23

    .line 1336
    move/from16 v0, v23

    invoke-virtual {v5, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1341
    const/high16 v23, 0x3f800000    # 1.0f

    mul-float v23, v23, v7

    move/from16 v0, v23

    float-to-int v0, v0

    move/from16 v23, v0

    .line 1342
    const-string v24, "#4A218EE8"

    invoke-static/range {v24 .. v24}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v24

    .line 1340
    move/from16 v0, v23

    move/from16 v1, v24

    invoke-virtual {v5, v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1345
    invoke-virtual {v15, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1349
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v23, 0x15

    move/from16 v0, v23

    if-lt v5, v0, :cond_5d0

    .line 1352
    const/high16 v5, 0x41700000    # 15.0f

    mul-float/2addr v5, v7

    .line 1351
    invoke-virtual {v15, v5}, Landroid/view/View;->setElevation(F)V

    .line 1357
    :cond_5d0
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    .line 1358
    const/high16 v23, 0x42840000    # 66.0f

    mul-float v23, v23, v7

    move/from16 v0, v23

    float-to-int v0, v0

    move/from16 v23, v0

    .line 1359
    const/high16 v24, 0x42840000    # 66.0f

    mul-float v24, v24, v7

    move/from16 v0, v24

    float-to-int v0, v0

    move/from16 v24, v0

    .line 1357
    move/from16 v0, v23

    move/from16 v1, v24

    invoke-direct {v5, v0, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 1363
    const/16 v23, 0x55

    .line 1362
    move/from16 v0, v23

    iput v0, v5, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 1367
    const/high16 v23, 0x41a00000    # 20.0f

    mul-float v23, v23, v7

    move/from16 v0, v23

    float-to-int v0, v0

    move/from16 v23, v0

    .line 1366
    move/from16 v0, v23

    iput v0, v5, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 1370
    const/high16 v23, 0x41c00000    # 24.0f

    mul-float v23, v23, v7

    move/from16 v0, v23

    float-to-int v0, v0

    move/from16 v23, v0

    .line 1369
    move/from16 v0, v23

    iput v0, v5, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 1372
    invoke-virtual {v10, v15, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1381
    move-object/from16 v0, p0

    invoke-virtual {v0, v10}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->setContentView(Landroid/view/View;)V

    .line 1389
    const-string v5, "remember"

    .line 1390
    const/4 v10, 0x0

    .line 1388
    move-object/from16 v0, v17

    invoke-interface {v0, v5, v10}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    .line 1393
    move-object/from16 v0, v16

    invoke-virtual {v0, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 1397
    if-eqz v5, :cond_630

    .line 1401
    const-string v5, "code"

    .line 1402
    const-string v10, ""

    .line 1400
    move-object/from16 v0, v17

    invoke-interface {v0, v5, v10}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1399
    invoke-virtual {v12, v5}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1411
    :cond_630
    const/4 v5, 0x0

    invoke-virtual {v14, v5}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 1414
    const/high16 v5, 0x41e00000    # 28.0f

    mul-float/2addr v5, v7

    .line 1413
    invoke-virtual {v14, v5}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 1417
    invoke-virtual {v14}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v5

    .line 1418
    const/high16 v10, 0x3f800000    # 1.0f

    invoke-virtual {v5, v10}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v5

    .line 1419
    const/4 v10, 0x0

    invoke-virtual {v5, v10}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v5

    .line 1420
    const-wide/16 v26, 0x28a

    move-wide/from16 v0, v26

    invoke-virtual {v5, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v5

    .line 1422
    new-instance v10, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v10}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 1421
    invoke-virtual {v5, v10}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v5

    .line 1424
    invoke-virtual {v5}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1433
    const-string v5, "scaleX"

    const/4 v10, 0x2

    new-array v10, v10, [F

    fill-array-data v10, :array_776

    .line 1431
    invoke-static {v4, v5, v10}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v5

    .line 1439
    const-wide/16 v26, 0x546

    .line 1438
    move-wide/from16 v0, v26

    invoke-virtual {v5, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1443
    const/4 v10, -0x1

    .line 1442
    invoke-virtual {v5, v10}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    .line 1447
    const/4 v10, 0x2

    .line 1446
    invoke-virtual {v5, v10}, Landroid/animation/ObjectAnimator;->setRepeatMode(I)V

    .line 1450
    invoke-virtual {v5}, Landroid/animation/ObjectAnimator;->start()V

    .line 1455
    const-string v5, "scaleY"

    const/4 v10, 0x2

    new-array v10, v10, [F

    fill-array-data v10, :array_77e

    .line 1453
    invoke-static {v4, v5, v10}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v4

    .line 1461
    const-wide/16 v26, 0x546

    .line 1460
    move-wide/from16 v0, v26

    invoke-virtual {v4, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1465
    const/4 v5, -0x1

    .line 1464
    invoke-virtual {v4, v5}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    .line 1469
    const/4 v5, 0x2

    .line 1468
    invoke-virtual {v4, v5}, Landroid/animation/ObjectAnimator;->setRepeatMode(I)V

    .line 1472
    invoke-virtual {v4}, Landroid/animation/ObjectAnimator;->start()V

    .line 1481
    const-string v4, "alpha"

    const/4 v5, 0x2

    new-array v5, v5, [F

    fill-array-data v5, :array_786

    .line 1479
    invoke-static {v11, v4, v5}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v4

    .line 1487
    const-wide/16 v10, 0x960

    .line 1486
    invoke-virtual {v4, v10, v11}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1491
    const/4 v5, -0x1

    .line 1490
    invoke-virtual {v4, v5}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    .line 1495
    const/4 v5, 0x2

    .line 1494
    invoke-virtual {v4, v5}, Landroid/animation/ObjectAnimator;->setRepeatMode(I)V

    .line 1498
    invoke-virtual {v4}, Landroid/animation/ObjectAnimator;->start()V

    .line 1503
    const-string v4, "alpha"

    const/4 v5, 0x2

    new-array v5, v5, [F

    fill-array-data v5, :array_78e

    .line 1501
    invoke-static {v13, v4, v5}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v4

    .line 1509
    const-wide/16 v10, 0xb54

    .line 1508
    invoke-virtual {v4, v10, v11}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1513
    const/4 v5, -0x1

    .line 1512
    invoke-virtual {v4, v5}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    .line 1517
    const/4 v5, 0x2

    .line 1516
    invoke-virtual {v4, v5}, Landroid/animation/ObjectAnimator;->setRepeatMode(I)V

    .line 1520
    invoke-virtual {v4}, Landroid/animation/ObjectAnimator;->start()V

    .line 1529
    const-string v4, "alpha"

    const/4 v5, 0x2

    new-array v5, v5, [F

    fill-array-data v5, :array_796

    .line 1527
    invoke-static {v15, v4, v5}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v4

    .line 1535
    const-wide/16 v10, 0x640

    .line 1534
    invoke-virtual {v4, v10, v11}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1539
    const/4 v5, -0x1

    .line 1538
    invoke-virtual {v4, v5}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    .line 1543
    const/4 v5, 0x2

    .line 1542
    invoke-virtual {v4, v5}, Landroid/animation/ObjectAnimator;->setRepeatMode(I)V

    .line 1546
    invoke-virtual {v4}, Landroid/animation/ObjectAnimator;->start()V

    .line 1553
    new-instance v4, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$6;

    move-object/from16 v5, p0

    invoke-direct/range {v4 .. v9}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$6;-><init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;IFILandroid/widget/LinearLayout;)V

    .line 1552
    invoke-virtual {v12, v4}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 1599
    new-instance v24, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$7;

    move-object/from16 v0, v24

    move-object/from16 v1, p0

    move-object/from16 v2, p0

    invoke-direct {v0, v1, v2}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$7;-><init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;Landroid/app/Activity;)V

    .line 1631
    move-object/from16 v0, v19

    move-object/from16 v1, v24

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1640
    new-instance v4, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8;

    move-object/from16 v0, p0

    invoke-direct {v4, v0, v15, v12, v7}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8;-><init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;Landroid/view/View;Landroid/widget/EditText;F)V

    .line 1639
    invoke-virtual {v15, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1778
    new-instance v10, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;

    move-object/from16 v11, p0

    move-object v13, v9

    move v14, v7

    move-object/from16 v15, p0

    move/from16 v19, v6

    move/from16 v23, v8

    invoke-direct/range {v10 .. v25}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;-><init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;Landroid/widget/EditText;Landroid/widget/LinearLayout;FLandroid/app/Activity;Landroid/widget/CheckBox;Landroid/content/SharedPreferences;Landroid/widget/TextView;IIIIILandroid/view/View$OnClickListener;I)V

    .line 1777
    move-object/from16 v0, v18

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2759
    return-void

    .line 294
    :cond_728
    new-instance v9, Landroid/view/View;

    move-object/from16 v0, p0

    invoke-direct {v9, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 297
    new-instance v12, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v12}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 300
    const/4 v14, 0x1

    .line 299
    invoke-virtual {v12, v14}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 303
    invoke-virtual {v12, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 305
    invoke-virtual {v9, v12}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 308
    const v12, 0x3d4ccccd    # 0.05f

    int-to-float v14, v4

    const v15, 0x3c449ba6    # 0.012f

    mul-float/2addr v14, v15

    add-float/2addr v12, v14

    .line 307
    invoke-virtual {v9, v12}, Landroid/view/View;->setAlpha(F)V

    .line 312
    rem-int/lit8 v12, v4, 0x3

    add-int/lit8 v12, v12, 0x3

    int-to-float v12, v12

    mul-float/2addr v12, v7

    float-to-int v12, v12

    .line 315
    new-instance v14, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v14, v12, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 321
    const/16 v12, 0x35

    .line 320
    iput v12, v14, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 325
    mul-int/lit8 v12, v4, 0x1f

    add-int/lit8 v12, v12, 0x1e

    int-to-float v12, v12

    mul-float/2addr v12, v7

    float-to-int v12, v12

    .line 324
    iput v12, v14, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 328
    rem-int/lit8 v12, v4, 0x4

    mul-int/lit8 v12, v12, 0x37

    add-int/lit16 v12, v12, 0x96

    int-to-float v12, v12

    mul-float/2addr v12, v7

    float-to-int v12, v12

    .line 327
    iput v12, v14, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 330
    invoke-virtual {v10, v9, v14}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 291
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_fa

    .line 1433
    nop

    :array_776
    .array-data 4
        0x3f800000    # 1.0f
        0x3f87ae14    # 1.06f
    .end array-data

    .line 1455
    :array_77e
    .array-data 4
        0x3f800000    # 1.0f
        0x3f87ae14    # 1.06f
    .end array-data

    .line 1481
    :array_786
    .array-data 4
        0x3da3d70a    # 0.08f
        0x3e3851ec    # 0.18f
    .end array-data

    .line 1503
    :array_78e
    .array-data 4
        0x3d75c28f    # 0.06f
        0x3e19999a    # 0.15f
    .end array-data

    .line 1529
    :array_796
    .array-data 4
        0x3f47ae14    # 0.78f
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method public LegendaryStreamerNoName(Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .prologue
    .line 2887
    :try_start_0
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 2888
    new-instance v1, Ljava/io/FileOutputStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    .line 2889
    const/16 v2, 0x400

    new-array v2, v2, [B

    .line 2890
    :goto_22
    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-gtz v3, :cond_32

    .line 2893
    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V

    .line 2894
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 2895
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 2901
    :goto_31
    return-void

    .line 2891
    :cond_32
    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/io/OutputStream;->write([BII)V
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_36} :catch_37

    goto :goto_22

    :catch_37
    move-exception v0

    goto :goto_31
.end method

.method public LegendaryStreamerwithname(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 9

    .prologue
    .line 2906
    :try_start_0
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 2907
    new-instance v1, Ljava/io/FileOutputStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    .line 2908
    const/16 v2, 0x400

    new-array v2, v2, [B

    .line 2909
    :goto_22
    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-gtz v3, :cond_32

    .line 2912
    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V

    .line 2913
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 2914
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 2920
    :goto_31
    return-void

    .line 2910
    :cond_32
    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/io/OutputStream;->write([BII)V
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_36} :catch_37

    goto :goto_22

    :catch_37
    move-exception v0

    goto :goto_31
.end method

.method public _Botoestodos()V
    .registers 8

    .prologue
    const/16 v6, 0x8

    const-wide v4, 0x408f380000000000L    # 999.0

    const/4 v3, 0x0

    .line 2797
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->text1:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->listmap_jato2:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    const-string v2, "tx1"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2798
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->text2:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->listmap_jato2:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    const-string v2, "tx2"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2799
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->text4:Landroid/widget/CheckBox;

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->listmap_jato2:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    const-string v2, "tx4"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 2800
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->text5:Landroid/widget/Button;

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->listmap_jato2:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    const-string v2, "tx5"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 2801
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->text6:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->listmap_jato2:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    const-string v2, "tx6"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2802
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->listmap_jato2:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    const-string v1, "visiblepeste"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "sim"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b9

    .line 2803
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->linear_desc:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2804
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->linear7:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2805
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->linear7:Landroid/widget/LinearLayout;

    const-wide v2, 0x4081580000000000L    # 555.0

    invoke-virtual {p0, v0, v2, v3}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->_ViewFadeIn(Landroid/view/View;D)V

    .line 2806
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->linear_desc:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0, v4, v5}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->_ViewFadeIn(Landroid/view/View;D)V

    .line 2812
    :goto_ae
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->text5:Landroid/widget/Button;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;-><init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2868
    return-void

    .line 2808
    :cond_b9
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->linear_desc:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2809
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->linear7:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2810
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->linear_desc:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0, v4, v5}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->_ViewFadeIn(Landroid/view/View;D)V

    goto :goto_ae
.end method

.method public _Extra_LEGENDARY_STREAMER()V
    .registers 1

    .prologue
    .line 2883
    return-void
.end method

.method public _ViewFadeIn(Landroid/view/View;D)V
    .registers 10

    .prologue
    .line 2872
    double-to-long v0, p2

    .line 2874
    new-instance v2, Landroid/view/animation/AlphaAnimation;

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v4}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    .line 2875
    invoke-virtual {v2, v0, v1}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 2876
    new-instance v0, Landroid/view/animation/AnimationSet;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    invoke-virtual {v0, v2}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 2877
    invoke-virtual {p1, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 2878
    return-void
.end method

.method public _aProGress(Z)V
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 2773
    if-eqz p1, :cond_32

    .line 2774
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->prog:Landroid/app/ProgressDialog;

    if-nez v0, :cond_1e

    .line 2775
    new-instance v0, Landroid/app/ProgressDialog;

    invoke-direct {v0, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->prog:Landroid/app/ProgressDialog;

    .line 2776
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->prog:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 2777
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->prog:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setCanceledOnTouchOutside(Z)V

    .line 2779
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->prog:Landroid/app/ProgressDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->requestWindowFeature(I)Z

    .line 2782
    :cond_1e
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->prog:Landroid/app/ProgressDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 2783
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->prog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 2784
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->prog:Landroid/app/ProgressDialog;

    const v1, 0x7f0b0036

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setContentView(I)V

    .line 2790
    :cond_31
    :goto_31
    return-void

    .line 2786
    :cond_32
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->prog:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_31

    .line 2787
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->prog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    goto :goto_31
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
    .line 3065
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 3066
    invoke-virtual {p1}, Landroid/widget/ListView;->getCheckedItemPositions()Landroid/util/SparseBooleanArray;

    move-result-object v2

    .line 3067
    const/4 v0, 0x0

    :goto_a
    invoke-virtual {v2}, Landroid/util/SparseBooleanArray;->size()I

    move-result v3

    if-lt v0, v3, :cond_11

    .line 3071
    return-object v1

    .line 3068
    :cond_11
    invoke-virtual {v2, v0}, Landroid/util/SparseBooleanArray;->valueAt(I)Z

    move-result v3

    if-eqz v3, :cond_23

    .line 3069
    invoke-virtual {v2, v0}, Landroid/util/SparseBooleanArray;->keyAt(I)I

    move-result v3

    int-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3067
    :cond_23
    add-int/lit8 v0, v0, 0x1

    goto :goto_a
.end method

.method public getDip(I)F
    .registers 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 3076
    const/4 v0, 0x1

    int-to-float v1, p1

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->getResources()Landroid/content/res/Resources;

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
    .line 3086
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->getResources()Landroid/content/res/Resources;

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
    .line 3081
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->getResources()Landroid/content/res/Resources;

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
    .line 3045
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 3046
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 3047
    const/4 v1, 0x0

    aget v0, v0, v1

    return v0
.end method

.method public getLocationY(Landroid/view/View;)I
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 3052
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 3053
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 3054
    const/4 v1, 0x1

    aget v0, v0, v1

    return v0
.end method

.method public getRandom(II)I
    .registers 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 3059
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    .line 3060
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
    .line 91
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 92
    const v0, 0x7f0b0064

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->setContentView(I)V

    .line 93
    invoke-direct {p0, p1}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->initialize(Landroid/os/Bundle;)V

    .line 94
    invoke-static {p0}, Lcom/google/firebase/FirebaseApp;->initializeApp(Landroid/content/Context;)Lcom/google/firebase/FirebaseApp;

    .line 95
    invoke-direct {p0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->initializeLogic()V

    .line 96
    return-void
.end method

.method public onStart()V
    .registers 5

    .prologue
    .line 2763
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStart()V

    .line 2764
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->text3:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->pp:Landroid/content/SharedPreferences;

    const-string v2, "senha"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2765
    return-void
.end method

.method public onStop()V
    .registers 4

    .prologue
    .line 2769
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStop()V

    .line 2770
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->pp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "senha"

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->text3:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-interface {v2}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 2771
    return-void
.end method

.method public showMessage(Ljava/lang/String;)V
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 3040
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 3041
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.H4xBotActivity.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.H4xBotActivity$1)
.class Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$1;
.super Ljava/lang/Object;
.source "H4xBotActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->initialize(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;)V
    .registers 2

    .prologue
    .line 121
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$1;->this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 124
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$1;->this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->access$0(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "android.intent.action.VIEW"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 125
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$1;->this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->access$0(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "https://jatodosmods.com/mods/codigo-h4xbot/"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 126
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$1;->this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$1;->this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->access$0(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->startActivity(Landroid/content/Intent;)V

    .line 127
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.H4xBotActivity.AnonymousClass10 (com.jatodoshackers.returnsffh4v151.H4xBotActivity$10)
.class Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;
.super Ljava/lang/Object;
.source "H4xBotActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->_Botoestodos()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;)V
    .registers 2

    .prologue
    .line 2812
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;)Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;
    .registers 2

    .prologue
    .line 2812
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    return-object v0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 10

    .prologue
    const-wide/16 v6, 0x157c

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 2815
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->access$1(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 2816
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->access$2(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    const-string v2, "tx7"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 2866
    :goto_39
    return-void

    .line 2818
    :cond_3a
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->access$1(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->access$2(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    const-string v2, "tx11"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c0

    .line 2819
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->isConnected(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_9f

    .line 2820
    new-instance v0, Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    const-string v1, "Verificando c\u00f3digo de acesso..."

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v4}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    invoke-virtual {v0, v3}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 2821
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    new-instance v2, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$1;

    invoke-direct {v2, p0, v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;Landroid/app/ProgressDialog;)V

    invoke-static {v1, v2}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->access$3(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;Ljava/util/TimerTask;)V

    .line 2833
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->access$4(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;)Ljava/util/Timer;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->access$5(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;)Ljava/util/TimerTask;

    move-result-object v1

    invoke-virtual {v0, v1, v6, v7}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    goto :goto_39

    .line 2835
    :cond_9f
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->access$2(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    const-string v2, "tx9"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto/16 :goto_39

    .line 2838
    :cond_c0
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->isConnected(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_fc

    .line 2839
    new-instance v0, Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    const-string v1, "Verificando c\u00f3digo vip..."

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v4}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    invoke-virtual {v0, v3}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 2840
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    new-instance v2, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2;

    invoke-direct {v2, p0, v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2;-><init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;Landroid/app/ProgressDialog;)V

    invoke-static {v1, v2}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->access$3(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;Ljava/util/TimerTask;)V

    .line 2860
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->access$4(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;)Ljava/util/Timer;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->access$5(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;)Ljava/util/TimerTask;

    move-result-object v1

    invoke-virtual {v0, v1, v6, v7}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    goto/16 :goto_39

    .line 2862
    :cond_fc
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->access$2(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    const-string v2, "tx9"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto/16 :goto_39
.end method

###### Class com.jatodoshackers.returnsffh4v151.H4xBotActivity.AnonymousClass10.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.H4xBotActivity$10$1)
.class Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$1;
.super Ljava/util/TimerTask;
.source "H4xBotActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;

.field private final synthetic val$prog:Landroid/app/ProgressDialog;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;Landroid/app/ProgressDialog;)V
    .registers 3

    .prologue
    .line 2821
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$1;->val$prog:Landroid/app/ProgressDialog;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$1;)Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;
    .registers 2

    .prologue
    .line 2821
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;

    return-object v0
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 2824
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;->access$0(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;)Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    move-result-object v0

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$1$1;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$1;->val$prog:Landroid/app/ProgressDialog;

    invoke-direct {v1, p0, v2}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$1$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$1;Landroid/app/ProgressDialog;)V

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2831
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.H4xBotActivity.AnonymousClass10.AnonymousClass1.RunnableC01671 (com.jatodoshackers.returnsffh4v151.H4xBotActivity$10$1$1)
.class Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$1$1;
.super Ljava/lang/Object;
.source "H4xBotActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$1;

.field private final synthetic val$prog:Landroid/app/ProgressDialog;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$1;Landroid/app/ProgressDialog;)V
    .registers 3

    .prologue
    .line 2824
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$1$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$1;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$1$1;->val$prog:Landroid/app/ProgressDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 2827
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$1$1;->val$prog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->hide()V

    .line 2828
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$1$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$1;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$1;->access$0(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$1;)Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;->access$0(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;)Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$1$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$1;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$1;->access$0(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$1;)Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;->access$0(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;)Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->access$2(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;)Ljava/util/ArrayList;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    const-string v2, "tx8"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 2829
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.H4xBotActivity.AnonymousClass10.AnonymousClass2 (com.jatodoshackers.returnsffh4v151.H4xBotActivity$10$2)
.class Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2;
.super Ljava/util/TimerTask;
.source "H4xBotActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;

.field private final synthetic val$prog:Landroid/app/ProgressDialog;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;Landroid/app/ProgressDialog;)V
    .registers 3

    .prologue
    .line 2840
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2;->val$prog:Landroid/app/ProgressDialog;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2;)Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;
    .registers 2

    .prologue
    .line 2840
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;

    return-object v0
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 2843
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;->access$0(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;)Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    move-result-object v0

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2$1;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2;->val$prog:Landroid/app/ProgressDialog;

    invoke-direct {v1, p0, v2}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2;Landroid/app/ProgressDialog;)V

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2858
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.H4xBotActivity.AnonymousClass10.AnonymousClass2.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.H4xBotActivity$10$2$1)
.class Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2$1;
.super Ljava/lang/Object;
.source "H4xBotActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2;

.field private final synthetic val$prog:Landroid/app/ProgressDialog;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2;Landroid/app/ProgressDialog;)V
    .registers 3

    .prologue
    .line 2843
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2$1;->val$prog:Landroid/app/ProgressDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 2846
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2$1;->val$prog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->hide()V

    .line 2847
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2;->access$0(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2;)Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;->access$0(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;)Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->access$6(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Informa\u00e7\u00f5es"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 2848
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2;->access$0(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2;)Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;->access$0(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;)Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->access$6(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2;->access$0(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2;)Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;->access$0(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;)Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->access$2(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;)Ljava/util/ArrayList;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    const-string v2, "tx10"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 2849
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2;->access$0(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2;)Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;->access$0(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;)Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->access$6(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Ok"

    new-instance v2, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2$1$1;

    invoke-direct {v2, p0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2$1$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2$1;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 2855
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2;->access$0(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2;)Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;->access$0(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10;)Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->access$6(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 2856
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.H4xBotActivity.AnonymousClass10.AnonymousClass2.AnonymousClass1.DialogInterfaceOnClickListenerC01681 (com.jatodoshackers.returnsffh4v151.H4xBotActivity$10$2$1$1)
.class Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2$1$1;
.super Ljava/lang/Object;
.source "H4xBotActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$3:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2$1;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2$1;)V
    .registers 2

    .prologue
    .line 2849
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2$1$1;->this$3:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$10$2$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .prologue
    .line 2853
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.H4xBotActivity.AnonymousClass2 (com.jatodoshackers.returnsffh4v151.H4xBotActivity$2)
.class Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$2;
.super Ljava/lang/Object;
.source "H4xBotActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->initialize(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;)V
    .registers 2

    .prologue
    .line 130
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$2;->this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 133
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$2;->this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->isConnected(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 134
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$2;->this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->_aProGress(Z)V

    .line 139
    :goto_12
    return-void

    .line 137
    :cond_13
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$2;->this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "Ligue sua internet"

    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_12
.end method

###### Class com.jatodoshackers.returnsffh4v151.H4xBotActivity.AnonymousClass3 (com.jatodoshackers.returnsffh4v151.H4xBotActivity$3)
.class Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;
.super Landroid/view/View;
.source "H4xBotActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field p:Landroid/graphics/Paint;

.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

.field private final synthetic val$C_BLUE_LIGHT:I

.field private final synthetic val$density:F


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;Landroid/content/Context;FI)V
    .registers 7

    .prologue
    .line 512
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    iput p3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->val$density:F

    iput p4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->val$C_BLUE_LIGHT:I

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 515
    new-instance v0, Landroid/graphics/Paint;

    .line 516
    const/4 v1, 0x1

    .line 515
    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->p:Landroid/graphics/Paint;

    .line 512
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 14

    .prologue
    const/high16 v11, 0x41200000    # 10.0f

    const/high16 v7, 0x40800000    # 4.0f

    const/high16 v2, 0x40000000    # 2.0f

    const/high16 v10, 0x41e80000    # 29.0f

    const/high16 v9, 0x41400000    # 12.0f

    .line 524
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 527
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float v1, v0, v2

    .line 530
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float v8, v0, v2

    .line 534
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->p:Landroid/graphics/Paint;

    .line 535
    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    .line 534
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 538
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->p:Landroid/graphics/Paint;

    .line 539
    const-string v2, "#112B73AD"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    .line 538
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 545
    const/high16 v0, 0x42300000    # 44.0f

    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->val$density:F

    mul-float/2addr v0, v2

    .line 546
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->p:Landroid/graphics/Paint;

    .line 542
    invoke-virtual {p1, v1, v8, v0, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 551
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->p:Landroid/graphics/Paint;

    .line 552
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    .line 551
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 555
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->p:Landroid/graphics/Paint;

    .line 556
    const/high16 v2, 0x40400000    # 3.0f

    iget v3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->val$density:F

    mul-float/2addr v2, v3

    .line 555
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 559
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->p:Landroid/graphics/Paint;

    .line 560
    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    .line 559
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 563
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->p:Landroid/graphics/Paint;

    .line 564
    sget-object v2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    .line 563
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 567
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->p:Landroid/graphics/Paint;

    .line 568
    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->val$C_BLUE_LIGHT:I

    .line 567
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 572
    new-instance v0, Landroid/graphics/RectF;

    .line 573
    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->val$density:F

    mul-float/2addr v2, v10

    sub-float v2, v1, v2

    .line 574
    const/high16 v3, 0x41880000    # 17.0f

    iget v4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->val$density:F

    mul-float/2addr v3, v4

    sub-float v3, v8, v3

    .line 575
    iget v4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->val$density:F

    mul-float/2addr v4, v10

    add-float/2addr v4, v1

    .line 576
    const/high16 v5, 0x41a80000    # 21.0f

    iget v6, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->val$density:F

    mul-float/2addr v5, v6

    add-float/2addr v5, v8

    .line 572
    invoke-direct {v0, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 581
    const/high16 v2, 0x41300000    # 11.0f

    iget v3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->val$density:F

    mul-float/2addr v2, v3

    .line 582
    const/high16 v3, 0x41300000    # 11.0f

    iget v4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->val$density:F

    mul-float/2addr v3, v4

    .line 583
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->p:Landroid/graphics/Paint;

    .line 579
    invoke-virtual {p1, v0, v2, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 590
    const/high16 v0, 0x41880000    # 17.0f

    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->val$density:F

    mul-float/2addr v0, v2

    sub-float v2, v8, v0

    .line 592
    const/high16 v0, 0x41f80000    # 31.0f

    iget v3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->val$density:F

    mul-float/2addr v0, v3

    sub-float v4, v8, v0

    .line 593
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->p:Landroid/graphics/Paint;

    move-object v0, p1

    move v3, v1

    .line 588
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 598
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->p:Landroid/graphics/Paint;

    .line 599
    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    .line 598
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 604
    const/high16 v0, 0x420c0000    # 35.0f

    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->val$density:F

    mul-float/2addr v0, v2

    sub-float v0, v8, v0

    .line 605
    const/high16 v2, 0x40900000    # 4.5f

    iget v3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->val$density:F

    mul-float/2addr v2, v3

    .line 606
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->p:Landroid/graphics/Paint;

    .line 602
    invoke-virtual {p1, v1, v0, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 612
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->val$density:F

    mul-float/2addr v0, v9

    sub-float v0, v1, v0

    .line 614
    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->val$density:F

    mul-float/2addr v2, v7

    .line 615
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->p:Landroid/graphics/Paint;

    .line 611
    invoke-virtual {p1, v0, v8, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 619
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->val$density:F

    mul-float/2addr v0, v9

    add-float/2addr v0, v1

    .line 621
    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->val$density:F

    mul-float/2addr v2, v7

    .line 622
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->p:Landroid/graphics/Paint;

    .line 618
    invoke-virtual {p1, v0, v8, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 627
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->p:Landroid/graphics/Paint;

    .line 628
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    .line 627
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 632
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->val$density:F

    mul-float/2addr v0, v10

    sub-float v3, v1, v0

    .line 634
    const/high16 v0, 0x42180000    # 38.0f

    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->val$density:F

    mul-float/2addr v0, v2

    sub-float v5, v1, v0

    .line 636
    iget-object v7, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->p:Landroid/graphics/Paint;

    move-object v2, p1

    move v4, v8

    move v6, v8

    .line 631
    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 640
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->val$density:F

    mul-float/2addr v0, v10

    add-float v3, v1, v0

    .line 642
    const/high16 v0, 0x42180000    # 38.0f

    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->val$density:F

    mul-float/2addr v0, v2

    add-float v5, v1, v0

    .line 644
    iget-object v7, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->p:Landroid/graphics/Paint;

    move-object v2, p1

    move v4, v8

    move v6, v8

    .line 639
    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 650
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->val$density:F

    mul-float/2addr v0, v11

    sub-float v6, v1, v0

    .line 651
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->val$density:F

    mul-float/2addr v0, v9

    add-float v2, v8, v0

    .line 652
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->val$density:F

    mul-float/2addr v0, v11

    add-float v3, v1, v0

    .line 653
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->val$density:F

    mul-float/2addr v0, v9

    add-float v4, v8, v0

    .line 654
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$3;->p:Landroid/graphics/Paint;

    move-object v0, p1

    move v1, v6

    .line 649
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 656
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.H4xBotActivity.AnonymousClass4 (com.jatodoshackers.returnsffh4v151.H4xBotActivity$4)
.class Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;
.super Landroid/view/View;
.source "H4xBotActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field p:Landroid/graphics/Paint;

.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

.field private final synthetic val$C_BLUE_LIGHT:I

.field private final synthetic val$density:F


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;Landroid/content/Context;IF)V
    .registers 7

    .prologue
    .line 832
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;->this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    iput p3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;->val$C_BLUE_LIGHT:I

    iput p4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;->val$density:F

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 835
    new-instance v0, Landroid/graphics/Paint;

    .line 836
    const/4 v1, 0x1

    .line 835
    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;->p:Landroid/graphics/Paint;

    .line 832
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 14

    .prologue
    const/high16 v11, 0x41400000    # 12.0f

    const/high16 v4, 0x41000000    # 8.0f

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v9, 0x40000000    # 2.0f

    const/high16 v8, 0x40a00000    # 5.0f

    .line 844
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 847
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float v6, v0, v9

    .line 850
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float v7, v0, v9

    .line 852
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;->p:Landroid/graphics/Paint;

    .line 853
    iget v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;->val$C_BLUE_LIGHT:I

    .line 852
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 856
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;->p:Landroid/graphics/Paint;

    .line 857
    const v1, 0x400ccccd    # 2.2f

    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;->val$density:F

    mul-float/2addr v1, v2

    .line 856
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 860
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;->p:Landroid/graphics/Paint;

    .line 861
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    .line 860
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 864
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;->p:Landroid/graphics/Paint;

    .line 865
    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    .line 864
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 871
    new-instance v1, Landroid/graphics/RectF;

    .line 872
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;->val$density:F

    mul-float/2addr v0, v4

    sub-float v0, v6, v0

    .line 873
    const/high16 v2, 0x41600000    # 14.0f

    iget v3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;->val$density:F

    mul-float/2addr v2, v3

    sub-float v2, v7, v2

    .line 874
    iget v3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;->val$density:F

    mul-float/2addr v3, v4

    add-float/2addr v3, v6

    .line 875
    const/high16 v4, 0x40400000    # 3.0f

    iget v5, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;->val$density:F

    mul-float/2addr v4, v5

    add-float/2addr v4, v7

    .line 871
    invoke-direct {v1, v0, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 880
    const/high16 v2, 0x43340000    # 180.0f

    .line 881
    const/high16 v3, -0x3ccc0000    # -180.0f

    .line 882
    const/4 v4, 0x0

    .line 883
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;->p:Landroid/graphics/Paint;

    move-object v0, p1

    .line 878
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 889
    new-instance v0, Landroid/graphics/RectF;

    .line 890
    iget v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;->val$density:F

    mul-float/2addr v1, v11

    sub-float v1, v6, v1

    .line 891
    const/high16 v2, 0x40800000    # 4.0f

    iget v3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;->val$density:F

    mul-float/2addr v2, v3

    sub-float v2, v7, v2

    .line 892
    iget v3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;->val$density:F

    mul-float/2addr v3, v11

    add-float/2addr v3, v6

    .line 893
    const/high16 v4, 0x41880000    # 17.0f

    iget v5, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;->val$density:F

    mul-float/2addr v4, v5

    add-float/2addr v4, v7

    .line 889
    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 898
    iget v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;->val$density:F

    mul-float/2addr v1, v8

    .line 899
    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;->val$density:F

    mul-float/2addr v2, v8

    .line 900
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;->p:Landroid/graphics/Paint;

    .line 896
    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 905
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;->p:Landroid/graphics/Paint;

    .line 906
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    .line 905
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 911
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;->val$density:F

    mul-float/2addr v0, v8

    add-float/2addr v0, v7

    .line 912
    iget v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;->val$density:F

    mul-float/2addr v1, v9

    .line 913
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;->p:Landroid/graphics/Paint;

    .line 909
    invoke-virtual {p1, v6, v0, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 917
    new-instance v0, Landroid/graphics/RectF;

    .line 918
    iget v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;->val$density:F

    mul-float/2addr v1, v10

    sub-float v1, v6, v1

    .line 919
    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;->val$density:F

    mul-float/2addr v2, v8

    add-float/2addr v2, v7

    .line 920
    iget v3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;->val$density:F

    mul-float/2addr v3, v10

    add-float/2addr v3, v6

    .line 921
    const/high16 v4, 0x41300000    # 11.0f

    iget v5, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;->val$density:F

    mul-float/2addr v4, v5

    add-float/2addr v4, v7

    .line 917
    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 923
    iget v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;->val$density:F

    .line 924
    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;->val$density:F

    .line 925
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$4;->p:Landroid/graphics/Paint;

    .line 916
    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 927
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.H4xBotActivity.AnonymousClass5 (com.jatodoshackers.returnsffh4v151.H4xBotActivity$5)
.class Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;
.super Landroid/view/View;
.source "H4xBotActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field p:Landroid/graphics/Paint;

.field path:Landroid/graphics/Path;

.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

.field private final synthetic val$C_BLUE_LIGHT:I

.field private final synthetic val$density:F


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;Landroid/content/Context;FI)V
    .registers 7

    .prologue
    .line 1206
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    iput p3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->val$density:F

    iput p4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->val$C_BLUE_LIGHT:I

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1209
    new-instance v0, Landroid/graphics/Paint;

    .line 1210
    const/4 v1, 0x1

    .line 1209
    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->p:Landroid/graphics/Paint;

    .line 1214
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->path:Landroid/graphics/Path;

    .line 1206
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 10

    .prologue
    const/high16 v1, 0x40000000    # 2.0f

    const/high16 v5, 0x41400000    # 12.0f

    .line 1221
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 1224
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float v6, v0, v1

    .line 1227
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float v7, v0, v1

    .line 1231
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->p:Landroid/graphics/Paint;

    .line 1232
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    .line 1231
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1235
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->p:Landroid/graphics/Paint;

    .line 1236
    const-string v1, "#102541"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    .line 1235
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1242
    const/high16 v0, 0x41d80000    # 27.0f

    iget v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->val$density:F

    mul-float/2addr v0, v1

    .line 1243
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->p:Landroid/graphics/Paint;

    .line 1239
    invoke-virtual {p1, v6, v7, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1248
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->p:Landroid/graphics/Paint;

    .line 1249
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    .line 1248
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1252
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->p:Landroid/graphics/Paint;

    .line 1253
    const v1, 0x3f99999a    # 1.2f

    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->val$density:F

    mul-float/2addr v1, v2

    .line 1252
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1256
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->p:Landroid/graphics/Paint;

    .line 1257
    const-string v1, "#3E73B7E8"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    .line 1256
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1263
    const/high16 v0, 0x41d00000    # 26.0f

    iget v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->val$density:F

    mul-float/2addr v0, v1

    .line 1264
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->p:Landroid/graphics/Paint;

    .line 1260
    invoke-virtual {p1, v6, v7, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1269
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->p:Landroid/graphics/Paint;

    .line 1270
    const/high16 v1, 0x40400000    # 3.0f

    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->val$density:F

    mul-float/2addr v1, v2

    .line 1269
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1273
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->p:Landroid/graphics/Paint;

    .line 1274
    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    .line 1273
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1277
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->p:Landroid/graphics/Paint;

    .line 1278
    iget v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->val$C_BLUE_LIGHT:I

    .line 1277
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1282
    new-instance v1, Landroid/graphics/RectF;

    .line 1283
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->val$density:F

    mul-float/2addr v0, v5

    sub-float v0, v6, v0

    .line 1284
    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->val$density:F

    mul-float/2addr v2, v5

    sub-float v2, v7, v2

    .line 1285
    iget v3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->val$density:F

    mul-float/2addr v3, v5

    add-float/2addr v3, v6

    .line 1286
    iget v4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->val$density:F

    mul-float/2addr v4, v5

    add-float/2addr v4, v7

    .line 1282
    invoke-direct {v1, v0, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1291
    const/high16 v2, -0x3dd80000    # -42.0f

    .line 1292
    const/high16 v3, 0x438d0000    # 282.0f

    .line 1293
    const/4 v4, 0x0

    .line 1294
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->p:Landroid/graphics/Paint;

    move-object v0, p1

    .line 1289
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 1299
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->p:Landroid/graphics/Paint;

    .line 1300
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    .line 1299
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1303
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 1305
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->path:Landroid/graphics/Path;

    .line 1306
    const/high16 v1, 0x41500000    # 13.0f

    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->val$density:F

    mul-float/2addr v1, v2

    add-float/2addr v1, v6

    .line 1307
    const/high16 v2, 0x41300000    # 11.0f

    iget v3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->val$density:F

    mul-float/2addr v2, v3

    sub-float v2, v7, v2

    .line 1305
    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1310
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->path:Landroid/graphics/Path;

    .line 1311
    const/high16 v1, 0x41600000    # 14.0f

    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->val$density:F

    mul-float/2addr v1, v2

    add-float/2addr v1, v6

    .line 1312
    const/high16 v2, 0x3f800000    # 1.0f

    iget v3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->val$density:F

    mul-float/2addr v2, v3

    sub-float v2, v7, v2

    .line 1310
    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1315
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->path:Landroid/graphics/Path;

    .line 1316
    const/high16 v1, 0x40a00000    # 5.0f

    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->val$density:F

    mul-float/2addr v1, v2

    add-float/2addr v1, v6

    .line 1317
    const/high16 v2, 0x40c00000    # 6.0f

    iget v3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->val$density:F

    mul-float/2addr v2, v3

    sub-float v2, v7, v2

    .line 1315
    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1320
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 1323
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->path:Landroid/graphics/Path;

    .line 1324
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$5;->p:Landroid/graphics/Paint;

    .line 1322
    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1326
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.H4xBotActivity.AnonymousClass6 (com.jatodoshackers.returnsffh4v151.H4xBotActivity$6)
.class Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$6;
.super Ljava/lang/Object;
.source "H4xBotActivity.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

.field private final synthetic val$C_BLUE:I

.field private final synthetic val$C_CARD:I

.field private final synthetic val$density:F

.field private final synthetic val$editCard:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;IFILandroid/widget/LinearLayout;)V
    .registers 6

    .prologue
    .line 1553
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$6;->this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    iput p2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$6;->val$C_CARD:I

    iput p3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$6;->val$density:F

    iput p4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$6;->val$C_BLUE:I

    iput-object p5, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$6;->val$editCard:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .registers 6

    .prologue
    .line 1562
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1565
    iget v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$6;->val$C_CARD:I

    .line 1564
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1569
    const/high16 v1, 0x41600000    # 14.0f

    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$6;->val$density:F

    mul-float/2addr v1, v2

    .line 1568
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1572
    if-eqz p2, :cond_26

    .line 1575
    const v1, 0x3fd9999a    # 1.7f

    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$6;->val$density:F

    mul-float/2addr v1, v2

    float-to-int v1, v1

    .line 1576
    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$6;->val$C_BLUE:I

    .line 1574
    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1587
    :goto_20
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$6;->val$editCard:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1590
    return-void

    .line 1582
    :cond_26
    const v1, 0x3f99999a    # 1.2f

    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$6;->val$density:F

    mul-float/2addr v1, v2

    float-to-int v1, v1

    .line 1583
    const-string v2, "#486CAAE1"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    .line 1581
    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    goto :goto_20
.end method

###### Class com.jatodoshackers.returnsffh4v151.H4xBotActivity.AnonymousClass7 (com.jatodoshackers.returnsffh4v151.H4xBotActivity$7)
.class Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$7;
.super Ljava/lang/Object;
.source "H4xBotActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

.field private final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;Landroid/app/Activity;)V
    .registers 3

    .prologue
    .line 1599
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$7;->this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$7;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .prologue
    .line 1609
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    .line 1610
    const-string v1, "android.intent.action.VIEW"

    .line 1612
    const-string v2, "https://jatodosmods.com/h4x-bot/"

    .line 1611
    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 1609
    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 1616
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$7;->val$activity:Landroid/app/Activity;

    invoke-virtual {v1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_12} :catch_13

    .line 1628
    :goto_12
    return-void

    .line 1623
    :catch_13
    move-exception v0

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$7;->val$activity:Landroid/app/Activity;

    .line 1624
    const-string v1, "N\u00e3o foi poss\u00edvel abrir a p\u00e1gina."

    .line 1625
    const/4 v2, 0x0

    .line 1622
    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 1626
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_12
.end method

###### Class com.jatodoshackers.returnsffh4v151.H4xBotActivity.AnonymousClass8 (com.jatodoshackers.returnsffh4v151.H4xBotActivity$8)
.class Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8;
.super Ljava/lang/Object;
.source "H4xBotActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

.field private final synthetic val$codigo:Landroid/widget/EditText;

.field private final synthetic val$density:F

.field private final synthetic val$refresh:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;Landroid/view/View;Landroid/widget/EditText;F)V
    .registers 5

    .prologue
    .line 1640
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8;->this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8;->val$refresh:Landroid/view/View;

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8;->val$codigo:Landroid/widget/EditText;

    iput p4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8;->val$density:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 8

    .prologue
    const/4 v4, 0x0

    const v1, 0x3f5c28f6    # 0.86f

    .line 1647
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8;->val$refresh:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_d

    .line 1769
    :goto_c
    return-void

    .line 1651
    :cond_d
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8;->val$refresh:Landroid/view/View;

    invoke-virtual {v0, v4}, Landroid/view/View;->setEnabled(Z)V

    .line 1657
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8;->val$refresh:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1658
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1659
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1660
    const-wide/16 v2, 0x5a

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1662
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$1;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8;->val$refresh:Landroid/view/View;

    invoke-direct {v1, p0, v2}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8;Landroid/view/View;)V

    .line 1661
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1680
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1686
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8;->val$refresh:Landroid/view/View;

    .line 1687
    const-string v1, "rotation"

    const/4 v2, 0x2

    new-array v2, v2, [F

    .line 1688
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8;->val$refresh:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getRotation()F

    move-result v3

    aput v3, v2, v4

    const/4 v3, 0x1

    .line 1689
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8;->val$refresh:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getRotation()F

    move-result v4

    const/high16 v5, 0x44340000    # 720.0f

    add-float/2addr v4, v5

    aput v4, v2, v3

    .line 1685
    invoke-static {v0, v1, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1693
    const-wide/16 v2, 0x3e8

    .line 1692
    invoke-virtual {v0, v2, v3}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1697
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 1696
    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1700
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1704
    new-instance v0, Landroid/os/Handler;

    .line 1705
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    .line 1704
    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 1708
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$2;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8;->val$codigo:Landroid/widget/EditText;

    iget v3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8;->val$density:F

    invoke-direct {v1, p0, v2, v3}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$2;-><init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8;Landroid/widget/EditText;F)V

    .line 1749
    const-wide/16 v2, 0x118

    .line 1706
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1752
    new-instance v0, Landroid/os/Handler;

    .line 1753
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    .line 1752
    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 1756
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$3;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8;->val$refresh:Landroid/view/View;

    invoke-direct {v1, p0, v2}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$3;-><init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8;Landroid/view/View;)V

    .line 1767
    const-wide/16 v2, 0x44c

    .line 1754
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_c
.end method

###### Class com.jatodoshackers.returnsffh4v151.H4xBotActivity.AnonymousClass8.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.H4xBotActivity$8$1)
.class Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$1;
.super Ljava/lang/Object;
.source "H4xBotActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8;

.field private final synthetic val$refresh:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8;Landroid/view/View;)V
    .registers 3

    .prologue
    .line 1662
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$1;->val$refresh:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    const/high16 v1, 0x3f800000    # 1.0f

    .line 1667
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$1;->val$refresh:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1668
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1669
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1670
    const-wide/16 v2, 0xbe

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1672
    new-instance v1, Landroid/view/animation/OvershootInterpolator;

    .line 1673
    const v2, 0x3fa66666    # 1.3f

    .line 1672
    invoke-direct {v1, v2}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    .line 1671
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1676
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1677
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.H4xBotActivity.AnonymousClass8.AnonymousClass2 (com.jatodoshackers.returnsffh4v151.H4xBotActivity$8$2)
.class Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$2;
.super Ljava/lang/Object;
.source "H4xBotActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8;

.field private final synthetic val$codigo:Landroid/widget/EditText;

.field private final synthetic val$density:F


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8;Landroid/widget/EditText;F)V
    .registers 4

    .prologue
    .line 1708
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$2;->val$codigo:Landroid/widget/EditText;

    iput p3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$2;->val$density:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 1713
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$2;->val$codigo:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1714
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1716
    const/high16 v1, 0x41a00000    # 20.0f

    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$2;->val$density:F

    mul-float/2addr v1, v2

    .line 1715
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1718
    const-wide/16 v2, 0x96

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1721
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$2$1;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$2;->val$codigo:Landroid/widget/EditText;

    iget v3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$2;->val$density:F

    invoke-direct {v1, p0, v2, v3}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$2$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$2;Landroid/widget/EditText;F)V

    .line 1719
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1745
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1746
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.H4xBotActivity.AnonymousClass8.AnonymousClass2.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.H4xBotActivity$8$2$1)
.class Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$2$1;
.super Ljava/lang/Object;
.source "H4xBotActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$2;

.field private final synthetic val$codigo:Landroid/widget/EditText;

.field private final synthetic val$density:F


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$2;Landroid/widget/EditText;F)V
    .registers 4

    .prologue
    .line 1721
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$2$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$2;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$2$1;->val$codigo:Landroid/widget/EditText;

    iput p3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$2$1;->val$density:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 1726
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$2$1;->val$codigo:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1728
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$2$1;->val$codigo:Landroid/widget/EditText;

    .line 1729
    const/high16 v1, -0x3e600000    # -20.0f

    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$2$1;->val$density:F

    mul-float/2addr v1, v2

    .line 1728
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTranslationX(F)V

    .line 1732
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$2$1;->val$codigo:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1733
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1734
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1735
    const-wide/16 v2, 0xfa

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1737
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 1736
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1739
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1741
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$2$1;->val$codigo:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 1742
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.H4xBotActivity.AnonymousClass8.AnonymousClass3 (com.jatodoshackers.returnsffh4v151.H4xBotActivity$8$3)
.class Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$3;
.super Ljava/lang/Object;
.source "H4xBotActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8;

.field private final synthetic val$refresh:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8;Landroid/view/View;)V
    .registers 3

    .prologue
    .line 1756
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$3;->this$1:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$3;->val$refresh:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 1761
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$8$3;->val$refresh:Landroid/view/View;

    .line 1762
    const/4 v1, 0x1

    .line 1761
    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 1764
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.H4xBotActivity.AnonymousClass9 (com.jatodoshackers.returnsffh4v151.H4xBotActivity$9)
.class Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;
.super Ljava/lang/Object;
.source "H4xBotActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

.field private final synthetic val$C_BLUE:I

.field private final synthetic val$C_BLUE_LIGHT:I

.field private final synthetic val$C_CARD:I

.field private final synthetic val$C_ERROR:I

.field private final synthetic val$C_TEXT:I

.field private final synthetic val$C_TEXT_SECOND:I

.field private final synthetic val$acessar:Landroid/widget/TextView;

.field private final synthetic val$activity:Landroid/app/Activity;

.field private final synthetic val$buyListener:Landroid/view/View$OnClickListener;

.field private final synthetic val$codigo:Landroid/widget/EditText;

.field private final synthetic val$density:F

.field private final synthetic val$editCard:Landroid/widget/LinearLayout;

.field private final synthetic val$prefs:Landroid/content/SharedPreferences;

.field private final synthetic val$remember:Landroid/widget/CheckBox;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;Landroid/widget/EditText;Landroid/widget/LinearLayout;FLandroid/app/Activity;Landroid/widget/CheckBox;Landroid/content/SharedPreferences;Landroid/widget/TextView;IIIIILandroid/view/View$OnClickListener;I)V
    .registers 16

    .prologue
    .line 1778
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$codigo:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$editCard:Landroid/widget/LinearLayout;

    iput p4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$density:F

    iput-object p5, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$activity:Landroid/app/Activity;

    iput-object p6, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$remember:Landroid/widget/CheckBox;

    iput-object p7, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$prefs:Landroid/content/SharedPreferences;

    iput-object p8, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$acessar:Landroid/widget/TextView;

    iput p9, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$C_CARD:I

    iput p10, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$C_BLUE_LIGHT:I

    iput p11, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$C_TEXT:I

    iput p12, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$C_TEXT_SECOND:I

    iput p13, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$C_BLUE:I

    iput-object p14, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$buyListener:Landroid/view/View$OnClickListener;

    iput p15, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$C_ERROR:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 15

    .prologue
    const/4 v12, 0x2

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    const/4 v9, 0x1

    const/4 v8, 0x0

    .line 1786
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$codigo:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    .line 1787
    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1788
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 1794
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_72

    .line 1798
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$editCard:Landroid/widget/LinearLayout;

    .line 1799
    const-string v1, "translationX"

    const/16 v2, 0x8

    new-array v2, v2, [F

    .line 1801
    aput v10, v2, v8

    .line 1803
    const/high16 v3, -0x3ee00000    # -10.0f

    iget v4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$density:F

    mul-float/2addr v3, v4

    aput v3, v2, v9

    .line 1805
    const/high16 v3, 0x41200000    # 10.0f

    iget v4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$density:F

    mul-float/2addr v3, v4

    aput v3, v2, v12

    const/4 v3, 0x3

    .line 1807
    const/high16 v4, -0x3f200000    # -7.0f

    iget v5, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$density:F

    mul-float/2addr v4, v5

    aput v4, v2, v3

    const/4 v3, 0x4

    .line 1809
    const/high16 v4, 0x40e00000    # 7.0f

    iget v5, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$density:F

    mul-float/2addr v4, v5

    aput v4, v2, v3

    const/4 v3, 0x5

    .line 1811
    const/high16 v4, -0x3fc00000    # -3.0f

    iget v5, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$density:F

    mul-float/2addr v4, v5

    aput v4, v2, v3

    const/4 v3, 0x6

    .line 1813
    const/high16 v4, 0x40400000    # 3.0f

    iget v5, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$density:F

    mul-float/2addr v4, v5

    aput v4, v2, v3

    const/4 v3, 0x7

    .line 1815
    aput v10, v2, v3

    .line 1797
    invoke-static {v0, v1, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1819
    const-wide/16 v2, 0x1ae

    .line 1818
    invoke-virtual {v0, v2, v3}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1822
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1824
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$codigo:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 1827
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$activity:Landroid/app/Activity;

    .line 1828
    const-string v1, "Coloque o c\u00f3digo bot para continuar."

    .line 1826
    invoke-static {v0, v1, v8}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 1830
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2756
    :goto_71
    return-void

    .line 1839
    :cond_72
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$remember:Landroid/widget/CheckBox;

    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v1

    if-eqz v1, :cond_2e8

    .line 1841
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 1843
    const-string v2, "remember"

    .line 1842
    invoke-interface {v1, v2, v9}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 1847
    const-string v2, "code"

    .line 1846
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1850
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1869
    :goto_8f
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$acessar:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1870
    const v1, 0x3f7851ec    # 0.97f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1871
    const v1, 0x3f7851ec    # 0.97f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1872
    const-wide/16 v2, 0x50

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1875
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$1;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$acessar:Landroid/widget/TextView;

    invoke-direct {v1, p0, v2}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;Landroid/widget/TextView;)V

    .line 1873
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1888
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1895
    new-instance v3, Landroid/app/Dialog;

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$activity:Landroid/app/Activity;

    invoke-direct {v3, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 1897
    invoke-virtual {v3, v9}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 1901
    invoke-virtual {v3, v8}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 1906
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1908
    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1913
    const/16 v1, 0x11

    .line 1912
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1917
    const/high16 v1, 0x41c80000    # 25.0f

    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$density:F

    mul-float/2addr v1, v2

    float-to-int v1, v1

    .line 1918
    const/high16 v2, 0x41e00000    # 28.0f

    iget v4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$density:F

    mul-float/2addr v2, v4

    float-to-int v2, v2

    .line 1919
    const/high16 v4, 0x41c80000    # 25.0f

    iget v5, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$density:F

    mul-float/2addr v4, v5

    float-to-int v4, v4

    .line 1920
    const/high16 v5, 0x41c80000    # 25.0f

    iget v6, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$density:F

    mul-float/2addr v5, v6

    float-to-int v5, v5

    .line 1916
    invoke-virtual {v0, v1, v2, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1924
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1927
    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$C_CARD:I

    .line 1926
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1931
    const/high16 v2, 0x41b00000    # 22.0f

    iget v4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$density:F

    mul-float/2addr v2, v4

    .line 1930
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1935
    const v2, 0x3fa66666    # 1.3f

    iget v4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$density:F

    mul-float/2addr v2, v4

    float-to-int v2, v2

    .line 1936
    const-string v4, "#7355B8FF"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    .line 1934
    invoke-virtual {v1, v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1939
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1948
    new-instance v1, Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1951
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 1952
    const/high16 v4, 0x429c0000    # 78.0f

    iget v5, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$density:F

    mul-float/2addr v4, v5

    float-to-int v4, v4

    .line 1953
    const/high16 v5, 0x429c0000    # 78.0f

    iget v6, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$density:F

    mul-float/2addr v5, v6

    float-to-int v5, v5

    .line 1951
    invoke-direct {v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1957
    const/high16 v4, 0x41880000    # 17.0f

    iget v5, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$density:F

    mul-float/2addr v4, v5

    float-to-int v4, v4

    .line 1956
    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1959
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1967
    new-instance v2, Landroid/view/View;

    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$activity:Landroid/app/Activity;

    invoke-direct {v2, v4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1970
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1972
    invoke-virtual {v4, v9}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 1977
    const-string v5, "#142846"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    .line 1976
    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1981
    iget v5, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$density:F

    mul-float/2addr v5, v11

    float-to-int v5, v5

    .line 1982
    const-string v6, "#45469FE9"

    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v6

    .line 1980
    invoke-virtual {v4, v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1985
    invoke-virtual {v2, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1993
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    .line 1994
    const/4 v5, -0x1

    .line 1995
    const/4 v6, -0x1

    .line 1993
    invoke-direct {v4, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 1989
    invoke-virtual {v1, v2, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2000
    new-instance v2, Landroid/widget/ProgressBar;

    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$activity:Landroid/app/Activity;

    invoke-direct {v2, v4}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    .line 2002
    invoke-virtual {v2, v9}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 2006
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x15

    if-lt v4, v5, :cond_181

    .line 2010
    iget v4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$C_BLUE_LIGHT:I

    .line 2009
    invoke-static {v4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v4

    .line 2008
    invoke-virtual {v2, v4}, Landroid/widget/ProgressBar;->setIndeterminateTintList(Landroid/content/res/ColorStateList;)V

    .line 2016
    :cond_181
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    .line 2017
    const/high16 v5, 0x425c0000    # 55.0f

    iget v6, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$density:F

    mul-float/2addr v5, v6

    float-to-int v5, v5

    .line 2018
    const/high16 v6, 0x425c0000    # 55.0f

    iget v7, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$density:F

    mul-float/2addr v6, v7

    float-to-int v6, v6

    .line 2016
    invoke-direct {v4, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 2022
    const/16 v5, 0x11

    .line 2021
    iput v5, v4, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 2024
    invoke-virtual {v1, v2, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2034
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2037
    const-string v2, "VALIDANDO C\u00d3DIGO"

    .line 2036
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2041
    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$C_TEXT:I

    .line 2040
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2045
    const/high16 v2, 0x41700000    # 15.0f

    .line 2044
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2049
    const/16 v2, 0x11

    .line 2048
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 2053
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 2052
    invoke-virtual {v1, v2, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 2057
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x15

    if-lt v2, v4, :cond_1c5

    .line 2060
    const v2, 0x3da3d70a    # 0.08f

    .line 2059
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 2064
    :cond_1c5
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2073
    new-instance v2, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$activity:Landroid/app/Activity;

    invoke-direct {v2, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2076
    const-string v4, "Verificando seu acesso com seguran\u00e7a"

    .line 2075
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2080
    iget v4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$C_TEXT_SECOND:I

    .line 2079
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2084
    const/high16 v4, 0x41400000    # 12.0f

    .line 2083
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2088
    const/16 v4, 0x11

    .line 2087
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 2093
    const/high16 v4, 0x40e00000    # 7.0f

    iget v5, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$density:F

    mul-float/2addr v4, v5

    float-to-int v4, v4

    .line 2091
    invoke-virtual {v2, v8, v4, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2098
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2107
    new-instance v4, Landroid/view/View;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$activity:Landroid/app/Activity;

    invoke-direct {v4, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2110
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    .line 2111
    sget-object v5, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    .line 2113
    const/4 v6, 0x4

    new-array v6, v6, [I

    .line 2117
    iget v7, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$C_BLUE:I

    aput v7, v6, v9

    .line 2119
    iget v7, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$C_BLUE_LIGHT:I

    aput v7, v6, v12

    .line 2110
    invoke-direct {v2, v5, v6}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 2126
    invoke-virtual {v4, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2131
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 2132
    const/4 v5, -0x1

    .line 2133
    const/high16 v6, 0x40000000    # 2.0f

    iget v7, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$density:F

    mul-float/2addr v6, v7

    float-to-int v6, v6

    .line 2131
    invoke-direct {v2, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2137
    const/high16 v5, 0x41b00000    # 22.0f

    iget v6, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$density:F

    mul-float/2addr v5, v6

    float-to-int v5, v5

    .line 2136
    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2139
    invoke-virtual {v0, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2144
    invoke-virtual {v3, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 2148
    invoke-virtual {v3}, Landroid/app/Dialog;->show()V

    .line 2150
    invoke-virtual {v3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    if-eqz v2, :cond_259

    .line 2152
    invoke-virtual {v3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    .line 2154
    new-instance v5, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v5, v8}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    .line 2153
    invoke-virtual {v2, v5}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 2159
    invoke-virtual {v3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    .line 2160
    invoke-virtual {v2, v12}, Landroid/view/Window;->addFlags(I)V

    .line 2164
    invoke-virtual {v3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    .line 2166
    const v5, 0x3f59999a    # 0.85f

    .line 2165
    invoke-virtual {v2, v5}, Landroid/view/Window;->setDimAmount(F)V

    .line 2169
    invoke-virtual {v3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    .line 2171
    const/high16 v5, 0x43a00000    # 320.0f

    iget v6, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$density:F

    mul-float/2addr v5, v6

    float-to-int v5, v5

    .line 2172
    const/4 v6, -0x2

    .line 2170
    invoke-virtual {v2, v5, v6}, Landroid/view/Window;->setLayout(II)V

    .line 2179
    :cond_259
    const v2, 0x3f6147ae    # 0.88f

    .line 2178
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setScaleX(F)V

    .line 2183
    const v2, 0x3f6147ae    # 0.88f

    .line 2182
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setScaleY(F)V

    .line 2186
    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 2190
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2191
    invoke-virtual {v0, v11}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2192
    invoke-virtual {v0, v11}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2193
    invoke-virtual {v0, v11}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2194
    const-wide/16 v6, 0x118

    invoke-virtual {v0, v6, v7}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2196
    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 2195
    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2198
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 2205
    const-string v0, "alpha"

    new-array v2, v12, [F

    fill-array-data v2, :array_300

    .line 2203
    invoke-static {v1, v0, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    .line 2211
    const-wide/16 v0, 0x26c

    .line 2210
    invoke-virtual {v2, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 2215
    const/4 v0, -0x1

    .line 2214
    invoke-virtual {v2, v0}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    .line 2218
    invoke-virtual {v2, v12}, Landroid/animation/ObjectAnimator;->setRepeatMode(I)V

    .line 2222
    invoke-virtual {v2}, Landroid/animation/ObjectAnimator;->start()V

    .line 2226
    invoke-virtual {v4, v10}, Landroid/view/View;->setScaleX(F)V

    .line 2230
    invoke-virtual {v4, v10}, Landroid/view/View;->setPivotX(F)V

    .line 2234
    invoke-virtual {v4}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2235
    invoke-virtual {v0, v11}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2236
    const-wide/16 v4, 0x1b58

    invoke-virtual {v0, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2238
    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    .line 2237
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2240
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 2246
    new-instance v11, Landroid/os/Handler;

    .line 2247
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    .line 2246
    invoke-direct {v11, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 2250
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;

    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$activity:Landroid/app/Activity;

    iget v5, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$density:F

    iget v6, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$C_CARD:I

    iget v7, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$C_TEXT:I

    iget v8, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$C_TEXT_SECOND:I

    iget-object v9, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$buyListener:Landroid/view/View$OnClickListener;

    iget v10, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$C_ERROR:I

    move-object v1, p0

    invoke-direct/range {v0 .. v10}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;-><init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;Landroid/animation/ObjectAnimator;Landroid/app/Dialog;Landroid/app/Activity;FIIILandroid/view/View$OnClickListener;I)V

    .line 2754
    const-wide/16 v2, 0x1b58

    .line 2248
    invoke-virtual {v11, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_71

    .line 1854
    :cond_2e8
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->val$prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1856
    const-string v1, "remember"

    .line 1855
    invoke-interface {v0, v1, v8}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1860
    const-string v1, "code"

    .line 1859
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1862
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_8f

    .line 2205
    nop

    :array_300
    .array-data 4
        0x3ef5c28f    # 0.48f
        0x3f800000    # 1.0f
    .end array-data
.end method

###### Class com.jatodoshackers.returnsffh4v151.H4xBotActivity.AnonymousClass9.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.H4xBotActivity$9$1)
.class Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$1;
.super Ljava/lang/Object;
.source "H4xBotActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;

.field private final synthetic val$acessar:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;Landroid/widget/TextView;)V
    .registers 3

    .prologue
    .line 1875
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$1;->val$acessar:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    const/high16 v1, 0x3f800000    # 1.0f

    .line 1880
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$1;->val$acessar:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1881
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1882
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1883
    const-wide/16 v2, 0x82

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1884
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1885
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.H4xBotActivity.AnonymousClass9.AnonymousClass2 (com.jatodoshackers.returnsffh4v151.H4xBotActivity$9$2)
.class Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;
.super Ljava/lang/Object;
.source "H4xBotActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;

.field private final synthetic val$C_CARD:I

.field private final synthetic val$C_ERROR:I

.field private final synthetic val$C_TEXT:I

.field private final synthetic val$C_TEXT_SECOND:I

.field private final synthetic val$activity:Landroid/app/Activity;

.field private final synthetic val$buyListener:Landroid/view/View$OnClickListener;

.field private final synthetic val$density:F

.field private final synthetic val$loadingDialog:Landroid/app/Dialog;

.field private final synthetic val$loadingPulse:Landroid/animation/ObjectAnimator;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;Landroid/animation/ObjectAnimator;Landroid/app/Dialog;Landroid/app/Activity;FIIILandroid/view/View$OnClickListener;I)V
    .registers 11

    .prologue
    .line 2250
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$loadingPulse:Landroid/animation/ObjectAnimator;

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$loadingDialog:Landroid/app/Dialog;

    iput-object p4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$activity:Landroid/app/Activity;

    iput p5, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$density:F

    iput p6, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$C_CARD:I

    iput p7, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$C_TEXT:I

    iput p8, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$C_TEXT_SECOND:I

    iput-object p9, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$buyListener:Landroid/view/View$OnClickListener;

    iput p10, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$C_ERROR:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 14

    .prologue
    const/high16 v5, 0x41c80000    # 25.0f

    const/16 v12, 0x11

    const/4 v11, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v9, 0x1

    .line 2257
    :try_start_8
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$loadingPulse:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->cancel()V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_d} :catch_238

    .line 2265
    :goto_d
    :try_start_d
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$loadingDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_12} :catch_235

    .line 2276
    :goto_12
    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 2278
    invoke-virtual {v0, v9}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 2282
    invoke-virtual {v0, v9}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 2287
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2289
    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2293
    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2298
    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$density:F

    mul-float/2addr v2, v5

    float-to-int v2, v2

    .line 2299
    iget v3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$density:F

    mul-float/2addr v3, v5

    float-to-int v3, v3

    .line 2300
    iget v4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$density:F

    mul-float/2addr v4, v5

    float-to-int v4, v4

    .line 2301
    const/high16 v5, 0x41900000    # 18.0f

    iget v6, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$density:F

    mul-float/2addr v5, v6

    float-to-int v5, v5

    .line 2297
    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2305
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2308
    iget v3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$C_CARD:I

    .line 2307
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2312
    const/high16 v3, 0x41b00000    # 22.0f

    iget v4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$density:F

    mul-float/2addr v3, v4

    .line 2311
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2316
    const v3, 0x3f99999a    # 1.2f

    iget v4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$density:F

    mul-float/2addr v3, v4

    float-to-int v3, v3

    .line 2317
    const-string v4, "#6BFF4E62"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    .line 2315
    invoke-virtual {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 2320
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2329
    new-instance v2, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;

    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$activity:Landroid/app/Activity;

    iget v4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$density:F

    iget v5, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$C_ERROR:I

    invoke-direct {v2, p0, v3, v4, v5}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;Landroid/content/Context;FI)V

    .line 2455
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 2456
    const/high16 v4, 0x429c0000    # 78.0f

    iget v5, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$density:F

    mul-float/2addr v4, v5

    float-to-int v4, v4

    .line 2457
    const/high16 v5, 0x429c0000    # 78.0f

    iget v6, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$density:F

    mul-float/2addr v5, v6

    float-to-int v5, v5

    .line 2455
    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2461
    const/high16 v4, 0x41000000    # 8.0f

    iget v5, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$density:F

    mul-float/2addr v4, v5

    float-to-int v4, v4

    .line 2460
    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 2463
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2473
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$activity:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2476
    const-string v4, "C\u00d3DIGO INV\u00c1LIDO"

    .line 2475
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2480
    iget v4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$C_TEXT:I

    .line 2479
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2484
    const/high16 v4, 0x41a00000    # 20.0f

    .line 2483
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2487
    invoke-virtual {v3, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 2492
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 2491
    invoke-virtual {v3, v4, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 2496
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2505
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$activity:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2508
    const-string v4, "Este c\u00f3digo n\u00e3o \u00e9 v\u00e1lido ou n\u00e3o foi encontrado.\n\nPara comprar um C\u00f3digo Bot v\u00e1lido, acesse nossa p\u00e1gina oficial."

    .line 2507
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2513
    iget v4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$C_TEXT_SECOND:I

    .line 2512
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2517
    const/high16 v4, 0x41500000    # 13.0f

    .line 2516
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2520
    invoke-virtual {v3, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 2525
    const/high16 v4, 0x40000000    # 2.0f

    iget v5, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$density:F

    mul-float/2addr v4, v5

    .line 2526
    const v5, 0x3f866666    # 1.05f

    .line 2524
    invoke-virtual {v3, v4, v5}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 2531
    const/high16 v4, 0x41100000    # 9.0f

    iget v5, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$density:F

    mul-float/2addr v4, v5

    float-to-int v4, v4

    .line 2533
    const/high16 v5, 0x41980000    # 19.0f

    iget v6, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$density:F

    mul-float/2addr v5, v6

    float-to-int v5, v5

    .line 2529
    invoke-virtual {v3, v11, v4, v11, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2536
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2545
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$activity:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2548
    const-string v4, "COMPRAR C\u00d3DIGO"

    .line 2547
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2552
    const/4 v4, -0x1

    .line 2551
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2556
    const/high16 v4, 0x41600000    # 14.0f

    .line 2555
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2559
    invoke-virtual {v3, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 2564
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 2563
    invoke-virtual {v3, v4, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 2569
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    .line 2570
    sget-object v5, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    .line 2572
    const/4 v6, 0x3

    new-array v6, v6, [I

    .line 2574
    const-string v7, "#126FD8"

    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    aput v7, v6, v11

    .line 2576
    const-string v7, "#169FFF"

    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    aput v7, v6, v9

    const/4 v7, 0x2

    .line 2578
    const-string v8, "#3AB9FF"

    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v8

    aput v8, v6, v7

    .line 2569
    invoke-direct {v4, v5, v6}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 2584
    const/high16 v5, 0x41500000    # 13.0f

    iget v6, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$density:F

    mul-float/2addr v5, v6

    .line 2583
    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2587
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2591
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x15

    if-lt v4, v5, :cond_13d

    .line 2594
    const/high16 v4, 0x40a00000    # 5.0f

    iget v5, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$density:F

    mul-float/2addr v4, v5

    .line 2593
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setElevation(F)V

    .line 2602
    :cond_13d
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    .line 2603
    const/4 v5, -0x1

    .line 2604
    const/high16 v6, 0x42580000    # 54.0f

    iget v7, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$density:F

    mul-float/2addr v6, v7

    float-to-int v6, v6

    .line 2602
    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2598
    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2613
    new-instance v4, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$activity:Landroid/app/Activity;

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2616
    const-string v5, "FECHAR"

    .line 2615
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2620
    iget v5, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$C_TEXT_SECOND:I

    .line 2619
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2624
    const/high16 v5, 0x41400000    # 12.0f

    .line 2623
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2627
    invoke-virtual {v4, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 2632
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 2631
    invoke-virtual {v4, v5, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 2637
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    .line 2638
    const/4 v6, -0x1

    .line 2639
    const/high16 v7, 0x42340000    # 45.0f

    iget v8, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$density:F

    mul-float/2addr v7, v8

    float-to-int v7, v7

    .line 2637
    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2643
    const/high16 v6, 0x40800000    # 4.0f

    iget v7, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$density:F

    mul-float/2addr v6, v7

    float-to-int v6, v6

    .line 2642
    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2645
    invoke-virtual {v1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2650
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 2655
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$buyListener:Landroid/view/View$OnClickListener;

    .line 2654
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2659
    new-instance v3, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$2;

    invoke-direct {v3, p0, v0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$2;-><init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;Landroid/app/Dialog;)V

    .line 2658
    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2671
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 2673
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    if-eqz v3, :cond_1c6

    .line 2675
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    .line 2677
    new-instance v4, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v4, v11}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    .line 2676
    invoke-virtual {v3, v4}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 2682
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    .line 2684
    const/4 v4, 0x2

    .line 2683
    invoke-virtual {v3, v4}, Landroid/view/Window;->addFlags(I)V

    .line 2687
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    .line 2689
    const v4, 0x3f59999a    # 0.85f

    .line 2688
    invoke-virtual {v3, v4}, Landroid/view/Window;->setDimAmount(F)V

    .line 2692
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 2694
    const/high16 v3, 0x43a50000    # 330.0f

    iget v4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->val$density:F

    mul-float/2addr v3, v4

    float-to-int v3, v3

    .line 2695
    const/4 v4, -0x2

    .line 2693
    invoke-virtual {v0, v3, v4}, Landroid/view/Window;->setLayout(II)V

    .line 2704
    :cond_1c6
    const/4 v0, 0x0

    .line 2703
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 2708
    const v0, 0x3f5c28f6    # 0.86f

    .line 2707
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setScaleX(F)V

    .line 2712
    const v0, 0x3f5c28f6    # 0.86f

    .line 2711
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setScaleY(F)V

    .line 2715
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2716
    invoke-virtual {v0, v10}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2717
    invoke-virtual {v0, v10}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2718
    invoke-virtual {v0, v10}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2719
    const-wide/16 v4, 0x140

    invoke-virtual {v0, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2721
    new-instance v1, Landroid/view/animation/OvershootInterpolator;

    .line 2722
    const v3, 0x3f4ccccd    # 0.8f

    .line 2721
    invoke-direct {v1, v3}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    .line 2720
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2725
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 2728
    const/high16 v0, 0x3f000000    # 0.5f

    .line 2727
    invoke-virtual {v2, v0}, Landroid/view/View;->setScaleX(F)V

    .line 2732
    const/high16 v0, 0x3f000000    # 0.5f

    .line 2731
    invoke-virtual {v2, v0}, Landroid/view/View;->setScaleY(F)V

    .line 2736
    const/4 v0, 0x0

    .line 2735
    invoke-virtual {v2, v0}, Landroid/view/View;->setAlpha(F)V

    .line 2739
    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2740
    invoke-virtual {v0, v10}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2741
    invoke-virtual {v0, v10}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2742
    invoke-virtual {v0, v10}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2743
    const-wide/16 v2, 0x78

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2744
    const-wide/16 v2, 0x15e

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2746
    new-instance v1, Landroid/view/animation/OvershootInterpolator;

    .line 2747
    const v2, 0x3f99999a    # 1.2f

    .line 2746
    invoke-direct {v1, v2}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    .line 2745
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2750
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 2751
    return-void

    :catch_235
    move-exception v0

    goto/16 :goto_12

    :catch_238
    move-exception v0

    goto/16 :goto_d
.end method

###### Class com.jatodoshackers.returnsffh4v151.H4xBotActivity.AnonymousClass9.AnonymousClass2.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.H4xBotActivity$9$2$1)
.class Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;
.super Landroid/view/View;
.source "H4xBotActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field p:Landroid/graphics/Paint;

.field shield:Landroid/graphics/Path;

.field final synthetic this$2:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;

.field private final synthetic val$C_ERROR:I

.field private final synthetic val$density:F


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;Landroid/content/Context;FI)V
    .registers 7

    .prologue
    .line 2329
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->this$2:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;

    iput p3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->val$density:F

    iput p4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->val$C_ERROR:I

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2332
    new-instance v0, Landroid/graphics/Paint;

    .line 2333
    const/4 v1, 0x1

    .line 2332
    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->p:Landroid/graphics/Paint;

    .line 2337
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->shield:Landroid/graphics/Path;

    .line 2329
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 13

    .prologue
    const/high16 v5, 0x41000000    # 8.0f

    const/high16 v10, 0x40400000    # 3.0f

    const/high16 v1, 0x40000000    # 2.0f

    const/high16 v9, 0x41300000    # 11.0f

    const/high16 v8, 0x40e00000    # 7.0f

    .line 2344
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 2347
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float v6, v0, v1

    .line 2350
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float v7, v0, v1

    .line 2354
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->p:Landroid/graphics/Paint;

    .line 2355
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    .line 2354
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2358
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->p:Landroid/graphics/Paint;

    .line 2359
    const-string v1, "#1CFF4E62"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    .line 2358
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 2365
    const/high16 v0, 0x42080000    # 34.0f

    iget v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->val$density:F

    mul-float/2addr v0, v1

    .line 2366
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->p:Landroid/graphics/Paint;

    .line 2362
    invoke-virtual {p1, v6, v7, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2371
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->p:Landroid/graphics/Paint;

    .line 2372
    iget v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->val$C_ERROR:I

    .line 2371
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 2375
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->p:Landroid/graphics/Paint;

    .line 2376
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    .line 2375
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2379
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->p:Landroid/graphics/Paint;

    .line 2380
    const v1, 0x40333333    # 2.8f

    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->val$density:F

    mul-float/2addr v1, v2

    .line 2379
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2383
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->p:Landroid/graphics/Paint;

    .line 2384
    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    .line 2383
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 2387
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->p:Landroid/graphics/Paint;

    .line 2388
    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    .line 2387
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 2391
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->shield:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 2393
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->shield:Landroid/graphics/Path;

    .line 2395
    const/high16 v1, 0x41b80000    # 23.0f

    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->val$density:F

    mul-float/2addr v1, v2

    sub-float v1, v7, v1

    .line 2393
    invoke-virtual {v0, v6, v1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 2398
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->shield:Landroid/graphics/Path;

    .line 2399
    const/high16 v1, 0x41a00000    # 20.0f

    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->val$density:F

    mul-float/2addr v1, v2

    add-float/2addr v1, v6

    .line 2400
    const/high16 v2, 0x41700000    # 15.0f

    iget v3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->val$density:F

    mul-float/2addr v2, v3

    sub-float v2, v7, v2

    .line 2398
    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 2403
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->shield:Landroid/graphics/Path;

    .line 2404
    const/high16 v1, 0x41880000    # 17.0f

    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->val$density:F

    mul-float/2addr v1, v2

    add-float/2addr v1, v6

    .line 2405
    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->val$density:F

    mul-float/2addr v2, v5

    add-float/2addr v2, v7

    .line 2403
    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 2408
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->shield:Landroid/graphics/Path;

    .line 2409
    iget v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->val$density:F

    mul-float/2addr v1, v9

    add-float/2addr v1, v6

    .line 2410
    const/high16 v2, 0x41b00000    # 22.0f

    iget v3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->val$density:F

    mul-float/2addr v2, v3

    add-float/2addr v2, v7

    .line 2412
    const/high16 v3, 0x41e00000    # 28.0f

    iget v4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->val$density:F

    mul-float/2addr v3, v4

    add-float/2addr v3, v7

    .line 2408
    invoke-virtual {v0, v1, v2, v6, v3}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 2415
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->shield:Landroid/graphics/Path;

    .line 2416
    iget v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->val$density:F

    mul-float/2addr v1, v9

    sub-float v1, v6, v1

    .line 2417
    const/high16 v2, 0x41b00000    # 22.0f

    iget v3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->val$density:F

    mul-float/2addr v2, v3

    add-float/2addr v2, v7

    .line 2418
    const/high16 v3, 0x41880000    # 17.0f

    iget v4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->val$density:F

    mul-float/2addr v3, v4

    sub-float v3, v6, v3

    .line 2419
    iget v4, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->val$density:F

    mul-float/2addr v4, v5

    add-float/2addr v4, v7

    .line 2415
    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 2422
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->shield:Landroid/graphics/Path;

    .line 2423
    const/high16 v1, 0x41a00000    # 20.0f

    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->val$density:F

    mul-float/2addr v1, v2

    sub-float v1, v6, v1

    .line 2424
    const/high16 v2, 0x41700000    # 15.0f

    iget v3, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->val$density:F

    mul-float/2addr v2, v3

    sub-float v2, v7, v2

    .line 2422
    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 2427
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->shield:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 2430
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->shield:Landroid/graphics/Path;

    .line 2431
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->p:Landroid/graphics/Paint;

    .line 2429
    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 2437
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->val$density:F

    mul-float/2addr v0, v8

    sub-float v1, v6, v0

    .line 2438
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->val$density:F

    mul-float/2addr v0, v10

    sub-float v2, v7, v0

    .line 2439
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->val$density:F

    mul-float/2addr v0, v8

    add-float v3, v6, v0

    .line 2440
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->val$density:F

    mul-float/2addr v0, v9

    add-float v4, v7, v0

    .line 2441
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->p:Landroid/graphics/Paint;

    move-object v0, p1

    .line 2436
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 2445
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->val$density:F

    mul-float/2addr v0, v8

    add-float v1, v6, v0

    .line 2446
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->val$density:F

    mul-float/2addr v0, v10

    sub-float v2, v7, v0

    .line 2447
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->val$density:F

    mul-float/2addr v0, v8

    sub-float v3, v6, v0

    .line 2448
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->val$density:F

    mul-float/2addr v0, v9

    add-float v4, v7, v0

    .line 2449
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$1;->p:Landroid/graphics/Paint;

    move-object v0, p1

    .line 2444
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 2451
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.H4xBotActivity.AnonymousClass9.AnonymousClass2.ViewOnClickListenerC01692 (com.jatodoshackers.returnsffh4v151.H4xBotActivity$9$2$2)
.class Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$2;
.super Ljava/lang/Object;
.source "H4xBotActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;

.field private final synthetic val$errorDialog:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;Landroid/app/Dialog;)V
    .registers 3

    .prologue
    .line 2659
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$2;->this$2:Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$2;->val$errorDialog:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 2666
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$9$2$2;->val$errorDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 2667
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.H4xBotActivity.CustomAssetsManager (com.jatodoshackers.returnsffh4v151.H4xBotActivity$CustomAssetsManager)
.class public Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$CustomAssetsManager;
.super Ljava/lang/Object;
.source "H4xBotActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CustomAssetsManager"
.end annotation


# instance fields
.field private myContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .prologue
    .line 2928
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2929
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$CustomAssetsManager;->myContext:Landroid/content/Context;

    .line 2931
    return-void
.end method

.method public constructor <init>(Landroidx/fragment/app/DialogFragment;)V
    .registers 3

    .prologue
    .line 2938
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2939
    invoke-virtual {p1}, Landroidx/fragment/app/DialogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$CustomAssetsManager;->myContext:Landroid/content/Context;

    .line 2941
    return-void
.end method

.method public constructor <init>(Landroidx/fragment/app/Fragment;)V
    .registers 3

    .prologue
    .line 2933
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2934
    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$CustomAssetsManager;->myContext:Landroid/content/Context;

    .line 2936
    return-void
.end method

.method private copyAssets(Ljava/lang/String;Ljava/lang/String;)V
    .registers 15

    .prologue
    const/4 v2, 0x0

    .line 2953
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$CustomAssetsManager;->myContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v6

    .line 2956
    :try_start_7
    invoke-virtual {v6, p1}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_a} :catch_14

    move-result-object v0

    move-object v5, v0

    .line 2960
    :goto_c
    if-eqz v5, :cond_13

    array-length v7, v5

    const/4 v0, 0x0

    move v4, v0

    :goto_11
    if-lt v4, v7, :cond_1e

    .line 3002
    :cond_13
    return-void

    .line 2957
    :catch_14
    move-exception v0

    .line 2958
    const-string v1, "tag"

    const-string v3, "Failed to get asset file list."

    invoke-static {v1, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v5, v2

    goto :goto_c

    .line 2960
    :cond_1e
    aget-object v8, v5, v4

    .line 2964
    :try_start_20
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;
    :try_end_3a
    .catch Ljava/io/IOException; {:try_start_20 .. :try_end_3a} :catch_c2
    .catchall {:try_start_20 .. :try_end_3a} :catchall_a5

    move-result-object v3

    .line 2965
    :try_start_3b
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_6f

    .line 2966
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->mkdir()Z

    .line 2968
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p2, v8}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 2969
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_c9

    .line 2970
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_5e
    .catch Ljava/io/IOException; {:try_start_3b .. :try_end_5e} :catch_c6
    .catchall {:try_start_3b .. :try_end_5e} :catchall_bd

    .line 2971
    :try_start_5e
    invoke-direct {p0, v3, v1}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$CustomAssetsManager;->copyFile(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    :try_end_61
    .catch Ljava/io/IOException; {:try_start_5e .. :try_end_61} :catch_83
    .catchall {:try_start_5e .. :try_end_61} :catchall_c0

    .line 2986
    :goto_61
    if-eqz v3, :cond_66

    .line 2988
    :try_start_63
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_66
    .catch Ljava/io/IOException; {:try_start_63 .. :try_end_66} :catch_b9

    .line 2993
    :cond_66
    :goto_66
    if-eqz v1, :cond_6b

    .line 2995
    :try_start_68
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_6b
    .catch Ljava/io/IOException; {:try_start_68 .. :try_end_6b} :catch_bb

    .line 2960
    :cond_6b
    :goto_6b
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_11

    .line 2976
    :cond_6f
    :try_start_6f
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p2, v8}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 2977
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_c9

    .line 2978
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_7f
    .catch Ljava/io/IOException; {:try_start_6f .. :try_end_7f} :catch_c6
    .catchall {:try_start_6f .. :try_end_7f} :catchall_bd

    .line 2979
    :try_start_7f
    invoke-direct {p0, v3, v1}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$CustomAssetsManager;->copyFile(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    :try_end_82
    .catch Ljava/io/IOException; {:try_start_7f .. :try_end_82} :catch_83
    .catchall {:try_start_7f .. :try_end_82} :catchall_c0

    goto :goto_61

    .line 2982
    :catch_83
    move-exception v0

    .line 2983
    :goto_84
    :try_start_84
    const-string v9, "tag"

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "Failed to copy asset file: "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v9, v8, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_98
    .catchall {:try_start_84 .. :try_end_98} :catchall_c0

    .line 2986
    if-eqz v3, :cond_9d

    .line 2988
    :try_start_9a
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_9d
    .catch Ljava/io/IOException; {:try_start_9a .. :try_end_9d} :catch_b3

    .line 2993
    :cond_9d
    :goto_9d
    if-eqz v1, :cond_6b

    .line 2995
    :try_start_9f
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_a2
    .catch Ljava/io/IOException; {:try_start_9f .. :try_end_a2} :catch_a3

    goto :goto_6b

    .line 2996
    :catch_a3
    move-exception v0

    goto :goto_6b

    .line 2985
    :catchall_a5
    move-exception v0

    move-object v1, v2

    move-object v3, v2

    .line 2986
    :goto_a8
    if-eqz v3, :cond_ad

    .line 2988
    :try_start_aa
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_ad
    .catch Ljava/io/IOException; {:try_start_aa .. :try_end_ad} :catch_b5

    .line 2993
    :cond_ad
    :goto_ad
    if-eqz v1, :cond_b2

    .line 2995
    :try_start_af
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_b2
    .catch Ljava/io/IOException; {:try_start_af .. :try_end_b2} :catch_b7

    .line 3000
    :cond_b2
    :goto_b2
    throw v0

    :catch_b3
    move-exception v0

    goto :goto_9d

    :catch_b5
    move-exception v2

    goto :goto_ad

    :catch_b7
    move-exception v1

    goto :goto_b2

    :catch_b9
    move-exception v0

    goto :goto_66

    :catch_bb
    move-exception v0

    goto :goto_6b

    .line 2985
    :catchall_bd
    move-exception v0

    move-object v1, v2

    goto :goto_a8

    :catchall_c0
    move-exception v0

    goto :goto_a8

    .line 2982
    :catch_c2
    move-exception v0

    move-object v1, v2

    move-object v3, v2

    goto :goto_84

    :catch_c6
    move-exception v0

    move-object v1, v2

    goto :goto_84

    :cond_c9
    move-object v1, v2

    goto :goto_61
.end method

.method private copyFile(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 3004
    const/16 v0, 0x400

    new-array v0, v0, [B

    .line 3006
    :goto_4
    invoke-virtual {p1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_c

    .line 3009
    return-void

    .line 3007
    :cond_c
    const/4 v2, 0x0

    invoke-virtual {p2, v0, v2, v1}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_4
.end method

.method private copyFile(Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .prologue
    .line 3012
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$CustomAssetsManager;->myContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    .line 3017
    :try_start_6
    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 3018
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3019
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    .line 3021
    const/16 v1, 0x400

    new-array v1, v1, [B

    .line 3023
    :goto_2a
    invoke-virtual {v0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_3b

    .line 3026
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 3027
    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V

    .line 3028
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    .line 3032
    :goto_3a
    return-void

    .line 3024
    :cond_3b
    const/4 v4, 0x0

    invoke-virtual {v2, v1, v4, v3}, Ljava/io/OutputStream;->write([BII)V
    :try_end_3f
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_3f} :catch_40

    goto :goto_2a

    :catch_40
    move-exception v0

    goto :goto_3a
.end method


# virtual methods
.method public saveFile(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 2944
    invoke-direct {p0, p1, p2}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$CustomAssetsManager;->copyFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 2946
    return-void
.end method

.method public saveFolder(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 2949
    invoke-direct {p0, p1, p2}, Lcom/jatodoshackers/returnsffh4v151/H4xBotActivity$CustomAssetsManager;->copyAssets(Ljava/lang/String;Ljava/lang/String;)V

    .line 2950
    return-void
.end method
