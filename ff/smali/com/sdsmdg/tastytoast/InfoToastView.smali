###### Class com.sdsmdg.tastytoast.InfoToastView (com.sdsmdg.tastytoast.InfoToastView)
.class public Lcom/sdsmdg/tastytoast/InfoToastView;
.super Landroid/view/View;
.source "InfoToastView.java"


# instance fields
.field private TAG:Ljava/lang/String;

.field private endPoint:F

.field private isEyeLeft:Z

.field private isEyeMiddle:Z

.field private isEyeRight:Z

.field mAnimatedValue:F

.field private mEyeWidth:F

.field private mPadding:F

.field private mPaint:Landroid/graphics/Paint;

.field private mWidth:F

.field rectF:Landroid/graphics/RectF;

.field valueAnimator:Landroid/animation/ValueAnimator;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 32
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 18
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->rectF:Landroid/graphics/RectF;

    .line 20
    iput v1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mAnimatedValue:F

    .line 21
    const-string v0, "com.sdsmdg.tastytoast"

    iput-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->TAG:Ljava/lang/String;

    .line 23
    iput v1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mWidth:F

    .line 24
    iput v1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mEyeWidth:F

    .line 25
    iput v1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mPadding:F

    .line 26
    iput v1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->endPoint:F

    .line 27
    iput-boolean v2, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->isEyeLeft:Z

    .line 28
    iput-boolean v2, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->isEyeRight:Z

    .line 29
    iput-boolean v2, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->isEyeMiddle:Z

    .line 33
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 37
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 18
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->rectF:Landroid/graphics/RectF;

    .line 20
    iput v1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mAnimatedValue:F

    .line 21
    const-string v0, "com.sdsmdg.tastytoast"

    iput-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->TAG:Ljava/lang/String;

    .line 23
    iput v1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mWidth:F

    .line 24
    iput v1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mEyeWidth:F

    .line 25
    iput v1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mPadding:F

    .line 26
    iput v1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->endPoint:F

    .line 27
    iput-boolean v2, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->isEyeLeft:Z

    .line 28
    iput-boolean v2, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->isEyeRight:Z

    .line 29
    iput-boolean v2, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->isEyeMiddle:Z

    .line 38
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyleAttr"    # I

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 41
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 18
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->rectF:Landroid/graphics/RectF;

    .line 20
    iput v1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mAnimatedValue:F

    .line 21
    const-string v0, "com.sdsmdg.tastytoast"

    iput-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->TAG:Ljava/lang/String;

    .line 23
    iput v1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mWidth:F

    .line 24
    iput v1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mEyeWidth:F

    .line 25
    iput v1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mPadding:F

    .line 26
    iput v1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->endPoint:F

    .line 27
    iput-boolean v2, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->isEyeLeft:Z

    .line 28
    iput-boolean v2, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->isEyeRight:Z

    .line 29
    iput-boolean v2, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->isEyeMiddle:Z

    .line 42
    return-void
.end method

.method static synthetic access$002(Lcom/sdsmdg/tastytoast/InfoToastView;F)F
    .registers 2
    .param p0, "x0"    # Lcom/sdsmdg/tastytoast/InfoToastView;
    .param p1, "x1"    # F

    .prologue
    .line 16
    iput p1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->endPoint:F

    return p1
.end method

.method static synthetic access$100(Lcom/sdsmdg/tastytoast/InfoToastView;)F
    .registers 2
    .param p0, "x0"    # Lcom/sdsmdg/tastytoast/InfoToastView;

    .prologue
    .line 16
    iget v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mWidth:F

    return v0
.end method

.method static synthetic access$200(Lcom/sdsmdg/tastytoast/InfoToastView;)F
    .registers 2
    .param p0, "x0"    # Lcom/sdsmdg/tastytoast/InfoToastView;

    .prologue
    .line 16
    iget v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mPadding:F

    return v0
.end method

.method static synthetic access$302(Lcom/sdsmdg/tastytoast/InfoToastView;Z)Z
    .registers 2
    .param p0, "x0"    # Lcom/sdsmdg/tastytoast/InfoToastView;
    .param p1, "x1"    # Z

    .prologue
    .line 16
    iput-boolean p1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->isEyeRight:Z

    return p1
