###### Class com.lxj.xpopup.core.BasePopupView (com.lxj.xpopup.core.BasePopupView)
.class public abstract Lcom/lxj/xpopup/core/BasePopupView;
.super Landroid/widget/FrameLayout;
.source "BasePopupView.java"

# interfaces
.implements Landroidx/lifecycle/LifecycleObserver;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lxj/xpopup/core/BasePopupView$BackPressListener;,
        Lcom/lxj/xpopup/core/BasePopupView$ShowSoftInputTask;
    }
.end annotation


# instance fields
.field private attachTask:Ljava/lang/Runnable;

.field protected blurAnimator:Lcom/lxj/xpopup/animator/BlurAnimator;

.field public dialog:Lcom/lxj/xpopup/core/FullScreenDialog;

.field dismissWithRunnable:Ljava/lang/Runnable;

.field private doAfterDismissTask:Ljava/lang/Runnable;

.field private doAfterShowTask:Ljava/lang/Runnable;

.field private handler:Landroid/os/Handler;

.field private hasMoveUp:Z

.field private initTask:Ljava/lang/Runnable;

.field protected isCreated:Z

.field protected popupContentAnimator:Lcom/lxj/xpopup/animator/PopupAnimator;

.field public popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

.field public popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;

.field protected shadowBgAnimator:Lcom/lxj/xpopup/animator/ShadowBgAnimator;

.field private showSoftInputTask:Lcom/lxj/xpopup/core/BasePopupView$ShowSoftInputTask;

.field private touchSlop:I

.field private x:F

