###### Class com.sdsmdg.tastytoast.DefaultToastView (com.sdsmdg.tastytoast.DefaultToastView)
.class public Lcom/sdsmdg/tastytoast/DefaultToastView;
.super Landroid/view/View;
.source "DefaultToastView.java"


# instance fields
.field mAnimatedValue:F

.field private mPadding:F

.field private mPaint:Landroid/graphics/Paint;

.field private mSpikeLength:F

.field private mSpikePaint:Landroid/graphics/Paint;

.field private mWidth:F

.field valueAnimator:Landroid/animation/ValueAnimator;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/4 v0, 0x0

    .line 26
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 18
    iput v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mAnimatedValue:F

    .line 20
    iput v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mWidth:F

    .line 21
    iput v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mPadding:F

    .line 27
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    const/4 v0, 0x0

    .line 30
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 18
    iput v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mAnimatedValue:F

    .line 20
    iput v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mWidth:F

    .line 21
    iput v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mPadding:F

    .line 31
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyleAttr"    # I

    .prologue
    const/4 v0, 0x0

    .line 34
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 18
    iput v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mAnimatedValue:F

    .line 20
    iput v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mWidth:F

    .line 21
    iput v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mPadding:F

    .line 35
    return-void
.end method

.method private initPaint()V
    .registers 5

    .prologue
    const/4 v3, 0x1

    const/high16 v2, 0x40800000    # 4.0f

    .line 46
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mPaint:Landroid/graphics/Paint;

    .line 47
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 48
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 49
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mPaint:Landroid/graphics/Paint;

    const-string v1, "#222222"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 50
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mPaint:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {p0, v1}, Lcom/sdsmdg/tastytoast/DefaultToastView;->dip2px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 52
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mSpikePaint:Landroid/graphics/Paint;

    .line 53
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mSpikePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 54
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mSpikePaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 55
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mSpikePaint:Landroid/graphics/Paint;

    const-string v1, "#222222"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 56
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mSpikePaint:Landroid/graphics/Paint;

    invoke-virtual {p0, v2}, Lcom/sdsmdg/tastytoast/DefaultToastView;->dip2px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 58
    invoke-virtual {p0, v2}, Lcom/sdsmdg/tastytoast/DefaultToastView;->dip2px(F)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mSpikeLength:F

    .line 59
    return-void
.end method