.end method

.method static synthetic access$402(Lcom/sdsmdg/tastytoast/InfoToastView;Z)Z
    .registers 2
    .param p0, "x0"    # Lcom/sdsmdg/tastytoast/InfoToastView;
    .param p1, "x1"    # Z

    .prologue
    .line 16
    iput-boolean p1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->isEyeLeft:Z

    return p1
.end method

.method static synthetic access$502(Lcom/sdsmdg/tastytoast/InfoToastView;Z)Z
    .registers 2
    .param p0, "x0"    # Lcom/sdsmdg/tastytoast/InfoToastView;
    .param p1, "x1"    # Z

    .prologue
    .line 16
    iput-boolean p1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->isEyeMiddle:Z

    return p1
.end method

.method private initPaint()V
    .registers 3

    .prologue
    .line 56
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mPaint:Landroid/graphics/Paint;

    .line 57
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 58
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 59
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mPaint:Landroid/graphics/Paint;

    const-string v1, "#337ab7"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 60
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mPaint:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {p0, v1}, Lcom/sdsmdg/tastytoast/InfoToastView;->dip2px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 62
    return-void
.end method

.method private initRect()V
    .registers 7

    .prologue
    .line 65
    new-instance v0, Landroid/graphics/RectF;

    iget v1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mPadding:F

    iget v2, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mPadding:F

    iget v3, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mWidth:F

    iget v4, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mPadding:F

    sub-float/2addr v3, v4

    iget v4, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mWidth:F

    iget v5, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mPadding:F

    sub-float/2addr v4, v5

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->rectF:Landroid/graphics/RectF;

    .line 66
    return-void
.end method

