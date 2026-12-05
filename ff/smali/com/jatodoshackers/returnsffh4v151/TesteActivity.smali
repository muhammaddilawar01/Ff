###### Class com.jatodoshackers.returnsffh4v151.TesteActivity (com.jatodoshackers.returnsffh4v151.TesteActivity)
.class public Lcom/jatodoshackers/returnsffh4v151/TesteActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "TesteActivity.java"


# instance fields
.field private _check_request_listener:Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;

.field private button1:Landroid/widget/Button;

.field private button2:Landroid/widget/Button;

.field private check:Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;

.field private imageview2:Landroid/widget/ImageView;

.field private imageview3:Landroid/widget/ImageView;

.field private imageview6:Landroid/widget/ImageView;

.field private imageview7:Landroid/widget/ImageView;

.field private linear1:Landroid/widget/LinearLayout;

.field private linear10:Landroid/widget/LinearLayout;

.field private linear11:Landroid/widget/LinearLayout;

.field private linear12:Landroid/widget/LinearLayout;

.field private linear13:Landroid/widget/LinearLayout;

.field private linear14:Landroid/widget/LinearLayout;

.field private linear15:Landroid/widget/LinearLayout;

.field private linear2:Landroid/widget/LinearLayout;

.field private linear4:Landroid/widget/LinearLayout;

.field private linear5:Landroid/widget/LinearLayout;

.field private linear6:Landroid/widget/LinearLayout;

.field private linear7:Landroid/widget/LinearLayout;

.field private linearImagens_1:Landroid/widget/LinearLayout;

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

.field private list_map1:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private prog:Landroid/app/ProgressDialog;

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

.field private textview2:Landroid/widget/TextView;

.field private textview4:Landroid/widget/TextView;

.field private textview5:Landroid/widget/TextView;

.field private textview6:Landroid/widget/TextView;

.field private textview7:Landroid/widget/TextView;

.field private textview8:Landroid/widget/TextView;

.field private textview9:Landroid/widget/TextView;

.field private vscroll1:Landroid/widget/ScrollView;


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    .line 45
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 47
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->listMap:Ljava/util/ArrayList;

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->string:Ljava/util/ArrayList;

    .line 49
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->list_map1:Ljava/util/ArrayList;

    .line 45
    return-void
.end method

.method static synthetic access$0(Lcom/jatodoshackers/returnsffh4v151/TesteActivity;)Ljava/util/ArrayList;
    .registers 2

    .prologue
    .line 49
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->list_map1:Ljava/util/ArrayList;

    return-object v0
.end method

