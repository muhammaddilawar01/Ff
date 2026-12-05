###### Class com.lxj.xpopup.core.HorizontalAttachPopupView (com.lxj.xpopup.core.HorizontalAttachPopupView)
.class public Lcom/lxj/xpopup/core/HorizontalAttachPopupView;
.super Lcom/lxj/xpopup/core/AttachPopupView;
.source "HorizontalAttachPopupView.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 21
    invoke-direct {p0, p1}, Lcom/lxj/xpopup/core/AttachPopupView;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private isShowLeftToTarget()Z
    .registers 3

    .line 78
    iget-boolean v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->isShowLeft:Z

    if-nez v0, :cond_c

    iget-object v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->popupPosition:Lcom/lxj/xpopup/enums/PopupPosition;

    sget-object v1, Lcom/lxj/xpopup/enums/PopupPosition;->Left:Lcom/lxj/xpopup/enums/PopupPosition;

    if-ne v0, v1, :cond_16

    :cond_c
    iget-object v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->popupPosition:Lcom/lxj/xpopup/enums/PopupPosition;

    sget-object v1, Lcom/lxj/xpopup/enums/PopupPosition;->Right:Lcom/lxj/xpopup/enums/PopupPosition;

    if-eq v0, v1, :cond_16

    const/4 v0, 0x1

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    :goto_17
    return v0
.end method


