###### Class com.lxj.xpopup.core.PositionPopupView (com.lxj.xpopup.core.PositionPopupView)
.class public Lcom/lxj/xpopup/core/PositionPopupView;
.super Lcom/lxj/xpopup/core/BasePopupView;
.source "PositionPopupView.java"


# instance fields
.field attachPopupContainer:Lcom/lxj/xpopup/widget/PartShadowContainer;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 5
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 24
    invoke-direct {p0, p1}, Lcom/lxj/xpopup/core/BasePopupView;-><init>(Landroid/content/Context;)V

    .line 25
    sget p1, Lcom/lxj/xpopup/R$id;->attachPopupContainer:I

    invoke-virtual {p0, p1}, Lcom/lxj/xpopup/core/PositionPopupView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/lxj/xpopup/widget/PartShadowContainer;

    iput-object p1, p0, Lcom/lxj/xpopup/core/PositionPopupView;->attachPopupContainer:Lcom/lxj/xpopup/widget/PartShadowContainer;

    .line 26
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/PositionPopupView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/PositionPopupView;->getImplLayoutId()I

    move-result v0

    iget-object v1, p0, Lcom/lxj/xpopup/core/PositionPopupView;->attachPopupContainer:Lcom/lxj/xpopup/widget/PartShadowContainer;

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 27
    iget-object v0, p0, Lcom/lxj/xpopup/core/PositionPopupView;->attachPopupContainer:Lcom/lxj/xpopup/widget/PartShadowContainer;

    invoke-virtual {v0, p1}, Lcom/lxj/xpopup/widget/PartShadowContainer;->addView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method protected getPopupAnimator()Lcom/lxj/xpopup/animator/PopupAnimator;
    .registers 4

    .line 62
    new-instance v0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/PositionPopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v1

    sget-object v2, Lcom/lxj/xpopup/enums/PopupAnimation;->ScaleAlphaFromCenter:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-direct {v0, v1, v2}, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;-><init>(Landroid/view/View;Lcom/lxj/xpopup/enums/PopupAnimation;)V

    return-object v0
.end method

.method protected getPopupLayoutId()I
    .registers 2

    .line 32
    sget v0, Lcom/lxj/xpopup/R$layout;->_xpopup_attach_popup_view:I

    return v0
.end method

.method protected initAndStartAnimation()V
    .registers 1

    .line 56
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/PositionPopupView;->initAnimator()V

    .line 57
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/PositionPopupView;->doShowAnimation()V

    .line 58
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/PositionPopupView;->doAfterShow()V

    return-void
.end method

.method protected initPopupContent()V
    .registers 8

    .line 37
    invoke-super {p0}, Lcom/lxj/xpopup/core/BasePopupView;->initPopupContent()V

    .line 38
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/PositionPopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/PositionPopupView;->getMaxWidth()I

    move-result v2

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/PositionPopupView;->getMaxHeight()I

    move-result v3

    .line 39
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/PositionPopupView;->getPopupWidth()I

    move-result v4

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/PositionPopupView;->getPopupHeight()I

    move-result v5

    new-instance v6, Lcom/lxj/xpopup/core/PositionPopupView$1;

    invoke-direct {v6, p0}, Lcom/lxj/xpopup/core/PositionPopupView$1;-><init>(Lcom/lxj/xpopup/core/PositionPopupView;)V

    .line 38
    invoke-static/range {v1 .. v6}, Lcom/lxj/xpopup/util/XPopupUtils;->applyPopupSize(Landroid/view/ViewGroup;IIIILjava/lang/Runnable;)V

    return-void
.end method

