###### Class com.lxj.xpopup.impl.PartShadowPopupView (com.lxj.xpopup.impl.PartShadowPopupView)
.class public abstract Lcom/lxj/xpopup/impl/PartShadowPopupView;
.super Lcom/lxj/xpopup/core/BasePopupView;
.source "PartShadowPopupView.java"


# instance fields
.field protected attachPopupContainer:Lcom/lxj/xpopup/widget/PartShadowContainer;

.field public isShowUp:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 28
    invoke-direct {p0, p1}, Lcom/lxj/xpopup/core/BasePopupView;-><init>(Landroid/content/Context;)V

    .line 29
    sget p1, Lcom/lxj/xpopup/R$id;->attachPopupContainer:I

    invoke-virtual {p0, p1}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/lxj/xpopup/widget/PartShadowContainer;

    iput-object p1, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView;->attachPopupContainer:Lcom/lxj/xpopup/widget/PartShadowContainer;

    return-void
.end method

.method static synthetic access$000(Lcom/lxj/xpopup/impl/PartShadowPopupView;)V
    .registers 1

    .line 25
    invoke-direct {p0}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->initAndStartAnimation()V

    return-void
.end method

.method private initAndStartAnimation()V
    .registers 1

    .line 60
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->initAnimator()V

    .line 61
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->doShowAnimation()V

    .line 62
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->doAfterShow()V

    return-void
.end method


# virtual methods
.method protected addInnerContent()V
    .registers 5

    .line 37
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->getImplLayoutId()I

    move-result v1

    iget-object v2, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView;->attachPopupContainer:Lcom/lxj/xpopup/widget/PartShadowContainer;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 38
    iget-object v1, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView;->attachPopupContainer:Lcom/lxj/xpopup/widget/PartShadowContainer;

    invoke-virtual {v1, v0}, Lcom/lxj/xpopup/widget/PartShadowContainer;->addView(Landroid/view/View;)V

    return-void
.end method

