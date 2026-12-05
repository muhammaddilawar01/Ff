###### Class com.lxj.xpopup.core.BottomPopupView (com.lxj.xpopup.core.BottomPopupView)
.class public Lcom/lxj/xpopup/core/BottomPopupView;
.super Lcom/lxj/xpopup/core/BasePopupView;
.source "BottomPopupView.java"


# instance fields
.field protected bottomPopupContainer:Lcom/lxj/xpopup/widget/SmartDragLayout;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 22
    invoke-direct {p0, p1}, Lcom/lxj/xpopup/core/BasePopupView;-><init>(Landroid/content/Context;)V

    .line 23
    sget p1, Lcom/lxj/xpopup/R$id;->bottomPopupContainer:I

    invoke-virtual {p0, p1}, Lcom/lxj/xpopup/core/BottomPopupView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/lxj/xpopup/widget/SmartDragLayout;

    iput-object p1, p0, Lcom/lxj/xpopup/core/BottomPopupView;->bottomPopupContainer:Lcom/lxj/xpopup/widget/SmartDragLayout;

    return-void
.end method

.method static synthetic access$001(Lcom/lxj/xpopup/core/BottomPopupView;)V
    .registers 1

    .line 19
    invoke-super {p0}, Lcom/lxj/xpopup/core/BasePopupView;->doAfterShow()V

    return-void
.end method


# virtual methods
.method protected addInnerContent()V
    .registers 5

    .line 27
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BottomPopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BottomPopupView;->getImplLayoutId()I

    move-result v1

    iget-object v2, p0, Lcom/lxj/xpopup/core/BottomPopupView;->bottomPopupContainer:Lcom/lxj/xpopup/widget/SmartDragLayout;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 28
    iget-object v1, p0, Lcom/lxj/xpopup/core/BottomPopupView;->bottomPopupContainer:Lcom/lxj/xpopup/widget/SmartDragLayout;

    invoke-virtual {v1, v0}, Lcom/lxj/xpopup/widget/SmartDragLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method public dismiss()V
    .registers 3

    .line 111
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    if-nez v0, :cond_5

    return-void

    .line 112
    :cond_5
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;

    sget-object v1, Lcom/lxj/xpopup/enums/PopupStatus;->Dismissing:Lcom/lxj/xpopup/enums/PopupStatus;

    if-ne v0, v1, :cond_c

    return-void

    .line 113
    :cond_c
    sget-object v0, Lcom/lxj/xpopup/enums/PopupStatus;->Dismissing:Lcom/lxj/xpopup/enums/PopupStatus;

    iput-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;

    .line 114
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->autoOpenSoftInput:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-static {p0}, Lcom/lxj/xpopup/util/KeyboardUtils;->hideSoftInput(Landroid/view/View;)V

    .line 115
    :cond_1d
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BottomPopupView;->clearFocus()V

    .line 116
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->bottomPopupContainer:Lcom/lxj/xpopup/widget/SmartDragLayout;

    invoke-virtual {v0}, Lcom/lxj/xpopup/widget/SmartDragLayout;->close()V

    return-void
.end method

.method protected doAfterShow()V
    .registers 1

    return-void
.end method

.method public doDismissAnimation()V
    .registers 2

    .line 91
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->bottomPopupContainer:Lcom/lxj/xpopup/widget/SmartDragLayout;

    invoke-virtual {v0}, Lcom/lxj/xpopup/widget/SmartDragLayout;->close()V

    return-void
.end method

.method public doShowAnimation()V
    .registers 2

    .line 86
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->bottomPopupContainer:Lcom/lxj/xpopup/widget/SmartDragLayout;

    invoke-virtual {v0}, Lcom/lxj/xpopup/widget/SmartDragLayout;->open()V

    return-void
.end method

.method public getAnimationDuration()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method protected getImplLayoutId()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method protected getMaxWidth()I
    .registers 2

    .line 129
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->maxWidth:I

    if-nez v0, :cond_f

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BottomPopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/lxj/xpopup/util/XPopupUtils;->getWindowWidth(Landroid/content/Context;)I

    move-result v0

    goto :goto_13

    .line 130
    :cond_f
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->maxWidth:I

    :goto_13
    return v0
.end method

.method protected getPopupAnimator()Lcom/lxj/xpopup/animator/PopupAnimator;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method protected getPopupLayoutId()I
    .registers 2

    .line 33
    sget v0, Lcom/lxj/xpopup/R$layout;->_xpopup_bottom_popup_view:I

    return v0
.end method

