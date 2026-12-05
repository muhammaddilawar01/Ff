###### Class com.lxj.xpopup.core.DrawerPopupView (com.lxj.xpopup.core.DrawerPopupView)
.class public abstract Lcom/lxj/xpopup/core/DrawerPopupView;
.super Lcom/lxj/xpopup/core/BasePopupView;
.source "DrawerPopupView.java"


# instance fields
.field public argbEvaluator:Landroid/animation/ArgbEvaluator;

.field currColor:I

.field defaultColor:I

.field protected drawerContentContainer:Landroid/widget/FrameLayout;

.field protected drawerLayout:Lcom/lxj/xpopup/widget/PopupDrawerLayout;

.field mFraction:F

.field paint:Landroid/graphics/Paint;

.field shadowRect:Landroid/graphics/Rect;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 5
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 32
    invoke-direct {p0, p1}, Lcom/lxj/xpopup/core/BasePopupView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 30
    iput p1, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->mFraction:F

    .line 80
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->paint:Landroid/graphics/Paint;

    .line 82
    new-instance p1, Landroid/animation/ArgbEvaluator;

    invoke-direct {p1}, Landroid/animation/ArgbEvaluator;-><init>()V

    iput-object p1, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->argbEvaluator:Landroid/animation/ArgbEvaluator;

    const/4 p1, 0x0

    .line 83
    iput p1, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->currColor:I

    .line 84
    iput p1, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->defaultColor:I

    .line 33
    sget v0, Lcom/lxj/xpopup/R$id;->drawerLayout:I

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/core/DrawerPopupView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/lxj/xpopup/widget/PopupDrawerLayout;

    iput-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->drawerLayout:Lcom/lxj/xpopup/widget/PopupDrawerLayout;

    .line 34
    sget v0, Lcom/lxj/xpopup/R$id;->drawerContentContainer:I

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/core/DrawerPopupView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->drawerContentContainer:Landroid/widget/FrameLayout;

    .line 35
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/DrawerPopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/DrawerPopupView;->getImplLayoutId()I

    move-result v1

    iget-object v2, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->drawerContentContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1, v2, p1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 36
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->drawerContentContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$001(Lcom/lxj/xpopup/core/DrawerPopupView;)V
    .registers 1

    .line 27
    invoke-super {p0}, Lcom/lxj/xpopup/core/BasePopupView;->doAfterShow()V

    return-void
.end method


# virtual methods
.method public dismiss()V
    .registers 3

    .line 132
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;

    sget-object v1, Lcom/lxj/xpopup/enums/PopupStatus;->Dismissing:Lcom/lxj/xpopup/enums/PopupStatus;

    if-ne v0, v1, :cond_7

    return-void

    .line 133
    :cond_7
    sget-object v0, Lcom/lxj/xpopup/enums/PopupStatus;->Dismissing:Lcom/lxj/xpopup/enums/PopupStatus;

    iput-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;

    .line 134
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->autoOpenSoftInput:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-static {p0}, Lcom/lxj/xpopup/util/KeyboardUtils;->hideSoftInput(Landroid/view/View;)V

    .line 135
    :cond_18
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/DrawerPopupView;->clearFocus()V

    const/4 v0, 0x0

    .line 136
    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/core/DrawerPopupView;->doStatusBarColorTransform(Z)V

    .line 138
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->drawerLayout:Lcom/lxj/xpopup/widget/PopupDrawerLayout;

    invoke-virtual {v0}, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->close()V

    return-void
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 7

    .line 87
    invoke-super {p0, p1}, Lcom/lxj/xpopup/core/BasePopupView;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 88
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->hasStatusBarShadow:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_47

    .line 89
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->shadowRect:Landroid/graphics/Rect;

    if-nez v0, :cond_21

    .line 90
    new-instance v0, Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/DrawerPopupView;->getMeasuredWidth()I

    move-result v1

    invoke-static {}, Lcom/lxj/xpopup/util/XPopupUtils;->getStatusBarHeight()I

    move-result v2

    const/4 v3, 0x0

    invoke-direct {v0, v3, v3, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->shadowRect:Landroid/graphics/Rect;

    .line 92
    :cond_21
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->paint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->argbEvaluator:Landroid/animation/ArgbEvaluator;

    iget v2, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->mFraction:F

    iget v3, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->defaultColor:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    sget v4, Lcom/lxj/xpopup/XPopup;->statusBarShadowColor:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v2, v3, v4}, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 93
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->shadowRect:Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :cond_47
    return-void
