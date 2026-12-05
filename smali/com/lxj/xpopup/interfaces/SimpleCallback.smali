###### Class com.lxj.xpopup.interfaces.SimpleCallback (com.lxj.xpopup.interfaces.SimpleCallback)
.class public Lcom/lxj/xpopup/interfaces/SimpleCallback;
.super Ljava/lang/Object;
.source "SimpleCallback.java"

# interfaces
.implements Lcom/lxj/xpopup/interfaces/XPopupCallback;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public beforeDismiss(Lcom/lxj/xpopup/core/BasePopupView;)V
    .registers 2

    return-void
.end method

.method public beforeShow(Lcom/lxj/xpopup/core/BasePopupView;)V
    .registers 2

    return-void
.end method

.method public onBackPressed(Lcom/lxj/xpopup/core/BasePopupView;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public onCreated(Lcom/lxj/xpopup/core/BasePopupView;)V
    .registers 2

    return-void
.end method

.method public onDismiss(Lcom/lxj/xpopup/core/BasePopupView;)V
    .registers 2

    return-void
.end method

.method public onDrag(Lcom/lxj/xpopup/core/BasePopupView;IFZ)V
    .registers 5

    return-void
.end method

.method public onKeyBoardStateChanged(Lcom/lxj/xpopup/core/BasePopupView;I)V
    .registers 3

    return-void
.end method

.method public onShow(Lcom/lxj/xpopup/core/BasePopupView;)V
    .registers 2

    return-void
.end method
