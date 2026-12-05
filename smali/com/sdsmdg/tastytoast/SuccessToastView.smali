###### Class com.sdsmdg.tastytoast.SuccessToastView (com.sdsmdg.tastytoast.SuccessToastView)
.class public Lcom/sdsmdg/tastytoast/SuccessToastView;
.super Landroid/view/View;
.source "SuccessToastView.java"


# instance fields
.field private endAngle:F

.field private isSmileLeft:Z

.field private isSmileRight:Z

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

    .line 30
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 18
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->rectF:Landroid/graphics/RectF;

    .line 20
    iput v1, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mAnimatedValue:F

    .line 22
    iput v1, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mWidth:F

    .line 23
    iput v1, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mEyeWidth:F

    .line 24
    iput v1, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mPadding:F

    .line 25
    iput v1, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->endAngle:F

    .line 26
    iput-boolean v2, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->isSmileLeft:Z

    .line 27
    iput-boolean v2, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->isSmileRight:Z

    .line 31
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 34
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 18
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->rectF:Landroid/graphics/RectF;

    .line 20
    iput v1, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mAnimatedValue:F

    .line 22
    iput v1, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mWidth:F

    .line 23
    iput v1, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mEyeWidth:F

    .line 24
    iput v1, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mPadding:F

    .line 25
    iput v1, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->endAngle:F

    .line 26
    iput-boolean v2, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->isSmileLeft:Z

    .line 27
    iput-boolean v2, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->isSmileRight:Z

    .line 35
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

    .line 38
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 18
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->rectF:Landroid/graphics/RectF;

    .line 20
    iput v1, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mAnimatedValue:F

    .line 22
    iput v1, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mWidth:F

    .line 23
    iput v1, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mEyeWidth:F

    .line 24
    iput v1, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mPadding:F

    .line 25
    iput v1, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->endAngle:F

    .line 26
    iput-boolean v2, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->isSmileLeft:Z

    .line 27
    iput-boolean v2, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->isSmileRight:Z

    .line 39
    return-void
.end method

.method static synthetic access$002(Lcom/sdsmdg/tastytoast/SuccessToastView;Z)Z
    .registers 2
    .param p0, "x0"    # Lcom/sdsmdg/tastytoast/SuccessToastView;
    .param p1, "x1"    # Z

    .prologue
    .line 16
    iput-boolean p1, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->isSmileLeft:Z

    return p1
.end method

.method static synthetic access$102(Lcom/sdsmdg/tastytoast/SuccessToastView;Z)Z
    .registers 2
    .param p0, "x0"    # Lcom/sdsmdg/tastytoast/SuccessToastView;
    .param p1, "x1"    # Z

    .prologue
    .line 16
    iput-boolean p1, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->isSmileRight:Z

    return p1
.end method

.method static synthetic access$202(Lcom/sdsmdg/tastytoast/SuccessToastView;F)F
    .registers 2
    .param p0, "x0"    # Lcom/sdsmdg/tastytoast/SuccessToastView;
    .param p1, "x1"    # F

    .prologue
    .line 16
    iput p1, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->endAngle:F

    return p1
.end method

.method private initPaint()V
    .registers 3

    .prologue
    .line 52
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mPaint:Landroid/graphics/Paint;

    .line 53
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 54
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 55
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mPaint:Landroid/graphics/Paint;

    const-string v1, "#5cb85c"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 56
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mPaint:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {p0, v1}, Lcom/sdsmdg/tastytoast/SuccessToastView;->dip2px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 57
    return-void
.end method

.method private initRect()V
    .registers 7

    .prologue
    .line 60
    new-instance v0, Landroid/graphics/RectF;

    iget v1, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mPadding:F

    iget v2, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mPadding:F

    iget v3, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mWidth:F

    iget v4, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mPadding:F

    sub-float/2addr v3, v4

    iget v4, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mWidth:F

    iget v5, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mPadding:F

    sub-float/2addr v4, v5

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->rectF:Landroid/graphics/RectF;

    .line 61
    return-void
.end method

