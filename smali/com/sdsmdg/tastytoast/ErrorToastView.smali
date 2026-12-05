###### Class com.sdsmdg.tastytoast.ErrorToastView (com.sdsmdg.tastytoast.ErrorToastView)
.class public Lcom/sdsmdg/tastytoast/ErrorToastView;
.super Landroid/view/View;
.source "ErrorToastView.java"


# instance fields
.field private endAngle:F

.field private isJustVisible:Z

.field private isSad:Z

.field leftEyeRectF:Landroid/graphics/RectF;

.field mAnimatedValue:F

.field private mEyeWidth:F

.field private mPadding:F

.field private mPaint:Landroid/graphics/Paint;

.field private mWidth:F

.field rectF:Landroid/graphics/RectF;

.field rightEyeRectF:Landroid/graphics/RectF;

.field valueAnimator:Landroid/animation/ValueAnimator;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 33
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 18
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->rectF:Landroid/graphics/RectF;

    .line 19
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->leftEyeRectF:Landroid/graphics/RectF;

    .line 20
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->rightEyeRectF:Landroid/graphics/RectF;

    .line 22
    iput v1, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mAnimatedValue:F

    .line 24
    iput v1, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mWidth:F

    .line 25
    iput v1, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mEyeWidth:F

    .line 26
    iput v1, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mPadding:F

    .line 27
    iput v1, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->endAngle:F

    .line 28
    iput-boolean v2, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->isJustVisible:Z

    .line 29
    iput-boolean v2, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->isSad:Z

    .line 34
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

    iput-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->rectF:Landroid/graphics/RectF;

    .line 19
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->leftEyeRectF:Landroid/graphics/RectF;

    .line 20
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->rightEyeRectF:Landroid/graphics/RectF;

    .line 22
    iput v1, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mAnimatedValue:F

    .line 24
    iput v1, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mWidth:F

    .line 25
    iput v1, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mEyeWidth:F

    .line 26
    iput v1, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mPadding:F

    .line 27
    iput v1, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->endAngle:F

    .line 28
    iput-boolean v2, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->isJustVisible:Z

    .line 29
    iput-boolean v2, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->isSad:Z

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

    iput-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->rectF:Landroid/graphics/RectF;

    .line 19
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->leftEyeRectF:Landroid/graphics/RectF;

    .line 20
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->rightEyeRectF:Landroid/graphics/RectF;

    .line 22
    iput v1, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mAnimatedValue:F

    .line 24
    iput v1, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mWidth:F

    .line 25
    iput v1, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mEyeWidth:F

    .line 26
    iput v1, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mPadding:F

    .line 27
    iput v1, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->endAngle:F

    .line 28
    iput-boolean v2, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->isJustVisible:Z

    .line 29
    iput-boolean v2, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->isSad:Z

    .line 42
    return-void
.end method

.method static synthetic access$002(Lcom/sdsmdg/tastytoast/ErrorToastView;Z)Z
    .registers 2
    .param p0, "x0"    # Lcom/sdsmdg/tastytoast/ErrorToastView;
    .param p1, "x1"    # Z

    .prologue
    .line 16
    iput-boolean p1, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->isSad:Z

    return p1
.end method

.method static synthetic access$102(Lcom/sdsmdg/tastytoast/ErrorToastView;Z)Z
    .registers 2
    .param p0, "x0"    # Lcom/sdsmdg/tastytoast/ErrorToastView;
    .param p1, "x1"    # Z

    .prologue
    .line 16
    iput-boolean p1, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->isJustVisible:Z

    return p1
.end method

.method static synthetic access$202(Lcom/sdsmdg/tastytoast/ErrorToastView;F)F
    .registers 2
    .param p0, "x0"    # Lcom/sdsmdg/tastytoast/ErrorToastView;
    .param p1, "x1"    # F

    .prologue
    .line 16
    iput p1, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->endAngle:F

    return p1
.end method

.method private initPaint()V
    .registers 3

    .prologue
    .line 55
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mPaint:Landroid/graphics/Paint;

    .line 56
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 57
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 58
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mPaint:Landroid/graphics/Paint;

    const-string v1, "#d9534f"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 59
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mPaint:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {p0, v1}, Lcom/sdsmdg/tastytoast/ErrorToastView;->dip2px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 60
    return-void
.end method