.field private y:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 5
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 54
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 50
    sget-object v0, Lcom/lxj/xpopup/enums/PopupStatus;->Dismiss:Lcom/lxj/xpopup/enums/PopupStatus;

    iput-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;

    const/4 v0, 0x0

    .line 51
    iput-boolean v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->isCreated:Z

    .line 52
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView;->handler:Landroid/os/Handler;

    .line 67
    iput-boolean v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->hasMoveUp:Z

    .line 109
    new-instance v1, Lcom/lxj/xpopup/core/BasePopupView$1;

    invoke-direct {v1, p0}, Lcom/lxj/xpopup/core/BasePopupView$1;-><init>(Lcom/lxj/xpopup/core/BasePopupView;)V

    iput-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView;->attachTask:Ljava/lang/Runnable;

    .line 180
    new-instance v1, Lcom/lxj/xpopup/core/BasePopupView$2;

    invoke-direct {v1, p0}, Lcom/lxj/xpopup/core/BasePopupView$2;-><init>(Lcom/lxj/xpopup/core/BasePopupView;)V

    iput-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView;->initTask:Ljava/lang/Runnable;

    .line 214
    new-instance v1, Lcom/lxj/xpopup/core/BasePopupView$3;

    invoke-direct {v1, p0}, Lcom/lxj/xpopup/core/BasePopupView$3;-><init>(Lcom/lxj/xpopup/core/BasePopupView;)V

    iput-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView;->doAfterShowTask:Ljava/lang/Runnable;

    .line 511
    new-instance v1, Lcom/lxj/xpopup/core/BasePopupView$6;

    invoke-direct {v1, p0}, Lcom/lxj/xpopup/core/BasePopupView$6;-><init>(Lcom/lxj/xpopup/core/BasePopupView;)V

    iput-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView;->doAfterDismissTask:Ljava/lang/Runnable;

    .line 55
    instance-of v1, p1, Landroid/app/Application;

    if-nez v1, :cond_5c

    .line 58
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v1

    iput v1, p0, Lcom/lxj/xpopup/core/BasePopupView;->touchSlop:I

    .line 59
    new-instance v1, Lcom/lxj/xpopup/animator/ShadowBgAnimator;

    invoke-direct {v1, p0}, Lcom/lxj/xpopup/animator/ShadowBgAnimator;-><init>(Landroid/view/View;)V

    iput-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView;->shadowBgAnimator:Lcom/lxj/xpopup/animator/ShadowBgAnimator;

    .line 61
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupLayoutId()I

    move-result v1

    invoke-virtual {p1, v1, p0, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    .line 63
    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 64
    invoke-virtual {p0, p1}, Lcom/lxj/xpopup/core/BasePopupView;->addView(Landroid/view/View;)V

    return-void

    .line 56
    :cond_5c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "XPopup\u7684Context\u5fc5\u987b\u662fActivity\u7c7b\u578b\uff01"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic access$000(Lcom/lxj/xpopup/core/BasePopupView;)V
    .registers 1

    .line 44
    invoke-direct {p0}, Lcom/lxj/xpopup/core/BasePopupView;->attachToHost()V

    return-void
.end method

.method static synthetic access$100(Lcom/lxj/xpopup/core/BasePopupView;)Z
    .registers 1

    .line 44
    iget-boolean p0, p0, Lcom/lxj/xpopup/core/BasePopupView;->hasMoveUp:Z

    return p0
.end method

.method static synthetic access$102(Lcom/lxj/xpopup/core/BasePopupView;Z)Z
    .registers 2

    .line 44
    iput-boolean p1, p0, Lcom/lxj/xpopup/core/BasePopupView;->hasMoveUp:Z

    return p1
.end method

.method static synthetic access$200(Lcom/lxj/xpopup/core/BasePopupView;)V
    .registers 1

    .line 44
    invoke-direct {p0}, Lcom/lxj/xpopup/core/BasePopupView;->detachFromHost()V

    return-void
.end method

.method private attachToHost()V
    .registers 3

    .line 148
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->dialog:Lcom/lxj/xpopup/core/FullScreenDialog;

    if-nez v0, :cond_13

    .line 149
    new-instance v0, Lcom/lxj/xpopup/core/FullScreenDialog;

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/lxj/xpopup/core/FullScreenDialog;-><init>(Landroid/content/Context;)V

    .line 150
    invoke-virtual {v0, p0}, Lcom/lxj/xpopup/core/FullScreenDialog;->setContent(Lcom/lxj/xpopup/core/BasePopupView;)Lcom/lxj/xpopup/core/FullScreenDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->dialog:Lcom/lxj/xpopup/core/FullScreenDialog;

    .line 152
    :cond_13
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    instance-of v0, v0, Landroidx/fragment/app/FragmentActivity;

    if-eqz v0, :cond_28

    .line 153
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroidx/lifecycle/Lifecycle;->addObserver(Landroidx/lifecycle/LifecycleObserver;)V

    .line 155
    :cond_28
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->dialog:Lcom/lxj/xpopup/core/FullScreenDialog;

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/FullScreenDialog;->show()V

    .line 156
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    if-eqz v0, :cond_3e

    .line 159
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getHostWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iput-object v1, v0, Lcom/lxj/xpopup/core/PopupInfo;->decorView:Landroid/view/ViewGroup;

    return-void

    .line 157
    :cond_3e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "\u5982\u679c\u5f39\u7a97\u5bf9\u8c61\u662f\u590d\u7528\u7684\uff0c\u5219\u4e0d\u8981\u8bbe\u7f6eisDestroyOnDismiss(true)"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private detachFromHost()V
    .registers 2

    .line 202
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->dialog:Lcom/lxj/xpopup/core/FullScreenDialog;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/FullScreenDialog;->dismiss()V

    :cond_7
    return-void
.end method

.method private passClickThrough(Landroid/view/MotionEvent;)V
    .registers 3

    .line 633
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->dialog:Lcom/lxj/xpopup/core/FullScreenDialog;

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    if-eqz v0, :cond_11

    iget-boolean v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->isClickThrough:Z

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->dialog:Lcom/lxj/xpopup/core/FullScreenDialog;

    invoke-virtual {v0, p1}, Lcom/lxj/xpopup/core/FullScreenDialog;->passClick(Landroid/view/MotionEvent;)V

    :cond_11
    return-void
.end method


# virtual methods
.method protected applyDarkTheme()V
    .registers 1

    return-void
.end method

.method protected applyLightTheme()V
    .registers 1

    return-void
.end method

.method protected beforeDismiss()V
    .registers 1

    return-void
.end method

.method public delayDismiss(J)V
    .registers 6

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gez v2, :cond_7

    move-wide p1, v0

    .line 491
    :cond_7
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/lxj/xpopup/core/BasePopupView$5;

    invoke-direct {v1, p0}, Lcom/lxj/xpopup/core/BasePopupView$5;-><init>(Lcom/lxj/xpopup/core/BasePopupView;)V

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public delayDismissWith(JLjava/lang/Runnable;)V
    .registers 4

    .line 500
    iput-object p3, p0, Lcom/lxj/xpopup/core/BasePopupView;->dismissWithRunnable:Ljava/lang/Runnable;

    .line 501
    invoke-virtual {p0, p1, p2}, Lcom/lxj/xpopup/core/BasePopupView;->delayDismiss(J)V

    return-void
.end method

.method public destroy()V
    .registers 3

    .line 590
    invoke-direct {p0}, Lcom/lxj/xpopup/core/BasePopupView;->detachFromHost()V

    .line 591
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->onDetachedFromWindow()V

    .line 592
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    if-eqz v0, :cond_23

    const/4 v1, 0x0

    .line 593
    iput-object v1, v0, Lcom/lxj/xpopup/core/PopupInfo;->atView:Landroid/view/View;

    .line 594
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object v1, v0, Lcom/lxj/xpopup/core/PopupInfo;->watchView:Landroid/view/View;

    .line 595
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object v1, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;

    .line 596
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object v1, v0, Lcom/lxj/xpopup/core/PopupInfo;->decorView:Landroid/view/ViewGroup;

    .line 597
    iput-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView;->dialog:Lcom/lxj/xpopup/core/FullScreenDialog;

    .line 598
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-boolean v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->isDestroyOnDismiss:Z

    if-eqz v0, :cond_23

    iput-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    .line 600
    :cond_23
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_3e

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    instance-of v0, v0, Landroidx/fragment/app/FragmentActivity;

    if-eqz v0, :cond_3e

    .line 601
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroidx/lifecycle/Lifecycle;->removeObserver(Landroidx/lifecycle/LifecycleObserver;)V

    :cond_3e
    return-void
.end method

.method public dismiss()V
    .registers 3

    .line 466
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView;->attachTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 467
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView;->initTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 468
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;

    sget-object v1, Lcom/lxj/xpopup/enums/PopupStatus;->Dismissing:Lcom/lxj/xpopup/enums/PopupStatus;

    if-eq v0, v1, :cond_3a

    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;

    sget-object v1, Lcom/lxj/xpopup/enums/PopupStatus;->Dismiss:Lcom/lxj/xpopup/enums/PopupStatus;

    if-ne v0, v1, :cond_1b

    goto :goto_3a

    .line 469
    :cond_1b
    sget-object v0, Lcom/lxj/xpopup/enums/PopupStatus;->Dismissing:Lcom/lxj/xpopup/enums/PopupStatus;

    iput-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;

    .line 470
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->clearFocus()V

    .line 471
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    if-eqz v0, :cond_31

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;

    if-eqz v0, :cond_31

    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;

    invoke-interface {v0, p0}, Lcom/lxj/xpopup/interfaces/XPopupCallback;->beforeDismiss(Lcom/lxj/xpopup/core/BasePopupView;)V

    .line 472
    :cond_31
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->beforeDismiss()V

    .line 473
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->doDismissAnimation()V

    .line 474
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->doAfterDismiss()V

    :cond_3a
    :goto_3a
    return-void
.end method

.method public dismissOrHideSoftInput()V
    .registers 2

    .line 267
    sget v0, Lcom/lxj/xpopup/util/KeyboardUtils;->sDecorViewInvisibleHeightPre:I

    if-nez v0, :cond_8

    .line 268
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->dismiss()V

    goto :goto_b

    .line 271
    :cond_8
    invoke-static {p0}, Lcom/lxj/xpopup/util/KeyboardUtils;->hideSoftInput(Landroid/view/View;)V

    :goto_b
    return-void
.end method

.method public dismissWith(Ljava/lang/Runnable;)V
    .registers 2

    .line 544
    iput-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView;->dismissWithRunnable:Ljava/lang/Runnable;

    .line 545
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->dismiss()V

    return-void
.end method

.method protected doAfterDismiss()V
    .registers 5

    .line 506
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    if-eqz v0, :cond_13

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->autoOpenSoftInput:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_13

    instance-of v0, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView;

    if-nez v0, :cond_13

    invoke-static {p0}, Lcom/lxj/xpopup/util/KeyboardUtils;->hideSoftInput(Landroid/view/View;)V

    .line 507
    :cond_13
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView;->doAfterDismissTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 508
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView;->doAfterDismissTask:Ljava/lang/Runnable;

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getAnimationDuration()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method protected doAfterShow()V
    .registers 5

    .line 210
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView;->doAfterShowTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 211
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView;->doAfterShowTask:Ljava/lang/Runnable;

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getAnimationDuration()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method protected doDismissAnimation()V
    .registers 2

    .line 398
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->hasShadowBg:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->hasBlurBg:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_1a

    .line 399
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->shadowBgAnimator:Lcom/lxj/xpopup/animator/ShadowBgAnimator;

    invoke-virtual {v0}, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->animateDismiss()V

    goto :goto_2b

    .line 400
    :cond_1a
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->hasBlurBg:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_2b

    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->blurAnimator:Lcom/lxj/xpopup/animator/BlurAnimator;

    if-eqz v0, :cond_2b

    .line 401
    invoke-virtual {v0}, Lcom/lxj/xpopup/animator/BlurAnimator;->animateDismiss()V

    .line 404
    :cond_2b
    :goto_2b
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupContentAnimator:Lcom/lxj/xpopup/animator/PopupAnimator;

    if-eqz v0, :cond_32

    .line 405
    invoke-virtual {v0}, Lcom/lxj/xpopup/animator/PopupAnimator;->animateDismiss()V

    :cond_32
    return-void
.end method

.method protected doShowAnimation()V
    .registers 2

    .line 384
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->hasShadowBg:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->hasBlurBg:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_1a

    .line 385
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->shadowBgAnimator:Lcom/lxj/xpopup/animator/ShadowBgAnimator;

    invoke-virtual {v0}, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->animateShow()V

    goto :goto_2b

    .line 386
    :cond_1a
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->hasBlurBg:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_2b

    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->blurAnimator:Lcom/lxj/xpopup/animator/BlurAnimator;

    if-eqz v0, :cond_2b

    .line 387
    invoke-virtual {v0}, Lcom/lxj/xpopup/animator/BlurAnimator;->animateShow()V

    .line 389
    :cond_2b
    :goto_2b
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupContentAnimator:Lcom/lxj/xpopup/animator/PopupAnimator;

    if-eqz v0, :cond_32

    .line 390
    invoke-virtual {v0}, Lcom/lxj/xpopup/animator/PopupAnimator;->animateShow()V

    :cond_32
    return-void
.end method

.method public focusAndProcessBackPress()V
    .registers 6

    .line 232
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    if-eqz v0, :cond_5a

    iget-boolean v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->isRequestFocus:Z

    if-eqz v0, :cond_5a

    const/4 v0, 0x1

    .line 233
    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/core/BasePopupView;->setFocusableInTouchMode(Z)V

    .line 234
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->requestFocus()Z

    .line 236
    new-instance v1, Lcom/lxj/xpopup/core/BasePopupView$BackPressListener;

    invoke-direct {v1, p0}, Lcom/lxj/xpopup/core/BasePopupView$BackPressListener;-><init>(Lcom/lxj/xpopup/core/BasePopupView;)V

    invoke-virtual {p0, v1}, Lcom/lxj/xpopup/core/BasePopupView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 237
    iget-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-boolean v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->autoFocusEditText:Z

    if-nez v1, :cond_20

    invoke-virtual {p0, p0}, Lcom/lxj/xpopup/core/BasePopupView;->showSoftInput(Landroid/view/View;)V

    .line 240
    :cond_20
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 241
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    invoke-static {v1, v2}, Lcom/lxj/xpopup/util/XPopupUtils;->findAllEditText(Ljava/util/ArrayList;Landroid/view/ViewGroup;)V

    const/4 v2, 0x0

    .line 242
    :goto_2f
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_5a

    .line 243
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/EditText;

    .line 244
    new-instance v4, Lcom/lxj/xpopup/core/BasePopupView$BackPressListener;

    invoke-direct {v4, p0}, Lcom/lxj/xpopup/core/BasePopupView$BackPressListener;-><init>(Lcom/lxj/xpopup/core/BasePopupView;)V

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    if-nez v2, :cond_57

    .line 245
    iget-object v4, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-boolean v4, v4, Lcom/lxj/xpopup/core/PopupInfo;->autoFocusEditText:Z

    if-eqz v4, :cond_57

    .line 246
    invoke-virtual {v3, v0}, Landroid/widget/EditText;->setFocusable(Z)V

    .line 247
    invoke-virtual {v3, v0}, Landroid/widget/EditText;->setFocusableInTouchMode(Z)V

    .line 248
    invoke-virtual {v3}, Landroid/widget/EditText;->requestFocus()Z

    .line 249
    invoke-virtual {p0, v3}, Lcom/lxj/xpopup/core/BasePopupView;->showSoftInput(Landroid/view/View;)V

    :cond_57
    add-int/lit8 v2, v2, 0x1

    goto :goto_2f

    :cond_5a
    return-void
.end method

.method protected genAnimatorByPopupType()Lcom/lxj/xpopup/animator/PopupAnimator;
    .registers 4

    .line 309
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    const/4 v1, 0x0

    if-eqz v0, :cond_5c

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->popupAnimation:Lcom/lxj/xpopup/enums/PopupAnimation;

    if-nez v0, :cond_a

    goto :goto_5c

    .line 310
    :cond_a
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$7;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I

    iget-object v2, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v2, v2, Lcom/lxj/xpopup/core/PopupInfo;->popupAnimation:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-virtual {v2}, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I

    move-result v2

    aget v0, v0, v2

    packed-switch v0, :pswitch_data_5e

    return-object v1

    .line 341
    :pswitch_1a
    new-instance v0, Lcom/lxj/xpopup/animator/EmptyAnimator;

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/lxj/xpopup/animator/EmptyAnimator;-><init>(Landroid/view/View;)V

    return-object v0

    .line 338
    :pswitch_24
    new-instance v0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v2, v2, Lcom/lxj/xpopup/core/PopupInfo;->popupAnimation:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-direct {v0, v1, v2}, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;-><init>(Landroid/view/View;Lcom/lxj/xpopup/enums/PopupAnimation;)V

    return-object v0

    .line 328
    :pswitch_32
    new-instance v0, Lcom/lxj/xpopup/animator/TranslateAnimator;

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v2, v2, Lcom/lxj/xpopup/core/PopupInfo;->popupAnimation:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-direct {v0, v1, v2}, Lcom/lxj/xpopup/animator/TranslateAnimator;-><init>(Landroid/view/View;Lcom/lxj/xpopup/enums/PopupAnimation;)V

    return-object v0

    .line 322
    :pswitch_40
    new-instance v0, Lcom/lxj/xpopup/animator/TranslateAlphaAnimator;

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v2, v2, Lcom/lxj/xpopup/core/PopupInfo;->popupAnimation:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-direct {v0, v1, v2}, Lcom/lxj/xpopup/animator/TranslateAlphaAnimator;-><init>(Landroid/view/View;Lcom/lxj/xpopup/enums/PopupAnimation;)V

    return-object v0

    .line 316
    :pswitch_4e
    new-instance v0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v2, v2, Lcom/lxj/xpopup/core/PopupInfo;->popupAnimation:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-direct {v0, v1, v2}, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;-><init>(Landroid/view/View;Lcom/lxj/xpopup/enums/PopupAnimation;)V

    return-object v0

    :cond_5c
    :goto_5c
    return-object v1

    nop

    :pswitch_data_5e
    .packed-switch 0x1
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_40
        :pswitch_40
        :pswitch_40
        :pswitch_40
        :pswitch_32
        :pswitch_32
        :pswitch_32
        :pswitch_32
        :pswitch_24
        :pswitch_24
        :pswitch_24
        :pswitch_24
        :pswitch_24
        :pswitch_24
        :pswitch_24
        :pswitch_24
        :pswitch_1a
    .end packed-switch
.end method

.method public getAnimationDuration()I
    .registers 4

    .line 423
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->popupAnimation:Lcom/lxj/xpopup/enums/PopupAnimation;

    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->NoAnimation:Lcom/lxj/xpopup/enums/PopupAnimation;

    const/16 v2, 0xa

    if-ne v0, v1, :cond_b

    goto :goto_10

    :cond_b
    invoke-static {}, Lcom/lxj/xpopup/XPopup;->getAnimationDuration()I

    move-result v0

    add-int/2addr v2, v0

    :goto_10
    return v2
.end method

.method public getHostWindow()Landroid/view/Window;
    .registers 2

    .line 206
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->dialog:Lcom/lxj/xpopup/core/FullScreenDialog;

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    return-object v0
.end method

.method protected getImplLayoutId()I
    .registers 2

    const/4 v0, -0x1

    return v0
.end method

.method protected getMaxHeight()I
    .registers 2

    .line 441
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->maxHeight:I

    return v0
.end method

.method protected getMaxWidth()I
    .registers 2

    .line 432
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->maxWidth:I

    return v0
.end method

.method protected getPopupAnimator()Lcom/lxj/xpopup/animator/PopupAnimator;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getPopupContentView()Landroid/view/View;
    .registers 2

    const/4 v0, 0x0

    .line 415
    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/core/BasePopupView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method protected getPopupHeight()I
    .registers 2

    .line 459
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->popupHeight:I

    return v0
.end method

.method public getPopupImplView()Landroid/view/View;
    .registers 3

    .line 419
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method protected abstract getPopupLayoutId()I
.end method

.method protected getPopupWidth()I
    .registers 2

    .line 450
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->popupWidth:I

    return v0
.end method

.method protected init()V
    .registers 5

    .line 167
    instance-of v0, p0, Lcom/lxj/xpopup/core/AttachPopupView;

    if-nez v0, :cond_15

    instance-of v0, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView;

    if-nez v0, :cond_15

    instance-of v0, p0, Lcom/lxj/xpopup/core/PositionPopupView;

    if-eqz v0, :cond_d

    goto :goto_15

    .line 169
    :cond_d
    iget-boolean v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->isCreated:Z

    if-nez v0, :cond_18

    .line 170
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->initPopupContent()V

    goto :goto_18

    .line 168
    :cond_15
    :goto_15
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->initPopupContent()V

    .line 172
    :cond_18
    :goto_18
    iget-boolean v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->isCreated:Z

    if-nez v0, :cond_2f

    const/4 v0, 0x1

    .line 173
    iput-boolean v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->isCreated:Z

    .line 174
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->onCreate()V

    .line 175
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;

    if-eqz v0, :cond_2f

    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;

    invoke-interface {v0, p0}, Lcom/lxj/xpopup/interfaces/XPopupCallback;->onCreated(Lcom/lxj/xpopup/core/BasePopupView;)V

    .line 177
    :cond_2f
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView;->initTask:Ljava/lang/Runnable;

    const-wide/16 v2, 0xa

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method protected initAnimator()V
    .registers 3

    .line 69
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 71
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->customAnimator:Lcom/lxj/xpopup/animator/PopupAnimator;

    if-eqz v0, :cond_1c

    .line 72
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->customAnimator:Lcom/lxj/xpopup/animator/PopupAnimator;

    iput-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupContentAnimator:Lcom/lxj/xpopup/animator/PopupAnimator;

    .line 73
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v1

    iput-object v1, v0, Lcom/lxj/xpopup/animator/PopupAnimator;->targetView:Landroid/view/View;

    goto :goto_2a

    .line 76
    :cond_1c
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->genAnimatorByPopupType()Lcom/lxj/xpopup/animator/PopupAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupContentAnimator:Lcom/lxj/xpopup/animator/PopupAnimator;

    if-nez v0, :cond_2a

    .line 78
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupAnimator()Lcom/lxj/xpopup/animator/PopupAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupContentAnimator:Lcom/lxj/xpopup/animator/PopupAnimator;

    .line 83
    :cond_2a
    :goto_2a
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->hasShadowBg:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_39

    .line 84
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->shadowBgAnimator:Lcom/lxj/xpopup/animator/ShadowBgAnimator;

    invoke-virtual {v0}, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->initAnimator()V

    .line 86
    :cond_39
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->hasBlurBg:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_6d

    .line 87
    new-instance v0, Lcom/lxj/xpopup/animator/BlurAnimator;

    invoke-direct {v0, p0}, Lcom/lxj/xpopup/animator/BlurAnimator;-><init>(Landroid/view/View;)V

    iput-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->blurAnimator:Lcom/lxj/xpopup/animator/BlurAnimator;

    .line 88
    iget-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->hasShadowBg:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    iput-boolean v1, v0, Lcom/lxj/xpopup/animator/BlurAnimator;->hasShadowBg:Z

    .line 89
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->blurAnimator:Lcom/lxj/xpopup/animator/BlurAnimator;

    invoke-static {p0}, Lcom/lxj/xpopup/util/XPopupUtils;->context2Activity(Landroid/view/View;)Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lcom/lxj/xpopup/util/XPopupUtils;->view2Bitmap(Landroid/view/View;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, v0, Lcom/lxj/xpopup/animator/BlurAnimator;->decorBitmap:Landroid/graphics/Bitmap;

    .line 90
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->blurAnimator:Lcom/lxj/xpopup/animator/BlurAnimator;

    invoke-virtual {v0}, Lcom/lxj/xpopup/animator/BlurAnimator;->initAnimator()V

    .line 92
    :cond_6d
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupContentAnimator:Lcom/lxj/xpopup/animator/PopupAnimator;

    if-eqz v0, :cond_74

    .line 93
    invoke-virtual {v0}, Lcom/lxj/xpopup/animator/PopupAnimator;->initAnimator()V

    :cond_74
    return-void
.end method

.method protected initPopupContent()V
    .registers 1

    return-void
.end method

.method public isDismiss()Z
    .registers 3

    .line 553
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;

    sget-object v1, Lcom/lxj/xpopup/enums/PopupStatus;->Dismiss:Lcom/lxj/xpopup/enums/PopupStatus;

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public isShow()Z
    .registers 3

    .line 549
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;

    sget-object v1, Lcom/lxj/xpopup/enums/PopupStatus;->Dismiss:Lcom/lxj/xpopup/enums/PopupStatus;

    if-eq v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method protected onCreate()V
    .registers 1

    return-void
.end method

.method public onDestroy()V
    .registers 1
    .annotation runtime Landroidx/lifecycle/OnLifecycleEvent;
        value = .enum Landroidx/lifecycle/Lifecycle$Event;->ON_DESTROY:Landroidx/lifecycle/Lifecycle$Event;
    .end annotation

    .line 586
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->destroy()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 3

    .line 607
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 608
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 609
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    if-eqz v0, :cond_64

    .line 610
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->decorView:Landroid/view/ViewGroup;

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->decorView:Landroid/view/ViewGroup;

    invoke-static {v0, p0}, Lcom/lxj/xpopup/util/KeyboardUtils;->removeLayoutChangeListener(Landroid/view/View;Lcom/lxj/xpopup/core/BasePopupView;)V

    .line 611
    :cond_18
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-boolean v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->isDestroyOnDismiss:Z

    if-eqz v0, :cond_64

    .line 612
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object v1, v0, Lcom/lxj/xpopup/core/PopupInfo;->atView:Landroid/view/View;

    .line 613
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object v1, v0, Lcom/lxj/xpopup/core/PopupInfo;->watchView:Landroid/view/View;

    .line 614
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object v1, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;

    .line 615
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object v1, v0, Lcom/lxj/xpopup/core/PopupInfo;->decorView:Landroid/view/ViewGroup;

    .line 616
    iput-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    .line 617
    iput-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView;->dialog:Lcom/lxj/xpopup/core/FullScreenDialog;

    .line 618
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    instance-of v0, v0, Landroidx/fragment/app/FragmentActivity;

    if-eqz v0, :cond_47

    .line 619
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroidx/lifecycle/Lifecycle;->removeObserver(Landroidx/lifecycle/LifecycleObserver;)V

    .line 621
    :cond_47
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->blurAnimator:Lcom/lxj/xpopup/animator/BlurAnimator;

    if-eqz v0, :cond_64

    iget-object v0, v0, Lcom/lxj/xpopup/animator/BlurAnimator;->decorBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_64

    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->blurAnimator:Lcom/lxj/xpopup/animator/BlurAnimator;

    iget-object v0, v0, Lcom/lxj/xpopup/animator/BlurAnimator;->decorBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_64

    .line 622
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->blurAnimator:Lcom/lxj/xpopup/animator/BlurAnimator;

    iget-object v0, v0, Lcom/lxj/xpopup/animator/BlurAnimator;->decorBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 623
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->blurAnimator:Lcom/lxj/xpopup/animator/BlurAnimator;

    iput-object v1, v0, Lcom/lxj/xpopup/animator/BlurAnimator;->decorBitmap:Landroid/graphics/Bitmap;

    .line 627
    :cond_64
    sget-object v0, Lcom/lxj/xpopup/enums/PopupStatus;->Dismiss:Lcom/lxj/xpopup/enums/PopupStatus;

    iput-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;

    .line 628
    iput-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView;->showSoftInputTask:Lcom/lxj/xpopup/core/BasePopupView$ShowSoftInputTask;

    const/4 v0, 0x0

    .line 629
    iput-boolean v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->hasMoveUp:Z

    return-void
.end method

.method protected onDismiss()V
    .registers 1

    return-void
.end method

.method protected onKeyboardHeightChange(I)V
    .registers 2

    return-void
.end method

.method protected onShow()V
    .registers 1

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 12

    .line 640
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 641
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 642
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 643
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-static {v2, v3, v0}, Lcom/lxj/xpopup/util/XPopupUtils;->isInRect(FFLandroid/graphics/Rect;)Z

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_8d

    .line 644
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_7e

    if-eq v0, v2, :cond_2c

    const/4 v3, 0x3

    if-eq v0, v3, :cond_2c

    goto :goto_8d

    .line 652
    :cond_2c
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v3, p0, Lcom/lxj/xpopup/core/BasePopupView;->x:F

    sub-float/2addr v0, v3

    .line 653
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    iget v4, p0, Lcom/lxj/xpopup/core/BasePopupView;->y:F

    sub-float/2addr v3, v4

    float-to-double v4, v0

    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    .line 654
    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    float-to-double v8, v3

    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v6

    add-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v3

    double-to-float v0, v3

    .line 655
    iget v3, p0, Lcom/lxj/xpopup/core/BasePopupView;->touchSlop:I

    int-to-float v3, v3

    cmpg-float v0, v0, v3

    if-gez v0, :cond_78

    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->isDismissOnTouchOutside:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_78

    .line 656
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->dismiss()V

    .line 657
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupImplView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 658
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-static {v0, v3, v1}, Lcom/lxj/xpopup/util/XPopupUtils;->isInRect(FFLandroid/graphics/Rect;)Z

    move-result v0

    if-nez v0, :cond_78

    .line 659
    invoke-direct {p0, p1}, Lcom/lxj/xpopup/core/BasePopupView;->passClickThrough(Landroid/view/MotionEvent;)V

    :cond_78
    const/4 p1, 0x0

    .line 662
    iput p1, p0, Lcom/lxj/xpopup/core/BasePopupView;->x:F

    .line 663
    iput p1, p0, Lcom/lxj/xpopup/core/BasePopupView;->y:F

    goto :goto_8d

    .line 646
    :cond_7e
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->x:F

    .line 647
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->y:F

    .line 648
    invoke-direct {p0, p1}, Lcom/lxj/xpopup/core/BasePopupView;->passClickThrough(Landroid/view/MotionEvent;)V

    :cond_8d
    :goto_8d
    return v2
.end method

.method public show()Lcom/lxj/xpopup/core/BasePopupView;
    .registers 3

    .line 98
    invoke-static {p0}, Lcom/lxj/xpopup/util/XPopupUtils;->context2Activity(Landroid/view/View;)Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_2a

    .line 99
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_2a

    .line 102
    :cond_d
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;

    sget-object v1, Lcom/lxj/xpopup/enums/PopupStatus;->Showing:Lcom/lxj/xpopup/enums/PopupStatus;

    if-ne v0, v1, :cond_14

    return-object p0

    .line 103
    :cond_14
    sget-object v0, Lcom/lxj/xpopup/enums/PopupStatus;->Showing:Lcom/lxj/xpopup/enums/PopupStatus;

    iput-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;

    .line 104
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->dialog:Lcom/lxj/xpopup/core/FullScreenDialog;

    if-eqz v0, :cond_23

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/FullScreenDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_23

    return-object p0

    .line 105
    :cond_23
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView;->attachTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_2a
    :goto_2a
    return-object p0
.end method

.method protected showSoftInput(Landroid/view/View;)V
    .registers 5

    .line 256
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->autoOpenSoftInput:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_24

    .line 257
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->showSoftInputTask:Lcom/lxj/xpopup/core/BasePopupView$ShowSoftInputTask;

    if-nez v0, :cond_16

    .line 258
    new-instance v0, Lcom/lxj/xpopup/core/BasePopupView$ShowSoftInputTask;

    invoke-direct {v0, p1}, Lcom/lxj/xpopup/core/BasePopupView$ShowSoftInputTask;-><init>(Landroid/view/View;)V

    iput-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->showSoftInputTask:Lcom/lxj/xpopup/core/BasePopupView$ShowSoftInputTask;

    goto :goto_1b

    .line 260
    :cond_16
    iget-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView;->handler:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 262
    :goto_1b
    iget-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->showSoftInputTask:Lcom/lxj/xpopup/core/BasePopupView$ShowSoftInputTask;

    const-wide/16 v1, 0xa

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_24
    return-void
.end method

.method public smartDismiss()V
    .registers 3

    .line 481
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/lxj/xpopup/core/BasePopupView$4;

    invoke-direct {v1, p0}, Lcom/lxj/xpopup/core/BasePopupView$4;-><init>(Lcom/lxj/xpopup/core/BasePopupView;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public toggle()V
    .registers 2

    .line 557
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->isShow()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 558
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->dismiss()V

    goto :goto_d

    .line 560
    :cond_a
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->show()Lcom/lxj/xpopup/core/BasePopupView;

    :goto_d
    return-void
.end method

###### Class com.lxj.xpopup.core.BasePopupView.AnonymousClass1 (com.lxj.xpopup.core.BasePopupView$1)
.class Lcom/lxj/xpopup/core/BasePopupView$1;
.super Ljava/lang/Object;
.source "BasePopupView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lxj/xpopup/core/BasePopupView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/core/BasePopupView;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/core/BasePopupView;)V
    .registers 2

    .line 109
    iput-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView$1;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 113
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$1;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-static {v0}, Lcom/lxj/xpopup/core/BasePopupView;->access$000(Lcom/lxj/xpopup/core/BasePopupView;)V

    .line 115
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$1;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/BasePopupView;->getHostWindow()Landroid/view/Window;

    move-result-object v0

    iget-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView$1;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    new-instance v2, Lcom/lxj/xpopup/core/BasePopupView$1$1;

    invoke-direct {v2, p0}, Lcom/lxj/xpopup/core/BasePopupView$1$1;-><init>(Lcom/lxj/xpopup/core/BasePopupView$1;)V

    invoke-static {v0, v1, v2}, Lcom/lxj/xpopup/util/KeyboardUtils;->registerSoftInputChangedListener(Landroid/view/Window;Lcom/lxj/xpopup/core/BasePopupView;Lcom/lxj/xpopup/util/KeyboardUtils$OnSoftInputChangedListener;)V

    .line 142
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$1;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/BasePopupView;->init()V

    return-void
.end method

###### Class com.lxj.xpopup.core.BasePopupView.AnonymousClass1.C02931 (com.lxj.xpopup.core.BasePopupView$1$1)
.class Lcom/lxj/xpopup/core/BasePopupView$1$1;
.super Ljava/lang/Object;
.source "BasePopupView.java"

# interfaces
.implements Lcom/lxj/xpopup/util/KeyboardUtils$OnSoftInputChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/core/BasePopupView$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/lxj/xpopup/core/BasePopupView$1;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/core/BasePopupView$1;)V
    .registers 2

    .line 115
    iput-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView$1$1;->this$1:Lcom/lxj/xpopup/core/BasePopupView$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSoftInputChanged(I)V
    .registers 4

    .line 118
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$1$1;->this$1:Lcom/lxj/xpopup/core/BasePopupView$1;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView$1;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-virtual {v0, p1}, Lcom/lxj/xpopup/core/BasePopupView;->onKeyboardHeightChange(I)V

    .line 119
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$1$1;->this$1:Lcom/lxj/xpopup/core/BasePopupView$1;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView$1;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    if-eqz v0, :cond_28

    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$1$1;->this$1:Lcom/lxj/xpopup/core/BasePopupView$1;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView$1;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;

    if-eqz v0, :cond_28

    .line 120
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$1$1;->this$1:Lcom/lxj/xpopup/core/BasePopupView$1;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView$1;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;

    iget-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView$1$1;->this$1:Lcom/lxj/xpopup/core/BasePopupView$1;

    iget-object v1, v1, Lcom/lxj/xpopup/core/BasePopupView$1;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-interface {v0, v1, p1}, Lcom/lxj/xpopup/interfaces/XPopupCallback;->onKeyBoardStateChanged(Lcom/lxj/xpopup/core/BasePopupView;I)V

    :cond_28
    if-nez p1, :cond_3a

    .line 123
    iget-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView$1$1;->this$1:Lcom/lxj/xpopup/core/BasePopupView$1;

    iget-object p1, p1, Lcom/lxj/xpopup/core/BasePopupView$1;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-static {p1}, Lcom/lxj/xpopup/util/XPopupUtils;->moveDown(Lcom/lxj/xpopup/core/BasePopupView;)V

    .line 124
    iget-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView$1$1;->this$1:Lcom/lxj/xpopup/core/BasePopupView$1;

    iget-object p1, p1, Lcom/lxj/xpopup/core/BasePopupView$1;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/lxj/xpopup/core/BasePopupView;->access$102(Lcom/lxj/xpopup/core/BasePopupView;Z)Z

    goto :goto_7a

    .line 126
    :cond_3a
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$1$1;->this$1:Lcom/lxj/xpopup/core/BasePopupView$1;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView$1;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-static {v0}, Lcom/lxj/xpopup/core/BasePopupView;->access$100(Lcom/lxj/xpopup/core/BasePopupView;)Z

    move-result v0

    if-eqz v0, :cond_45

    return-void

    .line 129
    :cond_45
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$1$1;->this$1:Lcom/lxj/xpopup/core/BasePopupView$1;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView$1;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    instance-of v0, v0, Lcom/lxj/xpopup/impl/FullScreenPopupView;

    if-eqz v0, :cond_58

    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$1$1;->this$1:Lcom/lxj/xpopup/core/BasePopupView$1;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView$1;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;

    sget-object v1, Lcom/lxj/xpopup/enums/PopupStatus;->Showing:Lcom/lxj/xpopup/enums/PopupStatus;

    if-ne v0, v1, :cond_58

    return-void

    .line 132
    :cond_58
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$1$1;->this$1:Lcom/lxj/xpopup/core/BasePopupView$1;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView$1;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    instance-of v0, v0, Lcom/lxj/xpopup/impl/PartShadowPopupView;

    if-eqz v0, :cond_6b

    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$1$1;->this$1:Lcom/lxj/xpopup/core/BasePopupView$1;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView$1;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;

    sget-object v1, Lcom/lxj/xpopup/enums/PopupStatus;->Showing:Lcom/lxj/xpopup/enums/PopupStatus;

    if-ne v0, v1, :cond_6b

    return-void

    .line 135
    :cond_6b
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$1$1;->this$1:Lcom/lxj/xpopup/core/BasePopupView$1;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView$1;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-static {p1, v0}, Lcom/lxj/xpopup/util/XPopupUtils;->moveUpToKeyboard(ILcom/lxj/xpopup/core/BasePopupView;)V

    .line 136
    iget-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView$1$1;->this$1:Lcom/lxj/xpopup/core/BasePopupView$1;

    iget-object p1, p1, Lcom/lxj/xpopup/core/BasePopupView$1;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/lxj/xpopup/core/BasePopupView;->access$102(Lcom/lxj/xpopup/core/BasePopupView;Z)Z

    :goto_7a
    return-void
.end method

###### Class com.lxj.xpopup.core.BasePopupView.AnonymousClass2 (com.lxj.xpopup.core.BasePopupView$2)
.class Lcom/lxj/xpopup/core/BasePopupView$2;
.super Ljava/lang/Object;
.source "BasePopupView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lxj/xpopup/core/BasePopupView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/core/BasePopupView;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/core/BasePopupView;)V
    .registers 2

    .line 180
    iput-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView$2;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 183
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$2;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->dialog:Lcom/lxj/xpopup/core/FullScreenDialog;

    if-eqz v0, :cond_42

    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$2;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/BasePopupView;->getHostWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_f

    goto :goto_42

    .line 184
    :cond_f
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$2;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;

    if-eqz v0, :cond_22

    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$2;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;

    iget-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView$2;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-interface {v0, v1}, Lcom/lxj/xpopup/interfaces/XPopupCallback;->beforeShow(Lcom/lxj/xpopup/core/BasePopupView;)V

    .line 185
    :cond_22
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$2;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/BasePopupView;->focusAndProcessBackPress()V

    .line 188
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$2;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    instance-of v1, v0, Lcom/lxj/xpopup/core/AttachPopupView;

    if-nez v1, :cond_42

    instance-of v1, v0, Lcom/lxj/xpopup/core/PositionPopupView;

    if-nez v1, :cond_42

    instance-of v1, v0, Lcom/lxj/xpopup/impl/PartShadowPopupView;

    if-nez v1, :cond_42

    .line 191
    invoke-virtual {v0}, Lcom/lxj/xpopup/core/BasePopupView;->initAnimator()V

    .line 194
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$2;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/BasePopupView;->doShowAnimation()V

    .line 196
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$2;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/BasePopupView;->doAfterShow()V

    :cond_42
    :goto_42
    return-void
.end method

###### Class com.lxj.xpopup.core.BasePopupView.AnonymousClass3 (com.lxj.xpopup.core.BasePopupView$3)
.class Lcom/lxj/xpopup/core/BasePopupView$3;
.super Ljava/lang/Object;
.source "BasePopupView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lxj/xpopup/core/BasePopupView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/core/BasePopupView;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/core/BasePopupView;)V
    .registers 2

    .line 214
    iput-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView$3;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 217
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$3;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    sget-object v1, Lcom/lxj/xpopup/enums/PopupStatus;->Show:Lcom/lxj/xpopup/enums/PopupStatus;

    iput-object v1, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;

    .line 218
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$3;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/BasePopupView;->onShow()V

    .line 220
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$3;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$3;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;

    if-eqz v0, :cond_24

    .line 221
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$3;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;

    iget-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView$3;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-interface {v0, v1}, Lcom/lxj/xpopup/interfaces/XPopupCallback;->onShow(Lcom/lxj/xpopup/core/BasePopupView;)V

    .line 223
    :cond_24
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$3;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/BasePopupView;->getHostWindow()Landroid/view/Window;

    move-result-object v0

    invoke-static {v0}, Lcom/lxj/xpopup/util/XPopupUtils;->getDecorViewInvisibleHeight(Landroid/view/Window;)I

    move-result v0

    if-lez v0, :cond_47

    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$3;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-static {v0}, Lcom/lxj/xpopup/core/BasePopupView;->access$100(Lcom/lxj/xpopup/core/BasePopupView;)Z

    move-result v0

    if-nez v0, :cond_47

    .line 224
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$3;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/BasePopupView;->getHostWindow()Landroid/view/Window;

    move-result-object v0

    invoke-static {v0}, Lcom/lxj/xpopup/util/XPopupUtils;->getDecorViewInvisibleHeight(Landroid/view/Window;)I

    move-result v0

    iget-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView$3;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-static {v0, v1}, Lcom/lxj/xpopup/util/XPopupUtils;->moveUpToKeyboard(ILcom/lxj/xpopup/core/BasePopupView;)V

    :cond_47
    return-void
.end method

###### Class com.lxj.xpopup.core.BasePopupView.AnonymousClass4 (com.lxj.xpopup.core.BasePopupView$4)
.class Lcom/lxj/xpopup/core/BasePopupView$4;
.super Ljava/lang/Object;
.source "BasePopupView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/core/BasePopupView;->smartDismiss()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/core/BasePopupView;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/core/BasePopupView;)V
    .registers 2

    .line 481
    iput-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView$4;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 484
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$4;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-static {}, Lcom/lxj/xpopup/XPopup;->getAnimationDuration()I

    move-result v1

    add-int/lit8 v1, v1, 0x32

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/lxj/xpopup/core/BasePopupView;->delayDismiss(J)V

    return-void
.end method

###### Class com.lxj.xpopup.core.BasePopupView.AnonymousClass5 (com.lxj.xpopup.core.BasePopupView$5)
.class Lcom/lxj/xpopup/core/BasePopupView$5;
.super Ljava/lang/Object;
.source "BasePopupView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/core/BasePopupView;->delayDismiss(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/core/BasePopupView;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/core/BasePopupView;)V
    .registers 2

    .line 491
    iput-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView$5;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 494
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$5;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/BasePopupView;->dismiss()V

    return-void
.end method

###### Class com.lxj.xpopup.core.BasePopupView.AnonymousClass6 (com.lxj.xpopup.core.BasePopupView$6)
.class Lcom/lxj/xpopup/core/BasePopupView$6;
.super Ljava/lang/Object;
.source "BasePopupView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lxj/xpopup/core/BasePopupView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/core/BasePopupView;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/core/BasePopupView;)V
    .registers 2

    .line 511
    iput-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 514
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    if-nez v0, :cond_7

    return-void

    .line 515
    :cond_7
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->autoOpenSoftInput:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    instance-of v1, v0, Lcom/lxj/xpopup/impl/PartShadowPopupView;

    if-eqz v1, :cond_1c

    invoke-static {v0}, Lcom/lxj/xpopup/util/KeyboardUtils;->hideSoftInput(Landroid/view/View;)V

    .line 516
    :cond_1c
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/BasePopupView;->onDismiss()V

    const/4 v0, 0x0

    .line 517
    sput-object v0, Lcom/lxj/xpopup/XPopup;->longClickPoint:Landroid/graphics/PointF;

    .line 518
    iget-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object v1, v1, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;

    if-eqz v1, :cond_37

    .line 519
    iget-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object v1, v1, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;

    iget-object v2, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-interface {v1, v2}, Lcom/lxj/xpopup/interfaces/XPopupCallback;->onDismiss(Lcom/lxj/xpopup/core/BasePopupView;)V

    .line 521
    :cond_37
    iget-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object v1, v1, Lcom/lxj/xpopup/core/BasePopupView;->dismissWithRunnable:Ljava/lang/Runnable;

    if-eqz v1, :cond_48

    .line 522
    iget-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object v1, v1, Lcom/lxj/xpopup/core/BasePopupView;->dismissWithRunnable:Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 523
    iget-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    iput-object v0, v1, Lcom/lxj/xpopup/core/BasePopupView;->dismissWithRunnable:Ljava/lang/Runnable;

    .line 525
    :cond_48
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    sget-object v1, Lcom/lxj/xpopup/enums/PopupStatus;->Dismiss:Lcom/lxj/xpopup/enums/PopupStatus;

    iput-object v1, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;

    .line 527
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-boolean v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->isRequestFocus:Z

    if-eqz v0, :cond_74

    .line 529
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->decorView:Landroid/view/ViewGroup;

    if-eqz v0, :cond_74

    .line 530
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->decorView:Landroid/view/ViewGroup;

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_74

    const/4 v1, 0x1

    .line 532
    invoke-virtual {v0, v1}, Landroid/view/View;->setFocusable(Z)V

    .line 533
    invoke-virtual {v0, v1}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    .line 538
    :cond_74
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-static {v0}, Lcom/lxj/xpopup/core/BasePopupView;->access$200(Lcom/lxj/xpopup/core/BasePopupView;)V

    return-void
.end method

###### Class com.lxj.xpopup.core.BasePopupView.AnonymousClass7 (com.lxj.xpopup.core.BasePopupView$7)
.class synthetic Lcom/lxj/xpopup/core/BasePopupView$7;
.super Ljava/lang/Object;
.source "BasePopupView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lxj/xpopup/core/BasePopupView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 310
    invoke-static {}, Lcom/lxj/xpopup/enums/PopupAnimation;->values()[Lcom/lxj/xpopup/enums/PopupAnimation;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/lxj/xpopup/core/BasePopupView$7;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I

    :try_start_9
    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScaleAlphaFromCenter:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$7;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I

    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScaleAlphaFromLeftTop:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$7;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I

    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScaleAlphaFromRightTop:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$7;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I

    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScaleAlphaFromLeftBottom:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    :try_start_33
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$7;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I

    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScaleAlphaFromRightBottom:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_3e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_33 .. :try_end_3e} :catch_3e

    :catch_3e
    :try_start_3e
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$7;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I

    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->TranslateAlphaFromLeft:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_49
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3e .. :try_end_49} :catch_49

    :catch_49
    :try_start_49
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$7;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I

    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->TranslateAlphaFromTop:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_54
    .catch Ljava/lang/NoSuchFieldError; {:try_start_49 .. :try_end_54} :catch_54

    :catch_54
    :try_start_54
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$7;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I

    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->TranslateAlphaFromRight:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I

    move-result v1

    const/16 v2, 0x8

    aput v2, v0, v1
    :try_end_60
    .catch Ljava/lang/NoSuchFieldError; {:try_start_54 .. :try_end_60} :catch_60

    :catch_60
    :try_start_60
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$7;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I

    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->TranslateAlphaFromBottom:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I

    move-result v1

    const/16 v2, 0x9

    aput v2, v0, v1
    :try_end_6c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_60 .. :try_end_6c} :catch_6c

    :catch_6c
    :try_start_6c
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$7;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I

    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->TranslateFromLeft:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I

    move-result v1

    const/16 v2, 0xa

    aput v2, v0, v1
    :try_end_78
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6c .. :try_end_78} :catch_78

    :catch_78
    :try_start_78
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$7;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I

    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->TranslateFromTop:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I

    move-result v1

    const/16 v2, 0xb

    aput v2, v0, v1
    :try_end_84
    .catch Ljava/lang/NoSuchFieldError; {:try_start_78 .. :try_end_84} :catch_84

    :catch_84
    :try_start_84
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$7;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I

    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->TranslateFromRight:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I

    move-result v1

    const/16 v2, 0xc

    aput v2, v0, v1
    :try_end_90
    .catch Ljava/lang/NoSuchFieldError; {:try_start_84 .. :try_end_90} :catch_90

    :catch_90
    :try_start_90
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$7;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I

    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->TranslateFromBottom:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I

    move-result v1

    const/16 v2, 0xd

    aput v2, v0, v1
    :try_end_9c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_90 .. :try_end_9c} :catch_9c

    :catch_9c
    :try_start_9c
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$7;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I

    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScrollAlphaFromLeft:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I

    move-result v1

    const/16 v2, 0xe

    aput v2, v0, v1
    :try_end_a8
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9c .. :try_end_a8} :catch_a8

    :catch_a8
    :try_start_a8
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$7;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I

    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScrollAlphaFromLeftTop:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I

    move-result v1

    const/16 v2, 0xf

    aput v2, v0, v1
    :try_end_b4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a8 .. :try_end_b4} :catch_b4

    :catch_b4
    :try_start_b4
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$7;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I

    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScrollAlphaFromTop:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I

    move-result v1

    const/16 v2, 0x10

    aput v2, v0, v1
    :try_end_c0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_b4 .. :try_end_c0} :catch_c0

    :catch_c0
    :try_start_c0
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$7;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I

    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScrollAlphaFromRightTop:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I

    move-result v1

    const/16 v2, 0x11

    aput v2, v0, v1
    :try_end_cc
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c0 .. :try_end_cc} :catch_cc

    :catch_cc
    :try_start_cc
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$7;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I

    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScrollAlphaFromRight:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I

    move-result v1

    const/16 v2, 0x12

    aput v2, v0, v1
    :try_end_d8
    .catch Ljava/lang/NoSuchFieldError; {:try_start_cc .. :try_end_d8} :catch_d8

    :catch_d8
    :try_start_d8
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$7;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I

    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScrollAlphaFromRightBottom:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I

    move-result v1

    const/16 v2, 0x13

    aput v2, v0, v1
    :try_end_e4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_d8 .. :try_end_e4} :catch_e4

    :catch_e4
    :try_start_e4
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$7;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I

    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScrollAlphaFromBottom:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I

    move-result v1

    const/16 v2, 0x14

    aput v2, v0, v1
    :try_end_f0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_e4 .. :try_end_f0} :catch_f0

    :catch_f0
    :try_start_f0
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$7;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I

    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScrollAlphaFromLeftBottom:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I

    move-result v1

    const/16 v2, 0x15

    aput v2, v0, v1
    :try_end_fc
    .catch Ljava/lang/NoSuchFieldError; {:try_start_f0 .. :try_end_fc} :catch_fc

    :catch_fc
    :try_start_fc
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$7;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I

    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->NoAnimation:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I

    move-result v1

    const/16 v2, 0x16

    aput v2, v0, v1
    :try_end_108
    .catch Ljava/lang/NoSuchFieldError; {:try_start_fc .. :try_end_108} :catch_108

    :catch_108
    return-void