.method private initialize(Landroid/os/Bundle;)V
    .registers 4

    .prologue
    .line 93
    const v0, 0x7f0801cf

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->linear2:Landroid/widget/LinearLayout;

    .line 94
    const v0, 0x7f0801c3

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->linear1:Landroid/widget/LinearLayout;

    .line 95
    const v0, 0x7f0801e7

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->linear4:Landroid/widget/LinearLayout;

    .line 96
    const v0, 0x7f080175

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->imageview2:Landroid/widget/ImageView;

    .line 97
    const v0, 0x7f0801f2

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->linear5:Landroid/widget/LinearLayout;

    .line 98
    const v0, 0x7f08038d

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->textview1:Landroid/widget/TextView;

    .line 99
    const v0, 0x7f080398

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->textview2:Landroid/widget/TextView;

    .line 100
    const v0, 0x7f080178

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->imageview3:Landroid/widget/ImageView;

    .line 101
    const v0, 0x7f0801f9

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->linear6:Landroid/widget/LinearLayout;

    .line 102
    const v0, 0x7f080201

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->linear7:Landroid/widget/LinearLayout;

    .line 103
    const v0, 0x7f080216

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->linearImagens_1:Landroid/widget/LinearLayout;

    .line 104
    const v0, 0x7f08040b

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->vscroll1:Landroid/widget/ScrollView;

    .line 105
    const v0, 0x7f0801c4

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->linear10:Landroid/widget/LinearLayout;

    .line 106
    const v0, 0x7f0801c6

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->linear11:Landroid/widget/LinearLayout;

    .line 107
    const v0, 0x7f0801c8

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->linear13:Landroid/widget/LinearLayout;

    .line 108
    const v0, 0x7f0801c9

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->linear14:Landroid/widget/LinearLayout;

    .line 109
    const v0, 0x7f0801c7

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->linear12:Landroid/widget/LinearLayout;

    .line 110
    const v0, 0x7f0803ac

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->textview4:Landroid/widget/TextView;

    .line 111
    const v0, 0x7f080099

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->button1:Landroid/widget/Button;

    .line 112
    const v0, 0x7f0803be

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->textview6:Landroid/widget/TextView;

    .line 113
    const v0, 0x7f08017b

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->imageview6:Landroid/widget/ImageView;

    .line 114
    const v0, 0x7f0803b6

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->textview5:Landroid/widget/TextView;

    .line 115
    const v0, 0x7f0801ca

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->linear15:Landroid/widget/LinearLayout;

    .line 116
    const v0, 0x7f0803c1

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->textview7:Landroid/widget/TextView;

    .line 117
    const v0, 0x7f0800a6

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->button2:Landroid/widget/Button;

    .line 118
    const v0, 0x7f0803c2

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->textview8:Landroid/widget/TextView;

    .line 119
    const v0, 0x7f08017c

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->imageview7:Landroid/widget/ImageView;

    .line 120
    const v0, 0x7f0803c3

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->textview9:Landroid/widget/TextView;

    .line 121
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;

    invoke-direct {v0, p0}, Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->check:Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;

    .line 123
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->imageview2:Landroid/widget/ImageView;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/TesteActivity$1;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/TesteActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 130
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->imageview3:Landroid/widget/ImageView;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/TesteActivity$2;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity$2;-><init>(Lcom/jatodoshackers/returnsffh4v151/TesteActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 137
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->button1:Landroid/widget/Button;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/TesteActivity$3;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity$3;-><init>(Lcom/jatodoshackers/returnsffh4v151/TesteActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 144
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity$4;

    invoke-direct {v0, p0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity$4;-><init>(Lcom/jatodoshackers/returnsffh4v151/TesteActivity;)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->_check_request_listener:Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;

    .line 167
    return-void
.end method

.method private initializeLogic()V
    .registers 13

    .prologue
    const/16 v11, 0x8

    const/4 v10, 0x4

    const-wide/high16 v8, 0x4039000000000000L    # 25.0

    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 170
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->check:Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;

    const-string v1, "GET"

    const-string v2, "https://google.com"

    const-string v3, ""

    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->_check_request_listener:Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;->startRequestNetwork(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;)V

    .line 171
    invoke-virtual {p0, v7}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->_aProGress(Z)V

    .line 172
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->linear2:Landroid/widget/LinearLayout;

    const/high16 v1, 0x41300000    # 11.0f

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 173
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->imageview2:Landroid/widget/ImageView;

    const-string v1, "#9E9E9E"

    invoke-virtual {p0, v0, v1}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->_Ripple_Drawable(Landroid/view/View;Ljava/lang/String;)V

    .line 174
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->imageview3:Landroid/widget/ImageView;

    const-string v1, "#9E9E9E"

    invoke-virtual {p0, v0, v1}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->_Ripple_Drawable(Landroid/view/View;Ljava/lang/String;)V

    .line 175
    sget-object v0, Landroid/os/Build$VERSION;->SDK:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    cmpl-double v0, v0, v8

    if-lez v0, :cond_cd

    .line 176
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->imageview2:Landroid/widget/ImageView;

    const-string v1, "Voltar"

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setTooltipText(Ljava/lang/CharSequence;)V

    .line 186
    :goto_3d
    sget-object v0, Landroid/os/Build$VERSION;->SDK:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    cmpl-double v0, v0, v8

    if-lez v0, :cond_d9

    .line 187
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->imageview3:Landroid/widget/ImageView;

    const-string v1, "Servidor"

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setTooltipText(Ljava/lang/CharSequence;)V

    .line 197
    :goto_4e
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 198
    const-string v1, "#FF535a74"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 199
    new-array v1, v11, [F

    fill-array-data v1, :array_e6

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 200
    const-string v1, "#FFFFFFFF"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v10, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 201
    new-instance v1, Landroid/graphics/drawable/RippleDrawable;

    new-instance v2, Landroid/content/res/ColorStateList;

    new-array v3, v7, [[I

    new-array v4, v6, [I

    aput-object v4, v3, v6

    new-array v4, v7, [I

    const-string v5, "#FFFFFFFF"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    aput v5, v4, v6

    invoke-direct {v2, v3, v4}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    const/4 v3, 0x0

    invoke-direct {v1, v2, v0, v3}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 202
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->button1:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 203
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 204
    const-string v1, "#FF535a74"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 205
    new-array v1, v11, [F

    fill-array-data v1, :array_fa

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 206
    const-string v1, "#FFFFFFFF"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v10, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 207
    new-instance v1, Landroid/graphics/drawable/RippleDrawable;

    new-instance v2, Landroid/content/res/ColorStateList;

    new-array v3, v7, [[I

    new-array v4, v6, [I

    aput-object v4, v3, v6

    new-array v4, v7, [I

    const-string v5, "#FFFFFFFF"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    aput v5, v4, v6

    invoke-direct {v2, v3, v4}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    const/4 v3, 0x0

    invoke-direct {v1, v2, v0, v3}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 208
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->button2:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 209
    return-void

    .line 178
    :cond_cd
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->imageview2:Landroid/widget/ImageView;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/TesteActivity$5;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity$5;-><init>(Lcom/jatodoshackers/returnsffh4v151/TesteActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    goto/16 :goto_3d

    .line 189
    :cond_d9
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->imageview3:Landroid/widget/ImageView;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/TesteActivity$6;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity$6;-><init>(Lcom/jatodoshackers/returnsffh4v151/TesteActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    goto/16 :goto_4e

    .line 199
    nop

    :array_e6
    .array-data 4
        0x41200000    # 10.0f
        0x41200000    # 10.0f
        0x41200000    # 10.0f
        0x41200000    # 10.0f
        0x41200000    # 10.0f
        0x41200000    # 10.0f
        0x41200000    # 10.0f
        0x41200000    # 10.0f
    .end array-data

    .line 205
    :array_fa
    .array-data 4
        0x41200000    # 10.0f
        0x41200000    # 10.0f
        0x41200000    # 10.0f
        0x41200000    # 10.0f
        0x41200000    # 10.0f
        0x41200000    # 10.0f
        0x41200000    # 10.0f
        0x41200000    # 10.0f
    .end array-data
.end method


# virtual methods
.method public _Ripple_Drawable(Landroid/view/View;Ljava/lang/String;)V
    .registers 9

    .prologue
    const/4 v5, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 222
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

    .line 223
    return-void
.end method

.method public _ViewFadeIn(Landroid/view/View;D)V
    .registers 10

    .prologue
    .line 212
    double-to-long v0, p2

    .line 214
    new-instance v2, Landroid/view/animation/AlphaAnimation;

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v4}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    .line 215
    invoke-virtual {v2, v0, v1}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 216
    new-instance v0, Landroid/view/animation/AnimationSet;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    invoke-virtual {v0, v2}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 217
    invoke-virtual {p1, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 218
    return-void
.end method

.method public _aProGress(Z)V
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 227
    if-eqz p1, :cond_32

    .line 228
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->prog:Landroid/app/ProgressDialog;

    if-nez v0, :cond_1e

    .line 229
    new-instance v0, Landroid/app/ProgressDialog;

    invoke-direct {v0, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->prog:Landroid/app/ProgressDialog;

    .line 230
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->prog:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 231
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->prog:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setCanceledOnTouchOutside(Z)V

    .line 233
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->prog:Landroid/app/ProgressDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->requestWindowFeature(I)Z

    .line 236
    :cond_1e
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->prog:Landroid/app/ProgressDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 237
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->prog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 238
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->prog:Landroid/app/ProgressDialog;

    const v1, 0x7f0b0036

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setContentView(I)V

    .line 244
    :cond_31
    :goto_31
    return-void

    .line 240
    :cond_32
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->prog:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_31

    .line 241
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->prog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    goto :goto_31
.end method

.method public _refresh()V
    .registers 5

    .prologue
    .line 251
    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->string:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    if-lt v0, v1, :cond_c

    .line 255
    return-void

    .line 252
    :cond_c
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->string:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 253
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->linear1:Landroid/widget/LinearLayout;

    const-wide v2, 0x407f400000000000L    # 500.0

    invoke-virtual {p0, v1, v2, v3}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->_ViewFadeIn(Landroid/view/View;D)V

    .line 251
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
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
    .line 285
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 286
    invoke-virtual {p1}, Landroid/widget/ListView;->getCheckedItemPositions()Landroid/util/SparseBooleanArray;

    move-result-object v2

    .line 287
    const/4 v0, 0x0

    :goto_a
    invoke-virtual {v2}, Landroid/util/SparseBooleanArray;->size()I

    move-result v3

    if-lt v0, v3, :cond_11

    .line 291
    return-object v1

    .line 288
    :cond_11
    invoke-virtual {v2, v0}, Landroid/util/SparseBooleanArray;->valueAt(I)Z

    move-result v3

    if-eqz v3, :cond_23

    .line 289
    invoke-virtual {v2, v0}, Landroid/util/SparseBooleanArray;->keyAt(I)I

    move-result v3

    int-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 287
    :cond_23
    add-int/lit8 v0, v0, 0x1

    goto :goto_a
.end method

.method public getDip(I)F
    .registers 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 296
    const/4 v0, 0x1

    int-to-float v1, p1

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->getResources()Landroid/content/res/Resources;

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
    .line 306
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->getResources()Landroid/content/res/Resources;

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
    .line 301
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->getResources()Landroid/content/res/Resources;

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
    .line 265
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 266
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 267
    const/4 v1, 0x0

    aget v0, v0, v1

    return v0
.end method

.method public getLocationY(Landroid/view/View;)I
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 272
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 273
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 274
    const/4 v1, 0x1

    aget v0, v0, v1

    return v0
.end method

.method public getRandom(II)I
    .registers 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 279
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    .line 280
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
    .line 85
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 86
    const v0, 0x7f0b00d0

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->setContentView(I)V

    .line 87
    invoke-direct {p0, p1}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->initialize(Landroid/os/Bundle;)V

    .line 88
    invoke-static {p0}, Lcom/google/firebase/FirebaseApp;->initializeApp(Landroid/content/Context;)Lcom/google/firebase/FirebaseApp;

    .line 89
    invoke-direct {p0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->initializeLogic()V

    .line 90
    return-void
.end method

.method public showMessage(Ljava/lang/String;)V
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 260
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 261
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.TesteActivity.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.TesteActivity$1)
.class Lcom/jatodoshackers/returnsffh4v151/TesteActivity$1;
.super Ljava/lang/Object;
.source "TesteActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->initialize(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/TesteActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TesteActivity;)V
    .registers 2

    .prologue
    .line 123
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity$1;->this$0:Lcom/jatodoshackers/returnsffh4v151/TesteActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 126
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity$1;->this$0:Lcom/jatodoshackers/returnsffh4v151/TesteActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->finish()V

    .line 127
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.TesteActivity.AnonymousClass2 (com.jatodoshackers.returnsffh4v151.TesteActivity$2)
.class Lcom/jatodoshackers/returnsffh4v151/TesteActivity$2;
.super Ljava/lang/Object;
.source "TesteActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->initialize(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/TesteActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TesteActivity;)V
    .registers 2

    .prologue
    .line 130
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity$2;->this$0:Lcom/jatodoshackers/returnsffh4v151/TesteActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .prologue
    .line 134
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.TesteActivity.AnonymousClass3 (com.jatodoshackers.returnsffh4v151.TesteActivity$3)
.class Lcom/jatodoshackers/returnsffh4v151/TesteActivity$3;
.super Ljava/lang/Object;
.source "TesteActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->initialize(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/TesteActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TesteActivity;)V
    .registers 2

    .prologue
    .line 137
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/TesteActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .prologue
    .line 141
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.TesteActivity.AnonymousClass4 (com.jatodoshackers.returnsffh4v151.TesteActivity$4)
.class Lcom/jatodoshackers/returnsffh4v151/TesteActivity$4;
.super Ljava/lang/Object;
.source "TesteActivity.java"

# interfaces
.implements Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->initialize(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/TesteActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TesteActivity;)V
    .registers 2

    .prologue
    .line 144
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity$4;->this$0:Lcom/jatodoshackers/returnsffh4v151/TesteActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onErrorResponse(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 162
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity$4;->this$0:Lcom/jatodoshackers/returnsffh4v151/TesteActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->_aProGress(Z)V

    .line 163
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity$4;->this$0:Lcom/jatodoshackers/returnsffh4v151/TesteActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "Sem conex\u00e3o."

    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 164
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity$4;->this$0:Lcom/jatodoshackers/returnsffh4v151/TesteActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->finish()V

    .line 165
    return-void
.end method

.method public onResponse(Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)V
    .registers 6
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
    const/4 v1, 0x0

    .line 150
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity$4;->this$0:Lcom/jatodoshackers/returnsffh4v151/TesteActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->access$0(Lcom/jatodoshackers/returnsffh4v151/TesteActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_13

    .line 151
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity$4;->this$0:Lcom/jatodoshackers/returnsffh4v151/TesteActivity;

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->_aProGress(Z)V

    .line 156
    :goto_12
    return-void

    .line 153
    :cond_13
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity$4;->this$0:Lcom/jatodoshackers/returnsffh4v151/TesteActivity;

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->_aProGress(Z)V

    .line 154
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity$4;->this$0:Lcom/jatodoshackers/returnsffh4v151/TesteActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "Conectado"

    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_12
.end method

###### Class com.jatodoshackers.returnsffh4v151.TesteActivity.AnonymousClass5 (com.jatodoshackers.returnsffh4v151.TesteActivity$5)
.class Lcom/jatodoshackers/returnsffh4v151/TesteActivity$5;
.super Ljava/lang/Object;
.source "TesteActivity.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/TesteActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TesteActivity;)V
    .registers 2

    .prologue
    .line 178
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/TesteActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .registers 4

    .prologue
    .line 181
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/TesteActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "Voltar"

    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 182
    const/4 v0, 0x1

    return v0
.end method

###### Class com.jatodoshackers.returnsffh4v151.TesteActivity.AnonymousClass6 (com.jatodoshackers.returnsffh4v151.TesteActivity$6)
.class Lcom/jatodoshackers/returnsffh4v151/TesteActivity$6;
.super Ljava/lang/Object;
.source "TesteActivity.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->initializeLogic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/TesteActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/TesteActivity;)V
    .registers 2

    .prologue
    .line 189
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity$6;->this$0:Lcom/jatodoshackers/returnsffh4v151/TesteActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .registers 4

    .prologue
    .line 192
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/TesteActivity$6;->this$0:Lcom/jatodoshackers/returnsffh4v151/TesteActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/TesteActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "Voltar"

    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 193
    const/4 v0, 0x1

    return v0
.end method