.end method

.method protected doAfterShow()V
    .registers 1

    return-void
.end method

.method public doDismissAnimation()V
    .registers 1

    return-void
.end method

.method public doShowAnimation()V
    .registers 2

    .line 117
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->drawerLayout:Lcom/lxj/xpopup/widget/PopupDrawerLayout;

    invoke-virtual {v0}, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->open()V

    const/4 v0, 0x1

    .line 118
    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/core/DrawerPopupView;->doStatusBarColorTransform(Z)V

    return-void
.end method

.method public doStatusBarColorTransform(Z)V
    .registers 6

    .line 97
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->hasStatusBarShadow:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_3f

    .line 99
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->argbEvaluator:Landroid/animation/ArgbEvaluator;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    if-eqz p1, :cond_14

    const/4 v3, 0x0

    goto :goto_16

    .line 100
    :cond_14
    sget v3, Lcom/lxj/xpopup/XPopup;->statusBarShadowColor:I

    :goto_16
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v3, 0x1

    if-eqz p1, :cond_21

    .line 101
    sget v2, Lcom/lxj/xpopup/XPopup;->statusBarShadowColor:I

    :cond_21
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v1, v3

    .line 99
    invoke-static {v0, v1}, Landroid/animation/ValueAnimator;->ofObject(Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/ValueAnimator;

    move-result-object p1

    .line 102
    new-instance v0, Lcom/lxj/xpopup/core/DrawerPopupView$2;

    invoke-direct {v0, p0}, Lcom/lxj/xpopup/core/DrawerPopupView$2;-><init>(Lcom/lxj/xpopup/core/DrawerPopupView;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 109
    invoke-static {}, Lcom/lxj/xpopup/XPopup;->getAnimationDuration()I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    :cond_3f
    return-void
.end method

.method public getAnimationDuration()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method protected getPopupAnimator()Lcom/lxj/xpopup/animator/PopupAnimator;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getPopupImplView()Landroid/view/View;
    .registers 3

    .line 41
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->drawerContentContainer:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method protected getPopupLayoutId()I
    .registers 2

    .line 46
    sget v0, Lcom/lxj/xpopup/R$layout;->_xpopup_drawer_popup_view:I

    return v0
.end method

.method protected initPopupContent()V
    .registers 3

    .line 51
    invoke-super {p0}, Lcom/lxj/xpopup/core/BasePopupView;->initPopupContent()V

    .line 52
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->drawerLayout:Lcom/lxj/xpopup/widget/PopupDrawerLayout;

    iget-object v1, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->hasShadowBg:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    iput-boolean v1, v0, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->enableShadow:Z

    .line 53
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->drawerLayout:Lcom/lxj/xpopup/widget/PopupDrawerLayout;

    iget-object v1, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->isDismissOnTouchOutside:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    iput-boolean v1, v0, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->isDismissOnTouchOutside:Z

    .line 54
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->drawerLayout:Lcom/lxj/xpopup/widget/PopupDrawerLayout;

    new-instance v1, Lcom/lxj/xpopup/core/DrawerPopupView$1;

    invoke-direct {v1, p0}, Lcom/lxj/xpopup/core/DrawerPopupView$1;-><init>(Lcom/lxj/xpopup/core/DrawerPopupView;)V

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->setOnCloseListener(Lcom/lxj/xpopup/widget/PopupDrawerLayout$OnCloseListener;)V

    .line 74
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/DrawerPopupView;->getPopupImplView()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->offsetX:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationX(F)V

    .line 75
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/DrawerPopupView;->getPopupImplView()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->offsetY:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 76
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->drawerLayout:Lcom/lxj/xpopup/widget/PopupDrawerLayout;

    iget-object v1, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->popupPosition:Lcom/lxj/xpopup/enums/PopupPosition;

    if-nez v1, :cond_48

    sget-object v1, Lcom/lxj/xpopup/enums/PopupPosition;->Left:Lcom/lxj/xpopup/enums/PopupPosition;

    goto :goto_4c

    :cond_48
    iget-object v1, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->popupPosition:Lcom/lxj/xpopup/enums/PopupPosition;

    :goto_4c
    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->setDrawerPosition(Lcom/lxj/xpopup/enums/PopupPosition;)V

    .line 77
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->drawerLayout:Lcom/lxj/xpopup/widget/PopupDrawerLayout;

    iget-object v1, p0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->enableDrag:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    iput-boolean v1, v0, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->enableDrag:Z

    return-void
.end method

###### Class com.lxj.xpopup.core.DrawerPopupView.AnonymousClass1 (com.lxj.xpopup.core.DrawerPopupView$1)
.class Lcom/lxj/xpopup/core/DrawerPopupView$1;
.super Ljava/lang/Object;
.source "DrawerPopupView.java"

# interfaces
.implements Lcom/lxj/xpopup/widget/PopupDrawerLayout$OnCloseListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/core/DrawerPopupView;->initPopupContent()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/core/DrawerPopupView;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/core/DrawerPopupView;)V
    .registers 2

    .line 54
    iput-object p1, p0, Lcom/lxj/xpopup/core/DrawerPopupView$1;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClose()V
    .registers 3

    .line 57
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView$1;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/DrawerPopupView;->beforeDismiss()V

    .line 58
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView$1;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView$1;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;

    iget-object v1, p0, Lcom/lxj/xpopup/core/DrawerPopupView$1;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;

    invoke-interface {v0, v1}, Lcom/lxj/xpopup/interfaces/XPopupCallback;->beforeDismiss(Lcom/lxj/xpopup/core/BasePopupView;)V

    .line 59
    :cond_18
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView$1;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/DrawerPopupView;->doAfterDismiss()V

    return-void
.end method

.method public onDrag(IFZ)V
    .registers 6

    .line 67
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView$1;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/DrawerPopupView;->drawerLayout:Lcom/lxj/xpopup/widget/PopupDrawerLayout;

    iget-object v1, p0, Lcom/lxj/xpopup/core/DrawerPopupView$1;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;

    iget-object v1, v1, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->hasStatusBarShadow:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    iput-boolean v1, v0, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->isDrawStatusBarShadow:Z

    .line 68
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView$1;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView$1;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;

    iget-object v1, p0, Lcom/lxj/xpopup/core/DrawerPopupView$1;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;

    invoke-interface {v0, v1, p1, p2, p3}, Lcom/lxj/xpopup/interfaces/XPopupCallback;->onDrag(Lcom/lxj/xpopup/core/BasePopupView;IFZ)V

    .line 70
    :cond_23
    iget-object p1, p0, Lcom/lxj/xpopup/core/DrawerPopupView$1;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;

    iput p2, p1, Lcom/lxj/xpopup/core/DrawerPopupView;->mFraction:F

    .line 71
    iget-object p1, p0, Lcom/lxj/xpopup/core/DrawerPopupView$1;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;

    invoke-virtual {p1}, Lcom/lxj/xpopup/core/DrawerPopupView;->postInvalidate()V

    return-void
.end method

.method public onOpen()V
    .registers 2

    .line 63
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView$1;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;

    invoke-static {v0}, Lcom/lxj/xpopup/core/DrawerPopupView;->access$001(Lcom/lxj/xpopup/core/DrawerPopupView;)V

    return-void
.end method

###### Class com.lxj.xpopup.core.DrawerPopupView.AnonymousClass2 (com.lxj.xpopup.core.DrawerPopupView$2)
.class Lcom/lxj/xpopup/core/DrawerPopupView$2;
.super Ljava/lang/Object;
.source "DrawerPopupView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/core/DrawerPopupView;->doStatusBarColorTransform(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/core/DrawerPopupView;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/core/DrawerPopupView;)V
    .registers 2

    .line 102
    iput-object p1, p0, Lcom/lxj/xpopup/core/DrawerPopupView$2;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 105
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView$2;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, v0, Lcom/lxj/xpopup/core/DrawerPopupView;->currColor:I

    .line 106
    iget-object p1, p0, Lcom/lxj/xpopup/core/DrawerPopupView$2;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;

    invoke-virtual {p1}, Lcom/lxj/xpopup/core/DrawerPopupView;->postInvalidate()V

    return-void
.end method
