###### Class com.sdsmdg.tastytoast.ConfusingToastView (com.sdsmdg.tastytoast.ConfusingToastView)
.class public Lcom/sdsmdg/tastytoast/ConfusingToastView;
.super Landroid/view/View;
.source "ConfusingToastView.java"


# instance fields
.field angle:F

.field eye:Landroid/graphics/Bitmap;

.field private mHeight:F

.field private mPaint:Landroid/graphics/Paint;

.field private mWidth:F

.field valueAnimator:Landroid/animation/ValueAnimator;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/4 v0, 0x0

    .line 29
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 23
    iput v0, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->angle:F

    .line 25
    iput v0, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->mWidth:F

    .line 26
    iput v0, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->mHeight:F

    .line 30
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    const/4 v0, 0x0

    .line 33
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 23
    iput v0, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->angle:F

    .line 25
    iput v0, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->mWidth:F

    .line 26
    iput v0, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->mHeight:F

    .line 34
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyleAttr"    # I

    .prologue
    const/4 v0, 0x0

    .line 37
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 23
    iput v0, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->angle:F

    .line 25
    iput v0, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->mWidth:F

    .line 26
    iput v0, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->mHeight:F

    .line 38
    return-void
.end method

.method private initPaint()V
    .registers 3

    .prologue
    .line 50
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->mPaint:Landroid/graphics/Paint;

    .line 51
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->mPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 52
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 53
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->mPaint:Landroid/graphics/Paint;

    const-string v1, "#FE9D4D"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 54
    return-void
.end method