# virtual methods
.method public doAttach()V
    .registers 13

    .line 35
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/lxj/xpopup/util/XPopupUtils;->isLayoutRtl(Landroid/content/Context;)Z

    move-result v0

    .line 37
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    .line 38
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    .line 40
    iget-object v3, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v3, v3, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x2

    if-eqz v3, :cond_ad

    .line 41
    sget-object v3, Lcom/lxj/xpopup/XPopup;->longClickPoint:Landroid/graphics/PointF;

    if-eqz v3, :cond_2b

    iget-object v3, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    sget-object v7, Lcom/lxj/xpopup/XPopup;->longClickPoint:Landroid/graphics/PointF;

    iput-object v7, v3, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;

    .line 43
    :cond_2b
    iget-object v3, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v3, v3, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->x:F

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7}, Lcom/lxj/xpopup/util/XPopupUtils;->getWindowWidth(Landroid/content/Context;)I

    move-result v7

    div-int/2addr v7, v6

    int-to-float v6, v7

    cmpl-float v3, v3, v6

    if-lez v3, :cond_40

    goto :goto_41

    :cond_40
    const/4 v4, 0x0

    :goto_41
    iput-boolean v4, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->isShowLeft:Z

    if-eqz v0, :cond_7e

    .line 47
    iget-boolean v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->isShowLeft:Z

    if-eqz v0, :cond_5e

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/lxj/xpopup/util/XPopupUtils;->getWindowWidth(Landroid/content/Context;)I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->defaultOffsetX:I

    int-to-float v1, v1

    add-float/2addr v0, v1

    goto :goto_7c

    .line 48
    :cond_5e
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/lxj/xpopup/util/XPopupUtils;->getWindowWidth(Landroid/content/Context;)I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    sub-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->defaultOffsetX:I

    int-to-float v1, v1

    sub-float/2addr v0, v1

    :goto_7c
    neg-float v0, v0

    goto :goto_9b

    .line 50
    :cond_7e
    invoke-direct {p0}, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->isShowLeftToTarget()Z

    move-result v0

    if-eqz v0, :cond_91

    iget-object v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    int-to-float v1, v1

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->defaultOffsetX:I

    int-to-float v1, v1

    sub-float/2addr v0, v1

    goto :goto_9b

    :cond_91
    iget-object v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    iget v1, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->defaultOffsetX:I

    int-to-float v1, v1

    add-float/2addr v0, v1

    .line 52
    :goto_9b
    iget-object v1, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    int-to-float v2, v2

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float v2, v2, v3

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->defaultOffsetY:I

    int-to-float v2, v2

    add-float/2addr v1, v2

    goto/16 :goto_13f

    :cond_ad
    new-array v3, v6, [I

    .line 57
    iget-object v7, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    invoke-virtual {v7}, Lcom/lxj/xpopup/core/PopupInfo;->getAtView()Landroid/view/View;

    move-result-object v7

    invoke-virtual {v7, v3}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 58
    new-instance v7, Landroid/graphics/Rect;

    aget v8, v3, v5

    aget v9, v3, v4

    aget v10, v3, v5

    iget-object v11, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    invoke-virtual {v11}, Lcom/lxj/xpopup/core/PopupInfo;->getAtView()Landroid/view/View;

    move-result-object v11

    invoke-virtual {v11}, Landroid/view/View;->getMeasuredWidth()I

    move-result v11

    add-int/2addr v10, v11

    aget v3, v3, v4

    iget-object v11, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    .line 59
    invoke-virtual {v11}, Lcom/lxj/xpopup/core/PopupInfo;->getAtView()Landroid/view/View;

    move-result-object v11

    invoke-virtual {v11}, Landroid/view/View;->getMeasuredHeight()I

    move-result v11

    add-int/2addr v3, v11

    invoke-direct {v7, v8, v9, v10, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 61
    iget v3, v7, Landroid/graphics/Rect;->left:I

    iget v8, v7, Landroid/graphics/Rect;->right:I

    add-int/2addr v3, v8

    div-int/2addr v3, v6

    .line 63
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-static {v8}, Lcom/lxj/xpopup/util/XPopupUtils;->getWindowWidth(Landroid/content/Context;)I

    move-result v8

    div-int/2addr v8, v6

    if-le v3, v8, :cond_ed

    goto :goto_ee

    :cond_ed
    const/4 v4, 0x0

    :goto_ee
    iput-boolean v4, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->isShowLeft:Z

    if-eqz v0, :cond_11f

    .line 65
    iget-boolean v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->isShowLeft:Z

    if-eqz v0, :cond_105

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/lxj/xpopup/util/XPopupUtils;->getWindowWidth(Landroid/content/Context;)I

    move-result v0

    iget v1, v7, Landroid/graphics/Rect;->left:I

    sub-int/2addr v0, v1

    iget v1, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->defaultOffsetX:I

    add-int/2addr v0, v1

    goto :goto_11c

    .line 66
    :cond_105
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/lxj/xpopup/util/XPopupUtils;->getWindowWidth(Landroid/content/Context;)I

    move-result v0

    iget v1, v7, Landroid/graphics/Rect;->right:I

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    sub-int/2addr v0, v1

    iget v1, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->defaultOffsetX:I

    sub-int/2addr v0, v1

    :goto_11c
    neg-int v0, v0

    :goto_11d
    int-to-float v0, v0

    goto :goto_132

    .line 68
    :cond_11f
    invoke-direct {p0}, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->isShowLeftToTarget()Z

    move-result v0

    if-eqz v0, :cond_12c

    iget v0, v7, Landroid/graphics/Rect;->left:I

    sub-int/2addr v0, v1

    iget v1, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->defaultOffsetX:I

    sub-int/2addr v0, v1

    goto :goto_11d

    :cond_12c
    iget v0, v7, Landroid/graphics/Rect;->right:I

    iget v1, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->defaultOffsetX:I

    add-int/2addr v0, v1

    goto :goto_11d

    .line 70
    :goto_132
    iget v1, v7, Landroid/graphics/Rect;->top:I

    invoke-virtual {v7}, Landroid/graphics/Rect;->height()I

    move-result v3

    sub-int/2addr v3, v2

    div-int/2addr v3, v6

    add-int/2addr v1, v3

    iget v2, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->defaultOffsetY:I

    add-int/2addr v1, v2

    int-to-float v1, v1

    .line 72
    :goto_13f
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setTranslationX(F)V

    .line 73
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 74
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->initAndStartAnimation()V

    return-void
.end method

.method protected getPopupAnimator()Lcom/lxj/xpopup/animator/PopupAnimator;
    .registers 4

    .line 85
    invoke-direct {p0}, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->isShowLeftToTarget()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 86
    new-instance v0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v1

    sget-object v2, Lcom/lxj/xpopup/enums/PopupAnimation;->ScrollAlphaFromRight:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-direct {v0, v1, v2}, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;-><init>(Landroid/view/View;Lcom/lxj/xpopup/enums/PopupAnimation;)V

    goto :goto_1d

    .line 88
    :cond_12
    new-instance v0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v1

    sget-object v2, Lcom/lxj/xpopup/enums/PopupAnimation;->ScrollAlphaFromLeft:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-direct {v0, v1, v2}, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;-><init>(Landroid/view/View;Lcom/lxj/xpopup/enums/PopupAnimation;)V

    :goto_1d
    const/4 v1, 0x1

    .line 90
    iput-boolean v1, v0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->isOnlyScaleX:Z

    return-object v0
.end method

.method protected initPopupContent()V
    .registers 3

    .line 26
    invoke-super {p0}, Lcom/lxj/xpopup/core/AttachPopupView;->initPopupContent()V

    .line 27
    iget-object v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->offsetY:I

    iput v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->defaultOffsetY:I

    .line 28
    iget-object v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->offsetX:I

    if-nez v0, :cond_1a

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x40800000    # 4.0f

    invoke-static {v0, v1}, Lcom/lxj/xpopup/util/XPopupUtils;->dp2px(Landroid/content/Context;F)I

    move-result v0

    goto :goto_1e

    :cond_1a
    iget-object v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->offsetX:I

    :goto_1e
    iput v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->defaultOffsetX:I

    return-void
.end method