.method private initRect()V
    .registers 9

    .prologue
    const/high16 v7, 0x40400000    # 3.0f

    const/high16 v6, 0x40000000    # 2.0f

    .line 63
    new-instance v0, Landroid/graphics/RectF;

    iget v1, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mPadding:F

    div-float/2addr v1, v6

    iget v2, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mWidth:F

    div-float/2addr v2, v6

    iget v3, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mWidth:F

    iget v4, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mPadding:F

    div-float/2addr v4, v6

    sub-float/2addr v3, v4

    iget v4, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mWidth:F

    mul-float/2addr v4, v7

    div-float/2addr v4, v6

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->rectF:Landroid/graphics/RectF;

    .line 64
    new-instance v0, Landroid/graphics/RectF;

    iget v1, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mPadding:F

    iget v2, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mEyeWidth:F

    add-float/2addr v1, v2

    iget v2, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mEyeWidth:F

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mWidth:F

    div-float/2addr v2, v7

    iget v3, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mEyeWidth:F

    sub-float/2addr v2, v3

    iget v3, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mPadding:F

    iget v4, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mEyeWidth:F

    add-float/2addr v3, v4

    iget v4, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mEyeWidth:F

    add-float/2addr v3, v4

    iget v4, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mWidth:F

    div-float/2addr v4, v7

    iget v5, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mEyeWidth:F

    add-float/2addr v4, v5

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->leftEyeRectF:Landroid/graphics/RectF;

    .line 66
    new-instance v0, Landroid/graphics/RectF;

    iget v1, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mWidth:F

    iget v2, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mPadding:F

    sub-float/2addr v1, v2

    const/high16 v2, 0x40a00000    # 5.0f

    iget v3, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mEyeWidth:F

    mul-float/2addr v2, v3

    div-float/2addr v2, v6

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mWidth:F

    div-float/2addr v2, v7

    iget v3, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mEyeWidth:F

    sub-float/2addr v2, v3

    iget v3, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mWidth:F

    iget v4, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mPadding:F

    sub-float/2addr v3, v4

    iget v4, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mEyeWidth:F

    div-float/2addr v4, v6

    sub-float/2addr v3, v4

    iget v4, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mWidth:F

    div-float/2addr v4, v7

    iget v5, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mEyeWidth:F

    add-float/2addr v4, v5

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->rightEyeRectF:Landroid/graphics/RectF;

    .line 68
    return-void
.end method

