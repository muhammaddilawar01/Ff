###### Class com.jato.adb.JatoAdbScreen (com.jato.adb.JatoAdbScreen)
.class public final Lcom/jato/adb/JatoAdbScreen;
.super Ljava/lang/Object;
.source "JatoAdbScreen.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;
.implements Lcom/jato/adb/AdbSession$Listener;


# static fields
.field private static final AMBER:I = -0x153c92

.field private static final BG:I = -0xf4f2f0

.field private static final GREEN:I = -0xc52e7a

.field private static final LINE:I = -0xd6d0c9

.field private static final MUTED:I = -0x72695d

.field private static final PANEL:I = -0xedeae6

.field private static final RED:I = -0x15d5c1

.field private static final TEXT:I = -0xb0908


# instance fields
.field private final activity:Landroid/app/Activity;

.field private cancel:Landroid/widget/Button;

.field private code:Landroid/widget/EditText;

.field private connect:Landroid/widget/Button;

.field private description:Landroid/widget/TextView;

.field private logs:Landroid/widget/TextView;

.field private pendingSettings:Z

.field private progress:Landroid/widget/ProgressBar;

.field private proof:Landroid/widget/TextView;

.field private reconnect:Landroid/widget/Button;

.field private resumed:Z

.field private final session:Lcom/jato/adb/AdbSession;

.field private settings:Landroid/widget/Button;

.field private state:Landroid/widget/TextView;

.field private statusDot:Landroid/widget/TextView;

.field private wasConnected:Z


# direct methods
.method public static synthetic $r8$lambda$8ak7lDKhHYhwXZ1OvPmI6qr0DyQ(Lcom/jato/adb/JatoAdbScreen;)V
    .registers 1

    invoke-direct {p0}, Lcom/jato/adb/JatoAdbScreen;->openSettings()V

    return-void
.end method

.method public static synthetic $r8$lambda$RssVM3FegdC_GLWBnP97r7FbboA(Lcom/jato/adb/JatoAdbScreen;)V
    .registers 1

    invoke-direct {p0}, Lcom/jato/adb/JatoAdbScreen;->submit()V

    return-void
.end method

.method public static synthetic $r8$lambda$YPZ7m0RQWf7oYHVsMrXCpVfrNRw(Lcom/jato/adb/JatoAdbScreen;)V
    .registers 1

    invoke-direct {p0}, Lcom/jato/adb/JatoAdbScreen;->prepareSettings()V

    return-void
.end method

.method public static synthetic $r8$lambda$eQnWwkk8SMcPJd80Ece15WKAWyY(Lcom/jato/adb/JatoAdbScreen;)V
    .registers 1

    invoke-direct {p0}, Lcom/jato/adb/JatoAdbScreen;->help()V

    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;)V
    .registers 2

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    invoke-static {p1}, Lcom/jato/adb/AdbSession;->get(Landroid/content/Context;)Lcom/jato/adb/AdbSession;

    move-result-object p1

    iput-object p1, p0, Lcom/jato/adb/JatoAdbScreen;->session:Lcom/jato/adb/AdbSession;

    return-void
.end method

