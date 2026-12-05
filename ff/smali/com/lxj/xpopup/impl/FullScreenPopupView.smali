###### Class com.lxj.xpopup.impl.FullScreenPopupView (com.lxj.xpopup.impl.FullScreenPopupView)
.class public Lcom/lxj/xpopup/impl/FullScreenPopupView;
.super Lcom/lxj/xpopup/core/BasePopupView;
.source "FullScreenPopupView.java"


# instance fields
.field public argbEvaluator:Landroid/animation/ArgbEvaluator;

.field protected contentView:Landroid/view/View;

.field currColor:I

.field protected fullPopupContainer:Landroid/widget/FrameLayout;

.field paint:Landroid/graphics/Paint;

.field shadowRect:Landroid/graphics/Rect;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 31
    invoke-direct {p0, p1}, Lcom/lxj/xpopup/core/BasePopupView;-><init>(Landroid/content/Context;)V

    .line 27
    new-instance p1, Landroid/animation/ArgbEvaluator;

    invoke-direct {p1}, Landroid/animation/ArgbEvaluator;-><init>()V

    iput-object p1, p0, Lcom/lxj/xpopup/impl/FullScreenPopupView;->argbEvaluator:Landroid/animation/ArgbEvaluator;

    .line 50
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/lxj/xpopup/impl/FullScreenPopupView;->paint:Landroid/graphics/Paint;

    const/4 p1, 0x0

    .line 53
    iput p1, p0, Lcom/lxj/xpopup/impl/FullScreenPopupView;->currColor:I

    .line 32
    sget p1, Lcom/lxj/xpopup/R$id;->fullPopupContainer:I

    invoke-virtual {p0, p1}, Lcom/lxj/xpopup/impl/FullScreenPopupView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Lcom/lxj/xpopup/impl/FullScreenPopupView;->fullPopupContainer:Landroid/widget/FrameLayout;

    return-void
.end method


