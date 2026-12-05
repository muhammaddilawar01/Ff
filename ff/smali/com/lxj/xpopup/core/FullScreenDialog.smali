###### Class com.lxj.xpopup.core.FullScreenDialog (com.lxj.xpopup.core.FullScreenDialog)
.class public Lcom/lxj/xpopup/core/FullScreenDialog;
.super Landroid/app/Dialog;
.source "FullScreenDialog.java"


# instance fields
.field contentView:Lcom/lxj/xpopup/core/BasePopupView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 24
    sget v0, Lcom/lxj/xpopup/R$style;->_XPopup_TransparentDialog:I

    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    return-void
.end method

.method private getResNameById(I)Ljava/lang/String;
    .registers 3

    .line 168
    :try_start_0
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/FullScreenDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object p1
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_c} :catch_d

    return-object p1

    :catch_d
    const-string p1, ""

    return-object p1
.end method


# virtual methods
.method public autoSetStatusBarMode()V
    .registers 4

    .line 121
    iget-object v0, p0, Lcom/lxj/xpopup/core/FullScreenDialog;->contentView:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->hasStatusBar:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_16

    .line 122
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    return-void

    .line 127
    :cond_16
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_36

    .line 128
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 129
    invoke-virtual {v0}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v1

    .line 130
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/FullScreenDialog;->isActivityStatusBarLightMode()Z

    move-result v2

    if-eqz v2, :cond_31

    or-int/lit16 v1, v1, 0x2000

    goto :goto_33

    :cond_31
    and-int/lit16 v1, v1, -0x2001

    .line 136
    :goto_33
    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    :cond_36
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 5

    .line 182
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/FullScreenDialog;->isFuckVIVORoom()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 183
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-static {}, Lcom/lxj/xpopup/util/XPopupUtils;->getStatusBarHeight()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/view/MotionEvent;->setLocation(FF)V

    .line 185
    :cond_17
    invoke-super {p0, p1}, Landroid/app/Dialog;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public hideNavigationBar()V
    .registers 3

    .line 141
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 164
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getSystemUiVisibility()I

    move-result v1

    or-int/lit16 v1, v1, 0x1b02

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setSystemUiVisibility(I)V

    return-void
.end method

.method public isActivityStatusBarLightMode()Z
    .registers 4

    .line 96
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x0

    const/16 v2, 0x17

    if-lt v0, v2, :cond_20

    .line 97
    iget-object v0, p0, Lcom/lxj/xpopup/core/FullScreenDialog;->contentView:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/BasePopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 98
    invoke-virtual {v0}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v0

    and-int/lit16 v0, v0, 0x2000

    if-eqz v0, :cond_20

    const/4 v1, 0x1

    :cond_20
    return v1
.end method

