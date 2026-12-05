###### Class com.lxj.xpopup.widget.LoadingView (com.lxj.xpopup.widget.LoadingView)
.class public Lcom/lxj/xpopup/widget/LoadingView;
.super Landroid/view/View;
.source "LoadingView.java"


# instance fields
.field private argbEvaluator:Landroid/animation/ArgbEvaluator;

.field avgAngle:F

.field centerX:F

.field centerY:F

.field private endColor:I

.field endX:F

.field private increaseTask:Ljava/lang/Runnable;

.field lineCount:I

.field private paint:Landroid/graphics/Paint;

.field private radius:F

.field private radiusOffset:F

.field private startColor:I

.field startX:F

.field private stokeWidth:F

.field time:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    .line 32
    invoke-direct {p0, p1, v0}, Lcom/lxj/xpopup/widget/LoadingView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x0

    .line 36
    invoke-direct {p0, p1, p2, v0}, Lcom/lxj/xpopup/widget/LoadingView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 40
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/high16 p2, 0x40000000    # 2.0f

    .line 22
    iput p2, p0, Lcom/lxj/xpopup/widget/LoadingView;->stokeWidth:F

    .line 23
    new-instance p2, Landroid/animation/ArgbEvaluator;

    invoke-direct {p2}, Landroid/animation/ArgbEvaluator;-><init>()V

    iput-object p2, p0, Lcom/lxj/xpopup/widget/LoadingView;->argbEvaluator:Landroid/animation/ArgbEvaluator;

    const-string p2, "#EEEEEE"

    .line 24
    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Lcom/lxj/xpopup/widget/LoadingView;->startColor:I

    const-string p2, "#111111"

    .line 25
    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Lcom/lxj/xpopup/widget/LoadingView;->endColor:I

    const/16 p2, 0xa

    .line 26
    iput p2, p0, Lcom/lxj/xpopup/widget/LoadingView;->lineCount:I

    int-to-float p2, p2

    const/high16 p3, 0x43b40000    # 360.0f

    div-float/2addr p3, p2

    .line 27
    iput p3, p0, Lcom/lxj/xpopup/widget/LoadingView;->avgAngle:F

    const/4 p2, 0x0

    .line 28
    iput p2, p0, Lcom/lxj/xpopup/widget/LoadingView;->time:I

    .line 95
    new-instance p2, Lcom/lxj/xpopup/widget/LoadingView$1;

    invoke-direct {p2, p0}, Lcom/lxj/xpopup/widget/LoadingView$1;-><init>(Lcom/lxj/xpopup/widget/LoadingView;)V

    iput-object p2, p0, Lcom/lxj/xpopup/widget/LoadingView;->increaseTask:Ljava/lang/Runnable;

    .line 41
    new-instance p2, Landroid/graphics/Paint;

    const/4 p3, 0x1

    invoke-direct {p2, p3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/lxj/xpopup/widget/LoadingView;->paint:Landroid/graphics/Paint;

    .line 42
    iget p2, p0, Lcom/lxj/xpopup/widget/LoadingView;->stokeWidth:F

    invoke-static {p1, p2}, Lcom/lxj/xpopup/util/XPopupUtils;->dp2px(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/lxj/xpopup/widget/LoadingView;->stokeWidth:F

    .line 43
    iget-object p2, p0, Lcom/lxj/xpopup/widget/LoadingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-void
.end method

.method static synthetic access$000(Lcom/lxj/xpopup/widget/LoadingView;)Ljava/lang/Runnable;
    .registers 1

    .line 17
    iget-object p0, p0, Lcom/lxj/xpopup/widget/LoadingView;->increaseTask:Ljava/lang/Runnable;

    return-object p0
.end method


# virtual methods
.method protected onDetachedFromWindow()V
    .registers 2

    .line 106
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 107
    iget-object v0, p0, Lcom/lxj/xpopup/widget/LoadingView;->increaseTask:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/widget/LoadingView;->removeCallbacks(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 11

    .line 72
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 77
    iget v0, p0, Lcom/lxj/xpopup/widget/LoadingView;->lineCount:I

    add-int/lit8 v0, v0, -0x1

    :goto_7
    if-ltz v0, :cond_6c

    .line 78
    iget v1, p0, Lcom/lxj/xpopup/widget/LoadingView;->time:I

    add-int/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    iget v2, p0, Lcom/lxj/xpopup/widget/LoadingView;->lineCount:I

    rem-int/2addr v1, v2

    add-int/lit8 v1, v1, 0x1

    int-to-float v1, v1

    const/high16 v3, 0x3f800000    # 1.0f

    mul-float v1, v1, v3

    int-to-float v2, v2

    div-float/2addr v1, v2

    .line 80
    iget-object v2, p0, Lcom/lxj/xpopup/widget/LoadingView;->argbEvaluator:Landroid/animation/ArgbEvaluator;

    iget v3, p0, Lcom/lxj/xpopup/widget/LoadingView;->startColor:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v4, p0, Lcom/lxj/xpopup/widget/LoadingView;->endColor:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v1, v3, v4}, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 81
    iget-object v2, p0, Lcom/lxj/xpopup/widget/LoadingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 83
    iget v4, p0, Lcom/lxj/xpopup/widget/LoadingView;->startX:F

    iget v7, p0, Lcom/lxj/xpopup/widget/LoadingView;->centerY:F

    iget v6, p0, Lcom/lxj/xpopup/widget/LoadingView;->endX:F

    iget-object v8, p0, Lcom/lxj/xpopup/widget/LoadingView;->paint:Landroid/graphics/Paint;

    move-object v3, p1

    move v5, v7

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 85
    iget v1, p0, Lcom/lxj/xpopup/widget/LoadingView;->startX:F

    iget v2, p0, Lcom/lxj/xpopup/widget/LoadingView;->centerY:F

    iget v3, p0, Lcom/lxj/xpopup/widget/LoadingView;->stokeWidth:F

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    iget-object v5, p0, Lcom/lxj/xpopup/widget/LoadingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 86
    iget v1, p0, Lcom/lxj/xpopup/widget/LoadingView;->endX:F

    iget v2, p0, Lcom/lxj/xpopup/widget/LoadingView;->centerY:F

    iget v3, p0, Lcom/lxj/xpopup/widget/LoadingView;->stokeWidth:F

    div-float/2addr v3, v4

    iget-object v4, p0, Lcom/lxj/xpopup/widget/LoadingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 87
    iget v1, p0, Lcom/lxj/xpopup/widget/LoadingView;->avgAngle:F

    iget v2, p0, Lcom/lxj/xpopup/widget/LoadingView;->centerX:F

    iget v3, p0, Lcom/lxj/xpopup/widget/LoadingView;->centerY:F

    invoke-virtual {p1, v1, v2, v3}, Landroid/graphics/Canvas;->rotate(FFF)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_7

    :cond_6c
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 5

    .line 49
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 50
    invoke-virtual {p0}, Lcom/lxj/xpopup/widget/LoadingView;->getMeasuredWidth()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    int-to-float p1, p1

    iput p1, p0, Lcom/lxj/xpopup/widget/LoadingView;->radius:F

    const/high16 p2, 0x40200000    # 2.5f

    div-float/2addr p1, p2

    .line 51
    iput p1, p0, Lcom/lxj/xpopup/widget/LoadingView;->radiusOffset:F

    .line 53
    invoke-virtual {p0}, Lcom/lxj/xpopup/widget/LoadingView;->getMeasuredWidth()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    int-to-float p1, p1

    iput p1, p0, Lcom/lxj/xpopup/widget/LoadingView;->centerX:F

    .line 54
    invoke-virtual {p0}, Lcom/lxj/xpopup/widget/LoadingView;->getMeasuredHeight()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    int-to-float p1, p1

    iput p1, p0, Lcom/lxj/xpopup/widget/LoadingView;->centerY:F

    .line 56
    invoke-virtual {p0}, Lcom/lxj/xpopup/widget/LoadingView;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 p2, 0x40000000    # 2.0f

    invoke-static {p1, p2}, Lcom/lxj/xpopup/util/XPopupUtils;->dp2px(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/lxj/xpopup/widget/LoadingView;->stokeWidth:F

    .line 58
    iget-object p2, p0, Lcom/lxj/xpopup/widget/LoadingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 59
    iget p1, p0, Lcom/lxj/xpopup/widget/LoadingView;->centerX:F

    iget p2, p0, Lcom/lxj/xpopup/widget/LoadingView;->radiusOffset:F

    add-float/2addr p1, p2

    iput p1, p0, Lcom/lxj/xpopup/widget/LoadingView;->startX:F

    .line 60
    iget p2, p0, Lcom/lxj/xpopup/widget/LoadingView;->radius:F

    const/high16 p3, 0x40400000    # 3.0f

    div-float/2addr p2, p3

    add-float/2addr p1, p2

    iput p1, p0, Lcom/lxj/xpopup/widget/LoadingView;->endX:F

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .registers 3

    .line 65
    invoke-super {p0, p1}, Landroid/view/View;->onWindowFocusChanged(Z)V

    const-string p1, "tag"

    const-string v0, "onWindowFocusChanged"

    .line 66
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    invoke-virtual {p0}, Lcom/lxj/xpopup/widget/LoadingView;->start()V

    return-void
.end method

.method public start()V
    .registers 4

    .line 91
    iget-object v0, p0, Lcom/lxj/xpopup/widget/LoadingView;->increaseTask:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/widget/LoadingView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 92
    iget-object v0, p0, Lcom/lxj/xpopup/widget/LoadingView;->increaseTask:Ljava/lang/Runnable;

    const-wide/16 v1, 0x50

    invoke-virtual {p0, v0, v1, v2}, Lcom/lxj/xpopup/widget/LoadingView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

###### Class com.lxj.xpopup.widget.LoadingView.AnonymousClass1 (com.lxj.xpopup.widget.LoadingView$1)
.class Lcom/lxj/xpopup/widget/LoadingView$1;
.super Ljava/lang/Object;
.source "LoadingView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lxj/xpopup/widget/LoadingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/widget/LoadingView;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/widget/LoadingView;)V
    .registers 2

    .line 95
    iput-object p1, p0, Lcom/lxj/xpopup/widget/LoadingView$1;->this$0:Lcom/lxj/xpopup/widget/LoadingView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 98
    iget-object v0, p0, Lcom/lxj/xpopup/widget/LoadingView$1;->this$0:Lcom/lxj/xpopup/widget/LoadingView;

    iget v1, v0, Lcom/lxj/xpopup/widget/LoadingView;->time:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lcom/lxj/xpopup/widget/LoadingView;->time:I

    .line 99
    iget-object v0, p0, Lcom/lxj/xpopup/widget/LoadingView$1;->this$0:Lcom/lxj/xpopup/widget/LoadingView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/widget/LoadingView;->getMeasuredWidth()I

    move-result v1

    iget-object v2, p0, Lcom/lxj/xpopup/widget/LoadingView$1;->this$0:Lcom/lxj/xpopup/widget/LoadingView;

    invoke-virtual {v2}, Lcom/lxj/xpopup/widget/LoadingView;->getMeasuredHeight()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Lcom/lxj/xpopup/widget/LoadingView;->postInvalidate(IIII)V

    .line 100
    iget-object v0, p0, Lcom/lxj/xpopup/widget/LoadingView$1;->this$0:Lcom/lxj/xpopup/widget/LoadingView;

    invoke-static {v0}, Lcom/lxj/xpopup/widget/LoadingView;->access$000(Lcom/lxj/xpopup/widget/LoadingView;)Ljava/lang/Runnable;

    move-result-object v1

    const-wide/16 v2, 0x50

    invoke-virtual {v0, v1, v2, v3}, Lcom/lxj/xpopup/widget/LoadingView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