.method private build()V
    .registers 23

    move-object/from16 v8, p0

    .line 59
    iget-object v0, v8, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x13

    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 61
    iget-object v0, v8, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v1, -0xf4f2f0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    iget-object v0, v8, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 62
    iget-object v0, v8, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/4 v9, 0x0

    invoke-virtual {v0, v9}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 63
    iget-object v0, v8, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    if-eqz v0, :cond_41

    iget-object v0, v8, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ActionBar;->hide()V

    .line 64
    :cond_41
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v2, v8, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    invoke-direct {v0, v2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 65
    invoke-virtual {v0, v8}, Landroid/widget/ScrollView;->setTag(Ljava/lang/Object;)V

    const/4 v10, 0x1

    invoke-virtual {v0, v10}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    invoke-virtual {v0, v9}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    .line 66
    new-instance v1, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 70
    invoke-direct/range {p0 .. p0}, Lcom/jato/adb/JatoAdbScreen;->column()Landroid/widget/LinearLayout;

    move-result-object v11

    invoke-virtual {v11, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v12, 0x12

    .line 71
    invoke-direct {v8, v12}, Lcom/jato/adb/JatoAdbScreen;->dp(I)I

    move-result v1

    const/16 v2, 0x16

    invoke-direct {v8, v2}, Lcom/jato/adb/JatoAdbScreen;->dp(I)I

    move-result v2

    invoke-direct {v8, v12}, Lcom/jato/adb/JatoAdbScreen;->dp(I)I

    move-result v3

    const/16 v13, 0x18

    invoke-direct {v8, v13}, Lcom/jato/adb/JatoAdbScreen;->dp(I)I

    move-result v4

    invoke-virtual {v11, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-virtual {v11, v10}, Landroid/widget/LinearLayout;->setFocusableInTouchMode(Z)V

    .line 72
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v14, -0x1

    const/4 v15, -0x2

    invoke-direct {v1, v14, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v11, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 73
    iget-object v1, v8, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    invoke-virtual {v1, v0}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    invoke-virtual {v0}, Landroid/widget/ScrollView;->requestApplyInsets()V

    invoke-virtual {v11}, Landroid/widget/LinearLayout;->requestFocus()Z

    .line 75
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v0, v8, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v6, 0x10

    .line 76
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v5, 0x6

    invoke-direct {v8, v5}, Lcom/jato/adb/JatoAdbScreen;->dp(I)I

    move-result v0

    invoke-direct {v8, v5}, Lcom/jato/adb/JatoAdbScreen;->dp(I)I

    move-result v1

    const/16 v4, 0xe

    invoke-direct {v8, v4}, Lcom/jato/adb/JatoAdbScreen;->dp(I)I

    move-result v2

    invoke-direct {v8, v5}, Lcom/jato/adb/JatoAdbScreen;->dp(I)I

    move-result v3

    invoke-virtual {v7, v0, v1, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v0, -0xedeae6

    const v3, -0xd6d0c9

    .line 77
    invoke-direct {v8, v0, v3, v4}, Lcom/jato/adb/JatoAdbScreen;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 78
    new-instance v1, Landroid/widget/ImageView;

    iget-object v0, v8, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    invoke-direct {v1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 79
    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const-string v0, "Jato Mod"

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    const v2, -0x15d5c1

    const/16 v12, 0xa

    .line 80
    invoke-direct {v8, v2, v2, v12}, Lcom/jato/adb/JatoAdbScreen;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v1, v10}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    const/4 v14, 0x4

    const/4 v15, 0x0

    .line 81
    :try_start_e6
    iget-object v0, v8, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v2, "jato_adb/jatomod-logo.png"

    invoke-virtual {v0, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2
    :try_end_f2
    .catchall {:try_start_e6 .. :try_end_f2} :catchall_114

    .line 82
    :try_start_f2
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    iput v14, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 83
    invoke-static {v2, v15, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
    :try_end_100
    .catchall {:try_start_f2 .. :try_end_100} :catchall_106

    if-eqz v2, :cond_127

    .line 84
    :try_start_102
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_105
    .catchall {:try_start_102 .. :try_end_105} :catchall_114

    goto :goto_127

    :catchall_106
    move-exception v0

    move-object/from16 v17, v0

    if-eqz v2, :cond_10e

    :try_start_10b
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    :cond_10e
    throw v17
    :try_end_10f
    .catchall {:try_start_10b .. :try_end_10f} :catchall_10f

    :catchall_10f
    move-exception v0

    move-object v2, v0

    move-object/from16 v0, v17

    goto :goto_117

    :catchall_114
    move-exception v0

    move-object v2, v0

    move-object v0, v15

    :goto_117
    if-eqz v0, :cond_11f

    if-eq v0, v2, :cond_120

    :try_start_11b
    invoke-virtual {v0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_120

    :cond_11f
    move-object v0, v2

    :cond_120
    :goto_120
    throw v0
    :try_end_121
    .catch Ljava/lang/Exception; {:try_start_11b .. :try_end_121} :catch_121

    :catch_121
    const v0, 0x108002f

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 85
    :cond_127
    :goto_127
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x28

    invoke-direct {v8, v2}, Lcom/jato/adb/JatoAdbScreen;->dp(I)I

    move-result v2

    const/16 v3, 0x28

    invoke-direct {v8, v3}, Lcom/jato/adb/JatoAdbScreen;->dp(I)I

    move-result v3

    invoke-direct {v0, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 86
    invoke-direct/range {p0 .. p0}, Lcom/jato/adb/JatoAdbScreen;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-direct {v8, v12}, Lcom/jato/adb/JatoAdbScreen;->dp(I)I

    move-result v1

    invoke-virtual {v0, v1, v9, v9, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/16 v18, 0x1

    const/16 v19, 0x0

    const/16 v20, 0xe

    const v21, -0xb0908

    .line 87
    const-string v3, "JATO MOD"

    move-object/from16 v1, p0

    const v16, -0x15d5c1

    move-object v2, v0

    const v14, -0xd6d0c9

    move v15, v4

    move/from16 v4, v20

    move v12, v5

    move/from16 v5, v21

    move/from16 v6, v18

    move-object v14, v7

    move/from16 v7, v19

    invoke-direct/range {v1 .. v7}, Lcom/jato/adb/JatoAdbScreen;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZI)Landroid/widget/TextView;

    const/4 v6, 0x1

    const/4 v7, 0x3

    const/16 v4, 0x9

    const v5, -0x72695d

    .line 88
    const-string v3, "CONEX\u00c3O SEM FIO"

    invoke-direct/range {v1 .. v7}, Lcom/jato/adb/JatoAdbScreen;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZI)Landroid/widget/TextView;

    move-result-object v1

    const v2, 0x3df5c28f    # 0.12f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 89
    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v11, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v7, 0x18

    const/16 v4, 0x1d

    const v5, -0xb0908

    .line 91
    const-string v3, "Seu celular conectado."

    move-object/from16 v1, p0

    move-object v2, v11

    invoke-direct/range {v1 .. v7}, Lcom/jato/adb/JatoAdbScreen;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZI)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x11

    .line 92
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const v1, -0x42f0a3d7    # -0.035f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/4 v6, 0x0

    const/16 v7, 0x8

    const/16 v4, 0xe

    const v5, -0x72695d

    .line 93
    const-string v3, "Digite o c\u00f3digo. O resto \u00e9 autom\u00e1tico."

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/jato/adb/JatoAdbScreen;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZI)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x11

    .line 94
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 95
    invoke-direct {v8, v11, v13}, Lcom/jato/adb/JatoAdbScreen;->card(Landroid/widget/LinearLayout;I)Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/16 v4, 0xa

    const v5, -0x15d5c1

    .line 96
    const-string v3, "PAREAMENTO ANDROID"

    move-object/from16 v1, p0

    move-object v2, v0

    invoke-direct/range {v1 .. v7}, Lcom/jato/adb/JatoAdbScreen;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZI)Landroid/widget/TextView;

    move-result-object v1

    const v2, 0x3df5c28f    # 0.12f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/16 v7, 0x9

    const/16 v4, 0x14

    const v5, -0xb0908

    .line 97
    const-string v3, "C\u00f3digo de 6 d\u00edgitos"

    move-object/from16 v1, p0

    move-object v2, v0

    invoke-direct/range {v1 .. v7}, Lcom/jato/adb/JatoAdbScreen;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZI)Landroid/widget/TextView;

    const/4 v6, 0x0

    const/4 v7, 0x6

    const/16 v4, 0xd

    const v5, -0x72695d

    .line 98
    const-string v3, "Use o c\u00f3digo exibido em Depura\u00e7\u00e3o sem fio."

    invoke-direct/range {v1 .. v7}, Lcom/jato/adb/JatoAdbScreen;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZI)Landroid/widget/TextView;

    .line 99
    new-instance v1, Landroid/widget/EditText;

    iget-object v2, v8, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v1, v8, Lcom/jato/adb/JatoAdbScreen;->code:Landroid/widget/EditText;

    .line 100
    invoke-virtual {v1, v10}, Landroid/widget/EditText;->setSingleLine(Z)V

    iget-object v1, v8, Lcom/jato/adb/JatoAdbScreen;->code:Landroid/widget/EditText;

    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setGravity(I)V

    iget-object v1, v8, Lcom/jato/adb/JatoAdbScreen;->code:Landroid/widget/EditText;

    const/high16 v2, 0x41f00000    # 30.0f

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTextSize(F)V

    .line 101
    iget-object v1, v8, Lcom/jato/adb/JatoAdbScreen;->code:Landroid/widget/EditText;

    const-string v2, "sans-serif-medium"

    invoke-static {v2, v9}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 102
    iget-object v1, v8, Lcom/jato/adb/JatoAdbScreen;->code:Landroid/widget/EditText;

    const v2, 0x3e6147ae    # 0.22f

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setLetterSpacing(F)V

    iget-object v1, v8, Lcom/jato/adb/JatoAdbScreen;->code:Landroid/widget/EditText;

    const-string v2, "000000"

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 103
    iget-object v1, v8, Lcom/jato/adb/JatoAdbScreen;->code:Landroid/widget/EditText;

    const v2, -0xb0908

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTextColor(I)V

    iget-object v1, v8, Lcom/jato/adb/JatoAdbScreen;->code:Landroid/widget/EditText;

    const v2, -0xb4aca0

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 104
    iget-object v1, v8, Lcom/jato/adb/JatoAdbScreen;->code:Landroid/widget/EditText;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setInputType(I)V

    .line 105
    iget-object v1, v8, Lcom/jato/adb/JatoAdbScreen;->code:Landroid/widget/EditText;

    const-string v2, "0123456789"

    invoke-static {v2}, Landroid/text/method/DigitsKeyListener;->getInstance(Ljava/lang/String;)Landroid/text/method/DigitsKeyListener;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setKeyListener(Landroid/text/method/KeyListener;)V

    .line 106
    iget-object v1, v8, Lcom/jato/adb/JatoAdbScreen;->code:Landroid/widget/EditText;

    new-array v2, v10, [Landroid/text/InputFilter;

    new-instance v3, Landroid/text/InputFilter$LengthFilter;

    invoke-direct {v3, v12}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    aput-object v3, v2, v9

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 107
    iget-object v1, v8, Lcom/jato/adb/JatoAdbScreen;->code:Landroid/widget/EditText;

    const-string v2, "C\u00f3digo de pareamento de seis d\u00edgitos"

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 108
    iget-object v1, v8, Lcom/jato/adb/JatoAdbScreen;->code:Landroid/widget/EditText;

    invoke-virtual {v1, v9}, Landroid/widget/EditText;->setSaveEnabled(Z)V

    iget-object v1, v8, Lcom/jato/adb/JatoAdbScreen;->code:Landroid/widget/EditText;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setImportantForAutofill(I)V

    .line 109
    iget-object v1, v8, Lcom/jato/adb/JatoAdbScreen;->code:Landroid/widget/EditText;

    const v2, 0x1000006

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 110
    iget-object v1, v8, Lcom/jato/adb/JatoAdbScreen;->code:Landroid/widget/EditText;

    const/16 v2, 0xc

    invoke-direct {v8, v2}, Lcom/jato/adb/JatoAdbScreen;->dp(I)I

    move-result v2

    invoke-direct {v8, v15}, Lcom/jato/adb/JatoAdbScreen;->dp(I)I

    move-result v3

    const/16 v4, 0xc

    invoke-direct {v8, v4}, Lcom/jato/adb/JatoAdbScreen;->dp(I)I

    move-result v4

    invoke-direct {v8, v15}, Lcom/jato/adb/JatoAdbScreen;->dp(I)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 111
    iget-object v1, v8, Lcom/jato/adb/JatoAdbScreen;->code:Landroid/widget/EditText;

    const v2, -0xf2efec

    const/16 v3, 0xd

    const v4, -0xd6d0c9

    invoke-direct {v8, v2, v4, v3}, Lcom/jato/adb/JatoAdbScreen;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v1, v8, Lcom/jato/adb/JatoAdbScreen;->code:Landroid/widget/EditText;

    const/16 v2, 0x46

    invoke-direct {v8, v2}, Lcom/jato/adb/JatoAdbScreen;->dp(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setMinimumHeight(I)V

    .line 112
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x12

    invoke-direct {v8, v2}, Lcom/jato/adb/JatoAdbScreen;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 113
    iget-object v2, v8, Lcom/jato/adb/JatoAdbScreen;->code:Landroid/widget/EditText;

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 114
    iget-object v1, v8, Lcom/jato/adb/JatoAdbScreen;->code:Landroid/widget/EditText;

    new-instance v2, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda3;

    invoke-direct {v2, v8}, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda3;-><init>(Lcom/jato/adb/JatoAdbScreen;)V

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 115
    new-instance v5, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda4;

    invoke-direct {v5, v8}, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda4;-><init>(Lcom/jato/adb/JatoAdbScreen;)V

    const/16 v6, 0xe

    const/4 v4, 0x1

    const-string v3, "CONECTAR"

    move-object/from16 v1, p0

    move-object v2, v0

    invoke-direct/range {v1 .. v6}, Lcom/jato/adb/JatoAdbScreen;->button(Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;I)Landroid/widget/Button;

    move-result-object v1

    iput-object v1, v8, Lcom/jato/adb/JatoAdbScreen;->connect:Landroid/widget/Button;

    .line 116
    iget-object v1, v8, Lcom/jato/adb/JatoAdbScreen;->code:Landroid/widget/EditText;

    new-instance v2, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda5;

    invoke-direct {v2, v8}, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda5;-><init>(Lcom/jato/adb/JatoAdbScreen;)V

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 119
    new-instance v5, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda6;

    invoke-direct {v5, v8}, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda6;-><init>(Lcom/jato/adb/JatoAdbScreen;)V

    const/16 v6, 0xa

    const/4 v4, 0x0

    const-string v3, "Abrir pareamento no Android"

    move-object/from16 v1, p0

    move-object v2, v0

    invoke-direct/range {v1 .. v6}, Lcom/jato/adb/JatoAdbScreen;->button(Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;I)Landroid/widget/Button;

    move-result-object v0

    iput-object v0, v8, Lcom/jato/adb/JatoAdbScreen;->settings:Landroid/widget/Button;

    .line 121
    invoke-direct {v8, v11, v15}, Lcom/jato/adb/JatoAdbScreen;->card(Landroid/widget/LinearLayout;I)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 122
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, v8, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 123
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, v8, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, v8, Lcom/jato/adb/JatoAdbScreen;->statusDot:Landroid/widget/TextView;

    const-string v3, "\u25cf"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, v8, Lcom/jato/adb/JatoAdbScreen;->statusDot:Landroid/widget/TextView;

    const/high16 v3, 0x41600000    # 14.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 124
    iget-object v2, v8, Lcom/jato/adb/JatoAdbScreen;->statusDot:Landroid/widget/TextView;

    const/16 v3, 0xa

    invoke-direct {v8, v3}, Lcom/jato/adb/JatoAdbScreen;->dp(I)I

    move-result v3

    invoke-virtual {v2, v9, v9, v3, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v2, v8, Lcom/jato/adb/JatoAdbScreen;->statusDot:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 125
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, v8, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, v8, Lcom/jato/adb/JatoAdbScreen;->state:Landroid/widget/TextView;

    const/high16 v3, 0x41800000    # 16.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v2, v8, Lcom/jato/adb/JatoAdbScreen;->state:Landroid/widget/TextView;

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 126
    iget-object v2, v8, Lcom/jato/adb/JatoAdbScreen;->state:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x2

    invoke-direct {v3, v9, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v6, 0x0

    const/4 v7, 0x7

    const/16 v4, 0xd

    const v5, -0x72695d

    .line 127
    const-string v3, ""

    move-object/from16 v1, p0

    move-object v2, v0

    invoke-direct/range {v1 .. v7}, Lcom/jato/adb/JatoAdbScreen;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZI)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v8, Lcom/jato/adb/JatoAdbScreen;->description:Landroid/widget/TextView;

    .line 128
    new-instance v1, Landroid/widget/ProgressBar;

    iget-object v2, v8, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    const v3, 0x1010078

    const/4 v4, 0x0

    invoke-direct {v1, v2, v4, v3}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v1, v8, Lcom/jato/adb/JatoAdbScreen;->progress:Landroid/widget/ProgressBar;

    .line 129
    invoke-virtual {v1, v10}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    iget-object v1, v8, Lcom/jato/adb/JatoAdbScreen;->progress:Landroid/widget/ProgressBar;

    invoke-static/range {v16 .. v16}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ProgressBar;->setIndeterminateTintList(Landroid/content/res/ColorStateList;)V

    .line 130
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x4

    invoke-direct {v8, v2}, Lcom/jato/adb/JatoAdbScreen;->dp(I)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0xc

    invoke-direct {v8, v2}, Lcom/jato/adb/JatoAdbScreen;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 131
    iget-object v2, v8, Lcom/jato/adb/JatoAdbScreen;->progress:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v7, 0x8

    const/16 v4, 0xc

    .line 132
    const-string v3, ""

    move-object/from16 v1, p0

    move-object v2, v0

    invoke-direct/range {v1 .. v7}, Lcom/jato/adb/JatoAdbScreen;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZI)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v8, Lcom/jato/adb/JatoAdbScreen;->proof:Landroid/widget/TextView;

    .line 133
    new-instance v5, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda7;

    invoke-direct {v5, v8}, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda7;-><init>(Lcom/jato/adb/JatoAdbScreen;)V

    const/16 v6, 0xa

    const/4 v4, 0x0

    const-string v3, "Reconectar"

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/jato/adb/JatoAdbScreen;->button(Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;I)Landroid/widget/Button;

    move-result-object v1

    iput-object v1, v8, Lcom/jato/adb/JatoAdbScreen;->reconnect:Landroid/widget/Button;

    .line 134
    new-instance v5, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda8;

    invoke-direct {v5, v8}, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda8;-><init>(Lcom/jato/adb/JatoAdbScreen;)V

    const/16 v6, 0x8

    const-string v3, "Cancelar"

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/jato/adb/JatoAdbScreen;->button(Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;I)Landroid/widget/Button;

    move-result-object v0

    iput-object v0, v8, Lcom/jato/adb/JatoAdbScreen;->cancel:Landroid/widget/Button;

    .line 137
    new-instance v5, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda9;

    invoke-direct {v5, v8}, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda9;-><init>(Lcom/jato/adb/JatoAdbScreen;)V

    const/16 v6, 0x10

    const-string v3, "Como obter o c\u00f3digo?"

    move-object v2, v11

    invoke-direct/range {v1 .. v6}, Lcom/jato/adb/JatoAdbScreen;->button(Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;I)Landroid/widget/Button;

    move-result-object v0

    const v1, -0x72695d

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 138
    invoke-direct/range {p0 .. p0}, Lcom/jato/adb/JatoAdbScreen;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 139
    new-instance v5, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda10;

    invoke-direct {v5, v8, v0}, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda10;-><init>(Lcom/jato/adb/JatoAdbScreen;Landroid/widget/LinearLayout;)V

    const/16 v6, 0x8

    const-string v3, "Ver registro da conex\u00e3o"

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/jato/adb/JatoAdbScreen;->button(Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;I)Landroid/widget/Button;

    move-result-object v1

    const v2, -0x72695d

    .line 142
    invoke-virtual {v1, v2}, Landroid/widget/Button;->setTextColor(I)V

    const/4 v6, 0x0

    const/16 v4, 0xb

    const v5, -0x72695d

    .line 143
    const-string v3, ""

    move-object/from16 v1, p0

    move-object v2, v0

    invoke-direct/range {v1 .. v7}, Lcom/jato/adb/JatoAdbScreen;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZI)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v8, Lcom/jato/adb/JatoAdbScreen;->logs:Landroid/widget/TextView;

    .line 144
    sget-object v2, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v1, v8, Lcom/jato/adb/JatoAdbScreen;->logs:Landroid/widget/TextView;

    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 145
    new-instance v5, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda11;

    invoke-direct {v5, v8}, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda11;-><init>(Lcom/jato/adb/JatoAdbScreen;)V

    const/16 v6, 0x8

    const/4 v4, 0x0

    const-string v3, "Copiar registro"

    move-object/from16 v1, p0

    move-object v2, v0

    invoke-direct/range {v1 .. v6}, Lcom/jato/adb/JatoAdbScreen;->button(Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;I)Landroid/widget/Button;

    .line 150
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v6, 0x1

    const/16 v7, 0x16

    const/16 v4, 0x9

    const v5, -0x72695d

    .line 151
    const-string v3, "JATO MOD  \u00b7  ANDROID 11+  \u00b7  SEM ROOT"

    move-object/from16 v1, p0

    move-object v2, v11

    invoke-direct/range {v1 .. v7}, Lcom/jato/adb/JatoAdbScreen;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZI)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x11

    .line 152
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const v1, 0x3d4ccccd    # 0.05f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 153
    iget-object v0, v8, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0, v8}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 154
    iget-object v0, v8, Lcom/jato/adb/JatoAdbScreen;->session:Lcom/jato/adb/AdbSession;

    invoke-virtual {v0, v8}, Lcom/jato/adb/AdbSession;->addListener(Lcom/jato/adb/AdbSession$Listener;)V

    .line 155
    iget-object v0, v8, Lcom/jato/adb/JatoAdbScreen;->session:Lcom/jato/adb/AdbSession;

    invoke-virtual {v0}, Lcom/jato/adb/AdbSession;->state()Lcom/jato/adb/AdbSession$State;

    move-result-object v0

    sget-object v1, Lcom/jato/adb/AdbSession$State;->IDLE:Lcom/jato/adb/AdbSession$State;

    if-ne v0, v1, :cond_455

    iget-object v0, v8, Lcom/jato/adb/JatoAdbScreen;->session:Lcom/jato/adb/AdbSession;

    invoke-virtual {v0}, Lcom/jato/adb/AdbSession;->search()V

    :cond_455
    return-void
.end method

.method private button(Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;I)Landroid/widget/Button;
    .registers 10

    .line 241
    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 p2, 0x0

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setAllCaps(Z)V

    const p2, -0xb0908

    .line 242
    invoke-virtual {v0, p2}, Landroid/widget/Button;->setTextColor(I)V

    const/high16 p2, 0x41500000    # 13.0f

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setTextSize(F)V

    sget-object p2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v1, 0x1

    invoke-virtual {v0, p2, v1}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;I)V

    const/16 p2, 0xa

    .line 243
    invoke-direct {p0, p2}, Lcom/jato/adb/JatoAdbScreen;->dp(I)I

    move-result v1

    const/16 v2, 0xe

    invoke-direct {p0, v2}, Lcom/jato/adb/JatoAdbScreen;->dp(I)I

    move-result v3

    invoke-direct {p0, p2}, Lcom/jato/adb/JatoAdbScreen;->dp(I)I

    move-result p2

    invoke-direct {p0, v2}, Lcom/jato/adb/JatoAdbScreen;->dp(I)I

    move-result v2

    invoke-virtual {v0, v1, v3, p2, v2}, Landroid/widget/Button;->setPadding(IIII)V

    const/16 p2, 0x32

    invoke-direct {p0, p2}, Lcom/jato/adb/JatoAdbScreen;->dp(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setMinimumHeight(I)V

    invoke-direct {p0, p2}, Lcom/jato/adb/JatoAdbScreen;->dp(I)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setMinHeight(I)V

    const/16 p2, 0xd

    if-eqz p3, :cond_5c

    .line 244
    new-instance p3, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v2, -0x26e0ca

    const v3, -0xfccb8

    .line 245
    filled-new-array {v2, v3}, [I

    move-result-object v2

    invoke-direct {p3, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    goto :goto_66

    :cond_5c
    const p3, -0xe8e5e1

    const v1, -0xd6d0c9

    invoke-direct {p0, p3, v1, p2}, Lcom/jato/adb/JatoAdbScreen;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p3

    .line 246
    :goto_66
    invoke-direct {p0, p2}, Lcom/jato/adb/JatoAdbScreen;->dp(I)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p3, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 247
    new-instance p2, Landroid/graphics/drawable/RippleDrawable;

    const v1, 0x30ffffff

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {p2, v1, p3, v2}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 248
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    const/4 v1, -0x2

    invoke-direct {p2, p3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {p0, p5}, Lcom/jato/adb/JatoAdbScreen;->dp(I)I

    move-result p0

    iput p0, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 249
    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p0, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda0;

    invoke-direct {p0, p4}, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private card(Landroid/widget/LinearLayout;I)Landroid/widget/LinearLayout;
    .registers 8

    .line 230
    invoke-direct {p0}, Lcom/jato/adb/JatoAdbScreen;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x12

    invoke-direct {p0, v1}, Lcom/jato/adb/JatoAdbScreen;->dp(I)I

    move-result v2

    invoke-direct {p0, v1}, Lcom/jato/adb/JatoAdbScreen;->dp(I)I

    move-result v3

    invoke-direct {p0, v1}, Lcom/jato/adb/JatoAdbScreen;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/jato/adb/JatoAdbScreen;->dp(I)I

    move-result v1

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v1, -0xd6d0c9

    const/16 v2, 0x14

    const v3, -0xedeae6

    invoke-direct {p0, v3, v1, v2}, Lcom/jato/adb/JatoAdbScreen;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 231
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {p0, p2}, Lcom/jato/adb/JatoAdbScreen;->dp(I)I

    move-result p0

    iput p0, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 232
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private column()Landroid/widget/LinearLayout;
    .registers 2

    .line 224
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object p0, p0, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-object v0
.end method

.method private dialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 7

    .line 194
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    const v2, 0x1030226

    invoke-direct {v0, v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    .line 195
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    if-nez p3, :cond_17

    const-string p2, "Entendi"

    goto :goto_19

    :cond_17
    const-string p2, "Abrir configura\u00e7\u00f5es"

    .line 196
    :goto_19
    new-instance v0, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda12;

    invoke-direct {v0, p3}, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda12;-><init>(Ljava/lang/Runnable;)V

    .line 195
    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 196
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 197
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    .line 198
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    if-eqz p2, :cond_42

    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    const p3, -0xd6d0c9

    const/16 v0, 0x12

    const v1, -0xedeae6

    invoke-direct {p0, v1, p3, v0}, Lcom/jato/adb/JatoAdbScreen;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_42
    const/4 p0, -0x1

    .line 199
    invoke-virtual {p1, p0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p0

    const p1, -0x15d5c1

    invoke-virtual {p0, p1}, Landroid/widget/Button;->setTextColor(I)V

    return-void
.end method

.method private dp(I)I
    .registers 2

    int-to-float p1, p1

    .line 223
    iget-object p0, p0, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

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

.method private help()V
    .registers 4

    .line 187
    const-string v0, "1. Conecte o celular ao Wi-Fi e toque em Abrir pareamento no Android.\n\n2. Ative Depura\u00e7\u00e3o sem fio e toque em Parear dispositivo com c\u00f3digo.\n\n3. Mantenha essa janela aberta, puxe as notifica\u00e7\u00f5es e toque em DIGITAR C\u00d3DIGO na notifica\u00e7\u00e3o JATO MOD.\n\n4. Envie os 6 d\u00edgitos. O app encontra a conex\u00e3o e verifica a resposta automaticamente.\n\nVoc\u00ea tamb\u00e9m pode digitar aqui usando a tela dividida."

    const/4 v1, 0x0

    const-string v2, "Conectar em poucos passos"

    invoke-direct {p0, v2, v0, v1}, Lcom/jato/adb/JatoAdbScreen;->dialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$0(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 6

    .line 67
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v0

    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual {p1, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    .line 68
    iget v1, v0, Landroid/graphics/Insets;->left:I

    iget v2, v0, Landroid/graphics/Insets;->top:I

    iget v3, v0, Landroid/graphics/Insets;->right:I

    iget v0, v0, Landroid/graphics/Insets;->bottom:I

    invoke-virtual {p0, v1, v2, v3, v0}, Landroid/view/View;->setPadding(IIII)V

    return-object p1
.end method

.method static synthetic lambda$11(Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .registers 3

    if-eqz p0, :cond_5

    .line 196
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_5
    return-void
.end method

.method static synthetic lambda$12(Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 2

    .line 249
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private launchSettings()V
    .registers 4

    const/4 v0, 0x0

    .line 177
    iput-boolean v0, p0, Lcom/jato/adb/JatoAdbScreen;->pendingSettings:Z

    invoke-direct {p0}, Lcom/jato/adb/JatoAdbScreen;->startService()V

    iget-object v0, p0, Lcom/jato/adb/JatoAdbScreen;->session:Lcom/jato/adb/AdbSession;

    invoke-virtual {v0}, Lcom/jato/adb/AdbSession;->search()V

    .line 178
    iget-object v0, p0, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/jato/adb/PairingService;->notificationsAllowed(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_20

    .line 179
    new-instance v0, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda1;-><init>(Lcom/jato/adb/JatoAdbScreen;)V

    const-string v1, "Digite em tela dividida"

    const-string v2, "As notifica\u00e7\u00f5es est\u00e3o desativadas. Mantenha este app e as Configura\u00e7\u00f5es em tela dividida para digitar o c\u00f3digo sem fechar a janela do Android."

    invoke-direct {p0, v1, v2, v0}, Lcom/jato/adb/JatoAdbScreen;->dialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    goto :goto_23

    .line 180
    :cond_20
    invoke-direct {p0}, Lcom/jato/adb/JatoAdbScreen;->openSettings()V

    :goto_23
    return-void
.end method

.method public static onRequestPermissionsResult(Landroid/app/Activity;I)V
    .registers 3

    const/16 v0, 0x17d6

    if-eq p1, v0, :cond_5

    return-void

    :cond_5
    const p1, 0x1020002

    .line 50
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;

    if-eqz p0, :cond_2d

    .line 51
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p1

    if-nez p1, :cond_17

    goto :goto_2d

    :cond_17
    const/4 p1, 0x0

    .line 52
    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p0

    .line 53
    instance-of p1, p0, Lcom/jato/adb/JatoAdbScreen;

    if-eqz p1, :cond_2d

    .line 54
    check-cast p0, Lcom/jato/adb/JatoAdbScreen;

    .line 55
    iget-boolean p1, p0, Lcom/jato/adb/JatoAdbScreen;->pendingSettings:Z

    if-eqz p1, :cond_2d

    invoke-direct {p0}, Lcom/jato/adb/JatoAdbScreen;->launchSettings()V

    :cond_2d
    :goto_2d
    return-void
.end method

.method public static open(Landroid/app/Activity;)V
    .registers 3

    if-eqz p0, :cond_46

    .line 41
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_3e

    .line 42
    invoke-static {p0}, Lcom/jato/adb/JatoAdb;->isConnected(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-static {p0}, Lcom/jato/adb/JatoAdb;->openMenu(Landroid/app/Activity;)V

    return-void

    :cond_16
    const v0, 0x1020002

    .line 43
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_35

    .line 44
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-lez v1, :cond_35

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lcom/jato/adb/JatoAdbScreen;

    if-eqz v0, :cond_35

    return-void

    .line 45
    :cond_35
    new-instance v0, Lcom/jato/adb/JatoAdbScreen;

    invoke-direct {v0, p0}, Lcom/jato/adb/JatoAdbScreen;-><init>(Landroid/app/Activity;)V

    invoke-direct {v0}, Lcom/jato/adb/JatoAdbScreen;->build()V

    return-void

    .line 41
    :cond_3e
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Chame open no onCreate"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 40
    :cond_46
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Activity ausente"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private openSettings()V
    .registers 4

    .line 183
    :try_start_0
    iget-object v0, p0, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.APPLICATION_DEVELOPMENT_SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_c
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_c} :catch_d

    goto :goto_19

    .line 184
    :catch_d
    iget-object p0, p0, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    const-string v0, "Abra Configura\u00e7\u00f5es > Op\u00e7\u00f5es do desenvolvedor."

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_19
    return-void
.end method

.method private prepareSettings()V
    .registers 3

    .line 168
    iget-object v0, p0, Lcom/jato/adb/JatoAdbScreen;->session:Lcom/jato/adb/AdbSession;

    invoke-virtual {v0}, Lcom/jato/adb/AdbSession;->busy()Z

    move-result v0

    if-nez v0, :cond_33

    iget-object v0, p0, Lcom/jato/adb/JatoAdbScreen;->session:Lcom/jato/adb/AdbSession;

    invoke-virtual {v0}, Lcom/jato/adb/AdbSession;->connected()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_33

    .line 169
    :cond_11
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_30

    iget-object v0, p0, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    const-string v1, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_30

    const/4 v0, 0x1

    .line 171
    iput-boolean v0, p0, Lcom/jato/adb/JatoAdbScreen;->pendingSettings:Z

    .line 172
    iget-object p0, p0, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x17d6

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    return-void

    .line 174
    :cond_30
    invoke-direct {p0}, Lcom/jato/adb/JatoAdbScreen;->launchSettings()V

    :cond_33
    :goto_33
    return-void
.end method

.method private shape(III)Landroid/graphics/drawable/GradientDrawable;
    .registers 5

    .line 226
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 227
    invoke-direct {p0, p3}, Lcom/jato/adb/JatoAdbScreen;->dp(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/jato/adb/JatoAdbScreen;->dp(I)I

    move-result p0

    invoke-virtual {v0, p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    return-object v0
.end method

.method private startService()V
    .registers 1

    .line 166
    iget-object p0, p0, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    invoke-static {p0}, Lcom/jato/adb/PairingService;->start(Landroid/content/Context;)Z

    return-void
.end method

.method private submit()V
    .registers 5

    .line 158
    iget-object v0, p0, Lcom/jato/adb/JatoAdbScreen;->session:Lcom/jato/adb/AdbSession;

    invoke-virtual {v0}, Lcom/jato/adb/AdbSession;->acceptsCode()Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 159
    :cond_9
    iget-object v0, p0, Lcom/jato/adb/JatoAdbScreen;->code:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 160
    invoke-static {v0}, Lcom/jato/adb/AdbSession;->normalizeCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_21

    iget-object p0, p0, Lcom/jato/adb/JatoAdbScreen;->code:Landroid/widget/EditText;

    const-string v0, "Digite os 6 d\u00edgitos do Android"

    invoke-virtual {p0, v0}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    return-void

    .line 161
    :cond_21
    iget-object v1, p0, Lcom/jato/adb/JatoAdbScreen;->code:Landroid/widget/EditText;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/jato/adb/JatoAdbScreen;->code:Landroid/widget/EditText;

    const-string v2, ""

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/jato/adb/JatoAdbScreen;->code:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->clearFocus()V

    .line 162
    iget-object v1, p0, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    const-string v2, "input_method"

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v1, :cond_49

    .line 163
    iget-object v2, p0, Lcom/jato/adb/JatoAdbScreen;->code:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 164
    :cond_49
    invoke-direct {p0}, Lcom/jato/adb/JatoAdbScreen;->startService()V

    iget-object p0, p0, Lcom/jato/adb/JatoAdbScreen;->session:Lcom/jato/adb/AdbSession;

    invoke-virtual {p0, v0}, Lcom/jato/adb/AdbSession;->submit(Ljava/lang/String;)V

    return-void
.end method

.method private text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZI)Landroid/widget/TextView;
    .registers 9

    .line 235
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float p2, p3

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p2, 0x2

    .line 236
    invoke-direct {p0, p2}, Lcom/jato/adb/JatoAdbScreen;->dp(I)I

    move-result p2

    int-to-float p2, p2

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-virtual {v0, p2, p3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    if-eqz p5, :cond_28

    const-string p2, "sans-serif"

    const/4 p3, 0x1

    invoke-static {p2, p3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 237
    :cond_28
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    const/4 p4, -0x2

    invoke-direct {p2, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {p0, p6}, Lcom/jato/adb/JatoAdbScreen;->dp(I)I

    move-result p0

    iput p0, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 238
    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method


# virtual methods
.method public changed(Lcom/jato/adb/AdbSession;)V
    .registers 7

    .line 202
    invoke-virtual {p1}, Lcom/jato/adb/AdbSession;->connected()Z

    move-result v0

    if-eqz v0, :cond_a

    const v0, -0xc52e7a

    goto :goto_25

    :cond_a
    invoke-virtual {p1}, Lcom/jato/adb/AdbSession;->state()Lcom/jato/adb/AdbSession$State;

    move-result-object v0

    sget-object v1, Lcom/jato/adb/AdbSession$State;->ERROR:Lcom/jato/adb/AdbSession$State;

    if-ne v0, v1, :cond_16

    const v0, -0x15d5c1

    goto :goto_25

    .line 203
    :cond_16
    invoke-virtual {p1}, Lcom/jato/adb/AdbSession;->state()Lcom/jato/adb/AdbSession$State;

    move-result-object v0

    sget-object v1, Lcom/jato/adb/AdbSession$State;->IDLE:Lcom/jato/adb/AdbSession$State;

    if-ne v0, v1, :cond_22

    const v0, -0x72695d

    goto :goto_25

    :cond_22
    const v0, -0x153c92

    .line 204
    :goto_25
    iget-object v1, p0, Lcom/jato/adb/JatoAdbScreen;->state:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/jato/adb/AdbSession;->title()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/jato/adb/JatoAdbScreen;->state:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v1, p0, Lcom/jato/adb/JatoAdbScreen;->statusDot:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 205
    iget-object v0, p0, Lcom/jato/adb/JatoAdbScreen;->description:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/jato/adb/AdbSession;->detail()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/jato/adb/JatoAdbScreen;->proof:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/jato/adb/AdbSession;->proof()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 206
    iget-object v0, p0, Lcom/jato/adb/JatoAdbScreen;->proof:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/jato/adb/AdbSession;->connected()Z

    move-result v1

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-eqz v1, :cond_57

    move v1, v3

    goto :goto_58

    :cond_57
    move v1, v2

    :goto_58
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 207
    iget-object v0, p0, Lcom/jato/adb/JatoAdbScreen;->progress:Landroid/widget/ProgressBar;

    invoke-virtual {p1}, Lcom/jato/adb/AdbSession;->busy()Z

    move-result v1

    if-nez v1, :cond_6e

    invoke-virtual {p1}, Lcom/jato/adb/AdbSession;->state()Lcom/jato/adb/AdbSession$State;

    move-result-object v1

    sget-object v4, Lcom/jato/adb/AdbSession$State;->SEARCHING:Lcom/jato/adb/AdbSession$State;

    if-ne v1, v4, :cond_6c

    goto :goto_6e

    :cond_6c
    move v1, v2

    goto :goto_6f

    :cond_6e
    :goto_6e
    move v1, v3

    :goto_6f
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 208
    iget-object v0, p0, Lcom/jato/adb/JatoAdbScreen;->code:Landroid/widget/EditText;

    invoke-virtual {p1}, Lcom/jato/adb/AdbSession;->acceptsCode()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setEnabled(Z)V

    iget-object v0, p0, Lcom/jato/adb/JatoAdbScreen;->connect:Landroid/widget/Button;

    invoke-virtual {p1}, Lcom/jato/adb/AdbSession;->acceptsCode()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 209
    iget-object v0, p0, Lcom/jato/adb/JatoAdbScreen;->connect:Landroid/widget/Button;

    invoke-virtual {p1}, Lcom/jato/adb/AdbSession;->acceptsCode()Z

    move-result v1

    if-eqz v1, :cond_8f

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_92

    :cond_8f
    const v1, 0x3f0ccccd    # 0.55f

    :goto_92
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setAlpha(F)V

    .line 210
    iget-object v0, p0, Lcom/jato/adb/JatoAdbScreen;->connect:Landroid/widget/Button;

    invoke-virtual {p1}, Lcom/jato/adb/AdbSession;->connected()Z

    move-result v1

    if-eqz v1, :cond_a0

    const-string v1, "CONECTADO"

    goto :goto_ab

    :cond_a0
    invoke-virtual {p1}, Lcom/jato/adb/AdbSession;->busy()Z

    move-result v1

    if-eqz v1, :cond_a9

    const-string v1, "CONECTANDO\u2026"

    goto :goto_ab

    :cond_a9
    const-string v1, "CONECTAR"

    :goto_ab
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 211
    iget-object v0, p0, Lcom/jato/adb/JatoAdbScreen;->settings:Landroid/widget/Button;

    invoke-virtual {p1}, Lcom/jato/adb/AdbSession;->busy()Z

    move-result v1

    const/4 v4, 0x1

    if-nez v1, :cond_bf

    invoke-virtual {p1}, Lcom/jato/adb/AdbSession;->connected()Z

    move-result v1

    if-nez v1, :cond_bf

    move v1, v4

    goto :goto_c0

    :cond_bf
    move v1, v3

    :goto_c0
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 212
    iget-object v0, p0, Lcom/jato/adb/JatoAdbScreen;->reconnect:Landroid/widget/Button;

    invoke-virtual {p1}, Lcom/jato/adb/AdbSession;->pairedBefore()Z

    move-result v1

    if-eqz v1, :cond_d9

    invoke-virtual {p1}, Lcom/jato/adb/AdbSession;->connected()Z

    move-result v1

    if-nez v1, :cond_d9

    invoke-virtual {p1}, Lcom/jato/adb/AdbSession;->busy()Z

    move-result v1

    if-nez v1, :cond_d9

    move v1, v3

    goto :goto_da

    :cond_d9
    move v1, v2

    :goto_da
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 213
    iget-object v0, p0, Lcom/jato/adb/JatoAdbScreen;->cancel:Landroid/widget/Button;

    invoke-virtual {p1}, Lcom/jato/adb/AdbSession;->connected()Z

    move-result v1

    if-nez v1, :cond_eb

    invoke-virtual {p1}, Lcom/jato/adb/AdbSession;->busy()Z

    move-result v1

    if-eqz v1, :cond_ec

    :cond_eb
    move v2, v3

    :cond_ec
    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 214
    iget-object v0, p0, Lcom/jato/adb/JatoAdbScreen;->cancel:Landroid/widget/Button;

    invoke-virtual {p1}, Lcom/jato/adb/AdbSession;->state()Lcom/jato/adb/AdbSession$State;

    move-result-object v1

    sget-object v2, Lcom/jato/adb/AdbSession$State;->CLOSING:Lcom/jato/adb/AdbSession$State;

    if-eq v1, v2, :cond_fa

    move v3, v4

    :cond_fa
    invoke-virtual {v0, v3}, Landroid/widget/Button;->setEnabled(Z)V

    .line 215
    iget-object v0, p0, Lcom/jato/adb/JatoAdbScreen;->cancel:Landroid/widget/Button;

    invoke-virtual {p1}, Lcom/jato/adb/AdbSession;->connected()Z

    move-result v1

    if-eqz v1, :cond_108

    const-string v1, "Desconectar"

    goto :goto_10a

    :cond_108
    const-string v1, "Cancelar"

    :goto_10a
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 216
    iget-object v0, p0, Lcom/jato/adb/JatoAdbScreen;->logs:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/jato/adb/AdbSession;->log()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 217
    invoke-virtual {p1}, Lcom/jato/adb/AdbSession;->connected()Z

    move-result v0

    if-eqz v0, :cond_127

    iget-boolean v0, p0, Lcom/jato/adb/JatoAdbScreen;->wasConnected:Z

    if-nez v0, :cond_127

    iget-object v0, p0, Lcom/jato/adb/JatoAdbScreen;->code:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 218
    :cond_127
    invoke-virtual {p1}, Lcom/jato/adb/AdbSession;->connected()Z

    move-result v0

    iput-boolean v0, p0, Lcom/jato/adb/JatoAdbScreen;->wasConnected:Z

    .line 219
    invoke-virtual {p1}, Lcom/jato/adb/AdbSession;->state()Lcom/jato/adb/AdbSession$State;

    move-result-object v0

    sget-object v1, Lcom/jato/adb/AdbSession$State;->ERROR:Lcom/jato/adb/AdbSession$State;

    if-ne v0, v1, :cond_13f

    iget-object v0, p0, Lcom/jato/adb/JatoAdbScreen;->code:Landroid/widget/EditText;

    invoke-virtual {p1}, Lcom/jato/adb/AdbSession;->detail()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    goto :goto_145

    .line 220
    :cond_13f
    iget-object v0, p0, Lcom/jato/adb/JatoAdbScreen;->code:Landroid/widget/EditText;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    .line 221
    :goto_145
    invoke-virtual {p1}, Lcom/jato/adb/AdbSession;->connected()Z

    move-result p1

    if-eqz p1, :cond_154

    iget-boolean p1, p0, Lcom/jato/adb/JatoAdbScreen;->resumed:Z

    if-eqz p1, :cond_154

    iget-object p0, p0, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    invoke-static {p0}, Lcom/jato/adb/JatoAdb;->openMenu(Landroid/app/Activity;)V

    :cond_154
    return-void
.end method

.method synthetic lambda$1$com-jato-adb-JatoAdbScreen(Landroid/view/View;Z)V
    .registers 5

    .line 114
    iget-object p1, p0, Lcom/jato/adb/JatoAdbScreen;->code:Landroid/widget/EditText;

    if-eqz p2, :cond_8

    const p2, -0x15d5c1

    goto :goto_b

    :cond_8
    const p2, -0xd6d0c9

    :goto_b
    const/16 v0, 0xd

    const v1, -0xf2efec

    invoke-direct {p0, v1, p2, v0}, Lcom/jato/adb/JatoAdbScreen;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method synthetic lambda$3$com-jato-adb-JatoAdbScreen(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .registers 4

    .line 0
    const/4 p1, 0x6

    if-ne p2, p1, :cond_8

    .line 117
    invoke-direct {p0}, Lcom/jato/adb/JatoAdbScreen;->submit()V

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method synthetic lambda$5$com-jato-adb-JatoAdbScreen()V
    .registers 1

    .line 133
    invoke-direct {p0}, Lcom/jato/adb/JatoAdbScreen;->startService()V

    iget-object p0, p0, Lcom/jato/adb/JatoAdbScreen;->session:Lcom/jato/adb/AdbSession;

    invoke-virtual {p0}, Lcom/jato/adb/AdbSession;->reconnect()V

    return-void
.end method

.method synthetic lambda$6$com-jato-adb-JatoAdbScreen()V
    .registers 4

    .line 135
    iget-object v0, p0, Lcom/jato/adb/JatoAdbScreen;->session:Lcom/jato/adb/AdbSession;

    invoke-virtual {v0}, Lcom/jato/adb/AdbSession;->disconnect()V

    iget-object v0, p0, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    new-instance v1, Landroid/content/Intent;

    iget-object p0, p0, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    const-class v2, Lcom/jato/adb/PairingService;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->stopService(Landroid/content/Intent;)Z

    return-void
.end method

.method synthetic lambda$8$com-jato-adb-JatoAdbScreen(Landroid/widget/LinearLayout;)V
    .registers 3

    .line 140
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_9

    const/16 v0, 0x8

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 141
    iget-object p1, p0, Lcom/jato/adb/JatoAdbScreen;->logs:Landroid/widget/TextView;

    iget-object p0, p0, Lcom/jato/adb/JatoAdbScreen;->session:Lcom/jato/adb/AdbSession;

    invoke-virtual {p0}, Lcom/jato/adb/AdbSession;->log()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$9$com-jato-adb-JatoAdbScreen()V
    .registers 4

    .line 146
    iget-object v0, p0, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    const-string v1, "clipboard"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 147
    iget-object v1, p0, Lcom/jato/adb/JatoAdbScreen;->session:Lcom/jato/adb/AdbSession;

    invoke-virtual {v1}, Lcom/jato/adb/AdbSession;->log()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Registro Jato Mod"

    invoke-static {v2, v1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 148
    iget-object p0, p0, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    const-string v0, "Registro copiado"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .registers 3

    .line 257
    iget-object v0, p0, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    if-eq p1, v0, :cond_5

    return-void

    .line 258
    :cond_5
    iget-object p1, p0, Lcom/jato/adb/JatoAdbScreen;->session:Lcom/jato/adb/AdbSession;

    invoke-virtual {p1, p0}, Lcom/jato/adb/AdbSession;->removeListener(Lcom/jato/adb/AdbSession$Listener;)V

    iget-object p1, p0, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/app/Application;->unregisterActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 259
    sget-boolean p1, Lcom/jato/adb/PairingService;->running:Z

    if-nez p1, :cond_1c

    iget-object p0, p0, Lcom/jato/adb/JatoAdbScreen;->session:Lcom/jato/adb/AdbSession;

    invoke-virtual {p0}, Lcom/jato/adb/AdbSession;->disconnect()V

    :cond_1c
    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .registers 3

    .line 264
    iget-object v0, p0, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    if-ne p1, v0, :cond_7

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/jato/adb/JatoAdbScreen;->resumed:Z

    :cond_7
    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .registers 3

    .line 252
    iget-object v0, p0, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    if-eq p1, v0, :cond_5

    return-void

    :cond_5
    const/4 p1, 0x1

    .line 253
    iput-boolean p1, p0, Lcom/jato/adb/JatoAdbScreen;->resumed:Z

    .line 254
    iget-object p1, p0, Lcom/jato/adb/JatoAdbScreen;->session:Lcom/jato/adb/AdbSession;

    invoke-virtual {p1}, Lcom/jato/adb/AdbSession;->connected()Z

    move-result p1

    if-eqz p1, :cond_15

    iget-object p0, p0, Lcom/jato/adb/JatoAdbScreen;->activity:Landroid/app/Activity;

    invoke-static {p0}, Lcom/jato/adb/JatoAdb;->openMenu(Landroid/app/Activity;)V

    :cond_15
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

###### Class com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda0 (com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda0;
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

    iput-object p1, p0, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Runnable;

    invoke-static {p0, p1}, Lcom/jato/adb/JatoAdbScreen;->lambda$12(Ljava/lang/Runnable;Landroid/view/View;)V

    return-void
.end method

###### Class com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda1 (com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jato/adb/JatoAdbScreen;


# direct methods
.method public synthetic constructor <init>(Lcom/jato/adb/JatoAdbScreen;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda1;->f$0:Lcom/jato/adb/JatoAdbScreen;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda1;->f$0:Lcom/jato/adb/JatoAdbScreen;

    invoke-static {p0}, Lcom/jato/adb/JatoAdbScreen;->$r8$lambda$8ak7lDKhHYhwXZ1OvPmI6qr0DyQ(Lcom/jato/adb/JatoAdbScreen;)V

    return-void
.end method

###### Class com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda10 (com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda10)
.class public final synthetic Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jato/adb/JatoAdbScreen;

.field public final synthetic f$1:Landroid/widget/LinearLayout;


# direct methods
.method public synthetic constructor <init>(Lcom/jato/adb/JatoAdbScreen;Landroid/widget/LinearLayout;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda10;->f$0:Lcom/jato/adb/JatoAdbScreen;

    iput-object p2, p0, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda10;->f$1:Landroid/widget/LinearLayout;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda10;->f$0:Lcom/jato/adb/JatoAdbScreen;

    iget-object p0, p0, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda10;->f$1:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p0}, Lcom/jato/adb/JatoAdbScreen;->lambda$8$com-jato-adb-JatoAdbScreen(Landroid/widget/LinearLayout;)V

    return-void
.end method

###### Class com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda11 (com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda11)
.class public final synthetic Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jato/adb/JatoAdbScreen;


# direct methods
.method public synthetic constructor <init>(Lcom/jato/adb/JatoAdbScreen;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda11;->f$0:Lcom/jato/adb/JatoAdbScreen;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda11;->f$0:Lcom/jato/adb/JatoAdbScreen;

    invoke-virtual {p0}, Lcom/jato/adb/JatoAdbScreen;->lambda$9$com-jato-adb-JatoAdbScreen()V

    return-void
.end method

###### Class com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda12 (com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda12)
.class public final synthetic Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Runnable;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda12;->f$0:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 0
    iget-object p0, p0, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda12;->f$0:Ljava/lang/Runnable;

    invoke-static {p0, p1, p2}, Lcom/jato/adb/JatoAdbScreen;->lambda$11(Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda2 (com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda2;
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
    invoke-static {p1, p2}, Lcom/jato/adb/JatoAdbScreen;->lambda$0(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object p0

    return-object p0
.end method

###### Class com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda3 (com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda3)
.class public final synthetic Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# instance fields
.field public final synthetic f$0:Lcom/jato/adb/JatoAdbScreen;


# direct methods
.method public synthetic constructor <init>(Lcom/jato/adb/JatoAdbScreen;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda3;->f$0:Lcom/jato/adb/JatoAdbScreen;

    return-void
.end method


# virtual methods
.method public final onFocusChange(Landroid/view/View;Z)V
    .registers 3

    .line 0
    iget-object p0, p0, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda3;->f$0:Lcom/jato/adb/JatoAdbScreen;

    invoke-virtual {p0, p1, p2}, Lcom/jato/adb/JatoAdbScreen;->lambda$1$com-jato-adb-JatoAdbScreen(Landroid/view/View;Z)V

    return-void
.end method

###### Class com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda4 (com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda4)
.class public final synthetic Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jato/adb/JatoAdbScreen;


# direct methods
.method public synthetic constructor <init>(Lcom/jato/adb/JatoAdbScreen;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda4;->f$0:Lcom/jato/adb/JatoAdbScreen;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda4;->f$0:Lcom/jato/adb/JatoAdbScreen;

    invoke-static {p0}, Lcom/jato/adb/JatoAdbScreen;->$r8$lambda$RssVM3FegdC_GLWBnP97r7FbboA(Lcom/jato/adb/JatoAdbScreen;)V

    return-void
.end method

###### Class com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda5 (com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda5)
.class public final synthetic Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# instance fields
.field public final synthetic f$0:Lcom/jato/adb/JatoAdbScreen;


# direct methods
.method public synthetic constructor <init>(Lcom/jato/adb/JatoAdbScreen;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda5;->f$0:Lcom/jato/adb/JatoAdbScreen;

    return-void
.end method


# virtual methods
.method public final onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .registers 4

    .line 0
    iget-object p0, p0, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda5;->f$0:Lcom/jato/adb/JatoAdbScreen;

    invoke-virtual {p0, p1, p2, p3}, Lcom/jato/adb/JatoAdbScreen;->lambda$3$com-jato-adb-JatoAdbScreen(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

###### Class com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda6 (com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda6)
.class public final synthetic Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jato/adb/JatoAdbScreen;


# direct methods
.method public synthetic constructor <init>(Lcom/jato/adb/JatoAdbScreen;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda6;->f$0:Lcom/jato/adb/JatoAdbScreen;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda6;->f$0:Lcom/jato/adb/JatoAdbScreen;

    invoke-static {p0}, Lcom/jato/adb/JatoAdbScreen;->$r8$lambda$YPZ7m0RQWf7oYHVsMrXCpVfrNRw(Lcom/jato/adb/JatoAdbScreen;)V

    return-void
.end method

###### Class com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda7 (com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda7)
.class public final synthetic Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jato/adb/JatoAdbScreen;


# direct methods
.method public synthetic constructor <init>(Lcom/jato/adb/JatoAdbScreen;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda7;->f$0:Lcom/jato/adb/JatoAdbScreen;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda7;->f$0:Lcom/jato/adb/JatoAdbScreen;

    invoke-virtual {p0}, Lcom/jato/adb/JatoAdbScreen;->lambda$5$com-jato-adb-JatoAdbScreen()V

    return-void
.end method

###### Class com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda8 (com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda8)
.class public final synthetic Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jato/adb/JatoAdbScreen;


# direct methods
.method public synthetic constructor <init>(Lcom/jato/adb/JatoAdbScreen;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda8;->f$0:Lcom/jato/adb/JatoAdbScreen;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda8;->f$0:Lcom/jato/adb/JatoAdbScreen;

    invoke-virtual {p0}, Lcom/jato/adb/JatoAdbScreen;->lambda$6$com-jato-adb-JatoAdbScreen()V

    return-void
.end method

###### Class com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda9 (com.jato.adb.JatoAdbScreen$$ExternalSyntheticLambda9)
.class public final synthetic Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jato/adb/JatoAdbScreen;


# direct methods
.method public synthetic constructor <init>(Lcom/jato/adb/JatoAdbScreen;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda9;->f$0:Lcom/jato/adb/JatoAdbScreen;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/jato/adb/JatoAdbScreen$$ExternalSyntheticLambda9;->f$0:Lcom/jato/adb/JatoAdbScreen;

    invoke-static {p0}, Lcom/jato/adb/JatoAdbScreen;->$r8$lambda$eQnWwkk8SMcPJd80Ece15WKAWyY(Lcom/jato/adb/JatoAdbScreen;)V

    return-void
.end method
