###### Class com.lxj.xpopup.animator.ScaleAlphaAnimator (com.lxj.xpopup.animator.ScaleAlphaAnimator)
.class public Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;
.super Lcom/lxj/xpopup/animator/PopupAnimator;
.source "ScaleAlphaAnimator.java"


# instance fields
.field startScale:F


# direct methods
.method public constructor <init>(Landroid/view/View;Lcom/lxj/xpopup/enums/PopupAnimation;)V
    .registers 3

    .line 15
    invoke-direct {p0, p1, p2}, Lcom/lxj/xpopup/animator/PopupAnimator;-><init>(Landroid/view/View;Lcom/lxj/xpopup/enums/PopupAnimation;)V

    const/high16 p1, 0x3f400000    # 0.75f

    .line 18
    iput p1, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->startScale:F

    return-void
.end method

.method static synthetic access$000(Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;)V
    .registers 1

    .line 13
    invoke-direct {p0}, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->applyPivot()V

    return-void
.end method

.method private applyPivot()V
    .registers 4

    .line 38
    sget-object v0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator$3;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I

    iget-object v1, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->popupAnimation:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-eq v0, v1, :cond_63

    const/4 v1, 0x0

    if-eq v0, v2, :cond_58

    const/4 v2, 0x3

    if-eq v0, v2, :cond_46

    const/4 v2, 0x4

    if-eq v0, v2, :cond_34

    const/4 v1, 0x5

    if-eq v0, v1, :cond_1b

    goto :goto_7d

    .line 56
    :cond_1b
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;

    iget-object v1, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setPivotX(F)V

    .line 57
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;

    iget-object v1, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setPivotY(F)V

    goto :goto_7d

    .line 52
    :cond_34
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setPivotX(F)V

    .line 53
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;

    iget-object v1, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setPivotY(F)V

    goto :goto_7d

    .line 48
    :cond_46
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;

    iget-object v2, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setPivotX(F)V

    .line 49
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setPivotY(F)V

    goto :goto_7d

    .line 44
    :cond_58
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setPivotX(F)V

    .line 45
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setPivotY(F)V

    goto :goto_7d

    .line 40
    :cond_63
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;

    iget-object v1, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    div-int/2addr v1, v2

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setPivotX(F)V

    .line 41
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;

    iget-object v1, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    div-int/2addr v1, v2

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setPivotY(F)V

    :goto_7d
    return-void
.end method


# virtual methods
.method public animateDismiss()V
    .registers 4

    .line 79
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget v1, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->startScale:F

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget v1, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->startScale:F

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-static {}, Lcom/lxj/xpopup/XPopup;->getAnimationDuration()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;

    invoke-direct {v1}, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;-><init>()V

    .line 80
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 82
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method public animateShow()V
    .registers 3

    .line 65
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;

    new-instance v1, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator$2;

    invoke-direct {v1, p0}, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator$2;-><init>(Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public initAnimator()V
    .registers 3

    .line 21
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;

    iget v1, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->startScale:F

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleX(F)V

    .line 22
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;

    iget v1, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->startScale:F

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleY(F)V

    .line 23
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 26
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;

    new-instance v1, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator$1;

    invoke-direct {v1, p0}, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator$1;-><init>(Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

###### Class com.lxj.xpopup.animator.ScaleAlphaAnimator.AnonymousClass1 (com.lxj.xpopup.animator.ScaleAlphaAnimator$1)
.class Lcom/lxj/xpopup/animator/ScaleAlphaAnimator$1;
.super Ljava/lang/Object;
.source "ScaleAlphaAnimator.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->initAnimator()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;)V
    .registers 2

    .line 26
    iput-object p1, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator$1;->this$0:Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 29
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator$1;->this$0:Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;

    invoke-static {v0}, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->access$000(Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;)V

    return-void
.end method

###### Class com.lxj.xpopup.animator.ScaleAlphaAnimator.AnonymousClass2 (com.lxj.xpopup.animator.ScaleAlphaAnimator$2)
.class Lcom/lxj/xpopup/animator/ScaleAlphaAnimator$2;
.super Ljava/lang/Object;
.source "ScaleAlphaAnimator.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->animateShow()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;)V
    .registers 2

    .line 65
    iput-object p1, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator$2;->this$0:Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 68
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator$2;->this$0:Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;

    iget-object v0, v0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 69
    invoke-static {}, Lcom/lxj/xpopup/XPopup;->getAnimationDuration()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v2, Landroid/view/animation/OvershootInterpolator;

    invoke-direct {v2, v1}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    .line 70
    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 72
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

###### Class com.lxj.xpopup.animator.ScaleAlphaAnimator.AnonymousClass3 (com.lxj.xpopup.animator.ScaleAlphaAnimator$3)
.class synthetic Lcom/lxj/xpopup/animator/ScaleAlphaAnimator$3;
.super Ljava/lang/Object;
.source "ScaleAlphaAnimator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 38
    invoke-static {}, Lcom/lxj/xpopup/enums/PopupAnimation;->values()[Lcom/lxj/xpopup/enums/PopupAnimation;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator$3;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I

    :try_start_9
    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScaleAlphaFromCenter:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator$3;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I

    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScaleAlphaFromLeftTop:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator$3;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I

    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScaleAlphaFromRightTop:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator$3;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I

    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScaleAlphaFromLeftBottom:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    :try_start_33
    sget-object v0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator$3;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I

    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScaleAlphaFromRightBottom:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_3e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_33 .. :try_end_3e} :catch_3e

    :catch_3e
    return-void
.end method