.method private initPath()V
    .registers 13

    .prologue
    const/4 v11, 0x0

    const/high16 v10, 0x40400000    # 3.0f

    const/high16 v7, 0x40000000    # 2.0f

    const/high16 v9, 0x43340000    # 180.0f

    const/high16 v8, 0x3fc00000    # 1.5f

    .line 57
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 58
    .local v1, "mPath":Landroid/graphics/Path;
    new-instance v2, Landroid/graphics/RectF;

    iget v3, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->mWidth:F

    div-float/2addr v3, v7

    invoke-virtual {p0, v8}, Lcom/sdsmdg/tastytoast/ConfusingToastView;->dip2px(F)F

    move-result v4

    sub-float/2addr v3, v4

    iget v4, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->mHeight:F

    div-float/2addr v4, v7

    invoke-virtual {p0, v8}, Lcom/sdsmdg/tastytoast/ConfusingToastView;->dip2px(F)F

    move-result v5

    sub-float/2addr v4, v5

    iget v5, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->mWidth:F

    div-float/2addr v5, v7

    .line 59
    invoke-virtual {p0, v8}, Lcom/sdsmdg/tastytoast/ConfusingToastView;->dip2px(F)F

    move-result v6

    add-float/2addr v5, v6

    iget v6, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->mHeight:F

    div-float/2addr v6, v7

    invoke-virtual {p0, v8}, Lcom/sdsmdg/tastytoast/ConfusingToastView;->dip2px(F)F

    move-result v7

    add-float/2addr v6, v7

    invoke-direct {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 60
    .local v2, "rectF":Landroid/graphics/RectF;
    invoke-virtual {v1, v2, v9, v9}, Landroid/graphics/Path;->addArc(Landroid/graphics/RectF;FF)V

    .line 61
    iget v3, v2, Landroid/graphics/RectF;->left:F

    invoke-virtual {p0, v10}, Lcom/sdsmdg/tastytoast/ConfusingToastView;->dip2px(F)F

    move-result v4

    sub-float/2addr v3, v4

    iget v4, v2, Landroid/graphics/RectF;->top:F

    invoke-virtual {p0, v8}, Lcom/sdsmdg/tastytoast/ConfusingToastView;->dip2px(F)F

    move-result v5

    sub-float/2addr v4, v5

    iget v5, v2, Landroid/graphics/RectF;->right:F

    iget v6, v2, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p0, v8}, Lcom/sdsmdg/tastytoast/ConfusingToastView;->dip2px(F)F

    move-result v7

    add-float/2addr v6, v7

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 62
    invoke-virtual {v1, v2, v11, v9}, Landroid/graphics/Path;->addArc(Landroid/graphics/RectF;FF)V

    .line 63
    iget v3, v2, Landroid/graphics/RectF;->left:F

    iget v4, v2, Landroid/graphics/RectF;->top:F

    invoke-virtual {p0, v8}, Lcom/sdsmdg/tastytoast/ConfusingToastView;->dip2px(F)F

    move-result v5

    sub-float/2addr v4, v5

    iget v5, v2, Landroid/graphics/RectF;->right:F

    invoke-virtual {p0, v10}, Lcom/sdsmdg/tastytoast/ConfusingToastView;->dip2px(F)F

    move-result v6

    add-float/2addr v5, v6

    iget v6, v2, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p0, v8}, Lcom/sdsmdg/tastytoast/ConfusingToastView;->dip2px(F)F

    move-result v7

    add-float/2addr v6, v7

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 64
    invoke-virtual {v1, v2, v9, v9}, Landroid/graphics/Path;->addArc(Landroid/graphics/RectF;FF)V

    .line 65
    iget v3, v2, Landroid/graphics/RectF;->left:F

    invoke-virtual {p0, v10}, Lcom/sdsmdg/tastytoast/ConfusingToastView;->dip2px(F)F

    move-result v4

    sub-float/2addr v3, v4

    iget v4, v2, Landroid/graphics/RectF;->top:F

    invoke-virtual {p0, v8}, Lcom/sdsmdg/tastytoast/ConfusingToastView;->dip2px(F)F

    move-result v5

    sub-float/2addr v4, v5

    iget v5, v2, Landroid/graphics/RectF;->right:F

    iget v6, v2, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p0, v8}, Lcom/sdsmdg/tastytoast/ConfusingToastView;->dip2px(F)F

    move-result v7

    add-float/2addr v6, v7

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 66
    invoke-virtual {v1, v2, v11, v9}, Landroid/graphics/Path;->addArc(Landroid/graphics/RectF;FF)V

    .line 68
    iget v3, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->mWidth:F

    float-to-int v3, v3

    iget v4, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->mHeight:F

    float-to-int v4, v4

    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v4, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    iput-object v3, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->eye:Landroid/graphics/Bitmap;

    .line 69
    new-instance v0, Landroid/graphics/Canvas;

    iget-object v3, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->eye:Landroid/graphics/Bitmap;

    invoke-direct {v0, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 70
    .local v0, "c":Landroid/graphics/Canvas;
    iget-object v3, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->mPaint:Landroid/graphics/Paint;

    const v4, 0x3fd9999a    # 1.7f

    invoke-virtual {p0, v4}, Lcom/sdsmdg/tastytoast/ConfusingToastView;->dip2px(F)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 71
    iget-object v3, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 72
    return-void
.end method

.method private startViewAnim(FFJ)Landroid/animation/ValueAnimator;
    .registers 8
    .param p1, "startF"    # F
    .param p2, "endF"    # F
    .param p3, "time"    # J

    .prologue
    const/4 v2, 0x1

    .line 111
    const/4 v0, 0x2

    new-array v0, v0, [F

    const/4 v1, 0x0

    aput p1, v0, v1

    aput p2, v0, v2

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    .line 112
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0, p3, p4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 113
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 114
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 115
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0, v2}, Landroid/animation/ValueAnimator;->setRepeatMode(I)V

    .line 116
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/sdsmdg/tastytoast/ConfusingToastView$1;

    invoke-direct {v1, p0}, Lcom/sdsmdg/tastytoast/ConfusingToastView$1;-><init>(Lcom/sdsmdg/tastytoast/ConfusingToastView;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 125
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-nez v0, :cond_40

    .line 126
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 129
    :cond_40
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    return-object v0
.end method


# virtual methods
.method public dip2px(F)F
    .registers 4
    .param p1, "dpValue"    # F

    .prologue
    .line 92
    invoke-virtual {p0}, Lcom/sdsmdg/tastytoast/ConfusingToastView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v0, v1, Landroid/util/DisplayMetrics;->density:F

    .line 93
    .local v0, "scale":F
    mul-float v1, p1, v0

    return v1
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 10
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    const/high16 v7, 0x40a00000    # 5.0f

    const/high16 v6, 0x40400000    # 3.0f

    const/high16 v5, 0x40800000    # 4.0f

    const/high16 v4, 0x40000000    # 2.0f

    .line 76
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 78
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 79
    iget v0, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->angle:F

    iget v1, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->mWidth:F

    div-float/2addr v1, v5

    iget v2, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->mHeight:F

    mul-float/2addr v2, v4

    div-float/2addr v2, v7

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 80
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->eye:Landroid/graphics/Bitmap;

    iget v1, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->mWidth:F

    div-float/2addr v1, v5

    iget-object v2, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->eye:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v4

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->mHeight:F

    mul-float/2addr v2, v4

    div-float/2addr v2, v7

    iget-object v3, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->eye:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v4

    sub-float/2addr v2, v3

    iget-object v3, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 81
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 82
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 83
    iget v0, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->angle:F

    iget v1, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->mWidth:F

    mul-float/2addr v1, v6

    div-float/2addr v1, v5

    iget v2, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->mHeight:F

    mul-float/2addr v2, v4

    div-float/2addr v2, v7

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 84
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->eye:Landroid/graphics/Bitmap;

    iget v1, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->mWidth:F

    mul-float/2addr v1, v6

    div-float/2addr v1, v5

    iget-object v2, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->eye:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v4

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->mHeight:F

    mul-float/2addr v2, v4

    div-float/2addr v2, v7

    iget-object v3, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->eye:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v4

    sub-float/2addr v2, v3

    iget-object v3, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 85
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 87
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p0, v4}, Lcom/sdsmdg/tastytoast/ConfusingToastView;->dip2px(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 88
    iget v0, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->mWidth:F

    div-float v1, v0, v5

    iget v0, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->mHeight:F

    mul-float/2addr v0, v6

    div-float v2, v0, v5

    iget v0, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->mWidth:F

    mul-float/2addr v0, v6

    div-float v3, v0, v5

    iget v0, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->mHeight:F

    mul-float/2addr v0, v6

    div-float v4, v0, v5

    iget-object v5, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->mPaint:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 89
    return-void
.end method

.method protected onMeasure(II)V
    .registers 4
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    .prologue
    .line 42
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    .line 43
    invoke-virtual {p0}, Lcom/sdsmdg/tastytoast/ConfusingToastView;->getMeasuredWidth()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->mWidth:F

    .line 44
    invoke-virtual {p0}, Lcom/sdsmdg/tastytoast/ConfusingToastView;->getMeasuredHeight()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->mHeight:F

    .line 45
    invoke-direct {p0}, Lcom/sdsmdg/tastytoast/ConfusingToastView;->initPaint()V

    .line 46
    invoke-direct {p0}, Lcom/sdsmdg/tastytoast/ConfusingToastView;->initPath()V

    .line 47
    return-void
.end method

.method public startAnim()V
    .registers 5

    .prologue
    .line 97
    invoke-virtual {p0}, Lcom/sdsmdg/tastytoast/ConfusingToastView;->stopAnim()V

    .line 98
    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    const-wide/16 v2, 0x7d0

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/sdsmdg/tastytoast/ConfusingToastView;->startViewAnim(FFJ)Landroid/animation/ValueAnimator;

    .line 99
    return-void
.end method

.method public stopAnim()V
    .registers 2

    .prologue
    .line 102
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_f

    .line 103
    invoke-virtual {p0}, Lcom/sdsmdg/tastytoast/ConfusingToastView;->clearAnimation()V

    .line 105
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->end()V

    .line 106
    invoke-virtual {p0}, Lcom/sdsmdg/tastytoast/ConfusingToastView;->postInvalidate()V

    .line 108
    :cond_f
    return-void
.end method

###### Class com.sdsmdg.tastytoast.ConfusingToastView.AnonymousClass1 (com.sdsmdg.tastytoast.ConfusingToastView$1)
.class Lcom/sdsmdg/tastytoast/ConfusingToastView$1;
.super Ljava/lang/Object;
.source "ConfusingToastView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sdsmdg/tastytoast/ConfusingToastView;->startViewAnim(FFJ)Landroid/animation/ValueAnimator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sdsmdg/tastytoast/ConfusingToastView;


# direct methods
.method constructor <init>(Lcom/sdsmdg/tastytoast/ConfusingToastView;)V
    .registers 2
    .param p1, "this$0"    # Lcom/sdsmdg/tastytoast/ConfusingToastView;

    .prologue
    .line 116
    iput-object p1, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView$1;->this$0:Lcom/sdsmdg/tastytoast/ConfusingToastView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 5
    .param p1, "valueAnimator"    # Landroid/animation/ValueAnimator;

    .prologue
    .line 120
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView$1;->this$0:Lcom/sdsmdg/tastytoast/ConfusingToastView;

    iget v1, v0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->angle:F

    const/high16 v2, 0x40800000    # 4.0f

    add-float/2addr v1, v2

    iput v1, v0, Lcom/sdsmdg/tastytoast/ConfusingToastView;->angle:F

    .line 121
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ConfusingToastView$1;->this$0:Lcom/sdsmdg/tastytoast/ConfusingToastView;

    invoke-virtual {v0}, Lcom/sdsmdg/tastytoast/ConfusingToastView;->postInvalidate()V

    .line 122
    return-void
.end method