.method private startViewAnim(FFJ)Landroid/animation/ValueAnimator;
    .registers 8
    .param p1, "startF"    # F
    .param p2, "endF"    # F
    .param p3, "time"    # J

    .prologue
    const/4 v2, 0x1

    .line 96
    const/4 v0, 0x2

    new-array v0, v0, [F

    const/4 v1, 0x0

    aput p1, v0, v1

    aput p2, v0, v2

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    .line 97
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0, p3, p4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 98
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 99
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 100
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0, v2}, Landroid/animation/ValueAnimator;->setRepeatMode(I)V

    .line 101
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/sdsmdg/tastytoast/DefaultToastView$1;

    invoke-direct {v1, p0}, Lcom/sdsmdg/tastytoast/DefaultToastView$1;-><init>(Lcom/sdsmdg/tastytoast/DefaultToastView;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 110
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-nez v0, :cond_40

    .line 111
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 114
    :cond_40
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    return-object v0
.end method


# virtual methods
.method public dip2px(F)I
    .registers 4
    .param p1, "dpValue"    # F

    .prologue
    .line 118
    invoke-virtual {p0}, Lcom/sdsmdg/tastytoast/DefaultToastView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v0, v1, Landroid/util/DisplayMetrics;->density:F

    .line 119
    .local v0, "scale":F
    mul-float v1, p1, v0

    float-to-int v1, v1

    return v1
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 14
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 63
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 64
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 65
    iget v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mWidth:F

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    iget v1, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mWidth:F

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    iget v2, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mWidth:F

    const/high16 v3, 0x40800000    # 4.0f

    div-float/2addr v2, v3

    iget-object v3, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 67
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_1b
    const/16 v0, 0x168

    if-ge v9, v0, :cond_b7

    .line 69
    iget v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mAnimatedValue:F

    const/high16 v1, 0x42200000    # 40.0f

    mul-float/2addr v0, v1

    int-to-float v1, v9

    add-float/2addr v0, v1

    float-to-int v6, v0

    .line 70
    .local v6, "angle":I
    iget v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mWidth:F

    const/high16 v1, 0x40800000    # 4.0f

    div-float/2addr v0, v1

    float-to-double v0, v0

    int-to-double v2, v6

    const-wide v4, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v2, v4

    const-wide v4, 0x4066800000000000L    # 180.0

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    mul-double/2addr v0, v2

    double-to-float v10, v0

    .line 71
    .local v10, "initialX":F
    iget v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mWidth:F

    const/high16 v1, 0x40800000    # 4.0f

    div-float/2addr v0, v1

    float-to-double v0, v0

    int-to-double v2, v6

    const-wide v4, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v2, v4

    const-wide v4, 0x4066800000000000L    # 180.0

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    mul-double/2addr v0, v2

    double-to-float v11, v0

    .line 72
    .local v11, "initialY":F
    iget v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mWidth:F

    const/high16 v1, 0x40800000    # 4.0f

    div-float/2addr v0, v1

    iget v1, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mSpikeLength:F

    add-float/2addr v0, v1

    float-to-double v0, v0

    int-to-double v2, v6

    const-wide v4, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v2, v4

    const-wide v4, 0x4066800000000000L    # 180.0

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    mul-double/2addr v0, v2

    double-to-float v7, v0

    .line 73
    .local v7, "finalX":F
    iget v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mWidth:F

    const/high16 v1, 0x40800000    # 4.0f

    div-float/2addr v0, v1

    iget v1, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mSpikeLength:F

    add-float/2addr v0, v1

    float-to-double v0, v0

    int-to-double v2, v6

    const-wide v4, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v2, v4

    const-wide v4, 0x4066800000000000L    # 180.0

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    mul-double/2addr v0, v2

    double-to-float v8, v0

    .line 74
    .local v8, "finalY":F
    iget v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mWidth:F

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    sub-float v1, v0, v10

    iget v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mWidth:F

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    sub-float v2, v0, v11

    iget v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mWidth:F

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v0, v3

    sub-float v3, v0, v7

    iget v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mWidth:F

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v0, v4

    sub-float v4, v0, v8

    iget-object v5, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mSpikePaint:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 67
    add-int/lit8 v9, v9, 0x28

    goto/16 :goto_1b

    .line 77
    .end local v6    # "angle":I
    .end local v7    # "finalX":F
    .end local v8    # "finalY":F
    .end local v10    # "initialX":F
    .end local v11    # "initialY":F
    :cond_b7
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 78
    return-void
.end method

.method protected onMeasure(II)V
    .registers 4
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    .prologue
    .line 39
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    .line 40
    invoke-direct {p0}, Lcom/sdsmdg/tastytoast/DefaultToastView;->initPaint()V

    .line 41
    invoke-virtual {p0}, Lcom/sdsmdg/tastytoast/DefaultToastView;->getMeasuredWidth()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mWidth:F

    .line 42
    const/high16 v0, 0x40a00000    # 5.0f

    invoke-virtual {p0, v0}, Lcom/sdsmdg/tastytoast/DefaultToastView;->dip2px(F)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->mPadding:F

    .line 43
    return-void
.end method

.method public startAnim()V
    .registers 5

    .prologue
    .line 82
    invoke-virtual {p0}, Lcom/sdsmdg/tastytoast/DefaultToastView;->stopAnim()V

    .line 83
    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    const-wide/16 v2, 0x7d0

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/sdsmdg/tastytoast/DefaultToastView;->startViewAnim(FFJ)Landroid/animation/ValueAnimator;

    .line 84
    return-void
.end method

.method public stopAnim()V
    .registers 2

    .prologue
    .line 87
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_f

    .line 88
    invoke-virtual {p0}, Lcom/sdsmdg/tastytoast/DefaultToastView;->clearAnimation()V

    .line 90
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView;->valueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->end()V

    .line 91
    invoke-virtual {p0}, Lcom/sdsmdg/tastytoast/DefaultToastView;->postInvalidate()V

    .line 93
    :cond_f
    return-void
.end method

###### Class com.sdsmdg.tastytoast.DefaultToastView.AnonymousClass1 (com.sdsmdg.tastytoast.DefaultToastView$1)
.class Lcom/sdsmdg/tastytoast/DefaultToastView$1;
.super Ljava/lang/Object;
.source "DefaultToastView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sdsmdg/tastytoast/DefaultToastView;->startViewAnim(FFJ)Landroid/animation/ValueAnimator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sdsmdg/tastytoast/DefaultToastView;


# direct methods
.method constructor <init>(Lcom/sdsmdg/tastytoast/DefaultToastView;)V
    .registers 2
    .param p1, "this$0"    # Lcom/sdsmdg/tastytoast/DefaultToastView;

    .prologue
    .line 101
    iput-object p1, p0, Lcom/sdsmdg/tastytoast/DefaultToastView$1;->this$0:Lcom/sdsmdg/tastytoast/DefaultToastView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 4
    .param p1, "valueAnimator"    # Landroid/animation/ValueAnimator;

    .prologue
    .line 105
    iget-object v1, p0, Lcom/sdsmdg/tastytoast/DefaultToastView$1;->this$0:Lcom/sdsmdg/tastytoast/DefaultToastView;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    iput v0, v1, Lcom/sdsmdg/tastytoast/DefaultToastView;->mAnimatedValue:F

    .line 106
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/DefaultToastView$1;->this$0:Lcom/sdsmdg/tastytoast/DefaultToastView;

    invoke-virtual {v0}, Lcom/sdsmdg/tastytoast/DefaultToastView;->postInvalidate()V

    .line 107
    return-void
.end method