.method private startViewAnim(FFJ)Landroid/animation/ValueAnimator;
    .registers 8
    .param p1, "startF"    # F
    .param p2, "endF"    # F
    .param p3, "time"    # J

    .prologue
    .line 99
    const/4 v0, 0x2

    new-array v0, v0, [F

    const/4 v1, 0x0

    aput p1, v0, v1

    const/4 v1, 0x1

    aput p2, v0, v1

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    .line 100
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0, p3, p4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 101
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 102
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/sdsmdg/tastytoast/SuccessToastView$1;

    invoke-direct {v1, p0}, Lcom/sdsmdg/tastytoast/SuccessToastView$1;-><init>(Lcom/sdsmdg/tastytoast/SuccessToastView;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 125
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-nez v0, :cond_35

    .line 126
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 129
    :cond_35
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    return-object v0
.end method


# virtual methods
.method public dip2px(F)I
    .registers 5
    .param p1, "dpValue"    # F

    .prologue
    .line 79
    invoke-virtual {p0}, Lcom/sdsmdg/tastytoast/SuccessToastView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v0, v1, Landroid/util/DisplayMetrics;->density:F

    .line 80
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

    .line 65
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 66
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 67
    iget-object v1, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->rectF:Landroid/graphics/RectF;

    const/high16 v2, 0x43340000    # 180.0f

    iget v3, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->endAngle:F

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mPaint:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 69
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 70
    iget-boolean v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->isSmileLeft:Z

    if-eqz v0, :cond_39

    .line 71
    iget v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mPadding:F

    iget v1, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mEyeWidth:F

    add-float/2addr v0, v1

    iget v1, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mEyeWidth:F

    div-float/2addr v1, v6

    add-float/2addr v0, v1

    iget v1, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mWidth:F

    div-float/2addr v1, v7

    iget v2, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mEyeWidth:F

    iget-object v3, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 73
    :cond_39
    iget-boolean v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->isSmileRight:Z

    if-eqz v0, :cond_53

    .line 74
    iget v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mWidth:F

    iget v1, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mPadding:F

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mEyeWidth:F

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mEyeWidth:F

    div-float/2addr v1, v6

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mWidth:F

    div-float/2addr v1, v7

    iget v2, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mEyeWidth:F

    iget-object v3, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 76
    :cond_53
    return-void
.end method

.method protected onMeasure(II)V
    .registers 4
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    .prologue
    .line 43
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    .line 44
    invoke-direct {p0}, Lcom/sdsmdg/tastytoast/SuccessToastView;->initPaint()V

    .line 45
    invoke-direct {p0}, Lcom/sdsmdg/tastytoast/SuccessToastView;->initRect()V

    .line 46
    invoke-virtual {p0}, Lcom/sdsmdg/tastytoast/SuccessToastView;->getMeasuredWidth()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mWidth:F

    .line 47
    const/high16 v0, 0x41200000    # 10.0f

    invoke-virtual {p0, v0}, Lcom/sdsmdg/tastytoast/SuccessToastView;->dip2px(F)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mPadding:F

    .line 48
    const/high16 v0, 0x40400000    # 3.0f

    invoke-virtual {p0, v0}, Lcom/sdsmdg/tastytoast/SuccessToastView;->dip2px(F)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mEyeWidth:F

    .line 49
    return-void
.end method

.method public startAnim()V
    .registers 5

    .prologue
    .line 84
    invoke-virtual {p0}, Lcom/sdsmdg/tastytoast/SuccessToastView;->stopAnim()V

    .line 85
    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    const-wide/16 v2, 0x7d0

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/sdsmdg/tastytoast/SuccessToastView;->startViewAnim(FFJ)Landroid/animation/ValueAnimator;

    .line 86
    return-void
.end method

.method public stopAnim()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 89
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_14

    .line 90
    invoke-virtual {p0}, Lcom/sdsmdg/tastytoast/SuccessToastView;->clearAnimation()V

    .line 91
    iput-boolean v1, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->isSmileLeft:Z

    .line 92
    iput-boolean v1, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->isSmileRight:Z

    .line 93
    const/4 v0, 0x0

    iput v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mAnimatedValue:F

    .line 94
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->end()V

    .line 96
    :cond_14
    return-void
.end method

###### Class com.sdsmdg.tastytoast.SuccessToastView.AnonymousClass1 (com.sdsmdg.tastytoast.SuccessToastView$1)
.class Lcom/sdsmdg/tastytoast/SuccessToastView$1;
.super Ljava/lang/Object;
.source "SuccessToastView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sdsmdg/tastytoast/SuccessToastView;->startViewAnim(FFJ)Landroid/animation/ValueAnimator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sdsmdg/tastytoast/SuccessToastView;


# direct methods
.method constructor <init>(Lcom/sdsmdg/tastytoast/SuccessToastView;)V
    .registers 2
    .param p1, "this$0"    # Lcom/sdsmdg/tastytoast/SuccessToastView;

    .prologue
    .line 102
    iput-object p1, p0, Lcom/sdsmdg/tastytoast/SuccessToastView$1;->this$0:Lcom/sdsmdg/tastytoast/SuccessToastView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 9
    .param p1, "valueAnimator"    # Landroid/animation/ValueAnimator;

    .prologue
    const/high16 v6, -0x3ccc0000    # -180.0f

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 106
    iget-object v1, p0, Lcom/sdsmdg/tastytoast/SuccessToastView$1;->this$0:Lcom/sdsmdg/tastytoast/SuccessToastView;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    iput v0, v1, Lcom/sdsmdg/tastytoast/SuccessToastView;->mAnimatedValue:F

    .line 107
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView$1;->this$0:Lcom/sdsmdg/tastytoast/SuccessToastView;

    iget v0, v0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mAnimatedValue:F

    float-to-double v0, v0

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    cmpg-double v0, v0, v2

    if-gez v0, :cond_39

    .line 108
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView$1;->this$0:Lcom/sdsmdg/tastytoast/SuccessToastView;

    invoke-static {v0, v4}, Lcom/sdsmdg/tastytoast/SuccessToastView;->access$002(Lcom/sdsmdg/tastytoast/SuccessToastView;Z)Z

    .line 109
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView$1;->this$0:Lcom/sdsmdg/tastytoast/SuccessToastView;

    invoke-static {v0, v4}, Lcom/sdsmdg/tastytoast/SuccessToastView;->access$102(Lcom/sdsmdg/tastytoast/SuccessToastView;Z)Z

    .line 110
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView$1;->this$0:Lcom/sdsmdg/tastytoast/SuccessToastView;

    const/high16 v1, -0x3c4c0000    # -360.0f

    iget-object v2, p0, Lcom/sdsmdg/tastytoast/SuccessToastView$1;->this$0:Lcom/sdsmdg/tastytoast/SuccessToastView;

    iget v2, v2, Lcom/sdsmdg/tastytoast/SuccessToastView;->mAnimatedValue:F

    mul-float/2addr v1, v2

    invoke-static {v0, v1}, Lcom/sdsmdg/tastytoast/SuccessToastView;->access$202(Lcom/sdsmdg/tastytoast/SuccessToastView;F)F

    .line 121
    :goto_33
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView$1;->this$0:Lcom/sdsmdg/tastytoast/SuccessToastView;

    invoke-virtual {v0}, Lcom/sdsmdg/tastytoast/SuccessToastView;->postInvalidate()V

    .line 122
    return-void

    .line 111
    :cond_39
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView$1;->this$0:Lcom/sdsmdg/tastytoast/SuccessToastView;

    iget v0, v0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mAnimatedValue:F

    float-to-double v0, v0

    const-wide v2, 0x3fe199999999999aL    # 0.55

    cmpl-double v0, v0, v2

    if-lez v0, :cond_65

    iget-object v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView$1;->this$0:Lcom/sdsmdg/tastytoast/SuccessToastView;

    iget v0, v0, Lcom/sdsmdg/tastytoast/SuccessToastView;->mAnimatedValue:F

    float-to-double v0, v0

    const-wide v2, 0x3fe6666666666666L    # 0.7

    cmpg-double v0, v0, v2

    if-gez v0, :cond_65

    .line 112
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView$1;->this$0:Lcom/sdsmdg/tastytoast/SuccessToastView;

    invoke-static {v0, v6}, Lcom/sdsmdg/tastytoast/SuccessToastView;->access$202(Lcom/sdsmdg/tastytoast/SuccessToastView;F)F

    .line 113
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView$1;->this$0:Lcom/sdsmdg/tastytoast/SuccessToastView;

    invoke-static {v0, v5}, Lcom/sdsmdg/tastytoast/SuccessToastView;->access$002(Lcom/sdsmdg/tastytoast/SuccessToastView;Z)Z

    .line 114
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView$1;->this$0:Lcom/sdsmdg/tastytoast/SuccessToastView;

    invoke-static {v0, v4}, Lcom/sdsmdg/tastytoast/SuccessToastView;->access$102(Lcom/sdsmdg/tastytoast/SuccessToastView;Z)Z

    goto :goto_33

    .line 116
    :cond_65
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView$1;->this$0:Lcom/sdsmdg/tastytoast/SuccessToastView;

    invoke-static {v0, v6}, Lcom/sdsmdg/tastytoast/SuccessToastView;->access$202(Lcom/sdsmdg/tastytoast/SuccessToastView;F)F

    .line 117
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView$1;->this$0:Lcom/sdsmdg/tastytoast/SuccessToastView;

    invoke-static {v0, v5}, Lcom/sdsmdg/tastytoast/SuccessToastView;->access$002(Lcom/sdsmdg/tastytoast/SuccessToastView;Z)Z

    .line 118
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/SuccessToastView$1;->this$0:Lcom/sdsmdg/tastytoast/SuccessToastView;

    invoke-static {v0, v5}, Lcom/sdsmdg/tastytoast/SuccessToastView;->access$102(Lcom/sdsmdg/tastytoast/SuccessToastView;Z)Z

    goto :goto_33
.end method
