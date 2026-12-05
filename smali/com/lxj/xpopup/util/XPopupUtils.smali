###### Class com.lxj.xpopup.util.XPopupUtils (com.lxj.xpopup.util.XPopupUtils)
.class public Lcom/lxj/xpopup/util/XPopupUtils;
.super Ljava/lang/Object;
.source "XPopupUtils.java"


# static fields
.field private static correctKeyboardHeight:I

.field private static sDecorViewDelta:I


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()I
    .registers 1

    .line 65
    sget v0, Lcom/lxj/xpopup/util/XPopupUtils;->correctKeyboardHeight:I

    return v0
.end method

.method static synthetic access$100(ILcom/lxj/xpopup/core/BasePopupView;)V
    .registers 2

    .line 65
    invoke-static {p0, p1}, Lcom/lxj/xpopup/util/XPopupUtils;->moveUpToKeyboardInternal(ILcom/lxj/xpopup/core/BasePopupView;)V

    return-void
.end method

.method static synthetic access$200(Lcom/lxj/xpopup/enums/ImageType;)Ljava/lang/String;
    .registers 1

    .line 65
    invoke-static {p0}, Lcom/lxj/xpopup/util/XPopupUtils;->getFileExt(Lcom/lxj/xpopup/enums/ImageType;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Ljava/io/File;Ljava/io/InputStream;)Z
    .registers 2

    .line 65
    invoke-static {p0, p1}, Lcom/lxj/xpopup/util/XPopupUtils;->writeFileFromIS(Ljava/io/File;Ljava/io/InputStream;)Z

    move-result p0

    return p0
.end method

.method public static applyPopupSize(Landroid/view/ViewGroup;IIIILjava/lang/Runnable;)V
    .registers 14

    .line 128
    new-instance v7, Lcom/lxj/xpopup/util/XPopupUtils$1;

    move-object v0, v7

    move-object v1, p0

    move v2, p1

    move v3, p3

    move v4, p2

    move v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/lxj/xpopup/util/XPopupUtils$1;-><init>(Landroid/view/ViewGroup;IIIILjava/lang/Runnable;)V

    invoke-virtual {p0, v7}, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static context2Activity(Landroid/view/View;)Landroid/app/Activity;
    .registers 2

    .line 568
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 569
    :goto_4
    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_16

    .line 570
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_f

    .line 571
    check-cast p0, Landroid/app/Activity;

    return-object p0

    .line 573
    :cond_f
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_4

    :cond_16
    const/4 p0, 0x0

    return-object p0
.end method

