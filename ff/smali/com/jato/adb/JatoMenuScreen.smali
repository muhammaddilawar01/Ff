###### Class com.jato.adb.JatoMenuScreen (com.jato.adb.JatoMenuScreen)
.class public final Lcom/jato/adb/JatoMenuScreen;
.super Ljava/lang/Object;
.source "JatoMenuScreen.java"

# interfaces
.implements Lcom/jato/adb/AdbSession$Listener;
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# static fields
.field private static final BG:I = -0xf4f2f0

.field private static final MUTED:I = -0x72695d

.field private static final PANEL:I = -0xedeae6

.field private static final RED:I = -0x15d5c1

.field private static final TEXT:I = -0xb0908


# instance fields
.field private final activity:Landroid/app/Activity;

.field private apply:Landroid/widget/Button;

.field private applying:Z

.field private final asset:Ljava/lang/String;

.field private connection:Landroid/widget/TextView;

.field private final destination:Ljava/lang/String;

.field private progress:Landroid/widget/ProgressBar;

.field private result:Landroid/widget/TextView;

.field private final session:Lcom/jato/adb/AdbSession;


# direct methods
.method private constructor <init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/JatoMenuScreen;->activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/jato/adb/JatoMenuScreen;->asset:Ljava/lang/String;

    iput-object p3, p0, Lcom/jato/adb/JatoMenuScreen;->destination:Ljava/lang/String;

    invoke-static {p1}, Lcom/jato/adb/AdbSession;->get(Landroid/content/Context;)Lcom/jato/adb/AdbSession;

    move-result-object p1

    iput-object p1, p0, Lcom/jato/adb/JatoMenuScreen;->session:Lcom/jato/adb/AdbSession;

    return-void
.end method

.method static synthetic access$0(Lcom/jato/adb/JatoMenuScreen;)Landroid/app/Activity;
    .registers 1

    .line 13
    iget-object p0, p0, Lcom/jato/adb/JatoMenuScreen;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$1(Lcom/jato/adb/JatoMenuScreen;Z)V
    .registers 2

    .line 19
    iput-boolean p1, p0, Lcom/jato/adb/JatoMenuScreen;->applying:Z

    return-void
.end method

.method static synthetic access$2(Lcom/jato/adb/JatoMenuScreen;)Landroid/widget/TextView;
    .registers 1

    .line 16
    iget-object p0, p0, Lcom/jato/adb/JatoMenuScreen;->result:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$3(Lcom/jato/adb/JatoMenuScreen;)Ljava/lang/String;
    .registers 1

    .line 15
    iget-object p0, p0, Lcom/jato/adb/JatoMenuScreen;->asset:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$4(Lcom/jato/adb/JatoMenuScreen;)Lcom/jato/adb/AdbSession;
    .registers 1

    .line 14
    iget-object p0, p0, Lcom/jato/adb/JatoMenuScreen;->session:Lcom/jato/adb/AdbSession;

    return-object p0
.end method