# virtual methods
.method protected addInnerContent()V
    .registers 5

    .line 39
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/FullScreenPopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/FullScreenPopupView;->getImplLayoutId()I

    move-result v1

    iget-object v2, p0, Lcom/lxj/xpopup/impl/FullScreenPopupView;->fullPopupContainer:Landroid/widget/FrameLayout;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/lxj/xpopup/impl/FullScreenPopupView;->contentView:Landroid/view/View;

    .line 40
    iget-object v1, p0, Lcom/lxj/xpopup/impl/FullScreenPopupView;->fullPopupContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 6

    .line 56
    invoke-super {p0, p1}, Lcom/lxj/xpopup/core/BasePopupView;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 57
    iget-object v0, p0, Lcom/lxj/xpopup/impl/FullScreenPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->hasStatusBarShadow:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_29

    .line 58
    iget-object v0, p0, Lcom/lxj/xpopup/impl/FullScreenPopupView;->paint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/lxj/xpopup/impl/FullScreenPopupView;->currColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 59
    new-instance v0, Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/FullScreenPopupView;->getMeasuredWidth()I

    move-result v1

    invoke-static {}, Lcom/lxj/xpopup/util/XPopupUtils;->getStatusBarHeight()I

    move-result v2

    const/4 v3, 0x0

    invoke-direct {v0, v3, v3, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v0, p0, Lcom/lxj/xpopup/impl/FullScreenPopupView;->shadowRect:Landroid/graphics/Rect;

    .line 60
    iget-object v1, p0, Lcom/lxj/xpopup/impl/FullScreenPopupView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :cond_29
    return-void
.end method

.method protected doDismissAnimation()V
    .registers 2

    .line 72
    invoke-super {p0}, Lcom/lxj/xpopup/core/BasePopupView;->doDismissAnimation()V

    const/4 v0, 0x0

    .line 73
    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/impl/FullScreenPopupView;->doStatusBarColorTransform(Z)V

    return-void
.end method

.method protected doShowAnimation()V
    .registers 2

    .line 66
    invoke-super {p0}, Lcom/lxj/xpopup/core/BasePopupView;->doShowAnimation()V

    const/4 v0, 0x1

    .line 67
    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/impl/FullScreenPopupView;->doStatusBarColorTransform(Z)V

    return-void
.end method

.method public doStatusBarColorTransform(Z)V
    .registers 6

    .line 77
    iget-object v0, p0, Lcom/lxj/xpopup/impl/FullScreenPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->hasStatusBarShadow:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_3f

    .line 79
    iget-object v0, p0, Lcom/lxj/xpopup/impl/FullScreenPopupView;->argbEvaluator:Landroid/animation/ArgbEvaluator;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    if-eqz p1, :cond_14

    const/4 v3, 0x0

    goto :goto_16

    .line 80
    :cond_14
    sget v3, Lcom/lxj/xpopup/XPopup;->statusBarShadowColor:I

    :goto_16
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v3, 0x1

    if-eqz p1, :cond_21

    .line 81
    sget v2, Lcom/lxj/xpopup/XPopup;->statusBarShadowColor:I

    :cond_21
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v1, v3

    .line 79
    invoke-static {v0, v1}, Landroid/animation/ValueAnimator;->ofObject(Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/ValueAnimator;

    move-result-object p1

    .line 82
    new-instance v0, Lcom/lxj/xpopup/impl/FullScreenPopupView$1;

    invoke-direct {v0, p0}, Lcom/lxj/xpopup/impl/FullScreenPopupView$1;-><init>(Lcom/lxj/xpopup/impl/FullScreenPopupView;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 89
    invoke-static {}, Lcom/lxj/xpopup/XPopup;->getAnimationDuration()I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    :cond_3f
    return-void
.end method

.method protected getPopupAnimator()Lcom/lxj/xpopup/animator/PopupAnimator;
    .registers 4

    .line 101
    new-instance v0, Lcom/lxj/xpopup/animator/TranslateAnimator;

    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/FullScreenPopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v1

    sget-object v2, Lcom/lxj/xpopup/enums/PopupAnimation;->TranslateFromBottom:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-direct {v0, v1, v2}, Lcom/lxj/xpopup/animator/TranslateAnimator;-><init>(Landroid/view/View;Lcom/lxj/xpopup/enums/PopupAnimation;)V

    return-object v0
.end method

.method protected getPopupLayoutId()I
    .registers 2

    .line 36
    sget v0, Lcom/lxj/xpopup/R$layout;->_xpopup_fullscreen_popup_view:I

    return v0
.end method

.method protected initPopupContent()V
    .registers 3

    .line 44
    invoke-super {p0}, Lcom/lxj/xpopup/core/BasePopupView;->initPopupContent()V

    .line 45
    iget-object v0, p0, Lcom/lxj/xpopup/impl/FullScreenPopupView;->fullPopupContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v0

    if-nez v0, :cond_e

    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/FullScreenPopupView;->addInnerContent()V

    .line 46
    :cond_e
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/FullScreenPopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/lxj/xpopup/impl/FullScreenPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->offsetX:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationX(F)V

    .line 47
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/FullScreenPopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/lxj/xpopup/impl/FullScreenPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->offsetY:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .line 95
    invoke-super {p0}, Lcom/lxj/xpopup/core/BasePopupView;->onDetachedFromWindow()V

    const/4 v0, 0x0

    .line 96
    iput-object v0, p0, Lcom/lxj/xpopup/impl/FullScreenPopupView;->paint:Landroid/graphics/Paint;

    return-void
.end method

###### Class com.lxj.xpopup.impl.FullScreenPopupView.AnonymousClass1 (com.lxj.xpopup.impl.FullScreenPopupView$1)
.class Lcom/lxj/xpopup/impl/FullScreenPopupView$1;
.super Ljava/lang/Object;
.source "FullScreenPopupView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/impl/FullScreenPopupView;->doStatusBarColorTransform(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/impl/FullScreenPopupView;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/impl/FullScreenPopupView;)V
    .registers 2

    .line 82
    iput-object p1, p0, Lcom/lxj/xpopup/impl/FullScreenPopupView$1;->this$0:Lcom/lxj/xpopup/impl/FullScreenPopupView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 85
    iget-object v0, p0, Lcom/lxj/xpopup/impl/FullScreenPopupView$1;->this$0:Lcom/lxj/xpopup/impl/FullScreenPopupView;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, v0, Lcom/lxj/xpopup/impl/FullScreenPopupView;->currColor:I

    .line 86
    iget-object p1, p0, Lcom/lxj/xpopup/impl/FullScreenPopupView$1;->this$0:Lcom/lxj/xpopup/impl/FullScreenPopupView;

    invoke-virtual {p1}, Lcom/lxj/xpopup/impl/FullScreenPopupView;->postInvalidate()V

    return-void
.end method