.method public static createBitmapDrawable(Landroid/content/res/Resources;II)Landroid/graphics/drawable/BitmapDrawable;
    .registers 11

    .line 180
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    const/16 v1, 0x14

    invoke-static {p1, v1, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 181
    new-instance v6, Landroid/graphics/Canvas;

    invoke-direct {v6, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 182
    new-instance v7, Landroid/graphics/Paint;

    invoke-direct {v7}, Landroid/graphics/Paint;-><init>()V

    .line 183
    invoke-virtual {v7, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 184
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    int-to-float v3, p2

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/high16 v4, 0x40800000    # 4.0f

    move-object v0, v6

    move-object v5, v7

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const/4 p2, 0x0

    .line 185
    invoke-virtual {v7, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 186
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    int-to-float v3, p2

    const/high16 v2, 0x40800000    # 4.0f

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 187
    new-instance p2, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {p2, p0, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    const/16 p0, 0x50

    .line 188
    invoke-virtual {p2, p0}, Landroid/graphics/drawable/BitmapDrawable;->setGravity(I)V

    return-object p2
.end method

.method public static createDrawable(IF)Landroid/graphics/drawable/Drawable;
    .registers 4

    .line 580
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x0

    .line 581
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 582
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 583
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method public static createDrawable(IFFFF)Landroid/graphics/drawable/Drawable;
    .registers 7

    .line 589
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x0

    .line 590
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 591
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 p0, 0x8

    new-array p0, p0, [F

    aput p1, p0, v1

    const/4 v1, 0x1

    aput p1, p0, v1

    const/4 p1, 0x2

    aput p2, p0, p1

    const/4 p1, 0x3

    aput p2, p0, p1

    const/4 p1, 0x4

    aput p3, p0, p1

    const/4 p1, 0x5

    aput p3, p0, p1

    const/4 p1, 0x6

    aput p4, p0, p1

    const/4 p1, 0x7

    aput p4, p0, p1

    .line 592
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    return-object v0
.end method

.method public static createSelector(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/StateListDrawable;
    .registers 6

    .line 193
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const/4 v1, 0x1

    new-array v1, v1, [I

    const v2, 0x101009c

    const/4 v3, 0x0

    aput v2, v1, v3

    .line 194
    invoke-virtual {v0, v1, p1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    new-array p1, v3, [I

    .line 195
    invoke-virtual {v0, p1, p0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method public static dp2px(Landroid/content/Context;F)I
    .registers 2

    .line 93
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method public static findAllEditText(Ljava/util/ArrayList;Landroid/view/ViewGroup;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/widget/EditText;",
            ">;",
            "Landroid/view/ViewGroup;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 379
    :goto_1
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_27

    .line 380
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 381
    instance-of v2, v1, Landroid/widget/EditText;

    if-eqz v2, :cond_1b

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_1b

    .line 382
    check-cast v1, Landroid/widget/EditText;

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_24

    .line 383
    :cond_1b
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_24

    .line 384
    check-cast v1, Landroid/view/ViewGroup;

    invoke-static {p0, v1}, Lcom/lxj/xpopup/util/XPopupUtils;->findAllEditText(Ljava/util/ArrayList;Landroid/view/ViewGroup;)V

    :cond_24
    :goto_24
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_27
    return-void
.end method

.method public static getAppHeight(Landroid/content/Context;)I
    .registers 2

    const-string v0, "window"

    .line 72
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    if-nez p0, :cond_c

    const/4 p0, -0x1

    return p0

    .line 74
    :cond_c
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 75
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 76
    iget p0, v0, Landroid/graphics/Point;->y:I

    return p0
.end method

.method public static getDecorViewInvisibleHeight(Landroid/view/Window;)I
    .registers 2

    .line 206
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    .line 207
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 208
    invoke-virtual {p0, v0}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 209
    invoke-virtual {p0}, Landroid/view/View;->getBottom()I

    move-result p0

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result p0

    .line 210
    invoke-static {}, Lcom/lxj/xpopup/util/XPopupUtils;->getNavBarHeight()I

    move-result v0

    if-gt p0, v0, :cond_21

    .line 211
    sput p0, Lcom/lxj/xpopup/util/XPopupUtils;->sDecorViewDelta:I

    const/4 p0, 0x0

    return p0

    .line 214
    :cond_21
    sget v0, Lcom/lxj/xpopup/util/XPopupUtils;->sDecorViewDelta:I

    sub-int/2addr p0, v0

    return p0
.end method

.method private static getFileExt(Lcom/lxj/xpopup/enums/ImageType;)Ljava/lang/String;
    .registers 2

    .line 446
    sget-object v0, Lcom/lxj/xpopup/util/XPopupUtils$4;->$SwitchMap$com$lxj$xpopup$enums$ImageType:[I

    invoke-virtual {p0}, Lcom/lxj/xpopup/enums/ImageType;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_20

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1d

    const/4 v0, 0x3

    if-eq p0, v0, :cond_1d

    const/4 v0, 0x4

    if-eq p0, v0, :cond_1a

    const/4 v0, 0x5

    if-eq p0, v0, :cond_1a

    const-string p0, "jpeg"

    return-object p0

    :cond_1a
    const-string p0, "webp"

    return-object p0

    :cond_1d
    const-string p0, "png"

    return-object p0

    :cond_20
    const-string p0, "gif"

    return-object p0
.end method

.method public static getNavBarHeight()I
    .registers 4

    .line 109
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "navigation_bar_height"

    const-string v2, "dimen"

    const-string v3, "android"

    .line 110
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_15

    .line 112
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    return v0

    :cond_15
    const/4 v0, 0x0

    return v0
.end method

.method public static getScreenHeight(Landroid/content/Context;)I
    .registers 4

    const-string v0, "window"

    .line 81
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    if-nez p0, :cond_c

    const/4 p0, -0x1

    return p0

    .line 83
    :cond_c
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 84
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x11

    if-lt v1, v2, :cond_1f

    .line 85
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    goto :goto_26

    .line 87
    :cond_1f
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 89
    :goto_26
    iget p0, v0, Landroid/graphics/Point;->y:I

    return p0
.end method

.method public static getStatusBarHeight()I
    .registers 4

    .line 98
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "status_bar_height"

    const-string v2, "dimen"

    const-string v3, "android"

    .line 99
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 100
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    return v0
.end method

.method public static getWindowWidth(Landroid/content/Context;)I
    .registers 2

    const-string v0, "window"

    .line 67
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Display;->getWidth()I

    move-result p0

    return p0
.end method

.method private static isBottomPartShadow(Lcom/lxj/xpopup/core/BasePopupView;)Z
    .registers 2

    .line 322
    instance-of v0, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView;

    if-eqz v0, :cond_c

    check-cast p0, Lcom/lxj/xpopup/impl/PartShadowPopupView;

    iget-boolean p0, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView;->isShowUp:Z

    if-eqz p0, :cond_c

    const/4 p0, 0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    :goto_d
    return p0
.end method

.method public static isInRect(FFLandroid/graphics/Rect;)Z
    .registers 4

    .line 200
    iget v0, p2, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    cmpl-float v0, p0, v0

    if-ltz v0, :cond_1e

    iget v0, p2, Landroid/graphics/Rect;->right:I

    int-to-float v0, v0

    cmpg-float p0, p0, v0

    if-gtz p0, :cond_1e

    iget p0, p2, Landroid/graphics/Rect;->top:I

    int-to-float p0, p0

    cmpl-float p0, p1, p0

    if-ltz p0, :cond_1e

    iget p0, p2, Landroid/graphics/Rect;->bottom:I

    int-to-float p0, p0

    cmpg-float p0, p1, p0

    if-gtz p0, :cond_1e

    const/4 p0, 0x1

    goto :goto_1f

    :cond_1e
    const/4 p0, 0x0

    :goto_1f
    return p0
.end method

.method public static isLayoutRtl(Landroid/content/Context;)Z
    .registers 4

    .line 555
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x0

    const/16 v2, 0x11

    if-lt v0, v2, :cond_30

    .line 557
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    if-lt v0, v2, :cond_1e

    .line 558
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object p0

    goto :goto_28

    .line 560
    :cond_1e
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget-object p0, p0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    .line 562
    :goto_28
    invoke-static {p0}, Landroid/text/TextUtils;->getLayoutDirectionFromLocale(Ljava/util/Locale;)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_30

    const/4 v1, 0x1

    :cond_30
    return v1
.end method

.method public static isNavBarVisible(Landroid/view/Window;)Z
    .registers 9

    .line 345
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 346
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_c
    const/4 v4, 0x1

    if-ge v3, v1, :cond_39

    .line 347
    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 348
    invoke-virtual {v5}, Landroid/view/View;->getId()I

    move-result v6

    const/4 v7, -0x1

    if-eq v6, v7, :cond_36

    .line 350
    invoke-virtual {p0}, Landroid/view/Window;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v6

    const-string v7, "navigationBarBackground"

    .line 351
    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_36

    .line 352
    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v5

    if-nez v5, :cond_36

    const/4 v1, 0x1

    goto :goto_3a

    :cond_36
    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    :cond_39
    const/4 v1, 0x0

    :goto_3a
    if-eqz v1, :cond_6b

    .line 362
    invoke-static {}, Lcom/lxj/xpopup/util/FuckRomUtils;->isSamsung()Z

    move-result v1

    if-eqz v1, :cond_61

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x11

    if-lt v1, v3, :cond_61

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    if-ge v1, v3, :cond_61

    .line 366
    :try_start_4e
    invoke-virtual {p0}, Landroid/view/Window;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "navigationbar_hide_bar_enabled"

    invoke-static {p0, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result p0
    :try_end_5c
    .catch Ljava/lang/Exception; {:try_start_4e .. :try_end_5c} :catch_60

    if-nez p0, :cond_5f

    const/4 v2, 0x1

    :cond_5f
    return v2

    :catch_60
    nop

    .line 371
    :cond_61
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getSystemUiVisibility()I

    move-result p0

    and-int/lit8 p0, p0, 0x2

    if-nez p0, :cond_6a

    const/4 v2, 0x1

    :cond_6a
    move v1, v2

    :cond_6b
    return v1
.end method

.method private static isTopPartShadow(Lcom/lxj/xpopup/core/BasePopupView;)Z
    .registers 2

    .line 326
    instance-of v0, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView;

    if-eqz v0, :cond_c

    check-cast p0, Lcom/lxj/xpopup/impl/PartShadowPopupView;

    iget-boolean p0, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView;->isShowUp:Z

    if-nez p0, :cond_c

    const/4 p0, 0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    :goto_d
    return p0
.end method

.method public static moveDown(Lcom/lxj/xpopup/core/BasePopupView;)V
    .registers 5

    .line 332
    instance-of v0, p0, Lcom/lxj/xpopup/core/PositionPopupView;

    if-eqz v0, :cond_5

    return-void

    .line 333
    :cond_5
    instance-of v0, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView;

    if-nez v0, :cond_e

    instance-of v1, p0, Lcom/lxj/xpopup/core/AttachPopupView;

    if-eqz v1, :cond_e

    return-void

    :cond_e
    const-wide/16 v1, 0x64

    const/4 v3, 0x0

    if-eqz v0, :cond_2d

    .line 334
    invoke-static {p0}, Lcom/lxj/xpopup/util/XPopupUtils;->isBottomPartShadow(Lcom/lxj/xpopup/core/BasePopupView;)Z

    move-result v0

    if-nez v0, :cond_2d

    .line 335
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupImplView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v3}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 336
    invoke-virtual {p0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_40

    .line 338
    :cond_2d
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupContentView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v3}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 339
    invoke-virtual {p0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    :goto_40
    return-void
.end method

.method public static moveUpToKeyboard(ILcom/lxj/xpopup/core/BasePopupView;)V
    .registers 2

    .line 222
    sput p0, Lcom/lxj/xpopup/util/XPopupUtils;->correctKeyboardHeight:I

    .line 226
    new-instance p0, Lcom/lxj/xpopup/util/XPopupUtils$2;

    invoke-direct {p0, p1}, Lcom/lxj/xpopup/util/XPopupUtils$2;-><init>(Lcom/lxj/xpopup/core/BasePopupView;)V

    invoke-virtual {p1, p0}, Lcom/lxj/xpopup/core/BasePopupView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static moveUpToKeyboardInternal(ILcom/lxj/xpopup/core/BasePopupView;)V
    .registers 13

    .line 235
    iget-object v0, p1, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    if-eqz v0, :cond_13e

    iget-object v0, p1, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->isMoveUpToKeyboard:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_10

    goto/16 :goto_13e

    .line 237
    :cond_10
    instance-of v0, p1, Lcom/lxj/xpopup/core/PositionPopupView;

    if-nez v0, :cond_13e

    instance-of v0, p1, Lcom/lxj/xpopup/core/AttachPopupView;

    if-eqz v0, :cond_1e

    instance-of v0, p1, Lcom/lxj/xpopup/impl/PartShadowPopupView;

    if-nez v0, :cond_1e

    goto/16 :goto_13e

    .line 241
    :cond_1e
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 242
    invoke-static {v0, p1}, Lcom/lxj/xpopup/util/XPopupUtils;->findAllEditText(Ljava/util/ArrayList;Landroid/view/ViewGroup;)V

    const/4 v1, 0x0

    .line 244
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/EditText;

    .line 245
    invoke-virtual {v2}, Landroid/widget/EditText;->isFocused()Z

    move-result v3

    if-eqz v3, :cond_2b

    move-object v1, v2

    .line 252
    :cond_3e
    invoke-virtual {p1}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    .line 253
    invoke-virtual {p1}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    .line 254
    invoke-virtual {p1}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupImplView()Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_6c

    .line 255
    invoke-virtual {p1}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupImplView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 256
    invoke-virtual {p1}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupImplView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getMeasuredWidth()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 259
    :cond_6c
    invoke-virtual {p1}, Lcom/lxj/xpopup/core/BasePopupView;->getMeasuredHeight()I

    move-result v3

    const/4 v4, 0x2

    const/4 v5, 0x0

    if-eqz v1, :cond_82

    new-array v6, v4, [I

    .line 264
    invoke-virtual {v1, v6}, Landroid/widget/EditText;->getLocationInWindow([I)V

    const/4 v7, 0x1

    .line 265
    aget v6, v6, v7

    .line 266
    invoke-virtual {v1}, Landroid/widget/EditText;->getMeasuredHeight()I

    move-result v7

    add-int/2addr v7, v6

    goto :goto_84

    :cond_82
    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 269
    :goto_84
    instance-of v8, p1, Lcom/lxj/xpopup/impl/FullScreenPopupView;

    if-nez v8, :cond_94

    .line 270
    invoke-virtual {p1}, Lcom/lxj/xpopup/core/BasePopupView;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-static {v9}, Lcom/lxj/xpopup/util/XPopupUtils;->getWindowWidth(Landroid/content/Context;)I

    move-result v9

    if-ne v2, v9, :cond_99

    if-ne v0, v3, :cond_99

    :cond_94
    add-int v2, v7, p0

    if-ge v2, v3, :cond_99

    return-void

    :cond_99
    const-wide/16 v9, 0xc8

    const/4 v2, 0x0

    if-eqz v8, :cond_a7

    add-int/2addr v7, p0

    sub-int/2addr v7, v3

    if-eqz v1, :cond_108

    if-lez v7, :cond_108

    :goto_a4
    move p0, v7

    goto/16 :goto_111

    .line 283
    :cond_a7
    instance-of v8, p1, Lcom/lxj/xpopup/core/CenterPopupView;

    if-eqz v8, :cond_bf

    add-int/2addr v0, v3

    .line 284
    div-int/2addr v0, v4

    add-int/2addr v0, p0

    sub-int/2addr v0, v3

    if-eqz v1, :cond_ba

    sub-int/2addr v6, v0

    if-gez v6, :cond_ba

    .line 287
    invoke-static {}, Lcom/lxj/xpopup/util/XPopupUtils;->getStatusBarHeight()I

    move-result p0

    sub-int/2addr v6, p0

    add-int/2addr v0, v6

    .line 289
    :cond_ba
    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result p0

    goto :goto_111

    .line 290
    :cond_bf
    instance-of v0, p1, Lcom/lxj/xpopup/core/BottomPopupView;

    if-eqz v0, :cond_cf

    if-eqz v1, :cond_111

    sub-int/2addr v6, p0

    if-gez v6, :cond_111

    .line 293
    invoke-static {}, Lcom/lxj/xpopup/util/XPopupUtils;->getStatusBarHeight()I

    move-result v0

    sub-int/2addr v6, v0

    add-int/2addr p0, v6

    goto :goto_111

    .line 295
    :cond_cf
    invoke-static {p1}, Lcom/lxj/xpopup/util/XPopupUtils;->isBottomPartShadow(Lcom/lxj/xpopup/core/BasePopupView;)Z

    move-result v0

    if-nez v0, :cond_10a

    instance-of v0, p1, Lcom/lxj/xpopup/core/DrawerPopupView;

    if-eqz v0, :cond_da

    goto :goto_10a

    .line 300
    :cond_da
    invoke-static {p1}, Lcom/lxj/xpopup/util/XPopupUtils;->isTopPartShadow(Lcom/lxj/xpopup/core/BasePopupView;)Z

    move-result v0

    if-eqz v0, :cond_108

    add-int/2addr v7, p0

    sub-int/2addr v7, v3

    if-eqz v1, :cond_e7

    if-lez v7, :cond_e7

    move v5, v7

    :cond_e7
    if-eqz v5, :cond_107

    .line 306
    invoke-virtual {p1}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupImplView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    neg-int p1, v5

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 307
    invoke-virtual {p0, v9, v10}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    new-instance p1, Landroid/view/animation/OvershootInterpolator;

    invoke-direct {p1, v2}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    .line 308
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 309
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_107
    return-void

    :cond_108
    const/4 p0, 0x0

    goto :goto_111

    :cond_10a
    :goto_10a
    add-int/2addr v7, p0

    sub-int/2addr v7, v3

    if-eqz v1, :cond_108

    if-lez v7, :cond_108

    goto :goto_a4

    :cond_111
    :goto_111
    if-nez p0, :cond_120

    .line 314
    invoke-virtual {p1}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getTranslationY()F

    move-result v0

    cmpl-float v0, v0, v2

    if-eqz v0, :cond_120

    return-void

    .line 315
    :cond_120
    invoke-virtual {p1}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupContentView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    neg-int p0, p0

    int-to-float p0, p0

    invoke-virtual {p1, p0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 316
    invoke-virtual {p0, v9, v10}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    new-instance p1, Landroid/view/animation/OvershootInterpolator;

    invoke-direct {p1, v2}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    .line 317
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 318
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_13e
    :goto_13e
    return-void
.end method

.method public static renderScriptBlur(Landroid/content/Context;Landroid/graphics/Bitmap;FZ)Landroid/graphics/Bitmap;
    .registers 6
    .param p2    # F
        .annotation build Landroidx/annotation/FloatRange;
            from = 0.0
            fromInclusive = false
            to = 25.0
        .end annotation
    .end param

    const/4 v0, 0x1

    if-eqz p3, :cond_4

    goto :goto_c

    .line 496
    :cond_4
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object p3

    invoke-virtual {p1, p3, v0}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 498
    :goto_c
    :try_start_c
    invoke-static {p0}, Landroid/renderscript/RenderScript;->create(Landroid/content/Context;)Landroid/renderscript/RenderScript;

    move-result-object p0
    :try_end_10
    .catchall {:try_start_c .. :try_end_10} :catchall_42

    .line 499
    :try_start_10
    new-instance p3, Landroid/renderscript/RenderScript$RSMessageHandler;

    invoke-direct {p3}, Landroid/renderscript/RenderScript$RSMessageHandler;-><init>()V

    invoke-virtual {p0, p3}, Landroid/renderscript/RenderScript;->setMessageHandler(Landroid/renderscript/RenderScript$RSMessageHandler;)V

    .line 500
    sget-object p3, Landroid/renderscript/Allocation$MipmapControl;->MIPMAP_NONE:Landroid/renderscript/Allocation$MipmapControl;

    invoke-static {p0, p1, p3, v0}, Landroid/renderscript/Allocation;->createFromBitmap(Landroid/renderscript/RenderScript;Landroid/graphics/Bitmap;Landroid/renderscript/Allocation$MipmapControl;I)Landroid/renderscript/Allocation;

    move-result-object p3

    .line 504
    invoke-virtual {p3}, Landroid/renderscript/Allocation;->getType()Landroid/renderscript/Type;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/renderscript/Allocation;->createTyped(Landroid/renderscript/RenderScript;Landroid/renderscript/Type;)Landroid/renderscript/Allocation;

    move-result-object v0

    .line 505
    invoke-static {p0}, Landroid/renderscript/Element;->U8_4(Landroid/renderscript/RenderScript;)Landroid/renderscript/Element;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/renderscript/ScriptIntrinsicBlur;->create(Landroid/renderscript/RenderScript;Landroid/renderscript/Element;)Landroid/renderscript/ScriptIntrinsicBlur;

    move-result-object v1

    .line 506
    invoke-virtual {v1, p3}, Landroid/renderscript/ScriptIntrinsicBlur;->setInput(Landroid/renderscript/Allocation;)V

    .line 507
    invoke-virtual {v1, p2}, Landroid/renderscript/ScriptIntrinsicBlur;->setRadius(F)V

    .line 508
    invoke-virtual {v1, v0}, Landroid/renderscript/ScriptIntrinsicBlur;->forEach(Landroid/renderscript/Allocation;)V

    .line 509
    invoke-virtual {v0, p1}, Landroid/renderscript/Allocation;->copyTo(Landroid/graphics/Bitmap;)V
    :try_end_3a
    .catchall {:try_start_10 .. :try_end_3a} :catchall_40

    if-eqz p0, :cond_3f

    .line 512
    invoke-virtual {p0}, Landroid/renderscript/RenderScript;->destroy()V

    :cond_3f
    return-object p1

    :catchall_40
    move-exception p1

    goto :goto_44

    :catchall_42
    move-exception p1

    const/4 p0, 0x0

    :goto_44
    if-eqz p0, :cond_49

    invoke-virtual {p0}, Landroid/renderscript/RenderScript;->destroy()V

    .line 514
    :cond_49
    throw p1
.end method

.method public static saveBmpToAlbum(Landroid/content/Context;Lcom/lxj/xpopup/interfaces/XPopupImageLoader;Ljava/lang/Object;)V
    .registers 6

    .line 390
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 391
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    .line 392
    new-instance v2, Lcom/lxj/xpopup/util/XPopupUtils$3;

    invoke-direct {v2, p1, p0, p2, v0}, Lcom/lxj/xpopup/util/XPopupUtils$3;-><init>(Lcom/lxj/xpopup/interfaces/XPopupImageLoader;Landroid/content/Context;Ljava/lang/Object;Landroid/os/Handler;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static setCursorDrawableColor(Landroid/widget/EditText;I)V
    .registers 2

    return-void
.end method

.method public static setWidthHeight(Landroid/view/View;II)V
    .registers 4

    if-gtz p1, :cond_5

    if-gtz p2, :cond_5

    return-void

    .line 120
    :cond_5
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-lez p1, :cond_d

    .line 121
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    :cond_d
    if-lez p2, :cond_11

    .line 122
    iput p2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 123
    :cond_11
    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public static view2Bitmap(Landroid/view/View;)Landroid/graphics/Bitmap;
    .registers 6

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 526
    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->isDrawingCacheEnabled()Z

    move-result v0

    .line 527
    invoke-virtual {p0}, Landroid/view/View;->willNotCacheDrawing()Z

    move-result v1

    const/4 v2, 0x1

    .line 528
    invoke-virtual {p0, v2}, Landroid/view/View;->setDrawingCacheEnabled(Z)V

    const/4 v2, 0x0

    .line 529
    invoke-virtual {p0, v2}, Landroid/view/View;->setWillNotCacheDrawing(Z)V

    .line 530
    invoke-virtual {p0}, Landroid/view/View;->getDrawingCache()Landroid/graphics/Bitmap;

    move-result-object v3

    if-nez v3, :cond_55

    .line 533
    invoke-static {v2, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 534
    invoke-static {v2, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    .line 533
    invoke-virtual {p0, v3, v4}, Landroid/view/View;->measure(II)V

    .line 535
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v3

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v4

    invoke-virtual {p0, v2, v2, v3, v4}, Landroid/view/View;->layout(IIII)V

    .line 536
    invoke-virtual {p0}, Landroid/view/View;->buildDrawingCache()V

    .line 537
    invoke-virtual {p0}, Landroid/view/View;->getDrawingCache()Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_3e

    .line 539
    invoke-static {v2}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v2

    goto :goto_59

    .line 541
    :cond_3e
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v3, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 542
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 543
    invoke-virtual {p0, v3}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    goto :goto_59

    .line 546
    :cond_55
    invoke-static {v3}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 548
    :goto_59
    invoke-virtual {p0}, Landroid/view/View;->destroyDrawingCache()V

    .line 549
    invoke-virtual {p0, v1}, Landroid/view/View;->setWillNotCacheDrawing(Z)V

    .line 550
    invoke-virtual {p0, v0}, Landroid/view/View;->setDrawingCacheEnabled(Z)V

    return-object v2
.end method

.method private static writeFileFromIS(Ljava/io/File;Ljava/io/InputStream;)Z
    .registers 7

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 464
    :try_start_2
    new-instance v2, Ljava/io/BufferedOutputStream;

    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_c} :catch_35
    .catchall {:try_start_2 .. :try_end_c} :catchall_33

    const/16 p0, 0x2000

    :try_start_e
    new-array v1, p0, [B

    .line 467
    :goto_10
    invoke-virtual {p1, v1, v0, p0}, Ljava/io/InputStream;->read([BII)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_1b

    .line 468
    invoke-virtual {v2, v1, v0, v3}, Ljava/io/OutputStream;->write([BII)V
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_1a} :catch_30
    .catchall {:try_start_e .. :try_end_1a} :catchall_2d

    goto :goto_10

    :cond_1b
    const/4 p0, 0x1

    .line 476
    :try_start_1c
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_1f
    .catch Ljava/io/IOException; {:try_start_1c .. :try_end_1f} :catch_20

    goto :goto_24

    :catch_20
    move-exception p1

    .line 478
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 482
    :goto_24
    :try_start_24
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_27
    .catch Ljava/io/IOException; {:try_start_24 .. :try_end_27} :catch_28

    goto :goto_2c

    :catch_28
    move-exception p1

    .line 485
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :goto_2c
    return p0

    :catchall_2d
    move-exception p0

    move-object v1, v2

    goto :goto_4c

    :catch_30
    move-exception p0

    move-object v1, v2

    goto :goto_36

    :catchall_33
    move-exception p0

    goto :goto_4c

    :catch_35
    move-exception p0

    .line 472
    :goto_36
    :try_start_36
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_39
    .catchall {:try_start_36 .. :try_end_39} :catchall_33

    .line 476
    :try_start_39
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_3c
    .catch Ljava/io/IOException; {:try_start_39 .. :try_end_3c} :catch_3d

    goto :goto_41

    :catch_3d
    move-exception p0

    .line 478
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :goto_41
    if-eqz v1, :cond_4b

    .line 482
    :try_start_43
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_46
    .catch Ljava/io/IOException; {:try_start_43 .. :try_end_46} :catch_47

    goto :goto_4b

    :catch_47
    move-exception p0

    .line 485
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :cond_4b
    :goto_4b
    return v0

    .line 476
    :goto_4c
    :try_start_4c
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_4f
    .catch Ljava/io/IOException; {:try_start_4c .. :try_end_4f} :catch_50

    goto :goto_54

    :catch_50
    move-exception p1

    .line 478
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :goto_54
    if-eqz v1, :cond_5e

    .line 482
    :try_start_56
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_59
    .catch Ljava/io/IOException; {:try_start_56 .. :try_end_59} :catch_5a

    goto :goto_5e

    :catch_5a
    move-exception p1

    .line 485
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 487
    :cond_5e
    :goto_5e
    goto :goto_60

    :goto_5f
    throw p0

    :goto_60
    goto :goto_5f
.end method

###### Class com.lxj.xpopup.util.XPopupUtils.AnonymousClass1 (com.lxj.xpopup.util.XPopupUtils$1)
.class Lcom/lxj/xpopup/util/XPopupUtils$1;
.super Ljava/lang/Object;
.source "XPopupUtils.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/util/XPopupUtils;->applyPopupSize(Landroid/view/ViewGroup;IIIILjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$afterApplySize:Ljava/lang/Runnable;

.field final synthetic val$content:Landroid/view/ViewGroup;

.field final synthetic val$maxHeight:I

.field final synthetic val$maxWidth:I

.field final synthetic val$popupHeight:I

.field final synthetic val$popupWidth:I


# direct methods
.method constructor <init>(Landroid/view/ViewGroup;IIIILjava/lang/Runnable;)V
    .registers 7

    .line 128
    iput-object p1, p0, Lcom/lxj/xpopup/util/XPopupUtils$1;->val$content:Landroid/view/ViewGroup;

    iput p2, p0, Lcom/lxj/xpopup/util/XPopupUtils$1;->val$maxWidth:I

    iput p3, p0, Lcom/lxj/xpopup/util/XPopupUtils$1;->val$popupWidth:I

    iput p4, p0, Lcom/lxj/xpopup/util/XPopupUtils$1;->val$maxHeight:I

    iput p5, p0, Lcom/lxj/xpopup/util/XPopupUtils$1;->val$popupHeight:I

    iput-object p6, p0, Lcom/lxj/xpopup/util/XPopupUtils$1;->val$afterApplySize:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 131
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPopupUtils$1;->val$content:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 132
    iget-object v1, p0, Lcom/lxj/xpopup/util/XPopupUtils$1;->val$content:Landroid/view/ViewGroup;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 133
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    .line 135
    iget-object v3, p0, Lcom/lxj/xpopup/util/XPopupUtils$1;->val$content:Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getMeasuredWidth()I

    move-result v3

    .line 137
    iget v4, p0, Lcom/lxj/xpopup/util/XPopupUtils$1;->val$maxWidth:I

    if-lez v4, :cond_38

    .line 139
    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    iput v3, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 140
    iget v3, p0, Lcom/lxj/xpopup/util/XPopupUtils$1;->val$popupWidth:I

    if-lez v3, :cond_42

    .line 141
    iget v4, p0, Lcom/lxj/xpopup/util/XPopupUtils$1;->val$maxWidth:I

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    iput v3, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 142
    iget v3, p0, Lcom/lxj/xpopup/util/XPopupUtils$1;->val$popupWidth:I

    iget v4, p0, Lcom/lxj/xpopup/util/XPopupUtils$1;->val$maxWidth:I

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    iput v3, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    goto :goto_42

    .line 144
    :cond_38
    iget v3, p0, Lcom/lxj/xpopup/util/XPopupUtils$1;->val$popupWidth:I

    if-lez v3, :cond_42

    .line 145
    iput v3, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 146
    iget v3, p0, Lcom/lxj/xpopup/util/XPopupUtils$1;->val$popupWidth:I

    iput v3, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 149
    :cond_42
    :goto_42
    iget-object v3, p0, Lcom/lxj/xpopup/util/XPopupUtils$1;->val$content:Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getMeasuredHeight()I

    move-result v3

    .line 150
    iget v4, p0, Lcom/lxj/xpopup/util/XPopupUtils$1;->val$maxHeight:I

    if-lez v4, :cond_69

    .line 151
    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    iput v3, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 152
    iget v3, p0, Lcom/lxj/xpopup/util/XPopupUtils$1;->val$popupHeight:I

    if-lez v3, :cond_73

    .line 153
    iget v4, p0, Lcom/lxj/xpopup/util/XPopupUtils$1;->val$maxHeight:I

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    iput v3, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 154
    iget v3, p0, Lcom/lxj/xpopup/util/XPopupUtils$1;->val$popupHeight:I

    iget v4, p0, Lcom/lxj/xpopup/util/XPopupUtils$1;->val$maxHeight:I

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    iput v3, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    goto :goto_73

    .line 156
    :cond_69
    iget v3, p0, Lcom/lxj/xpopup/util/XPopupUtils$1;->val$popupHeight:I

    if-lez v3, :cond_73

    .line 157
    iput v3, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 158
    iget v3, p0, Lcom/lxj/xpopup/util/XPopupUtils$1;->val$popupHeight:I

    iput v3, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 160
    :cond_73
    :goto_73
    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 161
    iget-object v1, p0, Lcom/lxj/xpopup/util/XPopupUtils$1;->val$content:Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 162
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPopupUtils$1;->val$content:Landroid/view/ViewGroup;

    new-instance v1, Lcom/lxj/xpopup/util/XPopupUtils$1$1;

    invoke-direct {v1, p0}, Lcom/lxj/xpopup/util/XPopupUtils$1$1;-><init>(Lcom/lxj/xpopup/util/XPopupUtils$1;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

###### Class com.lxj.xpopup.util.XPopupUtils.AnonymousClass1.RunnableC02941 (com.lxj.xpopup.util.XPopupUtils$1$1)
.class Lcom/lxj/xpopup/util/XPopupUtils$1$1;
.super Ljava/lang/Object;
.source "XPopupUtils.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/util/XPopupUtils$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/util/XPopupUtils$1;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/util/XPopupUtils$1;)V
    .registers 2

    .line 162
    iput-object p1, p0, Lcom/lxj/xpopup/util/XPopupUtils$1$1;->this$0:Lcom/lxj/xpopup/util/XPopupUtils$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 165
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPopupUtils$1$1;->this$0:Lcom/lxj/xpopup/util/XPopupUtils$1;

    iget-object v0, v0, Lcom/lxj/xpopup/util/XPopupUtils$1;->val$afterApplySize:Ljava/lang/Runnable;

    if-eqz v0, :cond_d

    .line 166
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPopupUtils$1$1;->this$0:Lcom/lxj/xpopup/util/XPopupUtils$1;

    iget-object v0, v0, Lcom/lxj/xpopup/util/XPopupUtils$1;->val$afterApplySize:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_d
    return-void
.end method

###### Class com.lxj.xpopup.util.XPopupUtils.AnonymousClass2 (com.lxj.xpopup.util.XPopupUtils$2)
.class Lcom/lxj/xpopup/util/XPopupUtils$2;
.super Ljava/lang/Object;
.source "XPopupUtils.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/util/XPopupUtils;->moveUpToKeyboard(ILcom/lxj/xpopup/core/BasePopupView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$pv:Lcom/lxj/xpopup/core/BasePopupView;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/core/BasePopupView;)V
    .registers 2

    .line 226
    iput-object p1, p0, Lcom/lxj/xpopup/util/XPopupUtils$2;->val$pv:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 229
    invoke-static {}, Lcom/lxj/xpopup/util/XPopupUtils;->access$000()I

    move-result v0

    iget-object v1, p0, Lcom/lxj/xpopup/util/XPopupUtils$2;->val$pv:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-static {v0, v1}, Lcom/lxj/xpopup/util/XPopupUtils;->access$100(ILcom/lxj/xpopup/core/BasePopupView;)V

    return-void
.end method

###### Class com.lxj.xpopup.util.XPopupUtils.AnonymousClass3 (com.lxj.xpopup.util.XPopupUtils$3)
.class Lcom/lxj/xpopup/util/XPopupUtils$3;
.super Ljava/lang/Object;
.source "XPopupUtils.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/util/XPopupUtils;->saveBmpToAlbum(Landroid/content/Context;Lcom/lxj/xpopup/interfaces/XPopupImageLoader;Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$imageLoader:Lcom/lxj/xpopup/interfaces/XPopupImageLoader;

.field final synthetic val$mainHandler:Landroid/os/Handler;

.field final synthetic val$uri:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/interfaces/XPopupImageLoader;Landroid/content/Context;Ljava/lang/Object;Landroid/os/Handler;)V
    .registers 5

    .line 392
    iput-object p1, p0, Lcom/lxj/xpopup/util/XPopupUtils$3;->val$imageLoader:Lcom/lxj/xpopup/interfaces/XPopupImageLoader;

    iput-object p2, p0, Lcom/lxj/xpopup/util/XPopupUtils$3;->val$context:Landroid/content/Context;

    iput-object p3, p0, Lcom/lxj/xpopup/util/XPopupUtils$3;->val$uri:Ljava/lang/Object;

    iput-object p4, p0, Lcom/lxj/xpopup/util/XPopupUtils$3;->val$mainHandler:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 395
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPopupUtils$3;->val$imageLoader:Lcom/lxj/xpopup/interfaces/XPopupImageLoader;

    iget-object v1, p0, Lcom/lxj/xpopup/util/XPopupUtils$3;->val$context:Landroid/content/Context;

    iget-object v2, p0, Lcom/lxj/xpopup/util/XPopupUtils$3;->val$uri:Ljava/lang/Object;

    invoke-interface {v0, v1, v2}, Lcom/lxj/xpopup/interfaces/XPopupImageLoader;->getImageFile(Landroid/content/Context;Ljava/lang/Object;)Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_17

    .line 397
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPopupUtils$3;->val$mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/lxj/xpopup/util/XPopupUtils$3$1;

    invoke-direct {v1, p0}, Lcom/lxj/xpopup/util/XPopupUtils$3$1;-><init>(Lcom/lxj/xpopup/util/XPopupUtils$3;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 406
    :cond_17
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 407
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 408
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_43

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 410
    :cond_43
    :try_start_43
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-static {v2}, Lcom/lxj/xpopup/util/ImageHeaderParser;->getImageType(Ljava/io/InputStream;)Lcom/lxj/xpopup/enums/ImageType;

    move-result-object v2

    .line 411
    invoke-static {v2}, Lcom/lxj/xpopup/util/XPopupUtils;->access$200(Lcom/lxj/xpopup/enums/ImageType;)Ljava/lang/String;

    move-result-object v2

    .line 412
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, "."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v1, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 413
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_76

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 414
    :cond_76
    invoke-virtual {v3}, Ljava/io/File;->createNewFile()Z

    .line 416
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-static {v3, v1}, Lcom/lxj/xpopup/util/XPopupUtils;->access$300(Ljava/io/File;Ljava/io/InputStream;)Z

    .line 418
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPopupUtils$3;->val$context:Landroid/content/Context;

    const/4 v1, 0x1

    new-array v4, v1, [Ljava/lang/String;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    aput-object v3, v4, v5

    new-array v1, v1, [Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "image/"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v5

    new-instance v2, Lcom/lxj/xpopup/util/XPopupUtils$3$2;

    invoke-direct {v2, p0}, Lcom/lxj/xpopup/util/XPopupUtils$3$2;-><init>(Lcom/lxj/xpopup/util/XPopupUtils$3;)V

    invoke-static {v0, v4, v1, v2}, Landroid/media/MediaScannerConnection;->scanFile(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;Landroid/media/MediaScannerConnection$OnScanCompletedListener;)V
    :try_end_aa
    .catch Ljava/io/IOException; {:try_start_43 .. :try_end_aa} :catch_ab

    goto :goto_b9

    :catch_ab
    move-exception v0

    .line 433
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 434
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPopupUtils$3;->val$mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/lxj/xpopup/util/XPopupUtils$3$3;

    invoke-direct {v1, p0}, Lcom/lxj/xpopup/util/XPopupUtils$3$3;-><init>(Lcom/lxj/xpopup/util/XPopupUtils$3;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_b9
    return-void
.end method

###### Class com.lxj.xpopup.util.XPopupUtils.AnonymousClass3.AnonymousClass1 (com.lxj.xpopup.util.XPopupUtils$3$1)
.class Lcom/lxj/xpopup/util/XPopupUtils$3$1;
.super Ljava/lang/Object;
.source "XPopupUtils.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/util/XPopupUtils$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/util/XPopupUtils$3;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/util/XPopupUtils$3;)V
    .registers 2

    .line 397
    iput-object p1, p0, Lcom/lxj/xpopup/util/XPopupUtils$3$1;->this$0:Lcom/lxj/xpopup/util/XPopupUtils$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 400
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPopupUtils$3$1;->this$0:Lcom/lxj/xpopup/util/XPopupUtils$3;

    iget-object v0, v0, Lcom/lxj/xpopup/util/XPopupUtils$3;->val$context:Landroid/content/Context;

    const-string v1, "\u56fe\u7247\u4e0d\u5b58\u5728\uff01"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

###### Class com.lxj.xpopup.util.XPopupUtils.AnonymousClass3.AnonymousClass2 (com.lxj.xpopup.util.XPopupUtils$3$2)
.class Lcom/lxj/xpopup/util/XPopupUtils$3$2;
.super Ljava/lang/Object;
.source "XPopupUtils.java"

# interfaces
.implements Landroid/media/MediaScannerConnection$OnScanCompletedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/util/XPopupUtils$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/util/XPopupUtils$3;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/util/XPopupUtils$3;)V
    .registers 2

    .line 419
    iput-object p1, p0, Lcom/lxj/xpopup/util/XPopupUtils$3$2;->this$0:Lcom/lxj/xpopup/util/XPopupUtils$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScanCompleted(Ljava/lang/String;Landroid/net/Uri;)V
    .registers 3

    .line 422
    iget-object p1, p0, Lcom/lxj/xpopup/util/XPopupUtils$3$2;->this$0:Lcom/lxj/xpopup/util/XPopupUtils$3;

    iget-object p1, p1, Lcom/lxj/xpopup/util/XPopupUtils$3;->val$mainHandler:Landroid/os/Handler;

    new-instance p2, Lcom/lxj/xpopup/util/XPopupUtils$3$2$1;

    invoke-direct {p2, p0}, Lcom/lxj/xpopup/util/XPopupUtils$3$2$1;-><init>(Lcom/lxj/xpopup/util/XPopupUtils$3$2;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

###### Class com.lxj.xpopup.util.XPopupUtils.AnonymousClass3.AnonymousClass2.AnonymousClass1 (com.lxj.xpopup.util.XPopupUtils$3$2$1)
.class Lcom/lxj/xpopup/util/XPopupUtils$3$2$1;
.super Ljava/lang/Object;
.source "XPopupUtils.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/util/XPopupUtils$3$2;->onScanCompleted(Ljava/lang/String;Landroid/net/Uri;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/lxj/xpopup/util/XPopupUtils$3$2;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/util/XPopupUtils$3$2;)V
    .registers 2

    .line 422
    iput-object p1, p0, Lcom/lxj/xpopup/util/XPopupUtils$3$2$1;->this$1:Lcom/lxj/xpopup/util/XPopupUtils$3$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 425
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPopupUtils$3$2$1;->this$1:Lcom/lxj/xpopup/util/XPopupUtils$3$2;

    iget-object v0, v0, Lcom/lxj/xpopup/util/XPopupUtils$3$2;->this$0:Lcom/lxj/xpopup/util/XPopupUtils$3;

    iget-object v0, v0, Lcom/lxj/xpopup/util/XPopupUtils$3;->val$context:Landroid/content/Context;

    if-eqz v0, :cond_18

    .line 426
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPopupUtils$3$2$1;->this$1:Lcom/lxj/xpopup/util/XPopupUtils$3$2;

    iget-object v0, v0, Lcom/lxj/xpopup/util/XPopupUtils$3$2;->this$0:Lcom/lxj/xpopup/util/XPopupUtils$3;

    iget-object v0, v0, Lcom/lxj/xpopup/util/XPopupUtils$3;->val$context:Landroid/content/Context;

    const/4 v1, 0x0

    const-string v2, "\u5df2\u4fdd\u5b58\u5230\u76f8\u518c\uff01"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_18
    return-void
.end method

###### Class com.lxj.xpopup.util.XPopupUtils.AnonymousClass3.RunnableC02953 (com.lxj.xpopup.util.XPopupUtils$3$3)
.class Lcom/lxj/xpopup/util/XPopupUtils$3$3;
.super Ljava/lang/Object;
.source "XPopupUtils.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/util/XPopupUtils$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/util/XPopupUtils$3;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/util/XPopupUtils$3;)V
    .registers 2

    .line 434
    iput-object p1, p0, Lcom/lxj/xpopup/util/XPopupUtils$3$3;->this$0:Lcom/lxj/xpopup/util/XPopupUtils$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 437
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPopupUtils$3$3;->this$0:Lcom/lxj/xpopup/util/XPopupUtils$3;

    iget-object v0, v0, Lcom/lxj/xpopup/util/XPopupUtils$3;->val$context:Landroid/content/Context;

    const-string v1, "\u6ca1\u6709\u4fdd\u5b58\u6743\u9650\uff0c\u4fdd\u5b58\u529f\u80fd\u65e0\u6cd5\u4f7f\u7528\uff01"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

###### Class com.lxj.xpopup.util.XPopupUtils.AnonymousClass4 (com.lxj.xpopup.util.XPopupUtils$4)
.class synthetic Lcom/lxj/xpopup/util/XPopupUtils$4;
.super Ljava/lang/Object;
.source "XPopupUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lxj/xpopup/util/XPopupUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$lxj$xpopup$enums$ImageType:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 446
    invoke-static {}, Lcom/lxj/xpopup/enums/ImageType;->values()[Lcom/lxj/xpopup/enums/ImageType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/lxj/xpopup/util/XPopupUtils$4;->$SwitchMap$com$lxj$xpopup$enums$ImageType:[I

    :try_start_9
    sget-object v1, Lcom/lxj/xpopup/enums/ImageType;->GIF:Lcom/lxj/xpopup/enums/ImageType;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/ImageType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/lxj/xpopup/util/XPopupUtils$4;->$SwitchMap$com$lxj$xpopup$enums$ImageType:[I

    sget-object v1, Lcom/lxj/xpopup/enums/ImageType;->PNG:Lcom/lxj/xpopup/enums/ImageType;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/ImageType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcom/lxj/xpopup/util/XPopupUtils$4;->$SwitchMap$com$lxj$xpopup$enums$ImageType:[I

    sget-object v1, Lcom/lxj/xpopup/enums/ImageType;->PNG_A:Lcom/lxj/xpopup/enums/ImageType;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/ImageType;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Lcom/lxj/xpopup/util/XPopupUtils$4;->$SwitchMap$com$lxj$xpopup$enums$ImageType:[I

    sget-object v1, Lcom/lxj/xpopup/enums/ImageType;->WEBP:Lcom/lxj/xpopup/enums/ImageType;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/ImageType;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    :try_start_33
    sget-object v0, Lcom/lxj/xpopup/util/XPopupUtils$4;->$SwitchMap$com$lxj$xpopup$enums$ImageType:[I

    sget-object v1, Lcom/lxj/xpopup/enums/ImageType;->WEBP_A:Lcom/lxj/xpopup/enums/ImageType;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/ImageType;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_3e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_33 .. :try_end_3e} :catch_3e

    :catch_3e
    :try_start_3e
    sget-object v0, Lcom/lxj/xpopup/util/XPopupUtils$4;->$SwitchMap$com$lxj$xpopup$enums$ImageType:[I

    sget-object v1, Lcom/lxj/xpopup/enums/ImageType;->JPEG:Lcom/lxj/xpopup/enums/ImageType;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/ImageType;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_49
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3e .. :try_end_49} :catch_49

    :catch_49
    return-void
.end method
