###### Class com.lxj.xpopup.animator.PopupAnimator (com.lxj.xpopup.animator.PopupAnimator)
.class public abstract Lcom/lxj/xpopup/animator/PopupAnimator;
.super Ljava/lang/Object;
.source "PopupAnimator.java"


# instance fields
.field public popupAnimation:Lcom/lxj/xpopup/enums/PopupAnimation;

.field public targetView:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/view/View;)V
    .registers 3

    const/4 v0, 0x0

    .line 17
    invoke-direct {p0, p1, v0}, Lcom/lxj/xpopup/animator/PopupAnimator;-><init>(Landroid/view/View;Lcom/lxj/xpopup/enums/PopupAnimation;)V

    return-void
.end method

.method public constructor <init>(Landroid/view/View;Lcom/lxj/xpopup/enums/PopupAnimation;)V
    .registers 3

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/lxj/xpopup/animator/PopupAnimator;->targetView:Landroid/view/View;

    .line 22
    iput-object p2, p0, Lcom/lxj/xpopup/animator/PopupAnimator;->popupAnimation:Lcom/lxj/xpopup/enums/PopupAnimation;

    return-void
.end method


# virtual methods
.method public abstract animateDismiss()V
.end method

.method public abstract animateShow()V
.end method

.method public getDuration()I
    .registers 2

    .line 29
    invoke-static {}, Lcom/lxj/xpopup/XPopup;->getAnimationDuration()I

    move-result v0

    return v0
.end method

.method public abstract initAnimator()V
.end method