###### Class com.lxj.xpopup.core.PositionPopupView.AnonymousClass1 (com.lxj.xpopup.core.PositionPopupView$1)
.class Lcom/lxj/xpopup/core/PositionPopupView$1;
.super Ljava/lang/Object;
.source "PositionPopupView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/core/PositionPopupView;->initPopupContent()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/core/PositionPopupView;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/core/PositionPopupView;)V
    .registers 2

    .line 39
    iput-object p1, p0, Lcom/lxj/xpopup/core/PositionPopupView$1;->this$0:Lcom/lxj/xpopup/core/PositionPopupView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 42
    iget-object v0, p0, Lcom/lxj/xpopup/core/PositionPopupView$1;->this$0:Lcom/lxj/xpopup/core/PositionPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PositionPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-boolean v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->isCenterHorizontal:Z

    if-eqz v0, :cond_48

    .line 43
    iget-object v0, p0, Lcom/lxj/xpopup/core/PositionPopupView$1;->this$0:Lcom/lxj/xpopup/core/PositionPopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/PositionPopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/lxj/xpopup/util/XPopupUtils;->isLayoutRtl(Landroid/content/Context;)Z

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    if-nez v0, :cond_2a

    iget-object v0, p0, Lcom/lxj/xpopup/core/PositionPopupView$1;->this$0:Lcom/lxj/xpopup/core/PositionPopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/PositionPopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/lxj/xpopup/util/XPopupUtils;->getWindowWidth(Landroid/content/Context;)I

    move-result v0

    iget-object v2, p0, Lcom/lxj/xpopup/core/PositionPopupView$1;->this$0:Lcom/lxj/xpopup/core/PositionPopupView;

    iget-object v2, v2, Lcom/lxj/xpopup/core/PositionPopupView;->attachPopupContainer:Lcom/lxj/xpopup/widget/PartShadowContainer;

    invoke-virtual {v2}, Lcom/lxj/xpopup/widget/PartShadowContainer;->getMeasuredWidth()I

    move-result v2

    sub-int/2addr v0, v2

    goto :goto_3e

    .line 44
    :cond_2a
    iget-object v0, p0, Lcom/lxj/xpopup/core/PositionPopupView$1;->this$0:Lcom/lxj/xpopup/core/PositionPopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/PositionPopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/lxj/xpopup/util/XPopupUtils;->getWindowWidth(Landroid/content/Context;)I

    move-result v0

    iget-object v2, p0, Lcom/lxj/xpopup/core/PositionPopupView$1;->this$0:Lcom/lxj/xpopup/core/PositionPopupView;

    iget-object v2, v2, Lcom/lxj/xpopup/core/PositionPopupView;->attachPopupContainer:Lcom/lxj/xpopup/widget/PartShadowContainer;

    invoke-virtual {v2}, Lcom/lxj/xpopup/widget/PartShadowContainer;->getMeasuredWidth()I

    move-result v2

    sub-int/2addr v0, v2

    neg-int v0, v0

    :goto_3e
    int-to-float v0, v0

    div-float/2addr v0, v1

    .line 45
    iget-object v1, p0, Lcom/lxj/xpopup/core/PositionPopupView$1;->this$0:Lcom/lxj/xpopup/core/PositionPopupView;

    iget-object v1, v1, Lcom/lxj/xpopup/core/PositionPopupView;->attachPopupContainer:Lcom/lxj/xpopup/widget/PartShadowContainer;

    invoke-virtual {v1, v0}, Lcom/lxj/xpopup/widget/PartShadowContainer;->setTranslationX(F)V

    goto :goto_56

    .line 47
    :cond_48
    iget-object v0, p0, Lcom/lxj/xpopup/core/PositionPopupView$1;->this$0:Lcom/lxj/xpopup/core/PositionPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PositionPopupView;->attachPopupContainer:Lcom/lxj/xpopup/widget/PartShadowContainer;

    iget-object v1, p0, Lcom/lxj/xpopup/core/PositionPopupView$1;->this$0:Lcom/lxj/xpopup/core/PositionPopupView;

    iget-object v1, v1, Lcom/lxj/xpopup/core/PositionPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->offsetX:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/widget/PartShadowContainer;->setTranslationX(F)V

    .line 49
    :goto_56
    iget-object v0, p0, Lcom/lxj/xpopup/core/PositionPopupView$1;->this$0:Lcom/lxj/xpopup/core/PositionPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PositionPopupView;->attachPopupContainer:Lcom/lxj/xpopup/widget/PartShadowContainer;

    iget-object v1, p0, Lcom/lxj/xpopup/core/PositionPopupView$1;->this$0:Lcom/lxj/xpopup/core/PositionPopupView;

    iget-object v1, v1, Lcom/lxj/xpopup/core/PositionPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->offsetY:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/widget/PartShadowContainer;->setTranslationY(F)V

    .line 50
    iget-object v0, p0, Lcom/lxj/xpopup/core/PositionPopupView$1;->this$0:Lcom/lxj/xpopup/core/PositionPopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/PositionPopupView;->initAndStartAnimation()V

    return-void
.end method