.method private background(I)Landroid/graphics/drawable/GradientDrawable;
    .registers 3

    .line 78
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 p1, 0x10

    invoke-direct {p0, p1}, Lcom/jato/adb/JatoMenuScreen;->dp(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/jato/adb/JatoMenuScreen;->dp(I)I

    move-result p0

    const p1, -0xd6d0c9

    invoke-virtual {v0, p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    return-object v0
.end method

.method private build()V
    .registers 12

    .line 28
    iget-object v0, p0, Lcom/jato/adb/JatoMenuScreen;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v1, -0xf4f2f0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    iget-object v0, p0, Lcom/jato/adb/JatoMenuScreen;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 29
    iget-object v0, p0, Lcom/jato/adb/JatoMenuScreen;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v2, 0x3

    invoke-virtual {v0, v2}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 30
    iget-object v0, p0, Lcom/jato/adb/JatoMenuScreen;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    if-eqz v0, :cond_30

    iget-object v0, p0, Lcom/jato/adb/JatoMenuScreen;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ActionBar;->hide()V

    .line 31
    :cond_30
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v2, p0, Lcom/jato/adb/JatoMenuScreen;->activity:Landroid/app/Activity;

    invoke-direct {v0, v2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    const/4 v7, 0x1

    invoke-virtual {v0, v7}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 32
    new-instance v1, Lcom/jato/adb/JatoMenuScreen$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/jato/adb/JatoMenuScreen$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 36
    invoke-direct {p0}, Lcom/jato/adb/JatoMenuScreen;->column()Landroid/widget/LinearLayout;

    move-result-object v8

    const/16 v1, 0x14

    invoke-direct {p0, v1}, Lcom/jato/adb/JatoMenuScreen;->dp(I)I

    move-result v2

    const/16 v3, 0x18

    invoke-direct {p0, v3}, Lcom/jato/adb/JatoMenuScreen;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/jato/adb/JatoMenuScreen;->dp(I)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/jato/adb/JatoMenuScreen;->dp(I)I

    move-result v3

    invoke-virtual {v8, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 37
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    const/4 v9, -0x1

    invoke-direct {v1, v9, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v8, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, p0, Lcom/jato/adb/JatoMenuScreen;->activity:Landroid/app/Activity;

    invoke-virtual {v1, v0}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    invoke-virtual {v0}, Landroid/widget/ScrollView;->requestApplyInsets()V

    const/4 v5, 0x1

    const/4 v6, 0x0

    .line 38
    const-string v2, "JATO MOD"

    const/16 v3, 0xd

    const v4, -0x15d5c1

    move-object v0, p0

    move-object v1, v8

    invoke-direct/range {v0 .. v6}, Lcom/jato/adb/JatoMenuScreen;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZI)Landroid/widget/TextView;

    move-result-object v0

    const v1, 0x3df5c28f    # 0.12f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/16 v6, 0xc

    .line 39
    const-string v2, "Tudo pronto."

    const/16 v3, 0x20

    const v4, -0xb0908

    move-object v0, p0

    move-object v1, v8

    invoke-direct/range {v0 .. v6}, Lcom/jato/adb/JatoMenuScreen;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZI)Landroid/widget/TextView;

    const/4 v5, 0x0

    const/4 v6, 0x6

    .line 40
    const-string v2, "Seu celular est\u00e1 conectado."

    const/16 v3, 0xf

    const v4, -0x72695d

    invoke-direct/range {v0 .. v6}, Lcom/jato/adb/JatoMenuScreen;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZI)Landroid/widget/TextView;

    .line 41
    invoke-direct {p0, v8}, Lcom/jato/adb/JatoMenuScreen;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v10

    const/4 v5, 0x1

    const/4 v6, 0x0

    .line 42
    const-string v2, "\u25cf  CONECTADO"

    const/16 v3, 0xc

    const v4, -0xc52e7a

    move-object v1, v10

    invoke-direct/range {v0 .. v6}, Lcom/jato/adb/JatoMenuScreen;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZI)Landroid/widget/TextView;

    const/4 v5, 0x0

    const/16 v6, 0xa

    .line 43
    const-string v2, ""

    const/16 v3, 0xd

    const v4, -0x72695d

    invoke-direct/range {v0 .. v6}, Lcom/jato/adb/JatoMenuScreen;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZI)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/jato/adb/JatoMenuScreen;->connection:Landroid/widget/TextView;

    .line 44
    invoke-direct {p0, v8}, Lcom/jato/adb/JatoMenuScreen;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v10

    const/4 v5, 0x1

    const/4 v6, 0x0

    .line 45
    const-string v2, "Teste de arquivo"

    const/16 v3, 0x16

    const v4, -0xb0908

    move-object v0, p0

    move-object v1, v10

    invoke-direct/range {v0 .. v6}, Lcom/jato/adb/JatoMenuScreen;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZI)Landroid/widget/TextView;

    const/4 v5, 0x0

    const/16 v6, 0x8

    .line 46
    const-string v2, "Aplique o arquivo dos assets e confira se ele chegou ao destino."

    const/16 v3, 0xe

    const v4, -0x72695d

    invoke-direct/range {v0 .. v6}, Lcom/jato/adb/JatoMenuScreen;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZI)Landroid/widget/TextView;

    .line 47
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/jato/adb/JatoMenuScreen;->asset:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "  \u2192  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/jato/adb/JatoMenuScreen;->destination:Ljava/lang/String;

    const/16 v2, 0x2f

    invoke-virtual {v1, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    add-int/2addr v2, v7

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x1

    const/16 v6, 0x10

    const/16 v3, 0xf

    const v4, -0xb0908

    move-object v0, p0

    move-object v1, v10

    invoke-direct/range {v0 .. v6}, Lcom/jato/adb/JatoMenuScreen;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZI)Landroid/widget/TextView;

    .line 48
    iget-object v2, p0, Lcom/jato/adb/JatoMenuScreen;->destination:Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v6, 0x6

    const/16 v3, 0xc

    const v4, -0x72695d

    invoke-direct/range {v0 .. v6}, Lcom/jato/adb/JatoMenuScreen;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZI)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 49
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "APLICAR "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jato/adb/JatoMenuScreen;->asset:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/jato/adb/JatoMenuScreen$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/jato/adb/JatoMenuScreen$$ExternalSyntheticLambda2;-><init>(Lcom/jato/adb/JatoMenuScreen;)V

    invoke-direct {p0, v10, v0, v7, v1}, Lcom/jato/adb/JatoMenuScreen;->button(Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v0

    iput-object v0, p0, Lcom/jato/adb/JatoMenuScreen;->apply:Landroid/widget/Button;

    .line 63
    new-instance v0, Landroid/widget/ProgressBar;

    iget-object v1, p0, Lcom/jato/adb/JatoMenuScreen;->activity:Landroid/app/Activity;

    const/4 v2, 0x0

    const v3, 0x1010078

    invoke-direct {v0, v1, v2, v3}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v0, p0, Lcom/jato/adb/JatoMenuScreen;->progress:Landroid/widget/ProgressBar;

    .line 64
    invoke-virtual {v0, v7}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    iget-object v0, p0, Lcom/jato/adb/JatoMenuScreen;->progress:Landroid/widget/ProgressBar;

    const v1, -0x15d5c1

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setIndeterminateTintList(Landroid/content/res/ColorStateList;)V

    .line 65
    iget-object v0, p0, Lcom/jato/adb/JatoMenuScreen;->progress:Landroid/widget/ProgressBar;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x4

    invoke-direct {p0, v2}, Lcom/jato/adb/JatoMenuScreen;->dp(I)I

    move-result v2

    invoke-direct {v1, v9, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v6, 0xa

    .line 66
    const-string v2, "Toque no bot\u00e3o para executar o teste."

    const/16 v3, 0xc

    move-object v0, p0

    move-object v1, v10

    invoke-direct/range {v0 .. v6}, Lcom/jato/adb/JatoMenuScreen;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZI)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/jato/adb/JatoMenuScreen;->result:Landroid/widget/TextView;

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 67
    new-instance v0, Lcom/jato/adb/JatoMenuScreen$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/jato/adb/JatoMenuScreen$$ExternalSyntheticLambda3;-><init>(Lcom/jato/adb/JatoMenuScreen;)V

    const-string v1, "Desconectar"

    const/4 v2, 0x0

    invoke-direct {p0, v8, v1, v2, v0}, Lcom/jato/adb/JatoMenuScreen;->button(Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/Button;

    const/16 v6, 0xe

    .line 68
    const-string v2, "O menu fecha quando a perda de conex\u00e3o \u00e9 detectada."

    move-object v0, p0

    move-object v1, v8

    invoke-direct/range {v0 .. v6}, Lcom/jato/adb/JatoMenuScreen;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZI)Landroid/widget/TextView;

    .line 69
    iget-object v0, p0, Lcom/jato/adb/JatoMenuScreen;->session:Lcom/jato/adb/AdbSession;

    invoke-virtual {v0, p0}, Lcom/jato/adb/AdbSession;->addListener(Lcom/jato/adb/AdbSession$Listener;)V

    iget-object v0, p0, Lcom/jato/adb/JatoMenuScreen;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    return-void
.end method

.method private button(Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/Button;
    .registers 9

    .line 81
    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lcom/jato/adb/JatoMenuScreen;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 p2, 0x0

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setAllCaps(Z)V

    const p2, -0xb0908

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setTextColor(I)V

    const/high16 p2, 0x41600000    # 14.0f

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setTextSize(F)V

    sget-object p2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v1, 0x1

    invoke-virtual {v0, p2, v1}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;I)V

    const/16 p2, 0xc

    invoke-direct {p0, p2}, Lcom/jato/adb/JatoMenuScreen;->dp(I)I

    move-result v1

    const/16 v2, 0xe

    invoke-direct {p0, v2}, Lcom/jato/adb/JatoMenuScreen;->dp(I)I

    move-result v3

    invoke-direct {p0, p2}, Lcom/jato/adb/JatoMenuScreen;->dp(I)I

    move-result p2

    invoke-direct {p0, v2}, Lcom/jato/adb/JatoMenuScreen;->dp(I)I

    move-result v2

    invoke-virtual {v0, v1, v3, p2, v2}, Landroid/widget/Button;->setPadding(IIII)V

    if-eqz p3, :cond_3c

    const p2, -0x15d5c1

    goto :goto_3f

    :cond_3c
    const p2, -0xe8e5e1

    :goto_3f
    invoke-direct {p0, p2}, Lcom/jato/adb/JatoMenuScreen;->background(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    const/4 v1, -0x2

    invoke-direct {p2, p3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 p3, 0x12

    invoke-direct {p0, p3}, Lcom/jato/adb/JatoMenuScreen;->dp(I)I

    move-result p0

    iput p0, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p0, Lcom/jato/adb/JatoMenuScreen$$ExternalSyntheticLambda0;

    invoke-direct {p0, p4}, Lcom/jato/adb/JatoMenuScreen$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
    .registers 7

    .line 79
    invoke-direct {p0}, Lcom/jato/adb/JatoMenuScreen;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x12

    invoke-direct {p0, v1}, Lcom/jato/adb/JatoMenuScreen;->dp(I)I

    move-result v2

    invoke-direct {p0, v1}, Lcom/jato/adb/JatoMenuScreen;->dp(I)I

    move-result v3

    invoke-direct {p0, v1}, Lcom/jato/adb/JatoMenuScreen;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/jato/adb/JatoMenuScreen;->dp(I)I

    move-result v1

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v1, -0xedeae6

    invoke-direct {p0, v1}, Lcom/jato/adb/JatoMenuScreen;->background(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x14

    invoke-direct {p0, v2}, Lcom/jato/adb/JatoMenuScreen;->dp(I)I

    move-result p0

    iput p0, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private column()Landroid/widget/LinearLayout;
    .registers 2

    .line 77
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object p0, p0, Lcom/jato/adb/JatoMenuScreen;->activity:Landroid/app/Activity;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-object v0
.end method

.method private dp(I)I
    .registers 2

    int-to-float p1, p1

    .line 76
    iget-object p0, p0, Lcom/jato/adb/JatoMenuScreen;->activity:Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$0(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 6

    .line 33
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    .line 34
    iget v1, v0, Landroid/graphics/Insets;->left:I

    iget v2, v0, Landroid/graphics/Insets;->top:I

    iget v3, v0, Landroid/graphics/Insets;->right:I

    iget v0, v0, Landroid/graphics/Insets;->bottom:I

    invoke-virtual {p0, v1, v2, v3, v0}, Landroid/view/View;->setPadding(IIII)V

    return-object p1
.end method

.method static synthetic lambda$3(Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 2

    .line 81
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method public static open(Landroid/app/Activity;)V
    .registers 4

    .line 21
    invoke-static {p0}, Lcom/jato/adb/JatoBlocks;->appFolder(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "LocalConfig.json"

    const-string v2, "V5"

    invoke-static {p0, v2, v0, v1}, Lcom/jato/adb/JatoMenuScreen;->open(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static open(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 24
    :try_start_0
    new-instance v0, Lcom/jato/adb/JatoMenuScreen;

    invoke-static {p2, p3}, Lcom/jato/adb/AssetTarget;->join(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v0, p0, p1, p2}, Lcom/jato/adb/JatoMenuScreen;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v0}, Lcom/jato/adb/JatoMenuScreen;->build()V
    :try_end_c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_c} :catch_d

    goto :goto_15

    :catch_d
    move-exception p1

    .line 25
    invoke-virtual {p1}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/jato/adb/JatoBlocks;->message(Landroid/content/Context;Ljava/lang/String;)V

    :goto_15
    return-void
.end method

.method private text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZI)Landroid/widget/TextView;
    .registers 9

    .line 80
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/jato/adb/JatoMenuScreen;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float p2, p3

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p2, 0x3

    invoke-direct {p0, p2}, Lcom/jato/adb/JatoMenuScreen;->dp(I)I

    move-result p2

    int-to-float p2, p2

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-virtual {v0, p2, p3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    if-eqz p5, :cond_24

    sget-object p2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 p3, 0x1

    invoke-virtual {v0, p2, p3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    :cond_24
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    const/4 p4, -0x2

    invoke-direct {p2, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {p0, p6}, Lcom/jato/adb/JatoMenuScreen;->dp(I)I

    move-result p0

    iput p0, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method


# virtual methods
.method public changed(Lcom/jato/adb/AdbSession;)V
    .registers 5

    .line 72
    iget-object v0, p0, Lcom/jato/adb/JatoMenuScreen;->connection:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/jato/adb/AdbSession;->proof()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/jato/adb/JatoMenuScreen;->apply:Landroid/widget/Button;

    invoke-virtual {p1}, Lcom/jato/adb/AdbSession;->connected()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1e

    invoke-virtual {p1}, Lcom/jato/adb/AdbSession;->busy()Z

    move-result p1

    if-nez p1, :cond_1e

    iget-boolean p1, p0, Lcom/jato/adb/JatoMenuScreen;->applying:Z

    if-nez p1, :cond_1e

    const/4 p1, 0x1

    goto :goto_1f

    :cond_1e
    move p1, v2

    :goto_1f
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 73
    iget-object p1, p0, Lcom/jato/adb/JatoMenuScreen;->apply:Landroid/widget/Button;

    invoke-virtual {p1}, Landroid/widget/Button;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_2d

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_2f

    :cond_2d
    const/high16 v0, 0x3f000000    # 0.5f

    :goto_2f
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setAlpha(F)V

    iget-object p1, p0, Lcom/jato/adb/JatoMenuScreen;->apply:Landroid/widget/Button;

    iget-boolean v0, p0, Lcom/jato/adb/JatoMenuScreen;->applying:Z

    if-eqz v0, :cond_3b

    const-string v0, "APLICANDO\u2026"

    goto :goto_4b

    :cond_3b
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "APLICAR "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jato/adb/JatoMenuScreen;->asset:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_4b
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 74
    iget-object p1, p0, Lcom/jato/adb/JatoMenuScreen;->progress:Landroid/widget/ProgressBar;

    iget-boolean p0, p0, Lcom/jato/adb/JatoMenuScreen;->applying:Z

    if-eqz p0, :cond_55

    goto :goto_57

    :cond_55
    const/16 v2, 0x8

    :goto_57
    invoke-virtual {p1, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    return-void
.end method

.method synthetic lambda$1$com-jato-adb-JatoMenuScreen()V
    .registers 5

    .line 0
    const/4 v0, 0x1

    .line 50
    iput-boolean v0, p0, Lcom/jato/adb/JatoMenuScreen;->applying:Z

    iget-object v0, p0, Lcom/jato/adb/JatoMenuScreen;->result:Landroid/widget/TextView;

    const-string v1, "Enviando o arquivo e conferindo o conte\u00fado\u2026"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/jato/adb/JatoMenuScreen;->session:Lcom/jato/adb/AdbSession;

    invoke-virtual {p0, v0}, Lcom/jato/adb/JatoMenuScreen;->changed(Lcom/jato/adb/AdbSession;)V

    .line 51
    iget-object v0, p0, Lcom/jato/adb/JatoMenuScreen;->activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/jato/adb/JatoMenuScreen;->asset:Ljava/lang/String;

    iget-object v2, p0, Lcom/jato/adb/JatoMenuScreen;->destination:Ljava/lang/String;

    new-instance v3, Lcom/jato/adb/JatoMenuScreen$1;

    invoke-direct {v3, p0}, Lcom/jato/adb/JatoMenuScreen$1;-><init>(Lcom/jato/adb/JatoMenuScreen;)V

    invoke-static {v0, v1, v2, v3}, Lcom/jato/adb/JatoAdb;->applyAsset(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/jato/adb/JatoAdb$AssetCallback;)V

    return-void
.end method

.method synthetic lambda$2$com-jato-adb-JatoMenuScreen()V
    .registers 1

    .line 67
    iget-object p0, p0, Lcom/jato/adb/JatoMenuScreen;->activity:Landroid/app/Activity;

    invoke-static {p0}, Lcom/jato/adb/JatoAdb;->disconnect(Landroid/content/Context;)V

    return-void
.end method

.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .registers 3

    .line 82
    iget-object v0, p0, Lcom/jato/adb/JatoMenuScreen;->activity:Landroid/app/Activity;

    if-ne p1, v0, :cond_12

    iget-object p1, p0, Lcom/jato/adb/JatoMenuScreen;->session:Lcom/jato/adb/AdbSession;

    invoke-virtual {p1, p0}, Lcom/jato/adb/AdbSession;->removeListener(Lcom/jato/adb/AdbSession$Listener;)V

    iget-object p1, p0, Lcom/jato/adb/JatoMenuScreen;->activity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/app/Application;->unregisterActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    :cond_12
    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

###### Class com.jato.adb.JatoMenuScreen.AnonymousClass1 (com.jato.adb.JatoMenuScreen$1)
.class Lcom/jato/adb/JatoMenuScreen$1;
.super Ljava/lang/Object;
.source "JatoMenuScreen.java"

# interfaces
.implements Lcom/jato/adb/JatoAdb$AssetCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jato/adb/JatoMenuScreen;->build()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jato/adb/JatoMenuScreen;


# direct methods
.method constructor <init>(Lcom/jato/adb/JatoMenuScreen;)V
    .registers 2

    .line 51
    iput-object p1, p0, Lcom/jato/adb/JatoMenuScreen$1;->this$0:Lcom/jato/adb/JatoMenuScreen;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .registers 4

    .line 58
    iget-object v0, p0, Lcom/jato/adb/JatoMenuScreen$1;->this$0:Lcom/jato/adb/JatoMenuScreen;

    invoke-static {v0}, Lcom/jato/adb/JatoMenuScreen;->access$0(Lcom/jato/adb/JatoMenuScreen;)Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    .line 59
    :cond_d
    iget-object v0, p0, Lcom/jato/adb/JatoMenuScreen$1;->this$0:Lcom/jato/adb/JatoMenuScreen;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/jato/adb/JatoMenuScreen;->access$1(Lcom/jato/adb/JatoMenuScreen;Z)V

    iget-object v0, p0, Lcom/jato/adb/JatoMenuScreen$1;->this$0:Lcom/jato/adb/JatoMenuScreen;

    invoke-static {v0}, Lcom/jato/adb/JatoMenuScreen;->access$2(Lcom/jato/adb/JatoMenuScreen;)Landroid/widget/TextView;

    move-result-object v0

    const v1, -0x15d5c1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/jato/adb/JatoMenuScreen$1;->this$0:Lcom/jato/adb/JatoMenuScreen;

    invoke-static {v0}, Lcom/jato/adb/JatoMenuScreen;->access$2(Lcom/jato/adb/JatoMenuScreen;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p0, p0, Lcom/jato/adb/JatoMenuScreen$1;->this$0:Lcom/jato/adb/JatoMenuScreen;

    invoke-static {p0}, Lcom/jato/adb/JatoMenuScreen;->access$4(Lcom/jato/adb/JatoMenuScreen;)Lcom/jato/adb/AdbSession;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/jato/adb/JatoMenuScreen;->changed(Lcom/jato/adb/AdbSession;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/String;JLjava/lang/String;)V
    .registers 8

    .line 53
    iget-object v0, p0, Lcom/jato/adb/JatoMenuScreen$1;->this$0:Lcom/jato/adb/JatoMenuScreen;

    invoke-static {v0}, Lcom/jato/adb/JatoMenuScreen;->access$0(Lcom/jato/adb/JatoMenuScreen;)Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    .line 54
    :cond_d
    iget-object v0, p0, Lcom/jato/adb/JatoMenuScreen$1;->this$0:Lcom/jato/adb/JatoMenuScreen;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/jato/adb/JatoMenuScreen;->access$1(Lcom/jato/adb/JatoMenuScreen;Z)V

    iget-object v0, p0, Lcom/jato/adb/JatoMenuScreen$1;->this$0:Lcom/jato/adb/JatoMenuScreen;

    invoke-static {v0}, Lcom/jato/adb/JatoMenuScreen;->access$2(Lcom/jato/adb/JatoMenuScreen;)Landroid/widget/TextView;

    move-result-object v0

    const v1, -0xc52e7a

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 55
    iget-object v0, p0, Lcom/jato/adb/JatoMenuScreen$1;->this$0:Lcom/jato/adb/JatoMenuScreen;

    invoke-static {v0}, Lcom/jato/adb/JatoMenuScreen;->access$2(Lcom/jato/adb/JatoMenuScreen;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/jato/adb/JatoMenuScreen$1;->this$0:Lcom/jato/adb/JatoMenuScreen;

    invoke-static {v2}, Lcom/jato/adb/JatoMenuScreen;->access$3(Lcom/jato/adb/JatoMenuScreen;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, " aplicado e verificado.\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, " bytes\nSHA-256: "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\n\n"

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p0, p0, Lcom/jato/adb/JatoMenuScreen$1;->this$0:Lcom/jato/adb/JatoMenuScreen;

    invoke-static {p0}, Lcom/jato/adb/JatoMenuScreen;->access$4(Lcom/jato/adb/JatoMenuScreen;)Lcom/jato/adb/AdbSession;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/jato/adb/JatoMenuScreen;->changed(Lcom/jato/adb/AdbSession;)V

    return-void
.end method

###### Class com.jato.adb.JatoMenuScreen$$ExternalSyntheticLambda0 (com.jato.adb.JatoMenuScreen$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/jato/adb/JatoMenuScreen$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Runnable;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/JatoMenuScreen$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/jato/adb/JatoMenuScreen$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Runnable;

    invoke-static {p0, p1}, Lcom/jato/adb/JatoMenuScreen;->lambda$3(Ljava/lang/Runnable;Landroid/view/View;)V

    return-void
.end method

###### Class com.jato.adb.JatoMenuScreen$$ExternalSyntheticLambda1 (com.jato.adb.JatoMenuScreen$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/jato/adb/JatoMenuScreen$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 3

    .line 0
    invoke-static {p1, p2}, Lcom/jato/adb/JatoMenuScreen;->lambda$0(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object p0

    return-object p0
.end method

###### Class com.jato.adb.JatoMenuScreen$$ExternalSyntheticLambda2 (com.jato.adb.JatoMenuScreen$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/jato/adb/JatoMenuScreen$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jato/adb/JatoMenuScreen;


# direct methods
.method public synthetic constructor <init>(Lcom/jato/adb/JatoMenuScreen;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/JatoMenuScreen$$ExternalSyntheticLambda2;->f$0:Lcom/jato/adb/JatoMenuScreen;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/jato/adb/JatoMenuScreen$$ExternalSyntheticLambda2;->f$0:Lcom/jato/adb/JatoMenuScreen;

    invoke-virtual {p0}, Lcom/jato/adb/JatoMenuScreen;->lambda$1$com-jato-adb-JatoMenuScreen()V

    return-void
.end method

###### Class com.jato.adb.JatoMenuScreen$$ExternalSyntheticLambda3 (com.jato.adb.JatoMenuScreen$$ExternalSyntheticLambda3)
.class public final synthetic Lcom/jato/adb/JatoMenuScreen$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jato/adb/JatoMenuScreen;


# direct methods
.method public synthetic constructor <init>(Lcom/jato/adb/JatoMenuScreen;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/JatoMenuScreen$$ExternalSyntheticLambda3;->f$0:Lcom/jato/adb/JatoMenuScreen;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/jato/adb/JatoMenuScreen$$ExternalSyntheticLambda3;->f$0:Lcom/jato/adb/JatoMenuScreen;

    invoke-virtual {p0}, Lcom/jato/adb/JatoMenuScreen;->lambda$2$com-jato-adb-JatoMenuScreen()V

    return-void
.end method