.method private startViewAnim(FFJ)Landroid/animation/ValueAnimator;
    .registers 8
    .param p1, "startF"    # F
    .param p2, "endF"    # F
    .param p3, "time"    # J

    .prologue
    .line 109
    const/4 v0, 0x2

    new-array v0, v0, [F

    const/4 v1, 0x0

    aput p1, v0, v1

    const/4 v1, 0x1

    aput p2, v0, v1

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    .line 110
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0, p3, p4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 111
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 112
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/sdsmdg/tastytoast/ErrorToastView$1;

    invoke-direct {v1, p0}, Lcom/sdsmdg/tastytoast/ErrorToastView$1;-><init>(Lcom/sdsmdg/tastytoast/ErrorToastView;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 136
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-nez v0, :cond_35

    .line 137
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 140
    :cond_35
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    return-object v0
.end method


# virtual methods
.method public dip2px(F)I
    .registers 5
    .param p1, "dpValue"    # F

    .prologue
    .line 88
    invoke-virtual {p0}, Lcom/sdsmdg/tastytoast/ErrorToastView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v0, v1, Landroid/util/DisplayMetrics;->density:F

    .line 89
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
    const/high16 v7, 0x40400000    # 3.0f

    const/high16 v6, 0x40000000    # 2.0f

    const/4 v4, 0x0

    .line 72
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 73
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 74
    iget-object v1, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->rectF:Landroid/graphics/RectF;

    const/high16 v2, 0x43520000    # 210.0f

    iget v3, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->endAngle:F

    iget-object v5, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mPaint:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 76
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 77
    iget-boolean v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->isJustVisible:Z

    if-eqz v0, :cond_4f

    .line 78
    iget v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mPadding:F

    iget v1, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mEyeWidth:F

    add-float/2addr v0, v1

    iget v1, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mEyeWidth:F

    div-float/2addr v1, v6

    add-float/2addr v0, v1

    iget v1, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mWidth:F

    div-float/2addr v1, v7

    iget v2, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mEyeWidth:F

    iget-object v3, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 79
    iget v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mWidth:F

    iget v1, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mPadding:F

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mEyeWidth:F

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mEyeWidth:F

    div-float/2addr v1, v6

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mWidth:F

    div-float/2addr v1, v7

    iget v2, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mEyeWidth:F

    iget-object v3, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 81
    :cond_4f
    iget-boolean v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->isSad:Z

    if-eqz v0, :cond_6b

    .line 82
    iget-object v1, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->leftEyeRectF:Landroid/graphics/RectF;

    const/high16 v2, 0x43200000    # 160.0f

    const/high16 v3, -0x3ca40000    # -220.0f

    iget-object v5, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mPaint:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 83
    iget-object v1, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->rightEyeRectF:Landroid/graphics/RectF;

    const/high16 v2, 0x41a00000    # 20.0f

    const/high16 v3, 0x435c0000    # 220.0f

    iget-object v5, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mPaint:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 85
    :cond_6b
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
    invoke-direct {p0}, Lcom/sdsmdg/tastytoast/ErrorToastView;->initPaint()V

    .line 48
    invoke-direct {p0}, Lcom/sdsmdg/tastytoast/ErrorToastView;->initRect()V

    .line 49
    invoke-virtual {p0}, Lcom/sdsmdg/tastytoast/ErrorToastView;->getMeasuredWidth()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mWidth:F

    .line 50
    const/high16 v0, 0x41200000    # 10.0f

    invoke-virtual {p0, v0}, Lcom/sdsmdg/tastytoast/ErrorToastView;->dip2px(F)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mPadding:F

    .line 51
    const/high16 v0, 0x40400000    # 3.0f

    invoke-virtual {p0, v0}, Lcom/sdsmdg/tastytoast/ErrorToastView;->dip2px(F)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mEyeWidth:F

    .line 52
    return-void
.end method

.method public startAnim()V
    .registers 5

    .prologue
    .line 93
    invoke-virtual {p0}, Lcom/sdsmdg/tastytoast/ErrorToastView;->stopAnim()V

    .line 94
    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    const-wide/16 v2, 0x7d0

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/sdsmdg/tastytoast/ErrorToastView;->startViewAnim(FFJ)Landroid/animation/ValueAnimator;

    .line 95
    return-void
.end method

.method public stopAnim()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 98
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_16

    .line 99
    invoke-virtual {p0}, Lcom/sdsmdg/tastytoast/ErrorToastView;->clearAnimation()V

    .line 100
    iput-boolean v2, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->isSad:Z

    .line 101
    iput v1, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->endAngle:F

    .line 102
    iput-boolean v2, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->isJustVisible:Z

    .line 103
    iput v1, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mAnimatedValue:F

    .line 104
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->end()V

    .line 106
    :cond_16
    return-void
.end method

###### Class com.sdsmdg.tastytoast.ErrorToastView.AnonymousClass1 (com.sdsmdg.tastytoast.ErrorToastView$1)
.class Lcom/sdsmdg/tastytoast/ErrorToastView$1;
.super Ljava/lang/Object;
.source "ErrorToastView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sdsmdg/tastytoast/ErrorToastView;->startViewAnim(FFJ)Landroid/animation/ValueAnimator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sdsmdg/tastytoast/ErrorToastView;


# direct methods
.method constructor <init>(Lcom/sdsmdg/tastytoast/ErrorToastView;)V
    .registers 2
    .param p1, "this$0"    # Lcom/sdsmdg/tastytoast/ErrorToastView;

    .prologue
    .line 112
    iput-object p1, p0, Lcom/sdsmdg/tastytoast/ErrorToastView$1;->this$0:Lcom/sdsmdg/tastytoast/ErrorToastView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 9
    .param p1, "valueAnimator"    # Landroid/animation/ValueAnimator;

    .prologue
    const/high16 v6, 0x42f00000    # 120.0f

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 116
    iget-object v1, p0, Lcom/sdsmdg/tastytoast/ErrorToastView$1;->this$0:Lcom/sdsmdg/tastytoast/ErrorToastView;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    iput v0, v1, Lcom/sdsmdg/tastytoast/ErrorToastView;->mAnimatedValue:F

    .line 117
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView$1;->this$0:Lcom/sdsmdg/tastytoast/ErrorToastView;

    iget v0, v0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mAnimatedValue:F

    float-to-double v0, v0

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    cmpg-double v0, v0, v2

    if-gez v0, :cond_3e

    .line 118
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView$1;->this$0:Lcom/sdsmdg/tastytoast/ErrorToastView;

    invoke-static {v0, v4}, Lcom/sdsmdg/tastytoast/ErrorToastView;->access$002(Lcom/sdsmdg/tastytoast/ErrorToastView;Z)Z

    .line 119
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView$1;->this$0:Lcom/sdsmdg/tastytoast/ErrorToastView;

    invoke-static {v0, v4}, Lcom/sdsmdg/tastytoast/ErrorToastView;->access$102(Lcom/sdsmdg/tastytoast/ErrorToastView;Z)Z

    .line 120
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView$1;->this$0:Lcom/sdsmdg/tastytoast/ErrorToastView;

    const/high16 v1, 0x43700000    # 240.0f

    iget-object v2, p0, Lcom/sdsmdg/tastytoast/ErrorToastView$1;->this$0:Lcom/sdsmdg/tastytoast/ErrorToastView;

    iget v2, v2, Lcom/sdsmdg/tastytoast/ErrorToastView;->mAnimatedValue:F

    mul-float/2addr v1, v2

    invoke-static {v0, v1}, Lcom/sdsmdg/tastytoast/ErrorToastView;->access$202(Lcom/sdsmdg/tastytoast/ErrorToastView;F)F

    .line 121
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView$1;->this$0:Lcom/sdsmdg/tastytoast/ErrorToastView;

    invoke-static {v0, v5}, Lcom/sdsmdg/tastytoast/ErrorToastView;->access$102(Lcom/sdsmdg/tastytoast/ErrorToastView;Z)Z

    .line 132
    :goto_38
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView$1;->this$0:Lcom/sdsmdg/tastytoast/ErrorToastView;

    invoke-virtual {v0}, Lcom/sdsmdg/tastytoast/ErrorToastView;->postInvalidate()V

    .line 133
    return-void

    .line 122
    :cond_3e
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView$1;->this$0:Lcom/sdsmdg/tastytoast/ErrorToastView;

    iget v0, v0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mAnimatedValue:F

    float-to-double v0, v0

    const-wide v2, 0x3fe199999999999aL    # 0.55

    cmpl-double v0, v0, v2

    if-lez v0, :cond_6a

    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView$1;->this$0:Lcom/sdsmdg/tastytoast/ErrorToastView;

    iget v0, v0, Lcom/sdsmdg/tastytoast/ErrorToastView;->mAnimatedValue:F

    float-to-double v0, v0

    const-wide v2, 0x3fe6666666666666L    # 0.7

    cmpg-double v0, v0, v2

    if-gez v0, :cond_6a

    .line 123
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView$1;->this$0:Lcom/sdsmdg/tastytoast/ErrorToastView;

    invoke-static {v0, v6}, Lcom/sdsmdg/tastytoast/ErrorToastView;->access$202(Lcom/sdsmdg/tastytoast/ErrorToastView;F)F

    .line 124
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView$1;->this$0:Lcom/sdsmdg/tastytoast/ErrorToastView;

    invoke-static {v0, v4}, Lcom/sdsmdg/tastytoast/ErrorToastView;->access$002(Lcom/sdsmdg/tastytoast/ErrorToastView;Z)Z

    .line 125
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView$1;->this$0:Lcom/sdsmdg/tastytoast/ErrorToastView;

    invoke-static {v0, v5}, Lcom/sdsmdg/tastytoast/ErrorToastView;->access$102(Lcom/sdsmdg/tastytoast/ErrorToastView;Z)Z

    goto :goto_38

    .line 127
    :cond_6a
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView$1;->this$0:Lcom/sdsmdg/tastytoast/ErrorToastView;

    invoke-static {v0, v6}, Lcom/sdsmdg/tastytoast/ErrorToastView;->access$202(Lcom/sdsmdg/tastytoast/ErrorToastView;F)F

    .line 128
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView$1;->this$0:Lcom/sdsmdg/tastytoast/ErrorToastView;

    invoke-static {v0, v5}, Lcom/sdsmdg/tastytoast/ErrorToastView;->access$002(Lcom/sdsmdg/tastytoast/ErrorToastView;Z)Z

    .line 129
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/ErrorToastView$1;->this$0:Lcom/sdsmdg/tastytoast/ErrorToastView;

    invoke-static {v0, v4}, Lcom/sdsmdg/tastytoast/ErrorToastView;->access$102(Lcom/sdsmdg/tastytoast/ErrorToastView;Z)Z

    goto :goto_38
.end method