.method public isFuckVIVORoom()Z
    .registers 6

    .line 91
    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    const-string v1, "X"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_19

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    const-string v3, "x"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_17

    goto :goto_19

    :cond_17
    const/4 v0, 0x0

    goto :goto_1a

    :cond_19
    :goto_19
    const/4 v0, 0x1

    .line 92
    :goto_1a
    invoke-static {}, Lcom/lxj/xpopup/util/FuckRomUtils;->isVivo()Z

    move-result v3

    if-eqz v3, :cond_2f

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1a

    if-eq v3, v4, :cond_2c

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1b

    if-ne v3, v4, :cond_2f

    :cond_2c
    if-nez v0, :cond_2f

    const/4 v1, 0x1

    :cond_2f
    return v1
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 6

    .line 29
    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    .line 30
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-eqz p1, :cond_12d

    iget-object p1, p0, Lcom/lxj/xpopup/core/FullScreenDialog;->contentView:Lcom/lxj/xpopup/core/BasePopupView;

    if-eqz p1, :cond_12d

    iget-object p1, p1, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    if-nez p1, :cond_13

    goto/16 :goto_12d

    .line 31
    :cond_13
    iget-object p1, p0, Lcom/lxj/xpopup/core/FullScreenDialog;->contentView:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object p1, p1, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-boolean p1, p1, Lcom/lxj/xpopup/core/PopupInfo;->enableShowWhenAppBackground:Z

    if-eqz p1, :cond_34

    .line 32
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1a

    if-lt p1, v0, :cond_2b

    .line 33
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x7f6

    invoke-virtual {p1, v0}, Landroid/view/Window;->setType(I)V

    goto :goto_34

    .line 35
    :cond_2b
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x7d3

    invoke-virtual {p1, v0}, Landroid/view/Window;->setType(I)V

    .line 38
    :cond_34
    :goto_34
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 40
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v1, v1, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    .line 41
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/high16 v0, 0x1000000

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setFlags(II)V

    .line 44
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x10

    invoke-virtual {p1, v0}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 47
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/FullScreenDialog;->isFuckVIVORoom()Z

    move-result p1

    const/4 v0, -0x1

    if-eqz p1, :cond_92

    .line 48
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-static {}, Lcom/lxj/xpopup/util/XPopupUtils;->getStatusBarHeight()I

    move-result v2

    neg-int v2, v2

    int-to-float v2, v2

    invoke-virtual {p1, v2}, Landroid/view/View;->setTranslationY(F)V

    .line 49
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/FullScreenDialog;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/lxj/xpopup/util/XPopupUtils;->getAppHeight(Landroid/content/Context;)I

    move-result v2

    .line 50
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/FullScreenDialog;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/lxj/xpopup/util/XPopupUtils;->getScreenHeight(Landroid/content/Context;)I

    move-result v3

    .line 49
    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-virtual {p1, v0, v2}, Landroid/view/Window;->setLayout(II)V

    goto :goto_ad

    .line 52
    :cond_92
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/FullScreenDialog;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/lxj/xpopup/util/XPopupUtils;->getAppHeight(Landroid/content/Context;)I

    move-result v2

    .line 53
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/FullScreenDialog;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/lxj/xpopup/util/XPopupUtils;->getScreenHeight(Landroid/content/Context;)I

    move-result v3

    .line 52
    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-virtual {p1, v0, v2}, Landroid/view/Window;->setLayout(II)V

    :goto_ad
    const/16 p1, 0x500

    .line 57
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 60
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/high16 v0, 0xc000000

    const/16 v2, 0x15

    const/16 v3, 0x13

    if-lt p1, v3, :cond_cc

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-ge p1, v2, :cond_cc

    const/4 p1, 0x1

    .line 61
    invoke-virtual {p0, v0, p1}, Lcom/lxj/xpopup/core/FullScreenDialog;->setWindowFlag(IZ)V

    .line 64
    :cond_cc
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p1, v2, :cond_f8

    .line 65
    invoke-virtual {p0, v0, v1}, Lcom/lxj/xpopup/core/FullScreenDialog;->setWindowFlag(IZ)V

    .line 66
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 67
    iget-object p1, p0, Lcom/lxj/xpopup/core/FullScreenDialog;->contentView:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object p1, p1, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget p1, p1, Lcom/lxj/xpopup/core/PopupInfo;->navigationBarColor:I

    if-eqz p1, :cond_ef

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    iget-object v0, p0, Lcom/lxj/xpopup/core/FullScreenDialog;->contentView:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->navigationBarColor:I

    invoke-virtual {p1, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 68
    :cond_ef
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/high16 v0, -0x80000000

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 70
    :cond_f8
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-ne p1, v3, :cond_105

    .line 71
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/high16 v0, 0x4000000

    invoke-virtual {p1, v0}, Landroid/view/Window;->clearFlags(I)V

    .line 75
    :cond_105
    iget-object p1, p0, Lcom/lxj/xpopup/core/FullScreenDialog;->contentView:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object p1, p1, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object p1, p1, Lcom/lxj/xpopup/core/PopupInfo;->hasNavigationBar:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_114

    .line 76
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/FullScreenDialog;->hideNavigationBar()V

    .line 78
    :cond_114
    iget-object p1, p0, Lcom/lxj/xpopup/core/FullScreenDialog;->contentView:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object p1, p1, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-boolean p1, p1, Lcom/lxj/xpopup/core/PopupInfo;->isRequestFocus:Z

    if-nez p1, :cond_125

    const/16 p1, 0x8

    .line 81
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, p1, p1}, Landroid/view/Window;->setFlags(II)V

    .line 85
    :cond_125
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/FullScreenDialog;->autoSetStatusBarMode()V

    .line 86
    iget-object p1, p0, Lcom/lxj/xpopup/core/FullScreenDialog;->contentView:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-virtual {p0, p1}, Lcom/lxj/xpopup/core/FullScreenDialog;->setContentView(Landroid/view/View;)V

    :cond_12d
    :goto_12d
    return-void
.end method

.method public passClick(Landroid/view/MotionEvent;)V
    .registers 3

    .line 189
    iget-object v0, p0, Lcom/lxj/xpopup/core/FullScreenDialog;->contentView:Lcom/lxj/xpopup/core/BasePopupView;

    if-eqz v0, :cond_17

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/BasePopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    instance-of v0, v0, Landroid/app/Activity;

    if-eqz v0, :cond_17

    .line 190
    iget-object v0, p0, Lcom/lxj/xpopup/core/FullScreenDialog;->contentView:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/BasePopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    :cond_17
    return-void
.end method

.method public setContent(Lcom/lxj/xpopup/core/BasePopupView;)Lcom/lxj/xpopup/core/FullScreenDialog;
    .registers 2

    .line 177
    iput-object p1, p0, Lcom/lxj/xpopup/core/FullScreenDialog;->contentView:Lcom/lxj/xpopup/core/BasePopupView;

    return-object p0
.end method

.method public setWindowFlag(IZ)V
    .registers 4

    .line 105
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    if-eqz p2, :cond_10

    .line 107
    iget p2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/2addr p1, p2

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    goto :goto_17

    .line 109
    :cond_10
    iget p2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    xor-int/lit8 p1, p1, -0x1

    and-int/2addr p1, p2

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 111
    :goto_17
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method
