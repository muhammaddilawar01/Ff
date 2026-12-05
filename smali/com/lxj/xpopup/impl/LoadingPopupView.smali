###### Class com.lxj.xpopup.impl.LoadingPopupView (com.lxj.xpopup.impl.LoadingPopupView)
.class public Lcom/lxj/xpopup/impl/LoadingPopupView;
.super Lcom/lxj/xpopup/core/CenterPopupView;
.source "LoadingPopupView.java"


# instance fields
.field private title:Ljava/lang/CharSequence;

.field private tv_title:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .registers 3
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 36
    invoke-direct {p0, p1}, Lcom/lxj/xpopup/core/CenterPopupView;-><init>(Landroid/content/Context;)V

    .line 37
    iput p2, p0, Lcom/lxj/xpopup/impl/LoadingPopupView;->bindLayoutId:I

    .line 38
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/LoadingPopupView;->addInnerContent()V

    return-void
.end method

.method static synthetic access$000(Lcom/lxj/xpopup/impl/LoadingPopupView;)Landroid/widget/FrameLayout;
    .registers 1

    .line 28
    iget-object p0, p0, Lcom/lxj/xpopup/impl/LoadingPopupView;->centerPopupContainer:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$100(Lcom/lxj/xpopup/impl/LoadingPopupView;)Ljava/lang/CharSequence;
    .registers 1

    .line 28
    iget-object p0, p0, Lcom/lxj/xpopup/impl/LoadingPopupView;->title:Ljava/lang/CharSequence;

    return-object p0
.end method

.method static synthetic access$200(Lcom/lxj/xpopup/impl/LoadingPopupView;)Landroid/widget/TextView;
    .registers 1

    .line 28
    iget-object p0, p0, Lcom/lxj/xpopup/impl/LoadingPopupView;->tv_title:Landroid/widget/TextView;

    return-object p0
.end method


# virtual methods
.method protected getImplLayoutId()I
    .registers 2

    .line 43
    iget v0, p0, Lcom/lxj/xpopup/impl/LoadingPopupView;->bindLayoutId:I

    if-eqz v0, :cond_7

    iget v0, p0, Lcom/lxj/xpopup/impl/LoadingPopupView;->bindLayoutId:I

    goto :goto_9

    :cond_7
    sget v0, Lcom/lxj/xpopup/R$layout;->_xpopup_center_impl_loading:I

    :goto_9
    return v0
.end method

.method protected initPopupContent()V
    .registers 4

    .line 48
    invoke-super {p0}, Lcom/lxj/xpopup/core/CenterPopupView;->initPopupContent()V

    .line 49
    sget v0, Lcom/lxj/xpopup/R$id;->tv_title:I

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/impl/LoadingPopupView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lxj/xpopup/impl/LoadingPopupView;->tv_title:Landroid/widget/TextView;

    .line 50
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_1c

    .line 51
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/LoadingPopupView;->getPopupImplView()Landroid/view/View;

    move-result-object v0

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setElevation(F)V

    .line 53
    :cond_1c
    iget v0, p0, Lcom/lxj/xpopup/impl/LoadingPopupView;->bindLayoutId:I

    if-nez v0, :cond_35

    .line 54
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/LoadingPopupView;->getPopupImplView()Landroid/view/View;

    move-result-object v0

    const-string v1, "#CF000000"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    iget-object v2, p0, Lcom/lxj/xpopup/impl/LoadingPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget v2, v2, Lcom/lxj/xpopup/core/PopupInfo;->borderRadius:F

    invoke-static {v1, v2}, Lcom/lxj/xpopup/util/XPopupUtils;->createDrawable(IF)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 56
    :cond_35
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/LoadingPopupView;->setup()V

    return-void
.end method

.method protected onDismiss()V
    .registers 3

    .line 88
    invoke-super {p0}, Lcom/lxj/xpopup/core/CenterPopupView;->onDismiss()V

    .line 89
    iget-object v0, p0, Lcom/lxj/xpopup/impl/LoadingPopupView;->tv_title:Landroid/widget/TextView;

    if-nez v0, :cond_8

    return-void

    :cond_8
    const-string v1, ""

    .line 90
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 91
    iget-object v0, p0, Lcom/lxj/xpopup/impl/LoadingPopupView;->tv_title:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method public setTitle(Ljava/lang/CharSequence;)Lcom/lxj/xpopup/impl/LoadingPopupView;
    .registers 2

    .line 81
    iput-object p1, p0, Lcom/lxj/xpopup/impl/LoadingPopupView;->title:Ljava/lang/CharSequence;

    .line 82
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/LoadingPopupView;->setup()V

    return-object p0
.end method