.end method

###### Class com.lxj.xpopup.core.BasePopupView.BackPressListener (com.lxj.xpopup.core.BasePopupView$BackPressListener)
.class Lcom/lxj/xpopup/core/BasePopupView$BackPressListener;
.super Ljava/lang/Object;
.source "BasePopupView.java"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lxj/xpopup/core/BasePopupView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "BackPressListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/core/BasePopupView;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/core/BasePopupView;)V
    .registers 2

    .line 291
    iput-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView$BackPressListener;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .registers 4

    const/4 p1, 0x4

    if-ne p2, p1, :cond_38

    .line 294
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_38

    iget-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView$BackPressListener;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object p1, p1, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    if-eqz p1, :cond_38

    .line 295
    iget-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView$BackPressListener;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object p1, p1, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object p1, p1, Lcom/lxj/xpopup/core/PopupInfo;->isDismissOnBackPressed:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_37

    iget-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView$BackPressListener;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object p1, p1, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object p1, p1, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;

    if-eqz p1, :cond_32

    iget-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView$BackPressListener;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object p1, p1, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object p1, p1, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;

    iget-object p3, p0, Lcom/lxj/xpopup/core/BasePopupView$BackPressListener;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    .line 296
    invoke-interface {p1, p3}, Lcom/lxj/xpopup/interfaces/XPopupCallback;->onBackPressed(Lcom/lxj/xpopup/core/BasePopupView;)Z

    move-result p1

    if-nez p1, :cond_37

    .line 297
    :cond_32
    iget-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView$BackPressListener;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-virtual {p1}, Lcom/lxj/xpopup/core/BasePopupView;->dismissOrHideSoftInput()V

    :cond_37
    return p2

    :cond_38
    const/4 p1, 0x0

    return p1