.method protected initPopupContent()V
    .registers 8

    .line 39
    invoke-super {p0}, Lcom/lxj/xpopup/core/BasePopupView;->initPopupContent()V

    .line 40
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->bottomPopupContainer:Lcom/lxj/xpopup/widget/SmartDragLayout;

    invoke-virtual {v0}, Lcom/lxj/xpopup/widget/SmartDragLayout;->getChildCount()I

    move-result v0

    if-nez v0, :cond_e

    .line 41
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BottomPopupView;->addInnerContent()V

    .line 43
    :cond_e
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->bottomPopupContainer:Lcom/lxj/xpopup/widget/SmartDragLayout;

    iget-object v1, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->enableDrag:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/widget/SmartDragLayout;->enableDrag(Z)V

    .line 44
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->bottomPopupContainer:Lcom/lxj/xpopup/widget/SmartDragLayout;

    iget-object v1, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->isDismissOnTouchOutside:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/widget/SmartDragLayout;->dismissOnTouchOutside(Z)V

    .line 45
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->bottomPopupContainer:Lcom/lxj/xpopup/widget/SmartDragLayout;

    iget-object v1, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-boolean v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->isThreeDrag:Z

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/widget/SmartDragLayout;->isThreeDrag(Z)V

    .line 47
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BottomPopupView;->getPopupImplView()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->offsetX:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationX(F)V

    .line 48
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BottomPopupView;->getPopupImplView()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->offsetY:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 50
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BottomPopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BottomPopupView;->getMaxWidth()I

    move-result v2

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BottomPopupView;->getMaxHeight()I

    move-result v3

    .line 51
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BottomPopupView;->getPopupWidth()I

    move-result v4

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BottomPopupView;->getPopupHeight()I

    move-result v5

    const/4 v6, 0x0

    .line 50
    invoke-static/range {v1 .. v6}, Lcom/lxj/xpopup/util/XPopupUtils;->applyPopupSize(Landroid/view/ViewGroup;IIIILjava/lang/Runnable;)V

    .line 53
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->bottomPopupContainer:Lcom/lxj/xpopup/widget/SmartDragLayout;

    new-instance v1, Lcom/lxj/xpopup/core/BottomPopupView$1;

    invoke-direct {v1, p0}, Lcom/lxj/xpopup/core/BottomPopupView$1;-><init>(Lcom/lxj/xpopup/core/BottomPopupView;)V

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/widget/SmartDragLayout;->setOnCloseListener(Lcom/lxj/xpopup/widget/SmartDragLayout$OnCloseListener;)V

    .line 73
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView;->bottomPopupContainer:Lcom/lxj/xpopup/widget/SmartDragLayout;

    new-instance v1, Lcom/lxj/xpopup/core/BottomPopupView$2;

    invoke-direct {v1, p0}, Lcom/lxj/xpopup/core/BottomPopupView$2;-><init>(Lcom/lxj/xpopup/core/BottomPopupView;)V

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/widget/SmartDragLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

###### Class com.lxj.xpopup.core.BottomPopupView.AnonymousClass1 (com.lxj.xpopup.core.BottomPopupView$1)
.class Lcom/lxj/xpopup/core/BottomPopupView$1;
.super Ljava/lang/Object;
.source "BottomPopupView.java"

# interfaces
.implements Lcom/lxj/xpopup/widget/SmartDragLayout$OnCloseListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/core/BottomPopupView;->initPopupContent()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/core/BottomPopupView;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/core/BottomPopupView;)V
    .registers 2

    .line 53
    iput-object p1, p0, Lcom/lxj/xpopup/core/BottomPopupView$1;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClose()V
    .registers 3

    .line 56
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView$1;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/BottomPopupView;->beforeDismiss()V

    .line 57
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView$1;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView$1;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;

    iget-object v1, p0, Lcom/lxj/xpopup/core/BottomPopupView$1;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;

    invoke-interface {v0, v1}, Lcom/lxj/xpopup/interfaces/XPopupCallback;->beforeDismiss(Lcom/lxj/xpopup/core/BasePopupView;)V

    .line 58
    :cond_18
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView$1;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/BottomPopupView;->doAfterDismiss()V

    return-void
.end method

.method public onDrag(IFZ)V
    .registers 6

    .line 63
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView$1;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView$1;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;

    iget-object v1, p0, Lcom/lxj/xpopup/core/BottomPopupView$1;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;

    invoke-interface {v0, v1, p1, p2, p3}, Lcom/lxj/xpopup/interfaces/XPopupCallback;->onDrag(Lcom/lxj/xpopup/core/BasePopupView;IFZ)V

    .line 64
    :cond_13
    iget-object p1, p0, Lcom/lxj/xpopup/core/BottomPopupView$1;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;

    iget-object p1, p1, Lcom/lxj/xpopup/core/BottomPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object p1, p1, Lcom/lxj/xpopup/core/PopupInfo;->hasShadowBg:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_2a

    iget-object p1, p0, Lcom/lxj/xpopup/core/BottomPopupView$1;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;

    iget-object p3, p1, Lcom/lxj/xpopup/core/BottomPopupView;->shadowBgAnimator:Lcom/lxj/xpopup/animator/ShadowBgAnimator;

    invoke-virtual {p3, p2}, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->calculateBgColor(F)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/lxj/xpopup/core/BottomPopupView;->setBackgroundColor(I)V

    :cond_2a
    return-void
.end method

.method public onOpen()V
    .registers 2

    .line 69
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView$1;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;

    invoke-static {v0}, Lcom/lxj/xpopup/core/BottomPopupView;->access$001(Lcom/lxj/xpopup/core/BottomPopupView;)V

    return-void
.end method

###### Class com.lxj.xpopup.core.BottomPopupView.AnonymousClass2 (com.lxj.xpopup.core.BottomPopupView$2)
.class Lcom/lxj/xpopup/core/BottomPopupView$2;
.super Ljava/lang/Object;
.source "BottomPopupView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/core/BottomPopupView;->initPopupContent()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/core/BottomPopupView;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/core/BottomPopupView;)V
    .registers 2

    .line 73
    iput-object p1, p0, Lcom/lxj/xpopup/core/BottomPopupView$2;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 76
    iget-object p1, p0, Lcom/lxj/xpopup/core/BottomPopupView$2;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;

    invoke-virtual {p1}, Lcom/lxj/xpopup/core/BottomPopupView;->dismiss()V

    return-void
.end method