.method protected setup()V
    .registers 2

    .line 60
    iget-object v0, p0, Lcom/lxj/xpopup/impl/LoadingPopupView;->tv_title:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    .line 61
    :cond_5
    new-instance v0, Lcom/lxj/xpopup/impl/LoadingPopupView$1;

    invoke-direct {v0, p0}, Lcom/lxj/xpopup/impl/LoadingPopupView$1;-><init>(Lcom/lxj/xpopup/impl/LoadingPopupView;)V

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/impl/LoadingPopupView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

###### Class com.lxj.xpopup.impl.LoadingPopupView.AnonymousClass1 (com.lxj.xpopup.impl.LoadingPopupView$1)
.class Lcom/lxj/xpopup/impl/LoadingPopupView$1;
.super Ljava/lang/Object;
.source "LoadingPopupView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/impl/LoadingPopupView;->setup()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/impl/LoadingPopupView;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/impl/LoadingPopupView;)V
    .registers 2

    .line 61
    iput-object p1, p0, Lcom/lxj/xpopup/impl/LoadingPopupView$1;->this$0:Lcom/lxj/xpopup/impl/LoadingPopupView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 64
    iget-object v0, p0, Lcom/lxj/xpopup/impl/LoadingPopupView$1;->this$0:Lcom/lxj/xpopup/impl/LoadingPopupView;

    invoke-static {v0}, Lcom/lxj/xpopup/impl/LoadingPopupView;->access$000(Lcom/lxj/xpopup/impl/LoadingPopupView;)Landroid/widget/FrameLayout;

    move-result-object v0

    new-instance v1, Landroidx/transition/TransitionSet;

    invoke-direct {v1}, Landroidx/transition/TransitionSet;-><init>()V

    .line 65
    invoke-static {}, Lcom/lxj/xpopup/XPopup;->getAnimationDuration()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v1, v2, v3}, Landroidx/transition/TransitionSet;->setDuration(J)Landroidx/transition/TransitionSet;

    move-result-object v1

    new-instance v2, Landroidx/transition/Fade;

    invoke-direct {v2}, Landroidx/transition/Fade;-><init>()V

    .line 66
    invoke-virtual {v1, v2}, Landroidx/transition/TransitionSet;->addTransition(Landroidx/transition/Transition;)Landroidx/transition/TransitionSet;

    move-result-object v1

    new-instance v2, Landroidx/transition/ChangeBounds;

    invoke-direct {v2}, Landroidx/transition/ChangeBounds;-><init>()V

    .line 67
    invoke-virtual {v1, v2}, Landroidx/transition/TransitionSet;->addTransition(Landroidx/transition/Transition;)Landroidx/transition/TransitionSet;

    move-result-object v1

    .line 64
    invoke-static {v0, v1}, Landroidx/transition/TransitionManager;->beginDelayedTransition(Landroid/view/ViewGroup;Landroidx/transition/Transition;)V

    .line 68
    iget-object v0, p0, Lcom/lxj/xpopup/impl/LoadingPopupView$1;->this$0:Lcom/lxj/xpopup/impl/LoadingPopupView;

    invoke-static {v0}, Lcom/lxj/xpopup/impl/LoadingPopupView;->access$100(Lcom/lxj/xpopup/impl/LoadingPopupView;)Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_58

    iget-object v0, p0, Lcom/lxj/xpopup/impl/LoadingPopupView$1;->this$0:Lcom/lxj/xpopup/impl/LoadingPopupView;

    invoke-static {v0}, Lcom/lxj/xpopup/impl/LoadingPopupView;->access$100(Lcom/lxj/xpopup/impl/LoadingPopupView;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_3e

    goto :goto_58

    .line 71
    :cond_3e
    iget-object v0, p0, Lcom/lxj/xpopup/impl/LoadingPopupView$1;->this$0:Lcom/lxj/xpopup/impl/LoadingPopupView;

    invoke-static {v0}, Lcom/lxj/xpopup/impl/LoadingPopupView;->access$200(Lcom/lxj/xpopup/impl/LoadingPopupView;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 72
    iget-object v0, p0, Lcom/lxj/xpopup/impl/LoadingPopupView$1;->this$0:Lcom/lxj/xpopup/impl/LoadingPopupView;

    invoke-static {v0}, Lcom/lxj/xpopup/impl/LoadingPopupView;->access$200(Lcom/lxj/xpopup/impl/LoadingPopupView;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/lxj/xpopup/impl/LoadingPopupView$1;->this$0:Lcom/lxj/xpopup/impl/LoadingPopupView;

    invoke-static {v1}, Lcom/lxj/xpopup/impl/LoadingPopupView;->access$100(Lcom/lxj/xpopup/impl/LoadingPopupView;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_63

    .line 69
    :cond_58
    :goto_58
    iget-object v0, p0, Lcom/lxj/xpopup/impl/LoadingPopupView$1;->this$0:Lcom/lxj/xpopup/impl/LoadingPopupView;

    invoke-static {v0}, Lcom/lxj/xpopup/impl/LoadingPopupView;->access$200(Lcom/lxj/xpopup/impl/LoadingPopupView;)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_63
    return-void
.end method