.method private startViewAnim(FFJ)Landroid/animation/ValueAnimator;
    .registers 8
    .param p1, "startF"    # F
    .param p2, "endF"    # F
    .param p3, "time"    # J

    .prologue
    .line 112
    const/4 v0, 0x2

    new-array v0, v0, [F

    const/4 v1, 0x0

    aput p1, v0, v1

    const/4 v1, 0x1

    aput p2, v0, v1

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    .line 113
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0, p3, p4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 114
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 115
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/sdsmdg/tastytoast/InfoToastView$1;

    invoke-direct {v1, p0}, Lcom/sdsmdg/tastytoast/InfoToastView$1;-><init>(Lcom/sdsmdg/tastytoast/InfoToastView;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 156
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-nez v0, :cond_35

    .line 157
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 160
    :cond_35
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    return-object v0
.end method


# virtual methods
.method public dip2px(F)I
    .registers 5
    .param p1, "dpValue"    # F

    .prologue
    .line 90
    invoke-virtual {p0}, Lcom/sdsmdg/tastytoast/InfoToastView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v0, v1, Landroid/util/DisplayMetrics;->density:F

    .line 91
    .local v0, "scale":F
    mul-float v1, p1, v0

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v1, v2

    float-to-int v1, v1

    return v1
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 10
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    const/high16 v7, 0x40000000    # 2.0f

    const/high16 v6, 0x40400000    # 3.0f

    .line 70
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 71
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 72
    iget v1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mPadding:F

    iget v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mWidth:F

    iget v2, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mPadding:F

    mul-float/2addr v2, v6

    div-float/2addr v2, v7

    sub-float v2, v0, v2

    iget v3, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->endPoint:F

    iget v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mWidth:F

    iget v4, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mPadding:F

    mul-float/2addr v4, v6

    div-float/2addr v4, v7

    sub-float v4, v0, v4

    iget-object v5, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mPaint:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 73
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 75
    iget-boolean v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->isEyeLeft:Z

    if-eqz v0, :cond_55

    .line 76
    iget v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mPadding:F

    iget v1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mEyeWidth:F

    add-float/2addr v0, v1

    iget v1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mWidth:F

    div-float/2addr v1, v6

    iget v2, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mEyeWidth:F

    iget-object v3, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 77
    iget v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mWidth:F

    iget v1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mPadding:F

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mEyeWidth:F

    mul-float/2addr v1, v7

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mWidth:F

    div-float/2addr v1, v6

    iget v2, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mEyeWidth:F

    iget-object v3, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 79
    :cond_55
    iget-boolean v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->isEyeMiddle:Z

    if-eqz v0, :cond_80

    .line 80
    iget v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mPadding:F

    iget v1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mEyeWidth:F

    mul-float/2addr v1, v6

    div-float/2addr v1, v7

    add-float/2addr v0, v1

    iget v1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mWidth:F

    div-float/2addr v1, v6

    iget v2, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mEyeWidth:F

    iget-object v3, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 81
    iget v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mWidth:F

    iget v1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mPadding:F

    sub-float/2addr v0, v1

    const/high16 v1, 0x40a00000    # 5.0f

    iget v2, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mEyeWidth:F

    mul-float/2addr v1, v2

    div-float/2addr v1, v7

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mWidth:F

    div-float/2addr v1, v6

    iget v2, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mEyeWidth:F

    iget-object v3, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 83
    :cond_80
    iget-boolean v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->isEyeRight:Z

    if-eqz v0, :cond_a6

    .line 84
    iget v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mPadding:F

    iget v1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mEyeWidth:F

    mul-float/2addr v1, v7

    add-float/2addr v0, v1

    iget v1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mWidth:F

    div-float/2addr v1, v6

    iget v2, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mEyeWidth:F

    iget-object v3, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 85
    iget v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mWidth:F

    iget v1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mPadding:F

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mEyeWidth:F

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mWidth:F

    div-float/2addr v1, v6

    iget v2, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mEyeWidth:F

    iget-object v3, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 87
    :cond_a6
    return-void
.end method

.method protected onMeasure(II)V
    .registers 4
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    .prologue
    .line 46
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    .line 47
    invoke-direct {p0}, Lcom/sdsmdg/tastytoast/InfoToastView;->initPaint()V

    .line 48
    invoke-direct {p0}, Lcom/sdsmdg/tastytoast/InfoToastView;->initRect()V

    .line 49
    invoke-virtual {p0}, Lcom/sdsmdg/tastytoast/InfoToastView;->getMeasuredWidth()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mWidth:F

    .line 50
    const/high16 v0, 0x41200000    # 10.0f

    invoke-virtual {p0, v0}, Lcom/sdsmdg/tastytoast/InfoToastView;->dip2px(F)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mPadding:F

    .line 51
    const/high16 v0, 0x40400000    # 3.0f

    invoke-virtual {p0, v0}, Lcom/sdsmdg/tastytoast/InfoToastView;->dip2px(F)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mEyeWidth:F

    .line 52
    iget v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mPadding:F

    iput v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->endPoint:F

    .line 53
    return-void
.end method

.method public startAnim()V
    .registers 5

    .prologue
    .line 95
    invoke-virtual {p0}, Lcom/sdsmdg/tastytoast/InfoToastView;->stopAnim()V

    .line 96
    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    const-wide/16 v2, 0x7d0

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/sdsmdg/tastytoast/InfoToastView;->startViewAnim(FFJ)Landroid/animation/ValueAnimator;

    .line 97
    return-void
.end method

.method public stopAnim()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 100
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_1a

    .line 101
    invoke-virtual {p0}, Lcom/sdsmdg/tastytoast/InfoToastView;->clearAnimation()V

    .line 102
    iput-boolean v1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->isEyeLeft:Z

    .line 103
    iput-boolean v1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->isEyeMiddle:Z

    .line 104
    iput-boolean v1, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->isEyeRight:Z

    .line 105
    iget v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mPadding:F

    iput v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->endPoint:F

    .line 106
    const/4 v0, 0x0

    iput v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->mAnimatedValue:F

    .line 107
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->end()V

    .line 109
    :cond_1a
    return-void
.end method

###### Class com.sdsmdg.tastytoast.InfoToastView.AnonymousClass1 (com.sdsmdg.tastytoast.InfoToastView$1)
.class Lcom/sdsmdg/tastytoast/InfoToastView$1;
.super Ljava/lang/Object;
.source "InfoToastView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sdsmdg/tastytoast/InfoToastView;->startViewAnim(FFJ)Landroid/animation/ValueAnimator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sdsmdg/tastytoast/InfoToastView;


# direct methods
.method constructor <init>(Lcom/sdsmdg/tastytoast/InfoToastView;)V
    .registers 2
    .param p1, "this$0"    # Lcom/sdsmdg/tastytoast/InfoToastView;

    .prologue
    .line 115
    iput-object p1, p0, Lcom/sdsmdg/tastytoast/InfoToastView$1;->this$0:Lcom/sdsmdg/tastytoast/InfoToastView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 10
    .param p1, "valueAnimator"    # Landroid/animation/ValueAnimator;

    .prologue
    const/high16 v7, 0x40800000    # 4.0f

    const/high16 v6, 0x40000000    # 2.0f

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 119
    iget-object v1, p0, Lcom/sdsmdg/tastytoast/InfoToastView$1;->this$0:Lcom/sdsmdg/tastytoast/InfoToastView;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    iput v0, v1, Lcom/sdsmdg/tastytoast/InfoToastView;->mAnimatedValue:F

    .line 122
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView$1;->this$0:Lcom/sdsmdg/tastytoast/InfoToastView;

    iget v0, v0, Lcom/sdsmdg/tastytoast/InfoToastView;->mAnimatedValue:F

    float-to-double v0, v0

    const-wide v2, 0x3feccccccccccccdL    # 0.9

    cmpg-double v0, v0, v2

    if-gez v0, :cond_61

    .line 123
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView$1;->this$0:Lcom/sdsmdg/tastytoast/InfoToastView;

    iget-object v1, p0, Lcom/sdsmdg/tastytoast/InfoToastView$1;->this$0:Lcom/sdsmdg/tastytoast/InfoToastView;

    invoke-static {v1}, Lcom/sdsmdg/tastytoast/InfoToastView;->access$100(Lcom/sdsmdg/tastytoast/InfoToastView;)F

    move-result v1

    mul-float/2addr v1, v6

    iget-object v2, p0, Lcom/sdsmdg/tastytoast/InfoToastView$1;->this$0:Lcom/sdsmdg/tastytoast/InfoToastView;

    invoke-static {v2}, Lcom/sdsmdg/tastytoast/InfoToastView;->access$200(Lcom/sdsmdg/tastytoast/InfoToastView;)F

    move-result v2

    mul-float/2addr v2, v7

    sub-float/2addr v1, v2

    iget-object v2, p0, Lcom/sdsmdg/tastytoast/InfoToastView$1;->this$0:Lcom/sdsmdg/tastytoast/InfoToastView;

    iget v2, v2, Lcom/sdsmdg/tastytoast/InfoToastView;->mAnimatedValue:F

    div-float/2addr v2, v6

    mul-float/2addr v1, v2

    iget-object v2, p0, Lcom/sdsmdg/tastytoast/InfoToastView$1;->this$0:Lcom/sdsmdg/tastytoast/InfoToastView;

    invoke-static {v2}, Lcom/sdsmdg/tastytoast/InfoToastView;->access$200(Lcom/sdsmdg/tastytoast/InfoToastView;)F

    move-result v2

    add-float/2addr v1, v2

    invoke-static {v0, v1}, Lcom/sdsmdg/tastytoast/InfoToastView;->access$002(Lcom/sdsmdg/tastytoast/InfoToastView;F)F

    .line 128
    :goto_43
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView$1;->this$0:Lcom/sdsmdg/tastytoast/InfoToastView;

    iget v0, v0, Lcom/sdsmdg/tastytoast/InfoToastView;->mAnimatedValue:F

    float-to-double v0, v0

    const-wide v2, 0x3fc47ae147ae147bL    # 0.16

    cmpg-double v0, v0, v2

    if-gez v0, :cond_78

    .line 129
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView$1;->this$0:Lcom/sdsmdg/tastytoast/InfoToastView;

    invoke-static {v0, v5}, Lcom/sdsmdg/tastytoast/InfoToastView;->access$302(Lcom/sdsmdg/tastytoast/InfoToastView;Z)Z

    .line 130
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView$1;->this$0:Lcom/sdsmdg/tastytoast/InfoToastView;

    invoke-static {v0, v4}, Lcom/sdsmdg/tastytoast/InfoToastView;->access$402(Lcom/sdsmdg/tastytoast/InfoToastView;Z)Z

    .line 152
    :goto_5b
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView$1;->this$0:Lcom/sdsmdg/tastytoast/InfoToastView;

    invoke-virtual {v0}, Lcom/sdsmdg/tastytoast/InfoToastView;->postInvalidate()V

    .line 153
    return-void

    .line 125
    :cond_61
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView$1;->this$0:Lcom/sdsmdg/tastytoast/InfoToastView;

    iget-object v1, p0, Lcom/sdsmdg/tastytoast/InfoToastView$1;->this$0:Lcom/sdsmdg/tastytoast/InfoToastView;

    invoke-static {v1}, Lcom/sdsmdg/tastytoast/InfoToastView;->access$100(Lcom/sdsmdg/tastytoast/InfoToastView;)F

    move-result v1

    const/high16 v2, 0x40a00000    # 5.0f

    iget-object v3, p0, Lcom/sdsmdg/tastytoast/InfoToastView$1;->this$0:Lcom/sdsmdg/tastytoast/InfoToastView;

    invoke-static {v3}, Lcom/sdsmdg/tastytoast/InfoToastView;->access$200(Lcom/sdsmdg/tastytoast/InfoToastView;)F

    move-result v3

    mul-float/2addr v2, v3

    div-float/2addr v2, v7

    sub-float/2addr v1, v2

    invoke-static {v0, v1}, Lcom/sdsmdg/tastytoast/InfoToastView;->access$002(Lcom/sdsmdg/tastytoast/InfoToastView;F)F

    goto :goto_43

    .line 131
    :cond_78
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView$1;->this$0:Lcom/sdsmdg/tastytoast/InfoToastView;

    iget v0, v0, Lcom/sdsmdg/tastytoast/InfoToastView;->mAnimatedValue:F

    float-to-double v0, v0

    const-wide v2, 0x3fd47ae147ae147bL    # 0.32

    cmpg-double v0, v0, v2

    if-gez v0, :cond_91

    .line 132
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView$1;->this$0:Lcom/sdsmdg/tastytoast/InfoToastView;

    invoke-static {v0, v4}, Lcom/sdsmdg/tastytoast/InfoToastView;->access$302(Lcom/sdsmdg/tastytoast/InfoToastView;Z)Z

    .line 133
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView$1;->this$0:Lcom/sdsmdg/tastytoast/InfoToastView;

    invoke-static {v0, v5}, Lcom/sdsmdg/tastytoast/InfoToastView;->access$402(Lcom/sdsmdg/tastytoast/InfoToastView;Z)Z

    goto :goto_5b

    .line 134
    :cond_91
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView$1;->this$0:Lcom/sdsmdg/tastytoast/InfoToastView;

    iget v0, v0, Lcom/sdsmdg/tastytoast/InfoToastView;->mAnimatedValue:F

    float-to-double v0, v0

    const-wide v2, 0x3fdeb851eb851eb8L    # 0.48

    cmpg-double v0, v0, v2

    if-gez v0, :cond_aa

    .line 135
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView$1;->this$0:Lcom/sdsmdg/tastytoast/InfoToastView;

    invoke-static {v0, v5}, Lcom/sdsmdg/tastytoast/InfoToastView;->access$302(Lcom/sdsmdg/tastytoast/InfoToastView;Z)Z

    .line 136
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView$1;->this$0:Lcom/sdsmdg/tastytoast/InfoToastView;

    invoke-static {v0, v4}, Lcom/sdsmdg/tastytoast/InfoToastView;->access$402(Lcom/sdsmdg/tastytoast/InfoToastView;Z)Z

    goto :goto_5b

    .line 137
    :cond_aa
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView$1;->this$0:Lcom/sdsmdg/tastytoast/InfoToastView;

    iget v0, v0, Lcom/sdsmdg/tastytoast/InfoToastView;->mAnimatedValue:F

    float-to-double v0, v0

    const-wide v2, 0x3fe47ae147ae147bL    # 0.64

    cmpg-double v0, v0, v2

    if-gez v0, :cond_c3

    .line 138
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView$1;->this$0:Lcom/sdsmdg/tastytoast/InfoToastView;

    invoke-static {v0, v4}, Lcom/sdsmdg/tastytoast/InfoToastView;->access$302(Lcom/sdsmdg/tastytoast/InfoToastView;Z)Z

    .line 139
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView$1;->this$0:Lcom/sdsmdg/tastytoast/InfoToastView;

    invoke-static {v0, v5}, Lcom/sdsmdg/tastytoast/InfoToastView;->access$402(Lcom/sdsmdg/tastytoast/InfoToastView;Z)Z

    goto :goto_5b

    .line 140
    :cond_c3
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView$1;->this$0:Lcom/sdsmdg/tastytoast/InfoToastView;

    iget v0, v0, Lcom/sdsmdg/tastytoast/InfoToastView;->mAnimatedValue:F

    float-to-double v0, v0

    const-wide v2, 0x3fe999999999999aL    # 0.8

    cmpg-double v0, v0, v2

    if-gez v0, :cond_dc

    .line 141
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView$1;->this$0:Lcom/sdsmdg/tastytoast/InfoToastView;

    invoke-static {v0, v5}, Lcom/sdsmdg/tastytoast/InfoToastView;->access$302(Lcom/sdsmdg/tastytoast/InfoToastView;Z)Z

    .line 142
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView$1;->this$0:Lcom/sdsmdg/tastytoast/InfoToastView;

    invoke-static {v0, v4}, Lcom/sdsmdg/tastytoast/InfoToastView;->access$402(Lcom/sdsmdg/tastytoast/InfoToastView;Z)Z

    goto :goto_5b

    .line 143
    :cond_dc
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView$1;->this$0:Lcom/sdsmdg/tastytoast/InfoToastView;

    iget v0, v0, Lcom/sdsmdg/tastytoast/InfoToastView;->mAnimatedValue:F

    float-to-double v0, v0

    const-wide v2, 0x3feeb851eb851eb8L    # 0.96

    cmpg-double v0, v0, v2

    if-gez v0, :cond_f6

    .line 144
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView$1;->this$0:Lcom/sdsmdg/tastytoast/InfoToastView;

    invoke-static {v0, v4}, Lcom/sdsmdg/tastytoast/InfoToastView;->access$302(Lcom/sdsmdg/tastytoast/InfoToastView;Z)Z

    .line 145
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView$1;->this$0:Lcom/sdsmdg/tastytoast/InfoToastView;

    invoke-static {v0, v5}, Lcom/sdsmdg/tastytoast/InfoToastView;->access$402(Lcom/sdsmdg/tastytoast/InfoToastView;Z)Z

    goto/16 :goto_5b

    .line 147
    :cond_f6
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView$1;->this$0:Lcom/sdsmdg/tastytoast/InfoToastView;

    invoke-static {v0, v4}, Lcom/sdsmdg/tastytoast/InfoToastView;->access$402(Lcom/sdsmdg/tastytoast/InfoToastView;Z)Z

    .line 148
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView$1;->this$0:Lcom/sdsmdg/tastytoast/InfoToastView;

    invoke-static {v0, v5}, Lcom/sdsmdg/tastytoast/InfoToastView;->access$502(Lcom/sdsmdg/tastytoast/InfoToastView;Z)Z

    .line 149
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/InfoToastView$1;->this$0:Lcom/sdsmdg/tastytoast/InfoToastView;

    invoke-static {v0, v4}, Lcom/sdsmdg/tastytoast/InfoToastView;->access$302(Lcom/sdsmdg/tastytoast/InfoToastView;Z)Z

    goto/16 :goto_5b
.end method