.end method

###### Class com.lxj.xpopup.core.BasePopupView.ShowSoftInputTask (com.lxj.xpopup.core.BasePopupView$ShowSoftInputTask)
.class Lcom/lxj/xpopup/core/BasePopupView$ShowSoftInputTask;
.super Ljava/lang/Object;
.source "BasePopupView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lxj/xpopup/core/BasePopupView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ShowSoftInputTask"
.end annotation


# instance fields
.field focusView:Landroid/view/View;

.field isDone:Z


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 3

    .line 278
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 276
    iput-boolean v0, p0, Lcom/lxj/xpopup/core/BasePopupView$ShowSoftInputTask;->isDone:Z

    .line 279
    iput-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView$ShowSoftInputTask;->focusView:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 284
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$ShowSoftInputTask;->focusView:Landroid/view/View;

    if-eqz v0, :cond_e

    iget-boolean v1, p0, Lcom/lxj/xpopup/core/BasePopupView$ShowSoftInputTask;->isDone:Z

    if-nez v1, :cond_e

    const/4 v1, 0x1

    .line 285
    iput-boolean v1, p0, Lcom/lxj/xpopup/core/BasePopupView$ShowSoftInputTask;->isDone:Z

    .line 286
    invoke-static {v0}, Lcom/lxj/xpopup/util/KeyboardUtils;->showSoftInput(Landroid/view/View;)V

    :cond_e
    return-void
.end method