.method public doAttach()V
    .registers 11

    .line 78
    iget-object v0, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/PopupInfo;->getAtView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_13a

    .line 82
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 83
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->getMeasuredWidth()I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    const/4 v1, 0x2

    new-array v2, v1, [I

    .line 87
    iget-object v3, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    invoke-virtual {v3}, Lcom/lxj/xpopup/core/PopupInfo;->getAtView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 88
    new-instance v3, Landroid/graphics/Rect;

    const/4 v4, 0x0

    aget v5, v2, v4

    const/4 v6, 0x1

    aget v7, v2, v6

    aget v8, v2, v4

    iget-object v9, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    invoke-virtual {v9}, Lcom/lxj/xpopup/core/PopupInfo;->getAtView()Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9}, Landroid/view/View;->getMeasuredWidth()I

    move-result v9

    add-int/2addr v8, v9

    aget v2, v2, v6

    iget-object v9, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    .line 89
    invoke-virtual {v9}, Lcom/lxj/xpopup/core/PopupInfo;->getAtView()Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9}, Landroid/view/View;->getMeasuredHeight()I

    move-result v9

    add-int/2addr v2, v9

    invoke-direct {v3, v5, v7, v8, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 92
    iget-object v2, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-boolean v2, v2, Lcom/lxj/xpopup/core/PopupInfo;->isCenterHorizontal:Z

    if-eqz v2, :cond_6e

    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->getPopupImplView()Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_6e

    .line 95
    iget v2, v3, Landroid/graphics/Rect;->left:I

    iget v5, v3, Landroid/graphics/Rect;->right:I

    add-int/2addr v2, v5

    div-int/2addr v2, v1

    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->getPopupImplView()Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getMeasuredWidth()I

    move-result v5

    div-int/2addr v5, v1

    sub-int/2addr v2, v5

    .line 96
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->getPopupImplView()Landroid/view/View;

    move-result-object v5

    int-to-float v2, v2

    invoke-virtual {v5, v2}, Landroid/view/View;->setTranslationX(F)V

    goto :goto_a3

    .line 98
    :cond_6e
    iget v2, v3, Landroid/graphics/Rect;->left:I

    iget-object v5, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget v5, v5, Lcom/lxj/xpopup/core/PopupInfo;->offsetX:I

    add-int/2addr v2, v5

    .line 99
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->getPopupImplView()Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getMeasuredWidth()I

    move-result v5

    add-int/2addr v5, v2

    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7}, Lcom/lxj/xpopup/util/XPopupUtils;->getWindowWidth(Landroid/content/Context;)I

    move-result v7

    if-le v5, v7, :cond_9b

    .line 101
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->getPopupImplView()Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getMeasuredWidth()I

    move-result v5

    add-int/2addr v5, v2

    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7}, Lcom/lxj/xpopup/util/XPopupUtils;->getWindowWidth(Landroid/content/Context;)I

    move-result v7

    sub-int/2addr v5, v7

    sub-int/2addr v2, v5

    .line 103
    :cond_9b
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->getPopupImplView()Landroid/view/View;

    move-result-object v5

    int-to-float v2, v2

    invoke-virtual {v5, v2}, Landroid/view/View;->setTranslationX(F)V

    .line 106
    :goto_a3
    iget v2, v3, Landroid/graphics/Rect;->top:I

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v5

    div-int/2addr v5, v1

    add-int/2addr v2, v5

    .line 107
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/view/ViewGroup;

    invoke-virtual {v5, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 108
    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    check-cast v7, Landroid/widget/FrameLayout$LayoutParams;

    .line 109
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->getMeasuredHeight()I

    move-result v8

    div-int/2addr v8, v1

    if-gt v2, v8, :cond_ca

    iget-object v1, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->popupPosition:Lcom/lxj/xpopup/enums/PopupPosition;

    sget-object v2, Lcom/lxj/xpopup/enums/PopupPosition;->Top:Lcom/lxj/xpopup/enums/PopupPosition;

    if-ne v1, v2, :cond_f1

    :cond_ca
    iget-object v1, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->popupPosition:Lcom/lxj/xpopup/enums/PopupPosition;

    sget-object v2, Lcom/lxj/xpopup/enums/PopupPosition;->Bottom:Lcom/lxj/xpopup/enums/PopupPosition;

    if-eq v1, v2, :cond_f1

    .line 111
    iget v1, v3, Landroid/graphics/Rect;->top:I

    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    .line 112
    iput-boolean v6, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView;->isShowUp:Z

    const/16 v1, 0x50

    .line 113
    iput v1, v7, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 114
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->getMaxHeight()I

    move-result v1

    if-eqz v1, :cond_11b

    .line 115
    invoke-virtual {v5}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->getMaxHeight()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, v7, Landroid/widget/FrameLayout$LayoutParams;->height:I

    goto :goto_11b

    .line 118
    :cond_f1
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->getMeasuredHeight()I

    move-result v1

    iget v2, v3, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v1, v2

    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    .line 119
    iput-boolean v4, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView;->isShowUp:Z

    .line 120
    iget v1, v3, Landroid/graphics/Rect;->bottom:I

    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    const/16 v1, 0x30

    .line 121
    iput v1, v7, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 122
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->getMaxHeight()I

    move-result v1

    if-eqz v1, :cond_118

    .line 123
    invoke-virtual {v5}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->getMaxHeight()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, v7, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 124
    :cond_118
    invoke-virtual {v5, v7}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 126
    :cond_11b
    :goto_11b
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 127
    invoke-virtual {v5, v7}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 128
    iget-object v0, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView;->attachPopupContainer:Lcom/lxj/xpopup/widget/PartShadowContainer;

    new-instance v1, Lcom/lxj/xpopup/impl/PartShadowPopupView$3;

    invoke-direct {v1, p0}, Lcom/lxj/xpopup/impl/PartShadowPopupView$3;-><init>(Lcom/lxj/xpopup/impl/PartShadowPopupView;)V

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/widget/PartShadowContainer;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 135
    iget-object v0, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView;->attachPopupContainer:Lcom/lxj/xpopup/widget/PartShadowContainer;

    new-instance v1, Lcom/lxj/xpopup/impl/PartShadowPopupView$4;

    invoke-direct {v1, p0}, Lcom/lxj/xpopup/impl/PartShadowPopupView$4;-><init>(Lcom/lxj/xpopup/impl/PartShadowPopupView;)V

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/widget/PartShadowContainer;->setOnClickOutsideListener(Lcom/lxj/xpopup/interfaces/OnClickOutsideListener;)V

    return-void

    .line 79
    :cond_13a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "atView must not be null for PartShadowPopupView\uff01"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected getPopupAnimator()Lcom/lxj/xpopup/animator/PopupAnimator;
    .registers 4

    .line 144
    new-instance v0, Lcom/lxj/xpopup/animator/TranslateAnimator;

    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->getPopupImplView()Landroid/view/View;

    move-result-object v1

    iget-boolean v2, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView;->isShowUp:Z

    if-eqz v2, :cond_d

    .line 145
    sget-object v2, Lcom/lxj/xpopup/enums/PopupAnimation;->TranslateFromBottom:Lcom/lxj/xpopup/enums/PopupAnimation;

    goto :goto_f

    :cond_d
    sget-object v2, Lcom/lxj/xpopup/enums/PopupAnimation;->TranslateFromTop:Lcom/lxj/xpopup/enums/PopupAnimation;

    :goto_f
    invoke-direct {v0, v1, v2}, Lcom/lxj/xpopup/animator/TranslateAnimator;-><init>(Landroid/view/View;Lcom/lxj/xpopup/enums/PopupAnimation;)V

    return-object v0
.end method

.method protected getPopupLayoutId()I
    .registers 2

    .line 34
    sget v0, Lcom/lxj/xpopup/R$layout;->_xpopup_partshadow_popup_view:I

    return v0
.end method

.method protected initPopupContent()V
    .registers 8

    .line 43
    iget-object v0, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView;->attachPopupContainer:Lcom/lxj/xpopup/widget/PartShadowContainer;

    invoke-virtual {v0}, Lcom/lxj/xpopup/widget/PartShadowContainer;->getChildCount()I

    move-result v0

    if-nez v0, :cond_b

    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->addInnerContent()V

    .line 45
    :cond_b
    iget-object v0, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->hasShadowBg:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 46
    iget-object v0, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView;->shadowBgAnimator:Lcom/lxj/xpopup/animator/ShadowBgAnimator;

    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v1

    iput-object v1, v0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->targetView:Landroid/view/View;

    .line 48
    :cond_1d
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->getPopupImplView()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->offsetY:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 49
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->getMaxWidth()I

    move-result v2

    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->getMaxHeight()I

    move-result v3

    .line 50
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->getPopupWidth()I

    move-result v4

    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->getPopupHeight()I

    move-result v5

    new-instance v6, Lcom/lxj/xpopup/impl/PartShadowPopupView$1;

    invoke-direct {v6, p0}, Lcom/lxj/xpopup/impl/PartShadowPopupView$1;-><init>(Lcom/lxj/xpopup/impl/PartShadowPopupView;)V

    .line 49
    invoke-static/range {v1 .. v6}, Lcom/lxj/xpopup/util/XPopupUtils;->applyPopupSize(Landroid/view/ViewGroup;IIIILjava/lang/Runnable;)V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 1

    .line 150
    invoke-super {p0}, Lcom/lxj/xpopup/core/BasePopupView;->onDetachedFromWindow()V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 5

    .line 67
    invoke-super {p0, p1, p2, p3, p4}, Lcom/lxj/xpopup/core/BasePopupView;->onSizeChanged(IIII)V

    .line 68
    new-instance p1, Lcom/lxj/xpopup/impl/PartShadowPopupView$2;

    invoke-direct {p1, p0}, Lcom/lxj/xpopup/impl/PartShadowPopupView$2;-><init>(Lcom/lxj/xpopup/impl/PartShadowPopupView;)V

    invoke-virtual {p0, p1}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

###### Class com.lxj.xpopup.impl.PartShadowPopupView.AnonymousClass1 (com.lxj.xpopup.impl.PartShadowPopupView$1)
.class Lcom/lxj/xpopup/impl/PartShadowPopupView$1;
.super Ljava/lang/Object;
.source "PartShadowPopupView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/impl/PartShadowPopupView;->initPopupContent()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/impl/PartShadowPopupView;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/impl/PartShadowPopupView;)V
    .registers 2

    .line 50
    iput-object p1, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView$1;->this$0:Lcom/lxj/xpopup/impl/PartShadowPopupView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 53
    iget-object v0, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView$1;->this$0:Lcom/lxj/xpopup/impl/PartShadowPopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->doAttach()V

    .line 54
    iget-object v0, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView$1;->this$0:Lcom/lxj/xpopup/impl/PartShadowPopupView;

    invoke-static {v0}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->access$000(Lcom/lxj/xpopup/impl/PartShadowPopupView;)V

    return-void
.end method

###### Class com.lxj.xpopup.impl.PartShadowPopupView.AnonymousClass2 (com.lxj.xpopup.impl.PartShadowPopupView$2)
.class Lcom/lxj/xpopup/impl/PartShadowPopupView$2;
.super Ljava/lang/Object;
.source "PartShadowPopupView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/impl/PartShadowPopupView;->onSizeChanged(IIII)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/impl/PartShadowPopupView;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/impl/PartShadowPopupView;)V
    .registers 2

    .line 68
    iput-object p1, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView$2;->this$0:Lcom/lxj/xpopup/impl/PartShadowPopupView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 71
    iget-object v0, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView$2;->this$0:Lcom/lxj/xpopup/impl/PartShadowPopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->doAttach()V

    return-void
.end method

###### Class com.lxj.xpopup.impl.PartShadowPopupView.AnonymousClass3 (com.lxj.xpopup.impl.PartShadowPopupView$3)
.class Lcom/lxj/xpopup/impl/PartShadowPopupView$3;
.super Ljava/lang/Object;
.source "PartShadowPopupView.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/impl/PartShadowPopupView;->doAttach()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/impl/PartShadowPopupView;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/impl/PartShadowPopupView;)V
    .registers 2

    .line 128
    iput-object p1, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView$3;->this$0:Lcom/lxj/xpopup/impl/PartShadowPopupView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .registers 2

    .line 131
    iget-object p1, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView$3;->this$0:Lcom/lxj/xpopup/impl/PartShadowPopupView;

    iget-object p1, p1, Lcom/lxj/xpopup/impl/PartShadowPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object p1, p1, Lcom/lxj/xpopup/core/PopupInfo;->isDismissOnTouchOutside:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_11

    iget-object p1, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView$3;->this$0:Lcom/lxj/xpopup/impl/PartShadowPopupView;

    invoke-virtual {p1}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->dismiss()V

    :cond_11
    const/4 p1, 0x0

    return p1
.end method

###### Class com.lxj.xpopup.impl.PartShadowPopupView.AnonymousClass4 (com.lxj.xpopup.impl.PartShadowPopupView$4)
.class Lcom/lxj/xpopup/impl/PartShadowPopupView$4;
.super Ljava/lang/Object;
.source "PartShadowPopupView.java"

# interfaces
.implements Lcom/lxj/xpopup/interfaces/OnClickOutsideListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/impl/PartShadowPopupView;->doAttach()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/impl/PartShadowPopupView;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/impl/PartShadowPopupView;)V
    .registers 2

    .line 135
    iput-object p1, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView$4;->this$0:Lcom/lxj/xpopup/impl/PartShadowPopupView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClickOutside()V
    .registers 2

    .line 138
    iget-object v0, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView$4;->this$0:Lcom/lxj/xpopup/impl/PartShadowPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/impl/PartShadowPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->isDismissOnTouchOutside:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/lxj/xpopup/impl/PartShadowPopupView$4;->this$0:Lcom/lxj/xpopup/impl/PartShadowPopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/impl/PartShadowPopupView;->dismiss()V

    :cond_11
    return-void
.end method
